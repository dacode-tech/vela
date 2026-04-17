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
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !66
  %llvm_ctx = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %llvm_ctx, !dbg !66
}

define i64 @CodegenCtx.__field_set_llvm_ctx(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_module(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !66
  %module = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %module, !dbg !66
}

define i64 @CodegenCtx.__field_set_module(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_builder(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !66
  %builder = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %builder, !dbg !66
}

define i64 @CodegenCtx.__field_set_builder(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_target_triple(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !66
  %target_triple = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %target_triple, !dbg !66
}

define i64 @CodegenCtx.__field_set_target_triple(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_target_machine(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !66
  %target_machine = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %target_machine, !dbg !66
}

define i64 @CodegenCtx.__field_set_target_machine(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_void(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !66
  %ty_void = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_void, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_void(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i1(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !66
  %ty_i1 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i1, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i1(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i8(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !66
  %ty_i8 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i8, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i8(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i16(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !66
  %ty_i16 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i16, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i16(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i32(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !66
  %ty_i32 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i32, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i32(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_i64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !66
  %ty_i64 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_i64, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_i64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_f32(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11, !dbg !66
  %ty_f32 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_f32, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_f32(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_f64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12, !dbg !66
  %ty_f64 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_f64, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_f64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_ty_ptr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13, !dbg !66
  %ty_ptr = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %ty_ptr, !dbg !66
}

define i64 @CodegenCtx.__field_set_ty_ptr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14, !dbg !66
  %sym_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15, !dbg !66
  %sym_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_is_alloca(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16, !dbg !66
  %sym_is_alloca = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_is_alloca, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_is_alloca(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17, !dbg !66
  %sym_depth = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_depth, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_sym_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 18, !dbg !66
  %sym_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %sym_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_sym_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 18, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_scope_depth(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 19, !dbg !66
  %scope_depth = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %scope_depth, !dbg !66
}

define i64 @CodegenCtx.__field_set_scope_depth(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 19, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_current_fn(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 20, !dbg !66
  %current_fn = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %current_fn, !dbg !66
}

define i64 @CodegenCtx.__field_set_current_fn(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 20, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 21, !dbg !66
  %enum_type_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_type_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 21, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_variant_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 22, !dbg !66
  %enum_variant_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_variant_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_variant_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 22, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_tag_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 23, !dbg !66
  %enum_tag_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_tag_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_tag_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 23, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_payload_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 24, !dbg !66
  %enum_payload_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_payload_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_payload_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 24, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 25, !dbg !66
  %struct_type_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_type_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 25, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_field_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 26, !dbg !66
  %struct_field_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_field_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_field_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 26, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_field_indices(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 27, !dbg !66
  %struct_field_indices = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_field_indices, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_field_indices(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 27, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_field_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 28, !dbg !66
  %struct_field_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_field_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_field_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 28, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_count_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 29, !dbg !66
  %struct_count_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_count_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_count_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 29, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_count_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 30, !dbg !66
  %struct_count_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_count_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_count_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 30, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_llvm_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 31, !dbg !66
  %struct_llvm_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_llvm_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_llvm_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 31, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_struct_llvm_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 32, !dbg !66
  %struct_llvm_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %struct_llvm_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_struct_llvm_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 32, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_llvm_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 33, !dbg !66
  %enum_llvm_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_llvm_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_llvm_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 33, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enum_llvm_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 34, !dbg !66
  %enum_llvm_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enum_llvm_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_enum_llvm_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 34, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_current_impl_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 35, !dbg !66
  %current_impl_type = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %current_impl_type, !dbg !66
}

define i64 @CodegenCtx.__field_set_current_impl_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 35, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_errors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 36, !dbg !66
  %errors = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %errors, !dbg !66
}

define i64 @CodegenCtx.__field_set_errors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 36, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_loop_break_bbs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 37, !dbg !66
  %loop_break_bbs = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %loop_break_bbs, !dbg !66
}

define i64 @CodegenCtx.__field_set_loop_break_bbs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 37, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_loop_cont_bbs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 38, !dbg !66
  %loop_cont_bbs = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %loop_cont_bbs, !dbg !66
}

define i64 @CodegenCtx.__field_set_loop_cont_bbs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 38, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_fn_ret_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 39, !dbg !66
  %fn_ret_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %fn_ret_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_fn_ret_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 39, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_fn_ret_types(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 40, !dbg !66
  %fn_ret_types = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %fn_ret_types, !dbg !66
}

define i64 @CodegenCtx.__field_set_fn_ret_types(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 40, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_fn_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 41, !dbg !66
  %fn_type_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %fn_type_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_fn_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 41, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_fn_type_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 42, !dbg !66
  %fn_type_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %fn_type_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_fn_type_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 42, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_trait_type_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 43, !dbg !66
  %trait_type_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %trait_type_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_trait_type_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 43, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_trait_method_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 44, !dbg !66
  %trait_method_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %trait_method_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_trait_method_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 44, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_trait_method_counts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 45, !dbg !66
  %trait_method_counts = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %trait_method_counts, !dbg !66
}

define i64 @CodegenCtx.__field_set_trait_method_counts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 45, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_defer_fn_values(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 46, !dbg !66
  %defer_fn_values = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %defer_fn_values, !dbg !66
}

define i64 @CodegenCtx.__field_set_defer_fn_values(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 46, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_defer_arg_allocas(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 47, !dbg !66
  %defer_arg_allocas = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %defer_arg_allocas, !dbg !66
}

define i64 @CodegenCtx.__field_set_defer_arg_allocas(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 47, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_defer_arg_counts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 48, !dbg !66
  %defer_arg_counts = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %defer_arg_counts, !dbg !66
}

define i64 @CodegenCtx.__field_set_defer_arg_counts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 48, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_defer_is_errdefer(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 49, !dbg !66
  %defer_is_errdefer = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %defer_is_errdefer, !dbg !66
}

define i64 @CodegenCtx.__field_set_defer_is_errdefer(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 49, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_builder(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 50, !dbg !66
  %di_builder = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_builder, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_builder(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 50, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_file(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 51, !dbg !66
  %di_file = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_file, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_file(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 51, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_compile_unit(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 52, !dbg !66
  %di_compile_unit = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_compile_unit, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_compile_unit(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 52, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_scope(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 53, !dbg !66
  %di_scope = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_scope, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_scope(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 53, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_enable_debug(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 54, !dbg !66
  %enable_debug = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %enable_debug, !dbg !66
}

define i64 @CodegenCtx.__field_set_enable_debug(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 54, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_finalized(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 55, !dbg !66
  %di_finalized = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_finalized, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_finalized(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 55, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_type_i64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 56, !dbg !66
  %di_type_i64 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_type_i64, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_type_i64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 56, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_type_f64(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 57, !dbg !66
  %di_type_f64 = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_type_f64, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_type_f64(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 57, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_type_bool(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 58, !dbg !66
  %di_type_bool = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_type_bool, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_type_bool(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 58, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_di_type_ptr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 59, !dbg !66
  %di_type_ptr = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %di_type_ptr, !dbg !66
}

define i64 @CodegenCtx.__field_set_di_type_ptr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 59, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_test_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 60, !dbg !66
  %test_mode = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %test_mode, !dbg !66
}

define i64 @CodegenCtx.__field_set_test_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 60, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_test_filter(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 61, !dbg !66
  %test_filter = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %test_filter, !dbg !66
}

define i64 @CodegenCtx.__field_set_test_filter(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 61, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_test_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 62, !dbg !66
  %test_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %test_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_test_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 62, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_test_fn_names(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 63, !dbg !66
  %test_fn_names = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %test_fn_names, !dbg !66
}

define i64 @CodegenCtx.__field_set_test_fn_names(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 63, !dbg !66
  store i64 %1, ptr %f.ptr, align 8, !dbg !66
  ret i64 0, !dbg !66
}

define i64 @CodegenCtx.__field_get_target_flags(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 64, !dbg !66
  %target_flags = load i64, ptr %f.ptr, align 8, !dbg !66
  ret i64 %target_flags, !dbg !66
}

define i64 @CodegenCtx.__field_set_target_flags(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 64, !dbg !66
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
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !115
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !115
  store i64 %call, ptr %field, align 8, !dbg !115
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !115
  store i64 %call2, ptr %field112, align 8, !dbg !115
  %field113 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !115
  store i64 %call10, ptr %field113, align 8, !dbg !115
  %triple114 = load ptr, ptr %triple, align 8, !dbg !115
  %v.i64115 = ptrtoint ptr %triple114 to i64, !dbg !115
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !115
  store i64 %v.i64115, ptr %field116, align 8, !dbg !115
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !115
  store i64 %call6, ptr %field117, align 8, !dbg !115
  %call118 = call i64 @LLVMVoidTypeInContext(i64 %call), !dbg !115
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !115
  store i64 %call118, ptr %field119, align 8, !dbg !115
  %call120 = call i64 @LLVMInt1TypeInContext(i64 %call), !dbg !115
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !115
  store i64 %call120, ptr %field121, align 8, !dbg !115
  %call122 = call i64 @LLVMInt8TypeInContext(i64 %call), !dbg !115
  %field123 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !115
  store i64 %call122, ptr %field123, align 8, !dbg !115
  %call124 = call i64 @LLVMInt16TypeInContext(i64 %call), !dbg !115
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !115
  store i64 %call124, ptr %field125, align 8, !dbg !115
  %call126 = call i64 @LLVMInt32TypeInContext(i64 %call), !dbg !115
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !115
  store i64 %call126, ptr %field127, align 8, !dbg !115
  %call128 = call i64 @LLVMInt64TypeInContext(i64 %call), !dbg !115
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !115
  store i64 %call128, ptr %field129, align 8, !dbg !115
  %call130 = call i64 @LLVMFloatTypeInContext(i64 %call), !dbg !115
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !115
  store i64 %call130, ptr %field131, align 8, !dbg !115
  %call132 = call i64 @LLVMDoubleTypeInContext(i64 %call), !dbg !115
  %field133 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !115
  store i64 %call132, ptr %field133, align 8, !dbg !115
  %call134 = call i64 @LLVMPointerTypeInContext(i64 %call, i64 0), !dbg !115
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !115
  store i64 %call134, ptr %field135, align 8, !dbg !115
  %call136 = call i64 @List.new(), !dbg !115
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !115
  store i64 %call136, ptr %field137, align 8, !dbg !115
  %call138 = call i64 @List.new(), !dbg !115
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !115
  store i64 %call138, ptr %field139, align 8, !dbg !115
  %call140 = call i64 @List.new(), !dbg !115
  %field141 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !115
  store i64 %call140, ptr %field141, align 8, !dbg !115
  %call142 = call i64 @List.new(), !dbg !115
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 17, !dbg !115
  store i64 %call142, ptr %field143, align 8, !dbg !115
  %call144 = call i64 @List.new(), !dbg !115
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 18, !dbg !115
  store i64 %call144, ptr %field145, align 8, !dbg !115
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 19, !dbg !115
  store i64 0, ptr %field146, align 8, !dbg !115
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 20, !dbg !115
  store i64 0, ptr %field147, align 8, !dbg !115
  %call148 = call i64 @List.new(), !dbg !115
  %field149 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 21, !dbg !115
  store i64 %call148, ptr %field149, align 8, !dbg !115
  %call150 = call i64 @List.new(), !dbg !115
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 22, !dbg !115
  store i64 %call150, ptr %field151, align 8, !dbg !115
  %call152 = call i64 @List.new(), !dbg !115
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 23, !dbg !115
  store i64 %call152, ptr %field153, align 8, !dbg !115
  %call154 = call i64 @List.new(), !dbg !115
  %field155 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 24, !dbg !115
  store i64 %call154, ptr %field155, align 8, !dbg !115
  %call156 = call i64 @List.new(), !dbg !115
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 25, !dbg !115
  store i64 %call156, ptr %field157, align 8, !dbg !115
  %call158 = call i64 @List.new(), !dbg !115
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 26, !dbg !115
  store i64 %call158, ptr %field159, align 8, !dbg !115
  %call160 = call i64 @List.new(), !dbg !115
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 27, !dbg !115
  store i64 %call160, ptr %field161, align 8, !dbg !115
  %call162 = call i64 @List.new(), !dbg !115
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 28, !dbg !115
  store i64 %call162, ptr %field163, align 8, !dbg !115
  %call164 = call i64 @List.new(), !dbg !115
  %field165 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 29, !dbg !115
  store i64 %call164, ptr %field165, align 8, !dbg !115
  %call166 = call i64 @List.new(), !dbg !115
  %field167 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 30, !dbg !115
  store i64 %call166, ptr %field167, align 8, !dbg !115
  %call168 = call i64 @List.new(), !dbg !115
  %field169 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 31, !dbg !115
  store i64 %call168, ptr %field169, align 8, !dbg !115
  %call170 = call i64 @List.new(), !dbg !115
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 32, !dbg !115
  store i64 %call170, ptr %field171, align 8, !dbg !115
  %call172 = call i64 @List.new(), !dbg !115
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 33, !dbg !115
  store i64 %call172, ptr %field173, align 8, !dbg !115
  %call174 = call i64 @List.new(), !dbg !115
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 34, !dbg !115
  store i64 %call174, ptr %field175, align 8, !dbg !115
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 35, !dbg !115
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), ptr %field176, align 8, !dbg !115
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 36, !dbg !115
  store i64 0, ptr %field177, align 8, !dbg !115
  %call178 = call i64 @List.new(), !dbg !115
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 37, !dbg !115
  store i64 %call178, ptr %field179, align 8, !dbg !115
  %call180 = call i64 @List.new(), !dbg !115
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 38, !dbg !115
  store i64 %call180, ptr %field181, align 8, !dbg !115
  %call182 = call i64 @List.new(), !dbg !115
  %field183 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 39, !dbg !115
  store i64 %call182, ptr %field183, align 8, !dbg !115
  %call184 = call i64 @List.new(), !dbg !115
  %field185 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 40, !dbg !115
  store i64 %call184, ptr %field185, align 8, !dbg !115
  %call186 = call i64 @List.new(), !dbg !115
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 41, !dbg !115
  store i64 %call186, ptr %field187, align 8, !dbg !115
  %call188 = call i64 @List.new(), !dbg !115
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 42, !dbg !115
  store i64 %call188, ptr %field189, align 8, !dbg !115
  %call190 = call i64 @List.new(), !dbg !115
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 43, !dbg !115
  store i64 %call190, ptr %field191, align 8, !dbg !115
  %call192 = call i64 @List.new(), !dbg !115
  %field193 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 44, !dbg !115
  store i64 %call192, ptr %field193, align 8, !dbg !115
  %call194 = call i64 @List.new(), !dbg !115
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 45, !dbg !115
  store i64 %call194, ptr %field195, align 8, !dbg !115
  %call196 = call i64 @List.new(), !dbg !115
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 46, !dbg !115
  store i64 %call196, ptr %field197, align 8, !dbg !115
  %call198 = call i64 @List.new(), !dbg !115
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 47, !dbg !115
  store i64 %call198, ptr %field199, align 8, !dbg !115
  %call200 = call i64 @List.new(), !dbg !115
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 48, !dbg !115
  store i64 %call200, ptr %field201, align 8, !dbg !115
  %call202 = call i64 @List.new(), !dbg !115
  %field203 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 49, !dbg !115
  store i64 %call202, ptr %field203, align 8, !dbg !115
  %field204 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 50, !dbg !115
  store i64 %call100, ptr %field204, align 8, !dbg !115
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 51, !dbg !115
  store i64 %call104, ptr %field205, align 8, !dbg !115
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 52, !dbg !115
  store i64 %call105, ptr %field206, align 8, !dbg !115
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 53, !dbg !115
  store i64 0, ptr %field207, align 8, !dbg !115
  %field208 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 54, !dbg !115
  store i64 1, ptr %field208, align 8, !dbg !115
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 55, !dbg !115
  store i64 0, ptr %field209, align 8, !dbg !115
  %field210 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 56, !dbg !115
  store i64 %call108, ptr %field210, align 8, !dbg !115
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 57, !dbg !115
  store i64 %call109, ptr %field211, align 8, !dbg !115
  %field212 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 58, !dbg !115
  store i64 %call110, ptr %field212, align 8, !dbg !115
  %field213 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 59, !dbg !115
  store i64 %call111, ptr %field213, align 8, !dbg !115
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 60, !dbg !115
  store i64 0, ptr %field214, align 8, !dbg !115
  %field215 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 61, !dbg !115
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field215, align 8, !dbg !115
  %call216 = call i64 @List.new(), !dbg !115
  %field217 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 62, !dbg !115
  store i64 %call216, ptr %field217, align 8, !dbg !115
  %call218 = call i64 @List.new(), !dbg !115
  %field219 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 63, !dbg !115
  store i64 %call218, ptr %field219, align 8, !dbg !115
  %tflags220 = load i64, ptr %tflags, align 8, !dbg !115
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 64, !dbg !115
  store i64 %tflags220, ptr %field221, align 8, !dbg !115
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !115
  %enable_debug = load i64, ptr %field, align 8, !dbg !115
  %and.l = trunc i64 %enable_debug to i1, !dbg !115
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !115

and.rhs:                                          ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !115
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !115
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !115
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 53, !dbg !115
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
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !120
  %llvm_ctx = load i64, ptr %field9, align 8, !dbg !120
  %line10 = load i64, ptr %line, align 8, !dbg !120
  %col11 = load i64, ptr %col, align 8, !dbg !120
  %self12 = load ptr, ptr %self, align 8, !dbg !120
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !120
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !120
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 53, !dbg !120
  %di_scope16 = load i64, ptr %field15, align 8, !dbg !120
  %call = call i64 @vela_di_create_debug_location(i64 %llvm_ctx, i64 %line10, i64 %col11, i64 %di_scope16), !dbg !120
  %loc = alloca i64, align 8, !dbg !120
  store i64 %call, ptr %loc, align 8, !dbg !120
    #dbg_declare(ptr %loc, !119, !DIExpression(), !121)
  %self17 = load ptr, ptr %self, align 8, !dbg !120
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !120
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !120
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !120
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !120
  %enable_debug = load i64, ptr %field, align 8, !dbg !120
  %cond = trunc i64 %enable_debug to i1, !dbg !120
  br i1 %cond, label %then, label %else, !dbg !120

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !120
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !120
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !120
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !120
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !120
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
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 53, !dbg !128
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
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 50, !dbg !130
  %di_builder = load i64, ptr %field13, align 8, !dbg !130
  %self14 = load ptr, ptr %self, align 8, !dbg !130
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !130
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !130
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 53, !dbg !130
  %di_scope18 = load i64, ptr %field17, align 8, !dbg !130
  %name19 = load ptr, ptr %name, align 8, !dbg !130
  %v.i6420 = ptrtoint ptr %name19 to i64, !dbg !130
  %self21 = load ptr, ptr %self, align 8, !dbg !130
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !130
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !130
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 56, !dbg !130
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
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !133
  %llvm_ctx = load i64, ptr %field35, align 8, !dbg !133
  %line36 = load i64, ptr %line, align 8, !dbg !133
  %self37 = load ptr, ptr %self, align 8, !dbg !133
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !133
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !133
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 53, !dbg !133
  %di_scope41 = load i64, ptr %field40, align 8, !dbg !133
  %call42 = call i64 @vela_di_create_debug_location(i64 %llvm_ctx, i64 %line36, i64 0, i64 %di_scope41), !dbg !133
  %loc = alloca i64, align 8, !dbg !133
  store i64 %call42, ptr %loc, align 8, !dbg !133
    #dbg_declare(ptr %loc, !126, !DIExpression(), !134)
  %self43 = load ptr, ptr %self, align 8, !dbg !135
  %v.i6444 = ptrtoint ptr %self43 to i64, !dbg !135
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !135
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 2, !dbg !135
  %builder = load i64, ptr %field46, align 8, !dbg !135
  %call47 = call i64 @LLVMGetInsertBlock(i64 %builder), !dbg !135
  %bb = alloca i64, align 8, !dbg !135
  store i64 %call47, ptr %bb, align 8, !dbg !135
    #dbg_declare(ptr %bb, !127, !DIExpression(), !136)
  %self48 = load ptr, ptr %self, align 8, !dbg !135
  %v.i6449 = ptrtoint ptr %self48 to i64, !dbg !135
  %s.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !135
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 50, !dbg !135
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !135
  %enable_debug = load i64, ptr %field, align 8, !dbg !135
  %and.l = trunc i64 %enable_debug to i1, !dbg !135
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !135

and.rhs:                                          ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !135
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !135
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !135
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 55, !dbg !135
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
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 50, !dbg !135
  %di_builder = load i64, ptr %field9, align 8, !dbg !135
  %call = call i64 @vela_di_finalize(i64 %di_builder), !dbg !135
  %self10 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !138
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !138
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 55, !dbg !138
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 54, !dbg !138
  %enable_debug = load i64, ptr %field, align 8, !dbg !138
  %cond = trunc i64 %enable_debug to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !138
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !138
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !138
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 55, !dbg !138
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
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 2, !dbg !138
  %builder = load i64, ptr %field24, align 8, !dbg !138
  call void @LLVMDisposeBuilder(i64 %builder), !dbg !138
  %self25 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !138
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !138
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !138
  %module = load i64, ptr %field28, align 8, !dbg !138
  call void @LLVMDisposeModule(i64 %module), !dbg !138
  %self29 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6430 = ptrtoint ptr %self29 to i64, !dbg !138
  %s.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !138
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 4, !dbg !138
  %target_machine = load i64, ptr %field32, align 8, !dbg !138
  %ne = icmp ne i64 %target_machine, 0, !dbg !138
  %ne.i64 = zext i1 %ne to i64, !dbg !138
  %cond33 = trunc i64 %ne.i64 to i1, !dbg !138
  br i1 %cond33, label %then34, label %else35, !dbg !138

then7:                                            ; preds = %then
  %self10 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !138
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !138
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 50, !dbg !138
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
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 50, !dbg !138
  %di_builder18 = load i64, ptr %field17, align 8, !dbg !138
  %call19 = call i64 @vela_di_dispose(i64 %di_builder18), !dbg !138
  br label %merge, !dbg !138

then34:                                           ; preds = %merge
  %self37 = load ptr, ptr %self, align 8, !dbg !138
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !138
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !138
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 4, !dbg !138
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
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !138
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !141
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !143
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !145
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !147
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !149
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !153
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
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 8, !dbg !155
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
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 9, !dbg !156
  %ty_i32 = load i64, ptr %field15, align 8, !dbg !156
  ret i64 %ty_i32, !dbg !156

else10:                                           ; preds = %merge
  br label %merge11, !dbg !156

merge11:                                          ; preds = %else10
  %self16 = load ptr, ptr %self, align 8, !dbg !157
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !157
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !157
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 10, !dbg !157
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !159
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !161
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !163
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !167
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 19, !dbg !171
  %scope_depth = load i64, ptr %field, align 8, !dbg !171
  %add = add i64 %scope_depth, 1, !dbg !171
  %self2 = load ptr, ptr %self, align 8, !dbg !171
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !171
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !171
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 19, !dbg !171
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !175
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
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 17, !dbg !178
  %sym_depth = load i64, ptr %field7, align 8, !dbg !178
  %i8 = load i64, ptr %i, align 8, !dbg !178
  %idx = call i64 @List.__index(i64 %sym_depth, i64 %i8), !dbg !178
  %self9 = load ptr, ptr %self, align 8, !dbg !178
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !178
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !178
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 19, !dbg !178
  %scope_depth = load i64, ptr %field12, align 8, !dbg !178
  %eq = icmp eq i64 %idx, %scope_depth, !dbg !178
  %eq.i64 = zext i1 %eq to i64, !dbg !178
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !178
  br i1 %cond13, label %then, label %else, !dbg !178

while.end:                                        ; preds = %while.cond
  %self74 = load ptr, ptr %self, align 8, !dbg !179
  %v.i6475 = ptrtoint ptr %self74 to i64, !dbg !179
  %s.ptr76 = inttoptr i64 %v.i6475 to ptr, !dbg !179
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 19, !dbg !179
  %scope_depth78 = load i64, ptr %field77, align 8, !dbg !179
  %sub79 = sub i64 %scope_depth78, 1, !dbg !179
  %self80 = load ptr, ptr %self, align 8, !dbg !179
  %v.i6481 = ptrtoint ptr %self80 to i64, !dbg !179
  %s.ptr82 = inttoptr i64 %v.i6481 to ptr, !dbg !179
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 19, !dbg !179
  store i64 %sub79, ptr %field83, align 8, !dbg !179
  ret void, !dbg !179

then:                                             ; preds = %while.body
  %self14 = load ptr, ptr %self, align 8, !dbg !180
  %v.i6415 = ptrtoint ptr %self14 to i64, !dbg !180
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !180
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 14, !dbg !180
  %sym_names18 = load i64, ptr %field17, align 8, !dbg !180
  %i19 = load i64, ptr %i, align 8, !dbg !180
  %a.ptr = inttoptr i64 %sym_names18 to ptr, !dbg !180
  %call20 = call ptr @list_remove_at_str(ptr %a.ptr, i64 %i19), !dbg !180
  %r.nat = ptrtoint ptr %call20 to i64, !dbg !180
  %self21 = load ptr, ptr %self, align 8, !dbg !180
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !180
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !180
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 14, !dbg !180
  store i64 %r.nat, ptr %field24, align 8, !dbg !180
  %self25 = load ptr, ptr %self, align 8, !dbg !181
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !181
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !181
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 15, !dbg !181
  %sym_values = load i64, ptr %field28, align 8, !dbg !181
  %i29 = load i64, ptr %i, align 8, !dbg !181
  %a.ptr30 = inttoptr i64 %sym_values to ptr, !dbg !181
  %call31 = call ptr @list_remove_at_u64(ptr %a.ptr30, i64 %i29), !dbg !181
  %r.nat32 = ptrtoint ptr %call31 to i64, !dbg !181
  %self33 = load ptr, ptr %self, align 8, !dbg !181
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !181
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !181
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 15, !dbg !181
  store i64 %r.nat32, ptr %field36, align 8, !dbg !181
  %self37 = load ptr, ptr %self, align 8, !dbg !182
  %v.i6438 = ptrtoint ptr %self37 to i64, !dbg !182
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !182
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 16, !dbg !182
  %sym_is_alloca = load i64, ptr %field40, align 8, !dbg !182
  %i41 = load i64, ptr %i, align 8, !dbg !182
  %a.ptr42 = inttoptr i64 %sym_is_alloca to ptr, !dbg !182
  %call43 = call ptr @list_remove_at_bool(ptr %a.ptr42, i64 %i41), !dbg !182
  %r.nat44 = ptrtoint ptr %call43 to i64, !dbg !182
  %self45 = load ptr, ptr %self, align 8, !dbg !182
  %v.i6446 = ptrtoint ptr %self45 to i64, !dbg !182
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !182
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 16, !dbg !182
  store i64 %r.nat44, ptr %field48, align 8, !dbg !182
  %self49 = load ptr, ptr %self, align 8, !dbg !183
  %v.i6450 = ptrtoint ptr %self49 to i64, !dbg !183
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !183
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 17, !dbg !183
  %sym_depth53 = load i64, ptr %field52, align 8, !dbg !183
  %i54 = load i64, ptr %i, align 8, !dbg !183
  %a.ptr55 = inttoptr i64 %sym_depth53 to ptr, !dbg !183
  %call56 = call ptr @list_remove_at_u64(ptr %a.ptr55, i64 %i54), !dbg !183
  %r.nat57 = ptrtoint ptr %call56 to i64, !dbg !183
  %self58 = load ptr, ptr %self, align 8, !dbg !183
  %v.i6459 = ptrtoint ptr %self58 to i64, !dbg !183
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !183
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 17, !dbg !183
  store i64 %r.nat57, ptr %field61, align 8, !dbg !183
  %self62 = load ptr, ptr %self, align 8, !dbg !184
  %v.i6463 = ptrtoint ptr %self62 to i64, !dbg !184
  %s.ptr64 = inttoptr i64 %v.i6463 to ptr, !dbg !184
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 18, !dbg !184
  %sym_types = load i64, ptr %field65, align 8, !dbg !184
  %i66 = load i64, ptr %i, align 8, !dbg !184
  %a.ptr67 = inttoptr i64 %sym_types to ptr, !dbg !184
  %call68 = call ptr @list_remove_at_str(ptr %a.ptr67, i64 %i66), !dbg !184
  %r.nat69 = ptrtoint ptr %call68 to i64, !dbg !184
  %self70 = load ptr, ptr %self, align 8, !dbg !184
  %v.i6471 = ptrtoint ptr %self70 to i64, !dbg !184
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !184
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 18, !dbg !184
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 37, !dbg !179
  %loop_break_bbs = load i64, ptr %field, align 8, !dbg !179
  %break_bb2 = load i64, ptr %break_bb, align 8, !dbg !179
  %call = call i64 @List.push(i64 %loop_break_bbs, i64 %break_bb2), !dbg !179
  %self3 = load ptr, ptr %self, align 8, !dbg !179
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !179
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !179
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 38, !dbg !179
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 37, !dbg !189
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
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 37, !dbg !191
  %loop_break_bbs6 = load i64, ptr %field5, align 8, !dbg !191
  %sub = sub i64 %call, 1, !dbg !191
  %a.ptr = inttoptr i64 %loop_break_bbs6 to ptr, !dbg !191
  %call7 = call ptr @list_remove_at_u64(ptr %a.ptr, i64 %sub), !dbg !191
  %r.nat = ptrtoint ptr %call7 to i64, !dbg !191
  %self8 = load ptr, ptr %self, align 8, !dbg !191
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !191
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !191
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 37, !dbg !191
  store i64 %r.nat, ptr %field11, align 8, !dbg !191
  %self12 = load ptr, ptr %self, align 8, !dbg !192
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !192
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !192
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 38, !dbg !192
  %loop_cont_bbs = load i64, ptr %field15, align 8, !dbg !192
  %sub16 = sub i64 %call, 1, !dbg !192
  %a.ptr17 = inttoptr i64 %loop_cont_bbs to ptr, !dbg !192
  %call18 = call ptr @list_remove_at_u64(ptr %a.ptr17, i64 %sub16), !dbg !192
  %r.nat19 = ptrtoint ptr %call18 to i64, !dbg !192
  %self20 = load ptr, ptr %self, align 8, !dbg !192
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !192
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !192
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 38, !dbg !192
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 37, !dbg !196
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
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 37, !dbg !199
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 38, !dbg !203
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
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 38, !dbg !206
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !206
  %sym_names = load i64, ptr %field, align 8, !dbg !206
  %name2 = load ptr, ptr %name, align 8, !dbg !206
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !206
  %call = call i64 @List.push(i64 %sym_names, i64 %v.i643), !dbg !206
  %self4 = load ptr, ptr %self, align 8, !dbg !206
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !206
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !206
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 15, !dbg !206
  %sym_values = load i64, ptr %field7, align 8, !dbg !206
  %val8 = load i64, ptr %val, align 8, !dbg !206
  %call9 = call i64 @List.push(i64 %sym_values, i64 %val8), !dbg !206
  %self10 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !206
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !206
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 16, !dbg !206
  %sym_is_alloca = load i64, ptr %field13, align 8, !dbg !206
  %is_alloca14 = load i64, ptr %is_alloca, align 8, !dbg !206
  %call15 = call i64 @List.push(i64 %sym_is_alloca, i64 %is_alloca14), !dbg !206
  %self16 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !206
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !206
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 17, !dbg !206
  %sym_depth = load i64, ptr %field19, align 8, !dbg !206
  %self20 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !206
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !206
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 19, !dbg !206
  %scope_depth = load i64, ptr %field23, align 8, !dbg !206
  %call24 = call i64 @List.push(i64 %sym_depth, i64 %scope_depth), !dbg !206
  %self25 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !206
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !206
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 18, !dbg !206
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !206
  %sym_names = load i64, ptr %field, align 8, !dbg !206
  %name2 = load ptr, ptr %name, align 8, !dbg !206
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !206
  %call = call i64 @List.push(i64 %sym_names, i64 %v.i643), !dbg !206
  %self4 = load ptr, ptr %self, align 8, !dbg !206
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !206
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !206
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 15, !dbg !206
  %sym_values = load i64, ptr %field7, align 8, !dbg !206
  %val8 = load i64, ptr %val, align 8, !dbg !206
  %call9 = call i64 @List.push(i64 %sym_values, i64 %val8), !dbg !206
  %self10 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6411 = ptrtoint ptr %self10 to i64, !dbg !206
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !206
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 16, !dbg !206
  %sym_is_alloca = load i64, ptr %field13, align 8, !dbg !206
  %is_alloca14 = load i64, ptr %is_alloca, align 8, !dbg !206
  %call15 = call i64 @List.push(i64 %sym_is_alloca, i64 %is_alloca14), !dbg !206
  %self16 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !206
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !206
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 17, !dbg !206
  %sym_depth = load i64, ptr %field19, align 8, !dbg !206
  %self20 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6421 = ptrtoint ptr %self20 to i64, !dbg !206
  %s.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !206
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 19, !dbg !206
  %scope_depth = load i64, ptr %field23, align 8, !dbg !206
  %call24 = call i64 @List.push(i64 %sym_depth, i64 %scope_depth), !dbg !206
  %self25 = load ptr, ptr %self, align 8, !dbg !206
  %v.i6426 = ptrtoint ptr %self25 to i64, !dbg !206
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !206
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 18, !dbg !206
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !212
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
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 14, !dbg !215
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
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 15, !dbg !217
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !221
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
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 14, !dbg !224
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
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 16, !dbg !226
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14, !dbg !230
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
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 14, !dbg !233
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
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 18, !dbg !235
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 39, !dbg !234
  %fn_ret_names = load i64, ptr %field, align 8, !dbg !234
  %name2 = load ptr, ptr %name, align 8, !dbg !234
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !234
  %call = call i64 @List.push(i64 %fn_ret_names, i64 %v.i643), !dbg !234
  %self4 = load ptr, ptr %self, align 8, !dbg !234
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !234
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !234
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 40, !dbg !234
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 39, !dbg !240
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
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 39, !dbg !243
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
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 40, !dbg !245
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 43, !dbg !244
  %trait_type_names = load i64, ptr %field, align 8, !dbg !244
  %trait_name2 = load ptr, ptr %trait_name, align 8, !dbg !244
  %v.i643 = ptrtoint ptr %trait_name2 to i64, !dbg !244
  %call = call i64 @List.push(i64 %trait_type_names, i64 %v.i643), !dbg !244
  %self4 = load ptr, ptr %self, align 8, !dbg !244
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !244
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !244
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 44, !dbg !244
  %trait_method_names = load i64, ptr %field7, align 8, !dbg !244
  %method_name8 = load ptr, ptr %method_name, align 8, !dbg !244
  %v.i649 = ptrtoint ptr %method_name8 to i64, !dbg !244
  %call10 = call i64 @List.push(i64 %trait_method_names, i64 %v.i649), !dbg !244
  %self11 = load ptr, ptr %self, align 8, !dbg !244
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !244
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !244
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 45, !dbg !244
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 43, !dbg !253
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
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 43, !dbg !256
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 43, !dbg !262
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
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 43, !dbg !265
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
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 44, !dbg !265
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 46, !dbg !266
  %defer_fn_values = load i64, ptr %field, align 8, !dbg !266
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !266
  %call = call i64 @List.push(i64 %defer_fn_values, i64 %fn_val2), !dbg !266
  %self3 = load ptr, ptr %self, align 8, !dbg !266
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !266
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !266
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 47, !dbg !266
  %defer_arg_allocas = load i64, ptr %field6, align 8, !dbg !266
  %arg_alloca7 = load i64, ptr %arg_alloca, align 8, !dbg !266
  %call8 = call i64 @List.push(i64 %defer_arg_allocas, i64 %arg_alloca7), !dbg !266
  %self9 = load ptr, ptr %self, align 8, !dbg !266
  %v.i6410 = ptrtoint ptr %self9 to i64, !dbg !266
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !266
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 48, !dbg !266
  %defer_arg_counts = load i64, ptr %field12, align 8, !dbg !266
  %arg_count13 = load i64, ptr %arg_count, align 8, !dbg !266
  %call14 = call i64 @List.push(i64 %defer_arg_counts, i64 %arg_count13), !dbg !266
  %self15 = load ptr, ptr %self, align 8, !dbg !266
  %v.i6416 = ptrtoint ptr %self15 to i64, !dbg !266
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !266
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 49, !dbg !266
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 46, !dbg !270
  store i64 %call, ptr %field, align 8, !dbg !270
  %call2 = call i64 @List.new(), !dbg !271
  %self3 = load ptr, ptr %self, align 8, !dbg !271
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !271
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !271
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 47, !dbg !271
  store i64 %call2, ptr %field6, align 8, !dbg !271
  %call7 = call i64 @List.new(), !dbg !272
  %self8 = load ptr, ptr %self, align 8, !dbg !272
  %v.i649 = ptrtoint ptr %self8 to i64, !dbg !272
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !272
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 48, !dbg !272
  store i64 %call7, ptr %field11, align 8, !dbg !272
  %call12 = call i64 @List.new(), !dbg !273
  %self13 = load ptr, ptr %self, align 8, !dbg !273
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !273
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !273
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 49, !dbg !273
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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !275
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
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 6, !dbg !276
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
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 7, !dbg !277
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
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 7, !dbg !278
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
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 8, !dbg !279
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
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 8, !dbg !280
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
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 9, !dbg !281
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
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 9, !dbg !282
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
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 10, !dbg !283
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
  %field105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr104, i32 0, i32 10, !dbg !284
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
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 11, !dbg !285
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
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 12, !dbg !286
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
  %field139 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr138, i32 0, i32 10, !dbg !287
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
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 7, !dbg !288
  %ty_i8152 = load i64, ptr %field151, align 8, !dbg !288
  ret i64 %ty_i8152, !dbg !288

else146:                                          ; preds = %merge135
  br label %merge147, !dbg !288

merge147:                                         ; preds = %else146
  %self153 = load ptr, ptr %self, align 8, !dbg !289
  %v.i64154 = ptrtoint ptr %self153 to i64, !dbg !289
  %s.ptr155 = inttoptr i64 %v.i64154 to ptr, !dbg !289
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 10, !dbg !289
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

match.end:                                        ; preds = %match.next68
  %match.val = load i64, ptr %match.res, align 8, !dbg !291
  %self87 = load ptr, ptr %self, align 8, !dbg !292
  %v.i6488 = ptrtoint ptr %self87 to i64, !dbg !292
  %s.ptr89 = inttoptr i64 %v.i6488 to ptr, !dbg !292
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 10, !dbg !292
  %ty_i6491 = load i64, ptr %field90, align 8, !dbg !292
  ret i64 %ty_i6491, !dbg !292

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
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !294
  %ty_ptr = load i64, ptr %field, align 8, !dbg !294
  ret i64 %ty_ptr, !dbg !294

match.next11:                                     ; preds = %match.next
  %ctor.ptr18 = call ptr @TypeExpr.Slice(), !dbg !294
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
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 13, !dbg !295
  %ty_ptr31 = load i64, ptr %field30, align 8, !dbg !295
  ret i64 %ty_ptr31, !dbg !295

match.next23:                                     ; preds = %match.next11
  %ctor.ptr33 = call ptr @TypeExpr.Array(), !dbg !295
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
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 13, !dbg !296
  %ty_ptr46 = load i64, ptr %field45, align 8, !dbg !296
  ret i64 %ty_ptr46, !dbg !296

match.next38:                                     ; preds = %match.next23
  %ctor.ptr48 = call ptr @TypeExpr.Func(), !dbg !296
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
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 13, !dbg !297
  %ty_ptr61 = load i64, ptr %field60, align 8, !dbg !297
  ret i64 %ty_ptr61, !dbg !297

match.next53:                                     ; preds = %match.next38
  %ctor.ptr63 = call ptr @TypeExpr.Generic(), !dbg !297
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
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 10, !dbg !298
  %ty_i64 = load i64, ptr %field75, align 8, !dbg !298
  ret i64 %ty_i64, !dbg !298

match.next68:                                     ; preds = %match.next53
  %ctor.ptr77 = call ptr @TypeExpr.Infer(), !dbg !298
  %ctag.ptr78 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr77, i32 0, i32 0, !dbg !298
  %ctag.i879 = load i8, ptr %ctag.ptr78, align 1, !dbg !298
  %ctag80 = zext i8 %ctag.i879 to i64, !dbg !298
  %match.cmp81 = icmp eq i64 %tag, %ctag80, !dbg !298
  br i1 %match.cmp81, label %match.arm76, label %match.end, !dbg !298

match.arm76:                                      ; preds = %match.next68
  %self82 = load ptr, ptr %self, align 8, !dbg !291
  %v.i6483 = ptrtoint ptr %self82 to i64, !dbg !291
  %s.ptr84 = inttoptr i64 %v.i6483 to ptr, !dbg !291
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 10, !dbg !291
  %ty_i6486 = load i64, ptr %field85, align 8, !dbg !291
  ret i64 %ty_i6486, !dbg !291
}

declare i64 @TypeExpr.Named()

declare i64 @NamedTypeExpr.__field_get_name(i64)

declare i64 @TypeExpr.Ref()

declare i64 @TypeExpr.Slice()

declare i64 @TypeExpr.Array()

declare i64 @TypeExpr.Func()

declare i64 @TypeExpr.Generic()

declare i64 @TypeExpr.Infer()

define void @CodegenCtx.error(ptr %0, ptr %1) !dbg !299 {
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
  %self2 = load ptr, ptr %self, align 8, !dbg !300
  %v.i64 = ptrtoint ptr %self2 to i64, !dbg !300
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !300
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 36, !dbg !300
  %errors = load i64, ptr %field, align 8, !dbg !300
  %add = add i64 %errors, 1, !dbg !300
  %self3 = load ptr, ptr %self, align 8, !dbg !300
  %v.i644 = ptrtoint ptr %self3 to i64, !dbg !300
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !300
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 36, !dbg !300
  store i64 %add, ptr %field6, align 8, !dbg !300
  ret void, !dbg !300
}

declare ptr @__vela_string_concat(ptr, ptr)

define void @CodegenCtx.register_enum_tag(ptr %0, ptr %1, ptr %2, i64 %3, ptr %4) !dbg !301 {
entry:
  %self = alloca ptr, align 8, !dbg !300
  store ptr %0, ptr %self, align 8, !dbg !300
  %type_name = alloca ptr, align 8, !dbg !300
  store ptr %1, ptr %type_name, align 8, !dbg !300
  %variant_name = alloca ptr, align 8, !dbg !300
  store ptr %2, ptr %variant_name, align 8, !dbg !300
  %tag = alloca i64, align 8, !dbg !300
  store i64 %3, ptr %tag, align 8, !dbg !300
  %payload_type = alloca ptr, align 8, !dbg !300
  store ptr %4, ptr %payload_type, align 8, !dbg !300
  %self1 = load ptr, ptr %self, align 8, !dbg !300
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !300
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !300
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21, !dbg !300
  %enum_type_names = load i64, ptr %field, align 8, !dbg !300
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !300
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !300
  %call = call i64 @List.push(i64 %enum_type_names, i64 %v.i643), !dbg !300
  %self4 = load ptr, ptr %self, align 8, !dbg !300
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !300
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !300
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 22, !dbg !300
  %enum_variant_names = load i64, ptr %field7, align 8, !dbg !300
  %variant_name8 = load ptr, ptr %variant_name, align 8, !dbg !300
  %v.i649 = ptrtoint ptr %variant_name8 to i64, !dbg !300
  %call10 = call i64 @List.push(i64 %enum_variant_names, i64 %v.i649), !dbg !300
  %self11 = load ptr, ptr %self, align 8, !dbg !300
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !300
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !300
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 23, !dbg !300
  %enum_tag_values = load i64, ptr %field14, align 8, !dbg !300
  %tag15 = load i64, ptr %tag, align 8, !dbg !300
  %call16 = call i64 @List.push(i64 %enum_tag_values, i64 %tag15), !dbg !300
  %self17 = load ptr, ptr %self, align 8, !dbg !300
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !300
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !300
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 24, !dbg !300
  %enum_payload_types = load i64, ptr %field20, align 8, !dbg !300
  %payload_type21 = load ptr, ptr %payload_type, align 8, !dbg !300
  %v.i6422 = ptrtoint ptr %payload_type21 to i64, !dbg !300
  %call23 = call i64 @List.push(i64 %enum_payload_types, i64 %v.i6422), !dbg !300
  ret void, !dbg !300
}

define void @CodegenCtx.register_enum_payload(ptr %0, ptr %1, ptr %2, ptr %3) !dbg !302 {
entry:
  %self = alloca ptr, align 8, !dbg !300
  store ptr %0, ptr %self, align 8, !dbg !300
  %type_name = alloca ptr, align 8, !dbg !300
  store ptr %1, ptr %type_name, align 8, !dbg !300
  %variant_name = alloca ptr, align 8, !dbg !300
  store ptr %2, ptr %variant_name, align 8, !dbg !300
  %payload_type = alloca ptr, align 8, !dbg !300
  store ptr %3, ptr %payload_type, align 8, !dbg !300
  %self1 = load ptr, ptr %self, align 8, !dbg !300
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !300
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !300
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21, !dbg !300
  %enum_type_names = load i64, ptr %field, align 8, !dbg !300
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !300
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !300
  %call = call i64 @List.push(i64 %enum_type_names, i64 %v.i643), !dbg !300
  %self4 = load ptr, ptr %self, align 8, !dbg !300
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !300
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !300
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 22, !dbg !300
  %enum_variant_names = load i64, ptr %field7, align 8, !dbg !300
  %variant_name8 = load ptr, ptr %variant_name, align 8, !dbg !300
  %v.i649 = ptrtoint ptr %variant_name8 to i64, !dbg !300
  %call10 = call i64 @List.push(i64 %enum_variant_names, i64 %v.i649), !dbg !300
  %self11 = load ptr, ptr %self, align 8, !dbg !300
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !300
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !300
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 23, !dbg !300
  %enum_tag_values = load i64, ptr %field14, align 8, !dbg !300
  %call15 = call i64 @List.push(i64 %enum_tag_values, i64 -1), !dbg !300
  %self16 = load ptr, ptr %self, align 8, !dbg !300
  %v.i6417 = ptrtoint ptr %self16 to i64, !dbg !300
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !300
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 24, !dbg !300
  %enum_payload_types = load i64, ptr %field19, align 8, !dbg !300
  %payload_type20 = load ptr, ptr %payload_type, align 8, !dbg !300
  %v.i6421 = ptrtoint ptr %payload_type20 to i64, !dbg !300
  %call22 = call i64 @List.push(i64 %enum_payload_types, i64 %v.i6421), !dbg !300
  ret void, !dbg !300
}

define i64 @CodegenCtx.lookup_enum_tag(ptr %0, ptr %1, ptr %2) !dbg !303 {
entry:
  %self = alloca ptr, align 8, !dbg !300
  store ptr %0, ptr %self, align 8, !dbg !300
  %type_name = alloca ptr, align 8, !dbg !300
  store ptr %1, ptr %type_name, align 8, !dbg !300
  %variant_name = alloca ptr, align 8, !dbg !300
  store ptr %2, ptr %variant_name, align 8, !dbg !300
  %i = alloca i64, align 8, !dbg !306
  %self1 = load ptr, ptr %self, align 8, !dbg !306
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !306
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !306
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 23, !dbg !306
  %enum_tag_values = load i64, ptr %field, align 8, !dbg !306
  %call = call i64 @List.len(i64 %enum_tag_values), !dbg !306
  store i64 %call, ptr %i, align 8, !dbg !306
    #dbg_declare(ptr %i, !305, !DIExpression(), !307)
  br label %while.cond, !dbg !308

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !308
  %gt = icmp sgt i64 %i2, 0, !dbg !308
  %gt.i64 = zext i1 %gt to i64, !dbg !308
  %cond = trunc i64 %gt.i64 to i1, !dbg !308
  br i1 %cond, label %while.body, label %while.end, !dbg !308

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !309
  %sub = sub i64 %i3, 1, !dbg !309
  store i64 %sub, ptr %i, align 8, !dbg !309
  %self4 = load ptr, ptr %self, align 8, !dbg !309
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !309
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !309
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 21, !dbg !309
  %enum_type_names = load i64, ptr %field7, align 8, !dbg !309
  %i8 = load i64, ptr %i, align 8, !dbg !309
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i8), !dbg !309
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !309
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !309
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !309
  %and.l = trunc i64 %streq to i1, !dbg !309
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !309

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !310

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !309
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !309
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !309
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 22, !dbg !309
  %enum_variant_names = load i64, ptr %field14, align 8, !dbg !309
  %i15 = load i64, ptr %i, align 8, !dbg !309
  %idx16 = call i64 @List.__index(i64 %enum_variant_names, i64 %i15), !dbg !309
  %variant_name17 = load ptr, ptr %variant_name, align 8, !dbg !309
  %v.i6418 = ptrtoint ptr %variant_name17 to i64, !dbg !309
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !309
  %and.r = trunc i64 %streq19 to i1, !dbg !309
  br label %and.merge, !dbg !309

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !309
  %cond20 = trunc i64 %and to i1, !dbg !309
  br i1 %cond20, label %then, label %else, !dbg !309

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !311
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !311
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !311
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 23, !dbg !311
  %enum_tag_values25 = load i64, ptr %field24, align 8, !dbg !311
  %i26 = load i64, ptr %i, align 8, !dbg !311
  %idx27 = call i64 @List.__index(i64 %enum_tag_values25, i64 %i26), !dbg !311
  ret i64 %idx27, !dbg !311

else:                                             ; preds = %and.merge
  br label %merge, !dbg !311

merge:                                            ; preds = %else
  br label %while.cond, !dbg !311
}

define ptr @CodegenCtx.lookup_enum_payload_type(ptr %0, ptr %1, ptr %2) !dbg !312 {
entry:
  %self = alloca ptr, align 8, !dbg !310
  store ptr %0, ptr %self, align 8, !dbg !310
  %type_name = alloca ptr, align 8, !dbg !310
  store ptr %1, ptr %type_name, align 8, !dbg !310
  %variant_name = alloca ptr, align 8, !dbg !310
  store ptr %2, ptr %variant_name, align 8, !dbg !310
  %i = alloca i64, align 8, !dbg !315
  %self1 = load ptr, ptr %self, align 8, !dbg !315
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !315
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !315
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !315
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !315
  %call = call i64 @List.len(i64 %enum_payload_types), !dbg !315
  store i64 %call, ptr %i, align 8, !dbg !315
    #dbg_declare(ptr %i, !314, !DIExpression(), !316)
  br label %while.cond, !dbg !317

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !317
  %gt = icmp sgt i64 %i2, 0, !dbg !317
  %gt.i64 = zext i1 %gt to i64, !dbg !317
  %cond = trunc i64 %gt.i64 to i1, !dbg !317
  br i1 %cond, label %while.body, label %while.end, !dbg !317

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !318
  %sub = sub i64 %i3, 1, !dbg !318
  store i64 %sub, ptr %i, align 8, !dbg !318
  %self4 = load ptr, ptr %self, align 8, !dbg !318
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !318
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !318
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 21, !dbg !318
  %enum_type_names = load i64, ptr %field7, align 8, !dbg !318
  %i8 = load i64, ptr %i, align 8, !dbg !318
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i8), !dbg !318
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !318
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !318
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !318
  %and.l = trunc i64 %streq to i1, !dbg !318
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !318

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), !dbg !319

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !318
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !318
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !318
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 22, !dbg !318
  %enum_variant_names = load i64, ptr %field14, align 8, !dbg !318
  %i15 = load i64, ptr %i, align 8, !dbg !318
  %idx16 = call i64 @List.__index(i64 %enum_variant_names, i64 %i15), !dbg !318
  %variant_name17 = load ptr, ptr %variant_name, align 8, !dbg !318
  %v.i6418 = ptrtoint ptr %variant_name17 to i64, !dbg !318
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !318
  %and.r = trunc i64 %streq19 to i1, !dbg !318
  br label %and.merge, !dbg !318

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !318
  %cond20 = trunc i64 %and to i1, !dbg !318
  br i1 %cond20, label %then, label %else, !dbg !318

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !320
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !320
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !320
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 24, !dbg !320
  %enum_payload_types25 = load i64, ptr %field24, align 8, !dbg !320
  %i26 = load i64, ptr %i, align 8, !dbg !320
  %idx27 = call i64 @List.__index(i64 %enum_payload_types25, i64 %i26), !dbg !320
  %ret.ptr = inttoptr i64 %idx27 to ptr, !dbg !320
  ret ptr %ret.ptr, !dbg !320

else:                                             ; preds = %and.merge
  br label %merge, !dbg !320

merge:                                            ; preds = %else
  br label %while.cond, !dbg !320
}

define void @CodegenCtx.register_struct_field(ptr %0, ptr %1, ptr %2, i64 %3, ptr %4) !dbg !321 {
entry:
  %self = alloca ptr, align 8, !dbg !319
  store ptr %0, ptr %self, align 8, !dbg !319
  %type_name = alloca ptr, align 8, !dbg !319
  store ptr %1, ptr %type_name, align 8, !dbg !319
  %field_name = alloca ptr, align 8, !dbg !319
  store ptr %2, ptr %field_name, align 8, !dbg !319
  %index = alloca i64, align 8, !dbg !319
  store i64 %3, ptr %index, align 8, !dbg !319
  %field_type = alloca ptr, align 8, !dbg !319
  store ptr %4, ptr %field_type, align 8, !dbg !319
  %self1 = load ptr, ptr %self, align 8, !dbg !319
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !319
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !319
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 25, !dbg !319
  %struct_type_names = load i64, ptr %field, align 8, !dbg !319
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !319
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !319
  %call = call i64 @List.push(i64 %struct_type_names, i64 %v.i643), !dbg !319
  %self4 = load ptr, ptr %self, align 8, !dbg !319
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !319
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !319
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 26, !dbg !319
  %struct_field_names = load i64, ptr %field7, align 8, !dbg !319
  %field_name8 = load ptr, ptr %field_name, align 8, !dbg !319
  %v.i649 = ptrtoint ptr %field_name8 to i64, !dbg !319
  %call10 = call i64 @List.push(i64 %struct_field_names, i64 %v.i649), !dbg !319
  %self11 = load ptr, ptr %self, align 8, !dbg !319
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !319
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !319
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 27, !dbg !319
  %struct_field_indices = load i64, ptr %field14, align 8, !dbg !319
  %index15 = load i64, ptr %index, align 8, !dbg !319
  %call16 = call i64 @List.push(i64 %struct_field_indices, i64 %index15), !dbg !319
  %self17 = load ptr, ptr %self, align 8, !dbg !319
  %v.i6418 = ptrtoint ptr %self17 to i64, !dbg !319
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !319
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 28, !dbg !319
  %struct_field_types = load i64, ptr %field20, align 8, !dbg !319
  %field_type21 = load ptr, ptr %field_type, align 8, !dbg !319
  %v.i6422 = ptrtoint ptr %field_type21 to i64, !dbg !319
  %call23 = call i64 @List.push(i64 %struct_field_types, i64 %v.i6422), !dbg !319
  ret void, !dbg !319
}

define void @CodegenCtx.register_struct_count(ptr %0, ptr %1, i64 %2) !dbg !322 {
entry:
  %self = alloca ptr, align 8, !dbg !319
  store ptr %0, ptr %self, align 8, !dbg !319
  %type_name = alloca ptr, align 8, !dbg !319
  store ptr %1, ptr %type_name, align 8, !dbg !319
  %count = alloca i64, align 8, !dbg !319
  store i64 %2, ptr %count, align 8, !dbg !319
  %self1 = load ptr, ptr %self, align 8, !dbg !319
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !319
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !319
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 29, !dbg !319
  %struct_count_names = load i64, ptr %field, align 8, !dbg !319
  %type_name2 = load ptr, ptr %type_name, align 8, !dbg !319
  %v.i643 = ptrtoint ptr %type_name2 to i64, !dbg !319
  %call = call i64 @List.push(i64 %struct_count_names, i64 %v.i643), !dbg !319
  %self4 = load ptr, ptr %self, align 8, !dbg !319
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !319
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !319
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 30, !dbg !319
  %struct_count_values = load i64, ptr %field7, align 8, !dbg !319
  %count8 = load i64, ptr %count, align 8, !dbg !319
  %call9 = call i64 @List.push(i64 %struct_count_values, i64 %count8), !dbg !319
  ret void, !dbg !319
}

define i64 @CodegenCtx.lookup_struct_field_index(ptr %0, ptr %1, ptr %2) !dbg !323 {
entry:
  %self = alloca ptr, align 8, !dbg !319
  store ptr %0, ptr %self, align 8, !dbg !319
  %type_name = alloca ptr, align 8, !dbg !319
  store ptr %1, ptr %type_name, align 8, !dbg !319
  %field_name = alloca ptr, align 8, !dbg !319
  store ptr %2, ptr %field_name, align 8, !dbg !319
  %i = alloca i64, align 8, !dbg !326
  %self1 = load ptr, ptr %self, align 8, !dbg !326
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !326
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !326
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 27, !dbg !326
  %struct_field_indices = load i64, ptr %field, align 8, !dbg !326
  %call = call i64 @List.len(i64 %struct_field_indices), !dbg !326
  store i64 %call, ptr %i, align 8, !dbg !326
    #dbg_declare(ptr %i, !325, !DIExpression(), !327)
  br label %while.cond, !dbg !328

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !328
  %gt = icmp sgt i64 %i2, 0, !dbg !328
  %gt.i64 = zext i1 %gt to i64, !dbg !328
  %cond = trunc i64 %gt.i64 to i1, !dbg !328
  br i1 %cond, label %while.body, label %while.end, !dbg !328

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !329
  %sub = sub i64 %i3, 1, !dbg !329
  store i64 %sub, ptr %i, align 8, !dbg !329
  %self4 = load ptr, ptr %self, align 8, !dbg !329
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !329
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !329
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 25, !dbg !329
  %struct_type_names = load i64, ptr %field7, align 8, !dbg !329
  %i8 = load i64, ptr %i, align 8, !dbg !329
  %idx = call i64 @List.__index(i64 %struct_type_names, i64 %i8), !dbg !329
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !329
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !329
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !329
  %and.l = trunc i64 %streq to i1, !dbg !329
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !329

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !330

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !329
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !329
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !329
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 26, !dbg !329
  %struct_field_names = load i64, ptr %field14, align 8, !dbg !329
  %i15 = load i64, ptr %i, align 8, !dbg !329
  %idx16 = call i64 @List.__index(i64 %struct_field_names, i64 %i15), !dbg !329
  %field_name17 = load ptr, ptr %field_name, align 8, !dbg !329
  %v.i6418 = ptrtoint ptr %field_name17 to i64, !dbg !329
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !329
  %and.r = trunc i64 %streq19 to i1, !dbg !329
  br label %and.merge, !dbg !329

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !329
  %cond20 = trunc i64 %and to i1, !dbg !329
  br i1 %cond20, label %then, label %else, !dbg !329

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !331
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !331
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !331
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 27, !dbg !331
  %struct_field_indices25 = load i64, ptr %field24, align 8, !dbg !331
  %i26 = load i64, ptr %i, align 8, !dbg !331
  %idx27 = call i64 @List.__index(i64 %struct_field_indices25, i64 %i26), !dbg !331
  ret i64 %idx27, !dbg !331

else:                                             ; preds = %and.merge
  br label %merge, !dbg !331

merge:                                            ; preds = %else
  br label %while.cond, !dbg !331
}

define ptr @CodegenCtx.lookup_struct_field_type(ptr %0, ptr %1, ptr %2) !dbg !332 {
entry:
  %self = alloca ptr, align 8, !dbg !330
  store ptr %0, ptr %self, align 8, !dbg !330
  %type_name = alloca ptr, align 8, !dbg !330
  store ptr %1, ptr %type_name, align 8, !dbg !330
  %field_name = alloca ptr, align 8, !dbg !330
  store ptr %2, ptr %field_name, align 8, !dbg !330
  %i = alloca i64, align 8, !dbg !335
  %self1 = load ptr, ptr %self, align 8, !dbg !335
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !335
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !335
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 28, !dbg !335
  %struct_field_types = load i64, ptr %field, align 8, !dbg !335
  %call = call i64 @List.len(i64 %struct_field_types), !dbg !335
  store i64 %call, ptr %i, align 8, !dbg !335
    #dbg_declare(ptr %i, !334, !DIExpression(), !336)
  br label %while.cond, !dbg !337

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !337
  %gt = icmp sgt i64 %i2, 0, !dbg !337
  %gt.i64 = zext i1 %gt to i64, !dbg !337
  %cond = trunc i64 %gt.i64 to i1, !dbg !337
  br i1 %cond, label %while.body, label %while.end, !dbg !337

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !338
  %sub = sub i64 %i3, 1, !dbg !338
  store i64 %sub, ptr %i, align 8, !dbg !338
  %self4 = load ptr, ptr %self, align 8, !dbg !338
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !338
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !338
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 25, !dbg !338
  %struct_type_names = load i64, ptr %field7, align 8, !dbg !338
  %i8 = load i64, ptr %i, align 8, !dbg !338
  %idx = call i64 @List.__index(i64 %struct_type_names, i64 %i8), !dbg !338
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !338
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !338
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !338
  %and.l = trunc i64 %streq to i1, !dbg !338
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !338

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !339

and.rhs:                                          ; preds = %while.body
  %self11 = load ptr, ptr %self, align 8, !dbg !338
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !338
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !338
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 26, !dbg !338
  %struct_field_names = load i64, ptr %field14, align 8, !dbg !338
  %i15 = load i64, ptr %i, align 8, !dbg !338
  %idx16 = call i64 @List.__index(i64 %struct_field_names, i64 %i15), !dbg !338
  %field_name17 = load ptr, ptr %field_name, align 8, !dbg !338
  %v.i6418 = ptrtoint ptr %field_name17 to i64, !dbg !338
  %streq19 = call i64 @str_eq(i64 %idx16, i64 %v.i6418), !dbg !338
  %and.r = trunc i64 %streq19 to i1, !dbg !338
  br label %and.merge, !dbg !338

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %streq19, %and.rhs ], !dbg !338
  %cond20 = trunc i64 %and to i1, !dbg !338
  br i1 %cond20, label %then, label %else, !dbg !338

then:                                             ; preds = %and.merge
  %self21 = load ptr, ptr %self, align 8, !dbg !340
  %v.i6422 = ptrtoint ptr %self21 to i64, !dbg !340
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !340
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 28, !dbg !340
  %struct_field_types25 = load i64, ptr %field24, align 8, !dbg !340
  %i26 = load i64, ptr %i, align 8, !dbg !340
  %idx27 = call i64 @List.__index(i64 %struct_field_types25, i64 %i26), !dbg !340
  %ret.ptr = inttoptr i64 %idx27 to ptr, !dbg !340
  ret ptr %ret.ptr, !dbg !340

else:                                             ; preds = %and.merge
  br label %merge, !dbg !340

merge:                                            ; preds = %else
  br label %while.cond, !dbg !340
}

define i64 @CodegenCtx.resolve_vela_to_llvm_type(ptr %0, ptr %1) !dbg !341 {
entry:
  %self = alloca ptr, align 8, !dbg !339
  store ptr %0, ptr %self, align 8, !dbg !339
  %name = alloca ptr, align 8, !dbg !339
  store ptr %1, ptr %name, align 8, !dbg !339
  %name1 = load ptr, ptr %name, align 8, !dbg !339
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !339
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !339
  %cond = trunc i64 %streq to i1, !dbg !339
  br i1 %cond, label %then, label %else, !dbg !339

then:                                             ; preds = %entry
  %self2 = load ptr, ptr %self, align 8, !dbg !342
  %v.i643 = ptrtoint ptr %self2 to i64, !dbg !342
  %s.ptr = inttoptr i64 %v.i643 to ptr, !dbg !342
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !342
  %ty_void = load i64, ptr %field, align 8, !dbg !342
  ret i64 %ty_void, !dbg !342

else:                                             ; preds = %entry
  br label %merge, !dbg !342

merge:                                            ; preds = %else
  %name4 = load ptr, ptr %name, align 8, !dbg !342
  %v.i645 = ptrtoint ptr %name4 to i64, !dbg !342
  %streq6 = call i64 @str_eq(i64 %v.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !342
  %cond7 = trunc i64 %streq6 to i1, !dbg !342
  br i1 %cond7, label %then8, label %else9, !dbg !342

then8:                                            ; preds = %merge
  %self11 = load ptr, ptr %self, align 8, !dbg !343
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !343
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !343
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 6, !dbg !343
  %ty_i1 = load i64, ptr %field14, align 8, !dbg !343
  ret i64 %ty_i1, !dbg !343

else9:                                            ; preds = %merge
  br label %merge10, !dbg !343

merge10:                                          ; preds = %else9
  %name15 = load ptr, ptr %name, align 8, !dbg !343
  %v.i6416 = ptrtoint ptr %name15 to i64, !dbg !343
  %streq17 = call i64 @str_eq(i64 %v.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !343
  %or.l = trunc i64 %streq17 to i1, !dbg !343
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !343

or.rhs:                                           ; preds = %merge10
  %name18 = load ptr, ptr %name, align 8, !dbg !343
  %v.i6419 = ptrtoint ptr %name18 to i64, !dbg !343
  %streq20 = call i64 @str_eq(i64 %v.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !343
  br label %or.merge, !dbg !343

or.merge:                                         ; preds = %or.rhs, %merge10
  %or = phi i64 [ 1, %merge10 ], [ %streq20, %or.rhs ], !dbg !343
  %or.l21 = trunc i64 %or to i1, !dbg !343
  br i1 %or.l21, label %or.merge23, label %or.rhs22, !dbg !343

or.rhs22:                                         ; preds = %or.merge
  %name24 = load ptr, ptr %name, align 8, !dbg !343
  %v.i6425 = ptrtoint ptr %name24 to i64, !dbg !343
  %streq26 = call i64 @str_eq(i64 %v.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !343
  br label %or.merge23, !dbg !343

or.merge23:                                       ; preds = %or.rhs22, %or.merge
  %or27 = phi i64 [ 1, %or.merge ], [ %streq26, %or.rhs22 ], !dbg !343
  %cond28 = trunc i64 %or27 to i1, !dbg !343
  br i1 %cond28, label %then29, label %else30, !dbg !343

then29:                                           ; preds = %or.merge23
  %self32 = load ptr, ptr %self, align 8, !dbg !344
  %v.i6433 = ptrtoint ptr %self32 to i64, !dbg !344
  %s.ptr34 = inttoptr i64 %v.i6433 to ptr, !dbg !344
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 7, !dbg !344
  %ty_i8 = load i64, ptr %field35, align 8, !dbg !344
  ret i64 %ty_i8, !dbg !344

else30:                                           ; preds = %or.merge23
  br label %merge31, !dbg !344

merge31:                                          ; preds = %else30
  %name36 = load ptr, ptr %name, align 8, !dbg !344
  %v.i6437 = ptrtoint ptr %name36 to i64, !dbg !344
  %streq38 = call i64 @str_eq(i64 %v.i6437, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !344
  %or.l39 = trunc i64 %streq38 to i1, !dbg !344
  br i1 %or.l39, label %or.merge41, label %or.rhs40, !dbg !344

or.rhs40:                                         ; preds = %merge31
  %name42 = load ptr, ptr %name, align 8, !dbg !344
  %v.i6443 = ptrtoint ptr %name42 to i64, !dbg !344
  %streq44 = call i64 @str_eq(i64 %v.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !344
  br label %or.merge41, !dbg !344

or.merge41:                                       ; preds = %or.rhs40, %merge31
  %or45 = phi i64 [ 1, %merge31 ], [ %streq44, %or.rhs40 ], !dbg !344
  %cond46 = trunc i64 %or45 to i1, !dbg !344
  br i1 %cond46, label %then47, label %else48, !dbg !344

then47:                                           ; preds = %or.merge41
  %self50 = load ptr, ptr %self, align 8, !dbg !345
  %v.i6451 = ptrtoint ptr %self50 to i64, !dbg !345
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !345
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 8, !dbg !345
  %ty_i16 = load i64, ptr %field53, align 8, !dbg !345
  ret i64 %ty_i16, !dbg !345

else48:                                           ; preds = %or.merge41
  br label %merge49, !dbg !345

merge49:                                          ; preds = %else48
  %name54 = load ptr, ptr %name, align 8, !dbg !345
  %v.i6455 = ptrtoint ptr %name54 to i64, !dbg !345
  %streq56 = call i64 @str_eq(i64 %v.i6455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !345
  %or.l57 = trunc i64 %streq56 to i1, !dbg !345
  br i1 %or.l57, label %or.merge59, label %or.rhs58, !dbg !345

or.rhs58:                                         ; preds = %merge49
  %name60 = load ptr, ptr %name, align 8, !dbg !345
  %v.i6461 = ptrtoint ptr %name60 to i64, !dbg !345
  %streq62 = call i64 @str_eq(i64 %v.i6461, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !345
  br label %or.merge59, !dbg !345

or.merge59:                                       ; preds = %or.rhs58, %merge49
  %or63 = phi i64 [ 1, %merge49 ], [ %streq62, %or.rhs58 ], !dbg !345
  %cond64 = trunc i64 %or63 to i1, !dbg !345
  br i1 %cond64, label %then65, label %else66, !dbg !345

then65:                                           ; preds = %or.merge59
  %self68 = load ptr, ptr %self, align 8, !dbg !346
  %v.i6469 = ptrtoint ptr %self68 to i64, !dbg !346
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !346
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 9, !dbg !346
  %ty_i32 = load i64, ptr %field71, align 8, !dbg !346
  ret i64 %ty_i32, !dbg !346

else66:                                           ; preds = %or.merge59
  br label %merge67, !dbg !346

merge67:                                          ; preds = %else66
  %name72 = load ptr, ptr %name, align 8, !dbg !346
  %v.i6473 = ptrtoint ptr %name72 to i64, !dbg !346
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !346
  %or.l75 = trunc i64 %streq74 to i1, !dbg !346
  br i1 %or.l75, label %or.merge77, label %or.rhs76, !dbg !346

or.rhs76:                                         ; preds = %merge67
  %name78 = load ptr, ptr %name, align 8, !dbg !346
  %v.i6479 = ptrtoint ptr %name78 to i64, !dbg !346
  %streq80 = call i64 @str_eq(i64 %v.i6479, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !346
  br label %or.merge77, !dbg !346

or.merge77:                                       ; preds = %or.rhs76, %merge67
  %or81 = phi i64 [ 1, %merge67 ], [ %streq80, %or.rhs76 ], !dbg !346
  %cond82 = trunc i64 %or81 to i1, !dbg !346
  br i1 %cond82, label %then83, label %else84, !dbg !346

then83:                                           ; preds = %or.merge77
  %self86 = load ptr, ptr %self, align 8, !dbg !347
  %v.i6487 = ptrtoint ptr %self86 to i64, !dbg !347
  %s.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !347
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 10, !dbg !347
  %ty_i64 = load i64, ptr %field89, align 8, !dbg !347
  ret i64 %ty_i64, !dbg !347

else84:                                           ; preds = %or.merge77
  br label %merge85, !dbg !347

merge85:                                          ; preds = %else84
  %name90 = load ptr, ptr %name, align 8, !dbg !347
  %v.i6491 = ptrtoint ptr %name90 to i64, !dbg !347
  %streq92 = call i64 @str_eq(i64 %v.i6491, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !347
  %cond93 = trunc i64 %streq92 to i1, !dbg !347
  br i1 %cond93, label %then94, label %else95, !dbg !347

then94:                                           ; preds = %merge85
  %self97 = load ptr, ptr %self, align 8, !dbg !348
  %v.i6498 = ptrtoint ptr %self97 to i64, !dbg !348
  %s.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !348
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 11, !dbg !348
  %ty_f32 = load i64, ptr %field100, align 8, !dbg !348
  ret i64 %ty_f32, !dbg !348

else95:                                           ; preds = %merge85
  br label %merge96, !dbg !348

merge96:                                          ; preds = %else95
  %name101 = load ptr, ptr %name, align 8, !dbg !348
  %v.i64102 = ptrtoint ptr %name101 to i64, !dbg !348
  %streq103 = call i64 @str_eq(i64 %v.i64102, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !348
  %cond104 = trunc i64 %streq103 to i1, !dbg !348
  br i1 %cond104, label %then105, label %else106, !dbg !348

then105:                                          ; preds = %merge96
  %self108 = load ptr, ptr %self, align 8, !dbg !349
  %v.i64109 = ptrtoint ptr %self108 to i64, !dbg !349
  %s.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !349
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 12, !dbg !349
  %ty_f64 = load i64, ptr %field111, align 8, !dbg !349
  ret i64 %ty_f64, !dbg !349

else106:                                          ; preds = %merge96
  br label %merge107, !dbg !349

merge107:                                         ; preds = %else106
  %name112 = load ptr, ptr %name, align 8, !dbg !349
  %v.i64113 = ptrtoint ptr %name112 to i64, !dbg !349
  %streq114 = call i64 @str_eq(i64 %v.i64113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !349
  %or.l115 = trunc i64 %streq114 to i1, !dbg !349
  br i1 %or.l115, label %or.merge117, label %or.rhs116, !dbg !349

or.rhs116:                                        ; preds = %merge107
  %name118 = load ptr, ptr %name, align 8, !dbg !349
  %v.i64119 = ptrtoint ptr %name118 to i64, !dbg !349
  %streq120 = call i64 @str_eq(i64 %v.i64119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !349
  br label %or.merge117, !dbg !349

or.merge117:                                      ; preds = %or.rhs116, %merge107
  %or121 = phi i64 [ 1, %merge107 ], [ %streq120, %or.rhs116 ], !dbg !349
  %or.l122 = trunc i64 %or121 to i1, !dbg !349
  br i1 %or.l122, label %or.merge124, label %or.rhs123, !dbg !349

or.rhs123:                                        ; preds = %or.merge117
  %name125 = load ptr, ptr %name, align 8, !dbg !349
  %v.i64126 = ptrtoint ptr %name125 to i64, !dbg !349
  %streq127 = call i64 @str_eq(i64 %v.i64126, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !349
  br label %or.merge124, !dbg !349

or.merge124:                                      ; preds = %or.rhs123, %or.merge117
  %or128 = phi i64 [ 1, %or.merge117 ], [ %streq127, %or.rhs123 ], !dbg !349
  %cond129 = trunc i64 %or128 to i1, !dbg !349
  br i1 %cond129, label %then130, label %else131, !dbg !349

then130:                                          ; preds = %or.merge124
  %self133 = load ptr, ptr %self, align 8, !dbg !350
  %v.i64134 = ptrtoint ptr %self133 to i64, !dbg !350
  %s.ptr135 = inttoptr i64 %v.i64134 to ptr, !dbg !350
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 13, !dbg !350
  %ty_ptr = load i64, ptr %field136, align 8, !dbg !350
  ret i64 %ty_ptr, !dbg !350

else131:                                          ; preds = %or.merge124
  br label %merge132, !dbg !350

merge132:                                         ; preds = %else131
  %name137 = load ptr, ptr %name, align 8, !dbg !350
  %v.i64138 = ptrtoint ptr %name137 to i64, !dbg !350
  %streq139 = call i64 @str_eq(i64 %v.i64138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !350
  %or.l140 = trunc i64 %streq139 to i1, !dbg !350
  br i1 %or.l140, label %or.merge142, label %or.rhs141, !dbg !350

or.rhs141:                                        ; preds = %merge132
  %name143 = load ptr, ptr %name, align 8, !dbg !350
  %v.i64144 = ptrtoint ptr %name143 to i64, !dbg !350
  %streq145 = call i64 @str_eq(i64 %v.i64144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !350
  br label %or.merge142, !dbg !350

or.merge142:                                      ; preds = %or.rhs141, %merge132
  %or146 = phi i64 [ 1, %merge132 ], [ %streq145, %or.rhs141 ], !dbg !350
  %cond147 = trunc i64 %or146 to i1, !dbg !350
  br i1 %cond147, label %then148, label %else149, !dbg !350

then148:                                          ; preds = %or.merge142
  %self151 = load ptr, ptr %self, align 8, !dbg !351
  %v.i64152 = ptrtoint ptr %self151 to i64, !dbg !351
  %s.ptr153 = inttoptr i64 %v.i64152 to ptr, !dbg !351
  %field154 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr153, i32 0, i32 13, !dbg !351
  %ty_ptr155 = load i64, ptr %field154, align 8, !dbg !351
  ret i64 %ty_ptr155, !dbg !351

else149:                                          ; preds = %or.merge142
  br label %merge150, !dbg !351

merge150:                                         ; preds = %else149
  %name156 = load ptr, ptr %name, align 8, !dbg !351
  %v.i64157 = ptrtoint ptr %name156 to i64, !dbg !351
  %a.ptr = inttoptr i64 %v.i64157 to ptr, !dbg !351
  %call = call i64 @strlen(ptr %a.ptr), !dbg !351
  %gt = icmp sgt i64 %call, 0, !dbg !351
  %gt.i64 = zext i1 %gt to i64, !dbg !351
  %cond158 = trunc i64 %gt.i64 to i1, !dbg !351
  br i1 %cond158, label %then159, label %else160, !dbg !351

then159:                                          ; preds = %merge150
  %name162 = load ptr, ptr %name, align 8, !dbg !351
  %v.i64163 = ptrtoint ptr %name162 to i64, !dbg !351
  %a.ptr164 = inttoptr i64 %v.i64163 to ptr, !dbg !351
  %call165 = call i64 @byte_at(ptr %a.ptr164, i64 0), !dbg !351
  %eq = icmp eq i64 %call165, 38, !dbg !351
  %eq.i64 = zext i1 %eq to i64, !dbg !351
  %cond166 = trunc i64 %eq.i64 to i1, !dbg !351
  br i1 %cond166, label %then167, label %else168, !dbg !351

else160:                                          ; preds = %merge150
  br label %merge161, !dbg !352

merge161:                                         ; preds = %else160, %merge169
  %ifval = phi i64 [ 0, %merge169 ], [ 0, %else160 ], !dbg !352
  %self175 = load ptr, ptr %self, align 8, !dbg !352
  %v.i64176 = ptrtoint ptr %self175 to i64, !dbg !352
  %name177 = load ptr, ptr %name, align 8, !dbg !352
  %v.i64178 = ptrtoint ptr %name177 to i64, !dbg !352
  %a.ptr179 = inttoptr i64 %v.i64176 to ptr, !dbg !352
  %a.ptr180 = inttoptr i64 %v.i64178 to ptr, !dbg !352
  %call181 = call i64 @CodegenCtx.lookup_struct_field_count(ptr %a.ptr179, ptr %a.ptr180), !dbg !352
  %gt182 = icmp sgt i64 %call181, 0, !dbg !352
  %gt.i64183 = zext i1 %gt182 to i64, !dbg !352
  %cond184 = trunc i64 %gt.i64183 to i1, !dbg !352
  br i1 %cond184, label %then185, label %else186, !dbg !352

then167:                                          ; preds = %then159
  %self170 = load ptr, ptr %self, align 8, !dbg !352
  %v.i64171 = ptrtoint ptr %self170 to i64, !dbg !352
  %s.ptr172 = inttoptr i64 %v.i64171 to ptr, !dbg !352
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 13, !dbg !352
  %ty_ptr174 = load i64, ptr %field173, align 8, !dbg !352
  ret i64 %ty_ptr174, !dbg !352

else168:                                          ; preds = %then159
  br label %merge169, !dbg !352

merge169:                                         ; preds = %else168
  br label %merge161, !dbg !352

then185:                                          ; preds = %merge161
  %self188 = load ptr, ptr %self, align 8, !dbg !353
  %v.i64189 = ptrtoint ptr %self188 to i64, !dbg !353
  %s.ptr190 = inttoptr i64 %v.i64189 to ptr, !dbg !353
  %field191 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr190, i32 0, i32 13, !dbg !353
  %ty_ptr192 = load i64, ptr %field191, align 8, !dbg !353
  ret i64 %ty_ptr192, !dbg !353

else186:                                          ; preds = %merge161
  br label %merge187, !dbg !353

merge187:                                         ; preds = %else186
  %self193 = load ptr, ptr %self, align 8, !dbg !353
  %v.i64194 = ptrtoint ptr %self193 to i64, !dbg !353
  %name195 = load ptr, ptr %name, align 8, !dbg !353
  %v.i64196 = ptrtoint ptr %name195 to i64, !dbg !353
  %a.ptr197 = inttoptr i64 %v.i64194 to ptr, !dbg !353
  %a.ptr198 = inttoptr i64 %v.i64196 to ptr, !dbg !353
  %call199 = call i64 @CodegenCtx.lookup_enum_llvm_type(ptr %a.ptr197, ptr %a.ptr198), !dbg !353
  %ne = icmp ne i64 %call199, 0, !dbg !353
  %ne.i64 = zext i1 %ne to i64, !dbg !353
  %cond200 = trunc i64 %ne.i64 to i1, !dbg !353
  br i1 %cond200, label %then201, label %else202, !dbg !353

then201:                                          ; preds = %merge187
  %self204 = load ptr, ptr %self, align 8, !dbg !354
  %v.i64205 = ptrtoint ptr %self204 to i64, !dbg !354
  %s.ptr206 = inttoptr i64 %v.i64205 to ptr, !dbg !354
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr206, i32 0, i32 13, !dbg !354
  %ty_ptr208 = load i64, ptr %field207, align 8, !dbg !354
  ret i64 %ty_ptr208, !dbg !354

else202:                                          ; preds = %merge187
  br label %merge203, !dbg !354

merge203:                                         ; preds = %else202
  %self209 = load ptr, ptr %self, align 8, !dbg !355
  %v.i64210 = ptrtoint ptr %self209 to i64, !dbg !355
  %s.ptr211 = inttoptr i64 %v.i64210 to ptr, !dbg !355
  %field212 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr211, i32 0, i32 10, !dbg !355
  %ty_i64213 = load i64, ptr %field212, align 8, !dbg !355
  ret i64 %ty_i64213, !dbg !355
}

define i64 @CodegenCtx.lookup_struct_field_count(ptr %0, ptr %1) !dbg !356 {
entry:
  %self = alloca ptr, align 8, !dbg !359
  store ptr %0, ptr %self, align 8, !dbg !359
  %type_name = alloca ptr, align 8, !dbg !359
  store ptr %1, ptr %type_name, align 8, !dbg !359
  %i = alloca i64, align 8, !dbg !363
  %self1 = load ptr, ptr %self, align 8, !dbg !363
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !363
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !363
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 30, !dbg !363
  %struct_count_values = load i64, ptr %field, align 8, !dbg !363
  %call = call i64 @List.len(i64 %struct_count_values), !dbg !363
  store i64 %call, ptr %i, align 8, !dbg !363
    #dbg_declare(ptr %i, !358, !DIExpression(), !364)
  br label %while.cond, !dbg !365

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !365
  %gt = icmp sgt i64 %i2, 0, !dbg !365
  %gt.i64 = zext i1 %gt to i64, !dbg !365
  %cond = trunc i64 %gt.i64 to i1, !dbg !365
  br i1 %cond, label %while.body, label %while.end, !dbg !365

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !366
  %sub = sub i64 %i3, 1, !dbg !366
  store i64 %sub, ptr %i, align 8, !dbg !366
  %self4 = load ptr, ptr %self, align 8, !dbg !366
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !366
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !366
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 29, !dbg !366
  %struct_count_names = load i64, ptr %field7, align 8, !dbg !366
  %i8 = load i64, ptr %i, align 8, !dbg !366
  %idx = call i64 @List.__index(i64 %struct_count_names, i64 %i8), !dbg !366
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !366
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !366
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !366
  %cond11 = trunc i64 %streq to i1, !dbg !366
  br i1 %cond11, label %then, label %else, !dbg !366

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !367

then:                                             ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !368
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !368
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !368
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 30, !dbg !368
  %struct_count_values16 = load i64, ptr %field15, align 8, !dbg !368
  %i17 = load i64, ptr %i, align 8, !dbg !368
  %idx18 = call i64 @List.__index(i64 %struct_count_values16, i64 %i17), !dbg !368
  ret i64 %idx18, !dbg !368

else:                                             ; preds = %while.body
  br label %merge, !dbg !368

merge:                                            ; preds = %else
  br label %while.cond, !dbg !368
}

define i64 @CodegenCtx.lookup_enum_llvm_type(ptr %0, ptr %1) !dbg !369 {
entry:
  %self = alloca ptr, align 8, !dbg !372
  store ptr %0, ptr %self, align 8, !dbg !372
  %name = alloca ptr, align 8, !dbg !372
  store ptr %1, ptr %name, align 8, !dbg !372
  %i = alloca i64, align 8, !dbg !376
  %self1 = load ptr, ptr %self, align 8, !dbg !376
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !376
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !376
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 34, !dbg !376
  %enum_llvm_types = load i64, ptr %field, align 8, !dbg !376
  %call = call i64 @List.len(i64 %enum_llvm_types), !dbg !376
  store i64 %call, ptr %i, align 8, !dbg !376
    #dbg_declare(ptr %i, !371, !DIExpression(), !377)
  br label %while.cond, !dbg !378

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !378
  %gt = icmp sgt i64 %i2, 0, !dbg !378
  %gt.i64 = zext i1 %gt to i64, !dbg !378
  %cond = trunc i64 %gt.i64 to i1, !dbg !378
  br i1 %cond, label %while.body, label %while.end, !dbg !378

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !379
  %sub = sub i64 %i3, 1, !dbg !379
  store i64 %sub, ptr %i, align 8, !dbg !379
  %self4 = load ptr, ptr %self, align 8, !dbg !379
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !379
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !379
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 33, !dbg !379
  %enum_llvm_names = load i64, ptr %field7, align 8, !dbg !379
  %i8 = load i64, ptr %i, align 8, !dbg !379
  %idx = call i64 @List.__index(i64 %enum_llvm_names, i64 %i8), !dbg !379
  %name9 = load ptr, ptr %name, align 8, !dbg !379
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !379
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !379
  %cond11 = trunc i64 %streq to i1, !dbg !379
  br i1 %cond11, label %then, label %else, !dbg !379

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !380

then:                                             ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !381
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !381
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !381
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 34, !dbg !381
  %enum_llvm_types16 = load i64, ptr %field15, align 8, !dbg !381
  %i17 = load i64, ptr %i, align 8, !dbg !381
  %idx18 = call i64 @List.__index(i64 %enum_llvm_types16, i64 %i17), !dbg !381
  ret i64 %idx18, !dbg !381

else:                                             ; preds = %while.body
  br label %merge, !dbg !381

merge:                                            ; preds = %else
  br label %while.cond, !dbg !381
}

define i64 @CodegenCtx.resolve_fn_ret_llvm_type(ptr %0, ptr %1) !dbg !382 {
entry:
  %self = alloca ptr, align 8, !dbg !355
  store ptr %0, ptr %self, align 8, !dbg !355
  %fn_name = alloca ptr, align 8, !dbg !355
  store ptr %1, ptr %fn_name, align 8, !dbg !355
  %self1 = load ptr, ptr %self, align 8, !dbg !385
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !385
  %fn_name2 = load ptr, ptr %fn_name, align 8, !dbg !385
  %v.i643 = ptrtoint ptr %fn_name2 to i64, !dbg !385
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !385
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !385
  %call = call ptr @CodegenCtx.lookup_fn_ret_type(ptr %a.ptr, ptr %a.ptr4), !dbg !385
  %r.nat = ptrtoint ptr %call to i64, !dbg !385
  %ret_type = alloca i64, align 8, !dbg !385
  store i64 %r.nat, ptr %ret_type, align 8, !dbg !385
    #dbg_declare(ptr %ret_type, !384, !DIExpression(), !386)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !385
  %cond = trunc i64 %streq to i1, !dbg !385
  br i1 %cond, label %then, label %else, !dbg !385

then:                                             ; preds = %entry
  %self5 = load ptr, ptr %self, align 8, !dbg !387
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !387
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !387
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !387
  %ty_i64 = load i64, ptr %field, align 8, !dbg !387
  ret i64 %ty_i64, !dbg !387

else:                                             ; preds = %entry
  br label %merge, !dbg !387

merge:                                            ; preds = %else
  %self7 = load ptr, ptr %self, align 8, !dbg !388
  %v.i648 = ptrtoint ptr %self7 to i64, !dbg !388
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !388
  %a.ptr10 = inttoptr i64 %r.nat to ptr, !dbg !388
  %call11 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(ptr %a.ptr9, ptr %a.ptr10), !dbg !388
  ret i64 %call11, !dbg !388
}

define void @CodegenCtx.register_fn_type(ptr %0, ptr %1, i64 %2) !dbg !389 {
entry:
  %self = alloca ptr, align 8, !dbg !388
  store ptr %0, ptr %self, align 8, !dbg !388
  %name = alloca ptr, align 8, !dbg !388
  store ptr %1, ptr %name, align 8, !dbg !388
  %ty = alloca i64, align 8, !dbg !388
  store i64 %2, ptr %ty, align 8, !dbg !388
  %self1 = load ptr, ptr %self, align 8, !dbg !388
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !388
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !388
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 41, !dbg !388
  %fn_type_names = load i64, ptr %field, align 8, !dbg !388
  %name2 = load ptr, ptr %name, align 8, !dbg !388
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !388
  %call = call i64 @List.push(i64 %fn_type_names, i64 %v.i643), !dbg !388
  %self4 = load ptr, ptr %self, align 8, !dbg !388
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !388
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !388
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 42, !dbg !388
  %fn_type_values = load i64, ptr %field7, align 8, !dbg !388
  %ty8 = load i64, ptr %ty, align 8, !dbg !388
  %call9 = call i64 @List.push(i64 %fn_type_values, i64 %ty8), !dbg !388
  ret void, !dbg !388
}

define i64 @CodegenCtx.lookup_fn_type(ptr %0, ptr %1) !dbg !360 {
entry:
  %self = alloca ptr, align 8, !dbg !388
  store ptr %0, ptr %self, align 8, !dbg !388
  %name = alloca ptr, align 8, !dbg !388
  store ptr %1, ptr %name, align 8, !dbg !388
  %i = alloca i64, align 8, !dbg !390
  %self1 = load ptr, ptr %self, align 8, !dbg !390
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !390
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !390
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 41, !dbg !390
  %fn_type_names = load i64, ptr %field, align 8, !dbg !390
  %call = call i64 @List.len(i64 %fn_type_names), !dbg !390
  store i64 %call, ptr %i, align 8, !dbg !390
    #dbg_declare(ptr %i, !362, !DIExpression(), !391)
  br label %while.cond, !dbg !392

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !392
  %gt = icmp sgt i64 %i2, 0, !dbg !392
  %gt.i64 = zext i1 %gt to i64, !dbg !392
  %cond = trunc i64 %gt.i64 to i1, !dbg !392
  br i1 %cond, label %while.body, label %while.end, !dbg !392

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !393
  %sub = sub i64 %i3, 1, !dbg !393
  store i64 %sub, ptr %i, align 8, !dbg !393
  %self4 = load ptr, ptr %self, align 8, !dbg !393
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !393
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !393
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 41, !dbg !393
  %fn_type_names8 = load i64, ptr %field7, align 8, !dbg !393
  %i9 = load i64, ptr %i, align 8, !dbg !393
  %idx = call i64 @List.__index(i64 %fn_type_names8, i64 %i9), !dbg !393
  %name10 = load ptr, ptr %name, align 8, !dbg !393
  %v.i6411 = ptrtoint ptr %name10 to i64, !dbg !393
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6411), !dbg !393
  %cond12 = trunc i64 %streq to i1, !dbg !393
  br i1 %cond12, label %then, label %else, !dbg !393

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !359

then:                                             ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !394
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !394
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !394
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 42, !dbg !394
  %fn_type_values = load i64, ptr %field16, align 8, !dbg !394
  %i17 = load i64, ptr %i, align 8, !dbg !394
  %idx18 = call i64 @List.__index(i64 %fn_type_values, i64 %i17), !dbg !394
  ret i64 %idx18, !dbg !394

else:                                             ; preds = %while.body
  br label %merge, !dbg !394

merge:                                            ; preds = %else
  br label %while.cond, !dbg !394
}

define void @CodegenCtx.register_struct_llvm_type(ptr %0, ptr %1, i64 %2) !dbg !395 {
entry:
  %self = alloca ptr, align 8, !dbg !367
  store ptr %0, ptr %self, align 8, !dbg !367
  %name = alloca ptr, align 8, !dbg !367
  store ptr %1, ptr %name, align 8, !dbg !367
  %ty = alloca i64, align 8, !dbg !367
  store i64 %2, ptr %ty, align 8, !dbg !367
  %self1 = load ptr, ptr %self, align 8, !dbg !367
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !367
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !367
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 31, !dbg !367
  %struct_llvm_names = load i64, ptr %field, align 8, !dbg !367
  %name2 = load ptr, ptr %name, align 8, !dbg !367
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !367
  %call = call i64 @List.push(i64 %struct_llvm_names, i64 %v.i643), !dbg !367
  %self4 = load ptr, ptr %self, align 8, !dbg !367
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !367
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !367
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 32, !dbg !367
  %struct_llvm_types = load i64, ptr %field7, align 8, !dbg !367
  %ty8 = load i64, ptr %ty, align 8, !dbg !367
  %call9 = call i64 @List.push(i64 %struct_llvm_types, i64 %ty8), !dbg !367
  ret void, !dbg !367
}

define i64 @CodegenCtx.lookup_struct_llvm_type(ptr %0, ptr %1) !dbg !373 {
entry:
  %self = alloca ptr, align 8, !dbg !367
  store ptr %0, ptr %self, align 8, !dbg !367
  %name = alloca ptr, align 8, !dbg !367
  store ptr %1, ptr %name, align 8, !dbg !367
  %i = alloca i64, align 8, !dbg !396
  %self1 = load ptr, ptr %self, align 8, !dbg !396
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !396
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !396
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 32, !dbg !396
  %struct_llvm_types = load i64, ptr %field, align 8, !dbg !396
  %call = call i64 @List.len(i64 %struct_llvm_types), !dbg !396
  store i64 %call, ptr %i, align 8, !dbg !396
    #dbg_declare(ptr %i, !375, !DIExpression(), !397)
  br label %while.cond, !dbg !398

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !398
  %gt = icmp sgt i64 %i2, 0, !dbg !398
  %gt.i64 = zext i1 %gt to i64, !dbg !398
  %cond = trunc i64 %gt.i64 to i1, !dbg !398
  br i1 %cond, label %while.body, label %while.end, !dbg !398

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !399
  %sub = sub i64 %i3, 1, !dbg !399
  store i64 %sub, ptr %i, align 8, !dbg !399
  %self4 = load ptr, ptr %self, align 8, !dbg !399
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !399
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !399
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 31, !dbg !399
  %struct_llvm_names = load i64, ptr %field7, align 8, !dbg !399
  %i8 = load i64, ptr %i, align 8, !dbg !399
  %idx = call i64 @List.__index(i64 %struct_llvm_names, i64 %i8), !dbg !399
  %name9 = load ptr, ptr %name, align 8, !dbg !399
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !399
  %streq = call i64 @str_eq(i64 %idx, i64 %v.i6410), !dbg !399
  %cond11 = trunc i64 %streq to i1, !dbg !399
  br i1 %cond11, label %then, label %else, !dbg !399

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !372

then:                                             ; preds = %while.body
  %self12 = load ptr, ptr %self, align 8, !dbg !400
  %v.i6413 = ptrtoint ptr %self12 to i64, !dbg !400
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !400
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 32, !dbg !400
  %struct_llvm_types16 = load i64, ptr %field15, align 8, !dbg !400
  %i17 = load i64, ptr %i, align 8, !dbg !400
  %idx18 = call i64 @List.__index(i64 %struct_llvm_types16, i64 %i17), !dbg !400
  ret i64 %idx18, !dbg !400

else:                                             ; preds = %while.body
  br label %merge, !dbg !400

merge:                                            ; preds = %else
  br label %while.cond, !dbg !400
}

define void @CodegenCtx.register_enum_llvm_type(ptr %0, ptr %1, i64 %2) !dbg !401 {
entry:
  %self = alloca ptr, align 8, !dbg !372
  store ptr %0, ptr %self, align 8, !dbg !372
  %name = alloca ptr, align 8, !dbg !372
  store ptr %1, ptr %name, align 8, !dbg !372
  %ty = alloca i64, align 8, !dbg !372
  store i64 %2, ptr %ty, align 8, !dbg !372
  %self1 = load ptr, ptr %self, align 8, !dbg !372
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !372
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !372
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 33, !dbg !372
  %enum_llvm_names = load i64, ptr %field, align 8, !dbg !372
  %name2 = load ptr, ptr %name, align 8, !dbg !372
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !372
  %call = call i64 @List.push(i64 %enum_llvm_names, i64 %v.i643), !dbg !372
  %self4 = load ptr, ptr %self, align 8, !dbg !372
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !372
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !372
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 34, !dbg !372
  %enum_llvm_types = load i64, ptr %field7, align 8, !dbg !372
  %ty8 = load i64, ptr %ty, align 8, !dbg !372
  %call9 = call i64 @List.push(i64 %enum_llvm_types, i64 %ty8), !dbg !372
  ret void, !dbg !372
}

define i1 @CodegenCtx.enum_type_has_payload(ptr %0, ptr %1) !dbg !402 {
entry:
  %self = alloca ptr, align 8, !dbg !380
  store ptr %0, ptr %self, align 8, !dbg !380
  %type_name = alloca ptr, align 8, !dbg !380
  store ptr %1, ptr %type_name, align 8, !dbg !380
  %i = alloca i64, align 8, !dbg !405
  %self1 = load ptr, ptr %self, align 8, !dbg !405
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !405
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !405
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !405
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !405
  %call = call i64 @List.len(i64 %enum_payload_types), !dbg !405
  store i64 %call, ptr %i, align 8, !dbg !405
    #dbg_declare(ptr %i, !404, !DIExpression(), !406)
  br label %while.cond, !dbg !407

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !407
  %gt = icmp sgt i64 %i2, 0, !dbg !407
  %gt.i64 = zext i1 %gt to i64, !dbg !407
  %cond = trunc i64 %gt.i64 to i1, !dbg !407
  br i1 %cond, label %while.body, label %while.end, !dbg !407

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !408
  %sub = sub i64 %i3, 1, !dbg !408
  store i64 %sub, ptr %i, align 8, !dbg !408
  %self4 = load ptr, ptr %self, align 8, !dbg !408
  %v.i645 = ptrtoint ptr %self4 to i64, !dbg !408
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !408
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 21, !dbg !408
  %enum_type_names = load i64, ptr %field7, align 8, !dbg !408
  %i8 = load i64, ptr %i, align 8, !dbg !408
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i8), !dbg !408
  %type_name9 = load ptr, ptr %type_name, align 8, !dbg !408
  %v.i6410 = ptrtoint ptr %type_name9 to i64, !dbg !408
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !408
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !408
  %call12 = call i1 @str_eq(ptr %a.ptr, ptr %a.ptr11), !dbg !408
  %p.nat = zext i1 %call12 to i64, !dbg !408
  %and.l = trunc i64 %p.nat to i1, !dbg !408
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !408

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !409

and.rhs:                                          ; preds = %while.body
  %self13 = load ptr, ptr %self, align 8, !dbg !408
  %v.i6414 = ptrtoint ptr %self13 to i64, !dbg !408
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !408
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 24, !dbg !408
  %enum_payload_types17 = load i64, ptr %field16, align 8, !dbg !408
  %i18 = load i64, ptr %i, align 8, !dbg !408
  %idx19 = call i64 @List.__index(i64 %enum_payload_types17, i64 %i18), !dbg !408
  %a.ptr20 = inttoptr i64 %idx19 to ptr, !dbg !408
  %call21 = call i1 @str_eq(ptr %a.ptr20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !408
  %p.nat22 = zext i1 %call21 to i64, !dbg !408
  %eq = icmp eq i64 %p.nat22, 0, !dbg !408
  %eq.i64 = zext i1 %eq to i64, !dbg !408
  %and.r = trunc i64 %eq.i64 to i1, !dbg !408
  br label %and.merge, !dbg !408

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i64, %and.rhs ], !dbg !408
  %cond23 = trunc i64 %and to i1, !dbg !408
  br i1 %cond23, label %then, label %else, !dbg !408

then:                                             ; preds = %and.merge
  ret i1 true, !dbg !410

else:                                             ; preds = %and.merge
  br label %merge, !dbg !410

merge:                                            ; preds = %else
  br label %while.cond, !dbg !410
}

define void @CodegenCtx.pre_register_payload_enum_types(ptr %0) !dbg !411 {
entry:
  %self = alloca ptr, align 8, !dbg !409
  store ptr %0, ptr %self, align 8, !dbg !409
  %call = call i64 @abi_is_typed(), !dbg !409
  %eq = icmp eq i64 %call, 0, !dbg !409
  %eq.i64 = zext i1 %eq to i64, !dbg !409
  %cond = trunc i64 %eq.i64 to i1, !dbg !409
  br i1 %cond, label %then, label %else, !dbg !409

then:                                             ; preds = %entry
  ret void, !dbg !418

else:                                             ; preds = %entry
  br label %merge, !dbg !418

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !419
  store i64 0, ptr %i, align 8, !dbg !419
    #dbg_declare(ptr %i, !413, !DIExpression(), !420)
  %self1 = load ptr, ptr %self, align 8, !dbg !421
  %v.i64 = ptrtoint ptr %self1 to i64, !dbg !421
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !421
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24, !dbg !421
  %enum_payload_types = load i64, ptr %field, align 8, !dbg !421
  %call2 = call i64 @List.len(i64 %enum_payload_types), !dbg !421
  %n = alloca i64, align 8, !dbg !421
  store i64 %call2, ptr %n, align 8, !dbg !421
    #dbg_declare(ptr %n, !414, !DIExpression(), !422)
  %etypes = alloca i64, align 8, !dbg !423
  %call3 = call i64 @List.new(), !dbg !423
  store i64 %call3, ptr %etypes, align 8, !dbg !423
    #dbg_declare(ptr %etypes, !415, !DIExpression(), !424)
  %etypes4 = load i64, ptr %etypes, align 8, !dbg !423
  %self5 = load ptr, ptr %self, align 8, !dbg !423
  %v.i646 = ptrtoint ptr %self5 to i64, !dbg !423
  %s.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !423
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 7, !dbg !423
  %ty_i8 = load i64, ptr %field8, align 8, !dbg !423
  %call9 = call i64 @List.push(i64 %etypes4, i64 %ty_i8), !dbg !423
  %etypes10 = load i64, ptr %etypes, align 8, !dbg !423
  %self11 = load ptr, ptr %self, align 8, !dbg !423
  %v.i6412 = ptrtoint ptr %self11 to i64, !dbg !423
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !423
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 10, !dbg !423
  %ty_i64 = load i64, ptr %field14, align 8, !dbg !423
  %call15 = call i64 @List.push(i64 %etypes10, i64 %ty_i64), !dbg !423
  br label %while.cond, !dbg !425

while.cond:                                       ; preds = %merge43, %merge
  %i16 = load i64, ptr %i, align 8, !dbg !425
  %lt = icmp slt i64 %i16, %call2, !dbg !425
  %lt.i64 = zext i1 %lt to i64, !dbg !425
  %cond17 = trunc i64 %lt.i64 to i1, !dbg !425
  br i1 %cond17, label %while.body, label %while.end, !dbg !425

while.body:                                       ; preds = %while.cond
  %self18 = load ptr, ptr %self, align 8, !dbg !426
  %v.i6419 = ptrtoint ptr %self18 to i64, !dbg !426
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !426
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 21, !dbg !426
  %enum_type_names = load i64, ptr %field21, align 8, !dbg !426
  %i22 = load i64, ptr %i, align 8, !dbg !426
  %idx = call i64 @List.__index(i64 %enum_type_names, i64 %i22), !dbg !426
  %tn = alloca i64, align 8, !dbg !426
  store i64 %idx, ptr %tn, align 8, !dbg !426
    #dbg_declare(ptr %tn, !416, !DIExpression(), !427)
  %self23 = load ptr, ptr %self, align 8, !dbg !426
  %v.i6424 = ptrtoint ptr %self23 to i64, !dbg !426
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !426
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 24, !dbg !426
  %enum_payload_types27 = load i64, ptr %field26, align 8, !dbg !426
  %i28 = load i64, ptr %i, align 8, !dbg !426
  %idx29 = call i64 @List.__index(i64 %enum_payload_types27, i64 %i28), !dbg !426
  %a.ptr = inttoptr i64 %idx29 to ptr, !dbg !426
  %call30 = call i1 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !426
  %p.nat = zext i1 %call30 to i64, !dbg !426
  %eq31 = icmp eq i64 %p.nat, 0, !dbg !426
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !426
  %and.l = trunc i64 %eq.i6432 to i1, !dbg !426
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !426

while.end:                                        ; preds = %while.cond
  ret void, !dbg !428

and.rhs:                                          ; preds = %while.body
  %self33 = load ptr, ptr %self, align 8, !dbg !426
  %v.i6434 = ptrtoint ptr %self33 to i64, !dbg !426
  %a.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !426
  %a.ptr36 = inttoptr i64 %idx to ptr, !dbg !426
  %call37 = call i64 @CodegenCtx.lookup_enum_llvm_type(ptr %a.ptr35, ptr %a.ptr36), !dbg !426
  %eq38 = icmp eq i64 %call37, 0, !dbg !426
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !426
  %and.r = trunc i64 %eq.i6439 to i1, !dbg !426
  br label %and.merge, !dbg !426

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i6439, %and.rhs ], !dbg !426
  %cond40 = trunc i64 %and to i1, !dbg !426
  br i1 %cond40, label %then41, label %else42, !dbg !426

then41:                                           ; preds = %and.merge
  %self44 = load ptr, ptr %self, align 8, !dbg !429
  %v.i6445 = ptrtoint ptr %self44 to i64, !dbg !429
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !429
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !429
  %llvm_ctx = load i64, ptr %field47, align 8, !dbg !429
  %etypes48 = load i64, ptr %etypes, align 8, !dbg !429
  %a.ptr49 = inttoptr i64 %idx to ptr, !dbg !429
  %call50 = call i64 @vela_make_named_struct_typed(i64 %llvm_ctx, ptr %a.ptr49, i64 %etypes48, i64 0), !dbg !429
  %et = alloca i64, align 8, !dbg !429
  store i64 %call50, ptr %et, align 8, !dbg !429
    #dbg_declare(ptr %et, !417, !DIExpression(), !430)
  %self51 = load ptr, ptr %self, align 8, !dbg !429
  %v.i6452 = ptrtoint ptr %self51 to i64, !dbg !429
  %a.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !429
  %a.ptr54 = inttoptr i64 %idx to ptr, !dbg !429
  call void @CodegenCtx.register_enum_llvm_type(ptr %a.ptr53, ptr %a.ptr54, i64 %call50), !dbg !429
  br label %merge43, !dbg !429

else42:                                           ; preds = %and.merge
  br label %merge43, !dbg !429

merge43:                                          ; preds = %else42, %then41
  %ifval = phi i64 [ 0, %then41 ], [ 0, %else42 ], !dbg !429
  %i55 = load i64, ptr %i, align 8, !dbg !428
  %add = add i64 %i55, 1, !dbg !428
  store i64 %add, ptr %i, align 8, !dbg !428
  br label %while.cond, !dbg !428
}

define i1 @codegen_target_is_avr(ptr %0) !dbg !431 {
entry:
  %ctx = alloca ptr, align 8, !dbg !428
  store ptr %0, ptr %ctx, align 8, !dbg !428
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !432
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !432
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !432
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !432
  %target_triple = load i64, ptr %field, align 8, !dbg !432
  %a.ptr = inttoptr i64 %target_triple to ptr, !dbg !432
  %call = call i1 @target_starts_with_prefix(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !432
  %p.nat = zext i1 %call to i64, !dbg !432
  %r.i1 = trunc i64 %p.nat to i1, !dbg !432
  ret i1 %r.i1, !dbg !432
}

define i1 @codegen_target_is_bare_metal(ptr %0) !dbg !433 {
entry:
  %ctx = alloca ptr, align 8, !dbg !432
  store ptr %0, ptr %ctx, align 8, !dbg !432
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !434
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !434
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !434
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !434
  %target_flags = load i64, ptr %field, align 8, !dbg !434
  %gt = icmp sgt i64 %target_flags, 255, !dbg !434
  %gt.i64 = zext i1 %gt to i64, !dbg !434
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !434
  ret i1 %r.i1, !dbg !434
}

define i64 @codegen_target_ptr_bits(ptr %0) !dbg !435 {
entry:
  %ctx = alloca ptr, align 8, !dbg !434
  store ptr %0, ptr %ctx, align 8, !dbg !434
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !436
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !436
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !436
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !436
  %target_flags = load i64, ptr %field, align 8, !dbg !436
  %rem = srem i64 %target_flags, 256, !dbg !436
  ret i64 %rem, !dbg !436
}

define i64 @codegen_target_ty_size(ptr %0) !dbg !437 {
entry:
  %ctx = alloca ptr, align 8, !dbg !436
  store ptr %0, ptr %ctx, align 8, !dbg !436
  %ctx1 = load ptr, ptr %ctx, align 8, !dbg !440
  %v.i64 = ptrtoint ptr %ctx1 to i64, !dbg !440
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !440
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 64, !dbg !440
  %target_flags = load i64, ptr %field, align 8, !dbg !440
  %rem = srem i64 %target_flags, 256, !dbg !440
  %bits = alloca i64, align 8, !dbg !440
  store i64 %rem, ptr %bits, align 8, !dbg !440
    #dbg_declare(ptr %bits, !439, !DIExpression(), !441)
  %eq = icmp eq i64 %rem, 16, !dbg !440
  %eq.i64 = zext i1 %eq to i64, !dbg !440
  %cond = trunc i64 %eq.i64 to i1, !dbg !440
  br i1 %cond, label %then, label %else, !dbg !440

then:                                             ; preds = %entry
  %ctx2 = load ptr, ptr %ctx, align 8, !dbg !442
  %v.i643 = ptrtoint ptr %ctx2 to i64, !dbg !442
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !442
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 8, !dbg !442
  %ty_i16 = load i64, ptr %field5, align 8, !dbg !442
  ret i64 %ty_i16, !dbg !442

else:                                             ; preds = %entry
  br label %merge, !dbg !442

merge:                                            ; preds = %else
  %eq6 = icmp eq i64 %rem, 32, !dbg !442
  %eq.i647 = zext i1 %eq6 to i64, !dbg !442
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !442
  br i1 %cond8, label %then9, label %else10, !dbg !442

then9:                                            ; preds = %merge
  %ctx12 = load ptr, ptr %ctx, align 8, !dbg !443
  %v.i6413 = ptrtoint ptr %ctx12 to i64, !dbg !443
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !443
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 9, !dbg !443
  %ty_i32 = load i64, ptr %field15, align 8, !dbg !443
  ret i64 %ty_i32, !dbg !443

else10:                                           ; preds = %merge
  br label %merge11, !dbg !443

merge11:                                          ; preds = %else10
  %ctx16 = load ptr, ptr %ctx, align 8, !dbg !444
  %v.i6417 = ptrtoint ptr %ctx16 to i64, !dbg !444
  %s.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !444
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 10, !dbg !444
  %ty_i64 = load i64, ptr %field19, align 8, !dbg !444
  ret i64 %ty_i64, !dbg !444
}

define ptr @codegen_file(ptr %0, ptr %1) !dbg !445 {
entry:
  %file = alloca ptr, align 8, !dbg !444
  store ptr %0, ptr %file, align 8, !dbg !444
  %triple = alloca ptr, align 8, !dbg !444
  store ptr %1, ptr %triple, align 8, !dbg !444
  %ctx = alloca ptr, align 8, !dbg !452
  %file1 = load i64, ptr %file, align 8, !dbg !452
  %xm.ptr = inttoptr i64 %file1 to ptr, !dbg !452
  %fget = call i64 @File.__field_get_filename(ptr %xm.ptr), !dbg !452
  %triple2 = load ptr, ptr %triple, align 8, !dbg !452
  %v.i64 = ptrtoint ptr %triple2 to i64, !dbg !452
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !452
  %a.ptr3 = inttoptr i64 %v.i64 to ptr, !dbg !452
  %call = call ptr @CodegenCtx.new(ptr %a.ptr, ptr %a.ptr3), !dbg !452
  %r.nat = ptrtoint ptr %call to i64, !dbg !452
  store i64 %r.nat, ptr %ctx, align 8, !dbg !452
    #dbg_declare(ptr %ctx, !447, !DIExpression(), !453)
  %file4 = load i64, ptr %file, align 8, !dbg !454
  %xm.ptr5 = inttoptr i64 %file4 to ptr, !dbg !454
  %fget6 = call i64 @File.__field_get_decls(ptr %xm.ptr5), !dbg !454
  %decls = alloca i64, align 8, !dbg !454
  store i64 %fget6, ptr %decls, align 8, !dbg !454
    #dbg_declare(ptr %decls, !448, !DIExpression(), !455)
  %call7 = call i64 @List.len(i64 %fget6), !dbg !456
  %n = alloca i64, align 8, !dbg !456
  store i64 %call7, ptr %n, align 8, !dbg !456
    #dbg_declare(ptr %n, !449, !DIExpression(), !457)
  %i = alloca i64, align 8, !dbg !458
  store i64 0, ptr %i, align 8, !dbg !458
  br label %for.cond, !dbg !458

for.cond:                                         ; preds = %for.inc, %entry
  %i8 = load i64, ptr %i, align 8, !dbg !458
  %cmp = icmp slt i64 %i8, %call7, !dbg !458
  br i1 %cmp, label %for.body, label %for.end, !dbg !458

for.body:                                         ; preds = %for.cond
  %i9 = load i64, ptr %i, align 8, !dbg !459
  %idx = call i64 @List.__index(i64 %fget6, i64 %i9), !dbg !459
  %decl = alloca i64, align 8, !dbg !459
  store i64 %idx, ptr %decl, align 8, !dbg !459
    #dbg_declare(ptr %decl, !450, !DIExpression(), !460)
  %match.res = alloca i64, align 8, !dbg !459
  store i64 0, ptr %match.res, align 8, !dbg !459
  %is.null = icmp eq i64 %idx, 0, !dbg !459
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !459

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !459
  %i.next = add i64 %i.cur, 1, !dbg !459
  store i64 %i.next, ptr %i, align 8, !dbg !459
  br label %for.cond, !dbg !459

for.end:                                          ; preds = %for.cond
  %ctx27 = load ptr, ptr %ctx, align 8, !dbg !459
  %v.i6428 = ptrtoint ptr %ctx27 to i64, !dbg !459
  %call29 = call i64 @pre_register_fn_types(i64 %v.i6428, i64 %fget6), !dbg !459
  %ctx30 = load ptr, ptr %ctx, align 8, !dbg !459
  %v.i6431 = ptrtoint ptr %ctx30 to i64, !dbg !459
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !459
  %call33 = call i1 @codegen_target_is_bare_metal(ptr %a.ptr32), !dbg !459
  %p.nat = zext i1 %call33 to i64, !dbg !459
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !459
  %not = zext i1 %not.cmp to i64, !dbg !459
  %cond = trunc i64 %not to i1, !dbg !459
  br i1 %cond, label %then, label %else, !dbg !459

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !459
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !459
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !459
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !459
  br label %tag.done, !dbg !459

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !459
  br label %tag.done, !dbg !459

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !459
  %ctor.ptr = call ptr @Decl.Enum(), !dbg !459
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !459
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !459
  %ctag = zext i8 %ctag.i8 to i64, !dbg !459
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !459
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !459

match.end:                                        ; preds = %match.arm26, %match.arm13, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !459
  br label %for.inc, !dbg !459

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !459
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !459
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !459
  %ctx10 = load ptr, ptr %ctx, align 8, !dbg !459
  %v.i6411 = ptrtoint ptr %ctx10 to i64, !dbg !459
  %call12 = call i64 @pre_register_enum(i64 %v.i6411, i64 %payload), !dbg !459
  store i64 %call12, ptr %match.res, align 8, !dbg !459
  br label %match.end, !dbg !459

match.next:                                       ; preds = %tag.done
  %ctor.ptr14 = call ptr @Decl.Trait(), !dbg !459
  %ctag.ptr15 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr14, i32 0, i32 0, !dbg !459
  %ctag.i816 = load i8, ptr %ctag.ptr15, align 1, !dbg !459
  %ctag17 = zext i8 %ctag.i816 to i64, !dbg !459
  %match.cmp18 = icmp eq i64 %tag, %ctag17, !dbg !459
  br i1 %match.cmp18, label %match.arm13, label %match.next19, !dbg !459

match.arm13:                                      ; preds = %match.next
  %subj.ptr220 = inttoptr i64 %idx to ptr, !dbg !459
  %pay.ptr21 = getelementptr inbounds nuw %Decl, ptr %subj.ptr220, i32 0, i32 1, !dbg !459
  %payload22 = load i64, ptr %pay.ptr21, align 8, !dbg !459
  %ctx23 = load ptr, ptr %ctx, align 8, !dbg !459
  %v.i6424 = ptrtoint ptr %ctx23 to i64, !dbg !459
  %call25 = call i64 @pre_register_trait(i64 %v.i6424, i64 %payload22), !dbg !459
  store i64 %call25, ptr %match.res, align 8, !dbg !459
  br label %match.end, !dbg !459

match.next19:                                     ; preds = %match.next
  br label %match.arm26, !dbg !459

match.arm26:                                      ; preds = %match.next19
  br label %match.end, !dbg !459

then:                                             ; preds = %for.end
  %ctx34 = load ptr, ptr %ctx, align 8, !dbg !459
  %v.i6435 = ptrtoint ptr %ctx34 to i64, !dbg !459
  %call36 = call i64 @register_runtime_typed_fns(i64 %v.i6435), !dbg !459
  br label %merge, !dbg !459

else:                                             ; preds = %for.end
  br label %merge, !dbg !459

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call36, %then ], [ 0, %else ], !dbg !459
  %ctx37 = load ptr, ptr %ctx, align 8, !dbg !459
  %v.i6438 = ptrtoint ptr %ctx37 to i64, !dbg !459
  %a.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !459
  call void @CodegenCtx.pre_register_payload_enum_types(ptr %a.ptr39), !dbg !459
  %i40 = alloca i64, align 8, !dbg !461
  store i64 0, ptr %i40, align 8, !dbg !461
  br label %for.cond41, !dbg !461

for.cond41:                                       ; preds = %for.inc43, %merge
  %i45 = load i64, ptr %i40, align 8, !dbg !461
  %cmp46 = icmp slt i64 %i45, %call7, !dbg !461
  br i1 %cmp46, label %for.body42, label %for.end44, !dbg !461

for.body42:                                       ; preds = %for.cond41
  %i47 = load i64, ptr %i40, align 8, !dbg !462
  %idx48 = call i64 @List.__index(i64 %fget6, i64 %i47), !dbg !462
  %decl49 = alloca i64, align 8, !dbg !462
  store i64 %idx48, ptr %decl49, align 8, !dbg !462
    #dbg_declare(ptr %decl49, !451, !DIExpression(), !463)
  %ctx50 = load ptr, ptr %ctx, align 8, !dbg !462
  %v.i6451 = ptrtoint ptr %ctx50 to i64, !dbg !462
  %call52 = call i64 @codegen_decl(i64 %v.i6451, i64 %idx48), !dbg !462
  br label %for.inc43, !dbg !462

for.inc43:                                        ; preds = %for.body42
  %i.cur53 = load i64, ptr %i40, align 8, !dbg !462
  %i.next54 = add i64 %i.cur53, 1, !dbg !462
  store i64 %i.next54, ptr %i40, align 8, !dbg !462
  br label %for.cond41, !dbg !462

for.end44:                                        ; preds = %for.cond41
  %ctx55 = load ptr, ptr %ctx, align 8, !dbg !464
  %v.i6456 = ptrtoint ptr %ctx55 to i64, !dbg !464
  %ret.ptr = inttoptr i64 %v.i6456 to ptr, !dbg !464
  ret ptr %ret.ptr, !dbg !464
}

declare i64 @File.__field_get_filename(i64)

declare i64 @File.__field_get_decls(i64)

declare i64 @Decl.Enum()

declare i64 @pre_register_enum(i64, i64)

declare i64 @Decl.Trait()

declare i64 @pre_register_trait(i64, i64)

declare i64 @pre_register_fn_types(i64, i64)

declare i64 @register_runtime_typed_fns(i64)

declare i64 @codegen_decl(i64, i64)

define void @codegen_decls(ptr %0, ptr %1) !dbg !465 {
entry:
  %ctx = alloca ptr, align 8, !dbg !464
  store ptr %0, ptr %ctx, align 8, !dbg !464
  %decls = alloca ptr, align 8, !dbg !464
  store ptr %1, ptr %decls, align 8, !dbg !464
  %decls1 = load i64, ptr %decls, align 8, !dbg !470
  %call = call i64 @List.len(i64 %decls1), !dbg !470
  %n = alloca i64, align 8, !dbg !470
  store i64 %call, ptr %n, align 8, !dbg !470
    #dbg_declare(ptr %n, !467, !DIExpression(), !471)
  %i = alloca i64, align 8, !dbg !472
  store i64 0, ptr %i, align 8, !dbg !472
  br label %for.cond, !dbg !472

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !472
  %cmp = icmp slt i64 %i2, %call, !dbg !472
  br i1 %cmp, label %for.body, label %for.end, !dbg !472

for.body:                                         ; preds = %for.cond
  %decls3 = load i64, ptr %decls, align 8, !dbg !473
  %i4 = load i64, ptr %i, align 8, !dbg !473
  %idx = call i64 @List.__index(i64 %decls3, i64 %i4), !dbg !473
  %decl = alloca i64, align 8, !dbg !473
  store i64 %idx, ptr %decl, align 8, !dbg !473
    #dbg_declare(ptr %decl, !468, !DIExpression(), !474)
  %match.res = alloca i64, align 8, !dbg !473
  store i64 0, ptr %match.res, align 8, !dbg !473
  %is.null = icmp eq i64 %idx, 0, !dbg !473
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !473

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !473
  %i.next = add i64 %i.cur, 1, !dbg !473
  store i64 %i.next, ptr %i, align 8, !dbg !473
  br label %for.cond, !dbg !473

for.end:                                          ; preds = %for.cond
  %ctx21 = load ptr, ptr %ctx, align 8, !dbg !473
  %v.i6422 = ptrtoint ptr %ctx21 to i64, !dbg !473
  %decls23 = load i64, ptr %decls, align 8, !dbg !473
  %call24 = call i64 @pre_register_fn_types(i64 %v.i6422, i64 %decls23), !dbg !473
  %ctx25 = load ptr, ptr %ctx, align 8, !dbg !473
  %v.i6426 = ptrtoint ptr %ctx25 to i64, !dbg !473
  %a.ptr = inttoptr i64 %v.i6426 to ptr, !dbg !473
  %call27 = call i1 @codegen_target_is_bare_metal(ptr %a.ptr), !dbg !473
  %p.nat = zext i1 %call27 to i64, !dbg !473
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !473
  %not = zext i1 %not.cmp to i64, !dbg !473
  %cond = trunc i64 %not to i1, !dbg !473
  br i1 %cond, label %then, label %else, !dbg !473

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !473
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !473
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !473
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !473
  br label %tag.done, !dbg !473

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !473
  br label %tag.done, !dbg !473

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !473
  %ctor.ptr = call ptr @Decl.Enum(), !dbg !473
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !473
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !473
  %ctag = zext i8 %ctag.i8 to i64, !dbg !473
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !473
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !473

match.end:                                        ; preds = %match.arm20, %match.arm7, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !473
  br label %for.inc, !dbg !473

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !473
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !473
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !473
  %ctx5 = load ptr, ptr %ctx, align 8, !dbg !473
  %v.i64 = ptrtoint ptr %ctx5 to i64, !dbg !473
  %call6 = call i64 @pre_register_enum(i64 %v.i64, i64 %payload), !dbg !473
  store i64 %call6, ptr %match.res, align 8, !dbg !473
  br label %match.end, !dbg !473

match.next:                                       ; preds = %tag.done
  %ctor.ptr8 = call ptr @Decl.Trait(), !dbg !473
  %ctag.ptr9 = getelementptr inbounds nuw %Decl, ptr %ctor.ptr8, i32 0, i32 0, !dbg !473
  %ctag.i810 = load i8, ptr %ctag.ptr9, align 1, !dbg !473
  %ctag11 = zext i8 %ctag.i810 to i64, !dbg !473
  %match.cmp12 = icmp eq i64 %tag, %ctag11, !dbg !473
  br i1 %match.cmp12, label %match.arm7, label %match.next13, !dbg !473

match.arm7:                                       ; preds = %match.next
  %subj.ptr214 = inttoptr i64 %idx to ptr, !dbg !473
  %pay.ptr15 = getelementptr inbounds nuw %Decl, ptr %subj.ptr214, i32 0, i32 1, !dbg !473
  %payload16 = load i64, ptr %pay.ptr15, align 8, !dbg !473
  %ctx17 = load ptr, ptr %ctx, align 8, !dbg !473
  %v.i6418 = ptrtoint ptr %ctx17 to i64, !dbg !473
  %call19 = call i64 @pre_register_trait(i64 %v.i6418, i64 %payload16), !dbg !473
  store i64 %call19, ptr %match.res, align 8, !dbg !473
  br label %match.end, !dbg !473

match.next13:                                     ; preds = %match.next
  br label %match.arm20, !dbg !473

match.arm20:                                      ; preds = %match.next13
  br label %match.end, !dbg !473

then:                                             ; preds = %for.end
  %ctx28 = load ptr, ptr %ctx, align 8, !dbg !473
  %v.i6429 = ptrtoint ptr %ctx28 to i64, !dbg !473
  %call30 = call i64 @register_runtime_typed_fns(i64 %v.i6429), !dbg !473
  br label %merge, !dbg !473

else:                                             ; preds = %for.end
  br label %merge, !dbg !473

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call30, %then ], [ 0, %else ], !dbg !473
  %ctx31 = load ptr, ptr %ctx, align 8, !dbg !473
  %v.i6432 = ptrtoint ptr %ctx31 to i64, !dbg !473
  %a.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !473
  call void @CodegenCtx.pre_register_payload_enum_types(ptr %a.ptr33), !dbg !473
  %i34 = alloca i64, align 8, !dbg !475
  store i64 0, ptr %i34, align 8, !dbg !475
  br label %for.cond35, !dbg !475

for.cond35:                                       ; preds = %for.inc37, %merge
  %i39 = load i64, ptr %i34, align 8, !dbg !475
  %cmp40 = icmp slt i64 %i39, %call, !dbg !475
  br i1 %cmp40, label %for.body36, label %for.end38, !dbg !475

for.body36:                                       ; preds = %for.cond35
  %decls41 = load i64, ptr %decls, align 8, !dbg !476
  %i42 = load i64, ptr %i34, align 8, !dbg !476
  %idx43 = call i64 @List.__index(i64 %decls41, i64 %i42), !dbg !476
  %decl44 = alloca i64, align 8, !dbg !476
  store i64 %idx43, ptr %decl44, align 8, !dbg !476
    #dbg_declare(ptr %decl44, !469, !DIExpression(), !477)
  %ctx45 = load ptr, ptr %ctx, align 8, !dbg !476
  %v.i6446 = ptrtoint ptr %ctx45 to i64, !dbg !476
  %call47 = call i64 @codegen_decl(i64 %v.i6446, i64 %idx43), !dbg !476
  br label %for.inc37, !dbg !476

for.inc37:                                        ; preds = %for.body36
  %i.cur48 = load i64, ptr %i34, align 8, !dbg !476
  %i.next49 = add i64 %i.cur48, 1, !dbg !476
  store i64 %i.next49, ptr %i34, align 8, !dbg !476
  br label %for.cond35, !dbg !476

for.end38:                                        ; preds = %for.cond35
  %ctx50 = load ptr, ptr %ctx, align 8, !dbg !476
  %v.i6451 = ptrtoint ptr %ctx50 to i64, !dbg !476
  %s.ptr = inttoptr i64 %v.i6451 to ptr, !dbg !476
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 60, !dbg !476
  %test_mode = load i64, ptr %field, align 8, !dbg !476
  %cond52 = trunc i64 %test_mode to i1, !dbg !476
  br i1 %cond52, label %then53, label %else54, !dbg !476

then53:                                           ; preds = %for.end38
  %ctx56 = load ptr, ptr %ctx, align 8, !dbg !476
  %v.i6457 = ptrtoint ptr %ctx56 to i64, !dbg !476
  %a.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !476
  call void @codegen_test_harness(ptr %a.ptr58), !dbg !476
  br label %merge55, !dbg !476

else54:                                           ; preds = %for.end38
  br label %merge55, !dbg !476

merge55:                                          ; preds = %else54, %then53
  %ifval59 = phi i64 [ 0, %then53 ], [ 0, %else54 ], !dbg !476
  ret void, !dbg !476
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/codegen.vl", directory: ".")
!2 = distinct !DISubprogram(name: "target_starts_with_prefix", linkageName: "target_starts_with_prefix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9}
!6 = !DILocalVariable(name: "slen", scope: !2, file: !1, line: 73, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "plen", scope: !2, file: !1, line: 74, type: !7)
!9 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 76, type: !7)
!10 = !DILocation(line: 73, column: 5, scope: !2)
!11 = !DILocation(line: 73, scope: !2)
!12 = !DILocation(line: 74, column: 5, scope: !2)
!13 = !DILocation(line: 74, scope: !2)
!14 = !DILocation(line: 75, column: 22, scope: !2)
!15 = !DILocation(line: 76, column: 5, scope: !2)
!16 = !DILocation(line: 76, scope: !2)
!17 = !DILocation(line: 77, column: 5, scope: !2)
!18 = !DILocation(line: 81, column: 5, scope: !2)
!19 = !DILocation(line: 78, column: 50, scope: !2)
!20 = !DILocation(line: 79, column: 11, scope: !2)
!21 = distinct !DISubprogram(name: "codegen_str_contains", linkageName: "codegen_str_contains", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !22)
!22 = !{!23, !24, !25, !26, !27, !28}
!23 = !DILocalVariable(name: "slen", scope: !21, file: !1, line: 85, type: !7)
!24 = !DILocalVariable(name: "sublen", scope: !21, file: !1, line: 86, type: !7)
!25 = !DILocalVariable(name: "i", scope: !21, file: !1, line: 88, type: !7)
!26 = !DILocalVariable(name: "limit", scope: !21, file: !1, line: 89, type: !7)
!27 = !DILocalVariable(name: "matched", scope: !21, file: !1, line: 91, type: !7)
!28 = !DILocalVariable(name: "j", scope: !21, file: !1, line: 92, type: !7)
!29 = !DILocation(line: 85, column: 5, scope: !21)
!30 = !DILocation(line: 85, scope: !21)
!31 = !DILocation(line: 86, column: 5, scope: !21)
!32 = !DILocation(line: 86, scope: !21)
!33 = !DILocation(line: 87, column: 24, scope: !21)
!34 = !DILocation(line: 88, column: 5, scope: !21)
!35 = !DILocation(line: 88, scope: !21)
!36 = !DILocation(line: 89, column: 5, scope: !21)
!37 = !DILocation(line: 89, scope: !21)
!38 = !DILocation(line: 90, column: 5, scope: !21)
!39 = !DILocation(line: 91, column: 9, scope: !21)
!40 = !DILocation(line: 91, scope: !21)
!41 = !DILocation(line: 92, column: 9, scope: !21)
!42 = !DILocation(line: 92, scope: !21)
!43 = !DILocation(line: 93, column: 9, scope: !21)
!44 = !DILocation(line: 104, column: 5, scope: !21)
!45 = !DILocation(line: 98, column: 19, scope: !21)
!46 = !DILocation(line: 95, column: 25, scope: !21)
!47 = !DILocation(line: 96, column: 19, scope: !21)
!48 = !DILocation(line: 101, column: 22, scope: !21)
!49 = !DILocation(line: 102, column: 11, scope: !21)
!50 = distinct !DISubprogram(name: "codegen_str_ends_with", linkageName: "codegen_str_ends_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53, !54, !55}
!52 = !DILocalVariable(name: "slen", scope: !50, file: !1, line: 108, type: !7)
!53 = !DILocalVariable(name: "suflen", scope: !50, file: !1, line: 109, type: !7)
!54 = !DILocalVariable(name: "i", scope: !50, file: !1, line: 111, type: !7)
!55 = !DILocalVariable(name: "start", scope: !50, file: !1, line: 112, type: !7)
!56 = !DILocation(line: 108, column: 5, scope: !50)
!57 = !DILocation(line: 108, scope: !50)
!58 = !DILocation(line: 109, column: 5, scope: !50)
!59 = !DILocation(line: 109, scope: !50)
!60 = !DILocation(line: 110, column: 24, scope: !50)
!61 = !DILocation(line: 111, column: 5, scope: !50)
!62 = !DILocation(line: 111, scope: !50)
!63 = !DILocation(line: 112, column: 5, scope: !50)
!64 = !DILocation(line: 112, scope: !50)
!65 = !DILocation(line: 113, column: 5, scope: !50)
!66 = !DILocation(line: 117, column: 5, scope: !50)
!67 = !DILocation(line: 114, column: 58, scope: !50)
!68 = !DILocation(line: 115, column: 11, scope: !50)
!69 = distinct !DISubprogram(name: "CodegenCtx.new", linkageName: "CodegenCtx.new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82}
!71 = !DILocalVariable(name: "ctx", scope: !69, file: !1, line: 235, type: !7)
!72 = !DILocalVariable(name: "m", scope: !69, file: !1, line: 236, type: !7)
!73 = !DILocalVariable(name: "tm", scope: !69, file: !1, line: 239, type: !7)
!74 = !DILocalVariable(name: "b", scope: !69, file: !1, line: 242, type: !7)
!75 = !DILocalVariable(name: "tflags", scope: !69, file: !1, line: 245, type: !7)
!76 = !DILocalVariable(name: "dib", scope: !69, file: !1, line: 258, type: !7)
!77 = !DILocalVariable(name: "dif", scope: !69, file: !1, line: 259, type: !7)
!78 = !DILocalVariable(name: "dicu", scope: !69, file: !1, line: 260, type: !7)
!79 = !DILocalVariable(name: "dt_i64", scope: !69, file: !1, line: 265, type: !7)
!80 = !DILocalVariable(name: "dt_f64", scope: !69, file: !1, line: 266, type: !7)
!81 = !DILocalVariable(name: "dt_bool", scope: !69, file: !1, line: 267, type: !7)
!82 = !DILocalVariable(name: "dt_ptr", scope: !69, file: !1, line: 268, type: !7)
!83 = !DILocation(line: 235, column: 9, scope: !69)
!84 = !DILocation(line: 235, scope: !69)
!85 = !DILocation(line: 236, column: 9, scope: !69)
!86 = !DILocation(line: 236, scope: !69)
!87 = !DILocation(line: 239, column: 9, scope: !69)
!88 = !DILocation(line: 239, scope: !69)
!89 = !DILocation(line: 242, column: 9, scope: !69)
!90 = !DILocation(line: 242, scope: !69)
!91 = !DILocation(line: 245, column: 9, scope: !69)
!92 = !DILocation(line: 245, scope: !69)
!93 = !DILocation(line: 246, column: 62, scope: !69)
!94 = !DILocation(line: 251, column: 69, scope: !69)
!95 = !DILocation(line: 247, column: 70, scope: !69)
!96 = !DILocation(line: 248, column: 71, scope: !69)
!97 = !DILocation(line: 249, column: 68, scope: !69)
!98 = !DILocation(line: 250, column: 68, scope: !69)
!99 = !DILocation(line: 253, column: 62, scope: !69)
!100 = !DILocation(line: 255, column: 64, scope: !69)
!101 = !DILocation(line: 258, column: 9, scope: !69)
!102 = !DILocation(line: 258, scope: !69)
!103 = !DILocation(line: 259, column: 9, scope: !69)
!104 = !DILocation(line: 259, scope: !69)
!105 = !DILocation(line: 260, column: 9, scope: !69)
!106 = !DILocation(line: 260, scope: !69)
!107 = !DILocation(line: 265, column: 9, scope: !69)
!108 = !DILocation(line: 265, scope: !69)
!109 = !DILocation(line: 266, column: 9, scope: !69)
!110 = !DILocation(line: 266, scope: !69)
!111 = !DILocation(line: 267, column: 9, scope: !69)
!112 = !DILocation(line: 267, scope: !69)
!113 = !DILocation(line: 268, column: 9, scope: !69)
!114 = !DILocation(line: 268, scope: !69)
!115 = !DILocation(line: 270, column: 9, scope: !69)
!116 = !DILocation(line: 254, column: 64, scope: !69)
!117 = distinct !DISubprogram(name: "CodegenCtx.set_debug_loc", linkageName: "CodegenCtx.set_debug_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !118)
!118 = !{!119}
!119 = !DILocalVariable(name: "loc", scope: !117, file: !1, line: 342, type: !7)
!120 = !DILocation(line: 342, column: 13, scope: !117)
!121 = !DILocation(line: 342, scope: !117)
!122 = distinct !DISubprogram(name: "CodegenCtx.clear_debug_loc", linkageName: "CodegenCtx.clear_debug_loc", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = distinct !DISubprogram(name: "CodegenCtx.emit_var_debug", linkageName: "CodegenCtx.emit_var_debug", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !126, !127}
!125 = !DILocalVariable(name: "di_var", scope: !123, file: !1, line: 360, type: !7)
!126 = !DILocalVariable(name: "loc", scope: !123, file: !1, line: 362, type: !7)
!127 = !DILocalVariable(name: "bb", scope: !123, file: !1, line: 363, type: !7)
!128 = !DILocation(line: 358, column: 36, scope: !123)
!129 = !DILocation(line: 359, column: 33, scope: !123)
!130 = !DILocation(line: 360, column: 9, scope: !123)
!131 = !DILocation(line: 360, scope: !123)
!132 = !DILocation(line: 361, column: 26, scope: !123)
!133 = !DILocation(line: 362, column: 9, scope: !123)
!134 = !DILocation(line: 362, scope: !123)
!135 = !DILocation(line: 363, column: 9, scope: !123)
!136 = !DILocation(line: 363, scope: !123)
!137 = distinct !DISubprogram(name: "CodegenCtx.finalize_debug", linkageName: "CodegenCtx.finalize_debug", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 372, column: 31, scope: !137)
!139 = distinct !DISubprogram(name: "CodegenCtx.dispose", linkageName: "CodegenCtx.dispose", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!140 = distinct !DISubprogram(name: "CodegenCtx.get_module", linkageName: "CodegenCtx.get_module", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!141 = !DILocation(line: 394, column: 9, scope: !140)
!142 = distinct !DISubprogram(name: "CodegenCtx.get_target_machine", linkageName: "CodegenCtx.get_target_machine", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 399, column: 9, scope: !142)
!144 = distinct !DISubprogram(name: "CodegenCtx.get_context", linkageName: "CodegenCtx.get_context", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 404, column: 9, scope: !144)
!146 = distinct !DISubprogram(name: "CodegenCtx.get_builder", linkageName: "CodegenCtx.get_builder", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!147 = !DILocation(line: 409, column: 9, scope: !146)
!148 = distinct !DISubprogram(name: "CodegenCtx.get_ptr_bits", linkageName: "CodegenCtx.get_ptr_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = !DILocation(line: 415, column: 9, scope: !148)
!150 = distinct !DISubprogram(name: "CodegenCtx.get_ty_size", linkageName: "CodegenCtx.get_ty_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !151)
!151 = !{!152}
!152 = !DILocalVariable(name: "bits", scope: !150, file: !1, line: 420, type: !7)
!153 = !DILocation(line: 420, column: 9, scope: !150)
!154 = !DILocation(line: 420, scope: !150)
!155 = !DILocation(line: 421, column: 25, scope: !150)
!156 = !DILocation(line: 422, column: 25, scope: !150)
!157 = !DILocation(line: 423, column: 9, scope: !150)
!158 = distinct !DISubprogram(name: "CodegenCtx.get_is_bare_metal", linkageName: "CodegenCtx.get_is_bare_metal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!159 = !DILocation(line: 429, column: 9, scope: !158)
!160 = distinct !DISubprogram(name: "CodegenCtx.get_is_avr", linkageName: "CodegenCtx.get_is_avr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!161 = !DILocation(line: 434, column: 9, scope: !160)
!162 = distinct !DISubprogram(name: "CodegenCtx.print_ir", linkageName: "CodegenCtx.print_ir", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!163 = !DILocation(line: 439, column: 9, scope: !162)
!164 = distinct !DISubprogram(name: "CodegenCtx.verify", linkageName: "CodegenCtx.verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166}
!166 = !DILocalVariable(name: "result", scope: !164, file: !1, line: 444, type: !7)
!167 = !DILocation(line: 444, column: 9, scope: !164)
!168 = !DILocation(line: 444, scope: !164)
!169 = !DILocation(line: 445, column: 9, scope: !164)
!170 = distinct !DISubprogram(name: "CodegenCtx.push_scope", linkageName: "CodegenCtx.push_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!171 = !DILocation(line: 453, column: 26, scope: !170)
!172 = distinct !DISubprogram(name: "CodegenCtx.pop_scope", linkageName: "CodegenCtx.pop_scope", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174}
!174 = !DILocalVariable(name: "i", scope: !172, file: !1, line: 458, type: !7)
!175 = !DILocation(line: 458, column: 9, scope: !172)
!176 = !DILocation(line: 458, scope: !172)
!177 = !DILocation(line: 459, column: 9, scope: !172)
!178 = !DILocation(line: 460, column: 15, scope: !172)
!179 = !DILocation(line: 470, column: 26, scope: !172)
!180 = !DILocation(line: 463, column: 32, scope: !172)
!181 = !DILocation(line: 464, column: 33, scope: !172)
!182 = !DILocation(line: 465, column: 36, scope: !172)
!183 = !DILocation(line: 466, column: 32, scope: !172)
!184 = !DILocation(line: 467, column: 32, scope: !172)
!185 = distinct !DISubprogram(name: "CodegenCtx.push_loop", linkageName: "CodegenCtx.push_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!186 = distinct !DISubprogram(name: "CodegenCtx.pop_loop", linkageName: "CodegenCtx.pop_loop", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !187)
!187 = !{!188}
!188 = !DILocalVariable(name: "n", scope: !186, file: !1, line: 481, type: !7)
!189 = !DILocation(line: 481, column: 9, scope: !186)
!190 = !DILocation(line: 481, scope: !186)
!191 = !DILocation(line: 483, column: 33, scope: !186)
!192 = !DILocation(line: 484, column: 32, scope: !186)
!193 = distinct !DISubprogram(name: "CodegenCtx.loop_break_bb", linkageName: "CodegenCtx.loop_break_bb", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195}
!195 = !DILocalVariable(name: "n", scope: !193, file: !1, line: 490, type: !7)
!196 = !DILocation(line: 490, column: 9, scope: !193)
!197 = !DILocation(line: 490, scope: !193)
!198 = !DILocation(line: 491, column: 21, scope: !193)
!199 = !DILocation(line: 492, column: 9, scope: !193)
!200 = distinct !DISubprogram(name: "CodegenCtx.loop_cont_bb", linkageName: "CodegenCtx.loop_cont_bb", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !201)
!201 = !{!202}
!202 = !DILocalVariable(name: "n", scope: !200, file: !1, line: 497, type: !7)
!203 = !DILocation(line: 497, column: 9, scope: !200)
!204 = !DILocation(line: 497, scope: !200)
!205 = !DILocation(line: 498, column: 21, scope: !200)
!206 = !DILocation(line: 499, column: 9, scope: !200)
!207 = distinct !DISubprogram(name: "CodegenCtx.define_sym", linkageName: "CodegenCtx.define_sym", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!208 = distinct !DISubprogram(name: "CodegenCtx.define_sym_typed", linkageName: "CodegenCtx.define_sym_typed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!209 = distinct !DISubprogram(name: "CodegenCtx.lookup_sym", linkageName: "CodegenCtx.lookup_sym", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !210)
!210 = !{!211}
!211 = !DILocalVariable(name: "i", scope: !209, file: !1, line: 523, type: !7)
!212 = !DILocation(line: 523, column: 9, scope: !209)
!213 = !DILocation(line: 523, scope: !209)
!214 = !DILocation(line: 524, column: 9, scope: !209)
!215 = !DILocation(line: 525, column: 15, scope: !209)
!216 = !DILocation(line: 530, column: 9, scope: !209)
!217 = !DILocation(line: 527, column: 17, scope: !209)
!218 = distinct !DISubprogram(name: "CodegenCtx.sym_needs_load", linkageName: "CodegenCtx.sym_needs_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !219)
!219 = !{!220}
!220 = !DILocalVariable(name: "i", scope: !218, file: !1, line: 535, type: !7)
!221 = !DILocation(line: 535, column: 9, scope: !218)
!222 = !DILocation(line: 535, scope: !218)
!223 = !DILocation(line: 536, column: 9, scope: !218)
!224 = !DILocation(line: 537, column: 15, scope: !218)
!225 = !DILocation(line: 542, column: 9, scope: !218)
!226 = !DILocation(line: 539, column: 17, scope: !218)
!227 = distinct !DISubprogram(name: "CodegenCtx.lookup_sym_type", linkageName: "CodegenCtx.lookup_sym_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !228)
!228 = !{!229}
!229 = !DILocalVariable(name: "i", scope: !227, file: !1, line: 547, type: !7)
!230 = !DILocation(line: 547, column: 9, scope: !227)
!231 = !DILocation(line: 547, scope: !227)
!232 = !DILocation(line: 548, column: 9, scope: !227)
!233 = !DILocation(line: 549, column: 15, scope: !227)
!234 = !DILocation(line: 554, column: 9, scope: !227)
!235 = !DILocation(line: 551, column: 17, scope: !227)
!236 = distinct !DISubprogram(name: "CodegenCtx.register_fn_ret_type", linkageName: "CodegenCtx.register_fn_ret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!237 = distinct !DISubprogram(name: "CodegenCtx.lookup_fn_ret_type", linkageName: "CodegenCtx.lookup_fn_ret_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !238)
!238 = !{!239}
!239 = !DILocalVariable(name: "i", scope: !237, file: !1, line: 565, type: !7)
!240 = !DILocation(line: 565, column: 9, scope: !237)
!241 = !DILocation(line: 565, scope: !237)
!242 = !DILocation(line: 566, column: 9, scope: !237)
!243 = !DILocation(line: 567, column: 15, scope: !237)
!244 = !DILocation(line: 572, column: 9, scope: !237)
!245 = !DILocation(line: 569, column: 17, scope: !237)
!246 = distinct !DISubprogram(name: "CodegenCtx.register_trait_method", linkageName: "CodegenCtx.register_trait_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!247 = distinct !DISubprogram(name: "CodegenCtx.lookup_trait_method_count", linkageName: "CodegenCtx.lookup_trait_method_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !248)
!248 = !{!249, !250}
!249 = !DILocalVariable(name: "count", scope: !247, file: !1, line: 588, type: !7)
!250 = !DILocalVariable(name: "i", scope: !247, file: !1, line: 589, type: !7)
!251 = !DILocation(line: 588, column: 9, scope: !247)
!252 = !DILocation(line: 588, scope: !247)
!253 = !DILocation(line: 589, column: 9, scope: !247)
!254 = !DILocation(line: 589, scope: !247)
!255 = !DILocation(line: 590, column: 9, scope: !247)
!256 = !DILocation(line: 591, column: 15, scope: !247)
!257 = !DILocation(line: 596, column: 9, scope: !247)
!258 = !DILocation(line: 593, column: 23, scope: !247)
!259 = distinct !DISubprogram(name: "CodegenCtx.has_trait_method", linkageName: "CodegenCtx.has_trait_method", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !260)
!260 = !{!261}
!261 = !DILocalVariable(name: "i", scope: !259, file: !1, line: 601, type: !7)
!262 = !DILocation(line: 601, column: 9, scope: !259)
!263 = !DILocation(line: 601, scope: !259)
!264 = !DILocation(line: 602, column: 9, scope: !259)
!265 = !DILocation(line: 603, column: 15, scope: !259)
!266 = !DILocation(line: 608, column: 9, scope: !259)
!267 = !DILocation(line: 605, column: 17, scope: !259)
!268 = distinct !DISubprogram(name: "CodegenCtx.push_defer", linkageName: "CodegenCtx.push_defer", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!269 = distinct !DISubprogram(name: "CodegenCtx.clear_defers", linkageName: "CodegenCtx.clear_defers", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!270 = !DILocation(line: 625, column: 30, scope: !269)
!271 = !DILocation(line: 626, column: 32, scope: !269)
!272 = !DILocation(line: 627, column: 31, scope: !269)
!273 = !DILocation(line: 628, column: 32, scope: !269)
!274 = distinct !DISubprogram(name: "CodegenCtx.resolve_type_name", linkageName: "CodegenCtx.resolve_type_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!275 = !DILocation(line: 637, column: 29, scope: !274)
!276 = !DILocation(line: 638, column: 29, scope: !274)
!277 = !DILocation(line: 639, column: 27, scope: !274)
!278 = !DILocation(line: 640, column: 27, scope: !274)
!279 = !DILocation(line: 641, column: 28, scope: !274)
!280 = !DILocation(line: 642, column: 28, scope: !274)
!281 = !DILocation(line: 643, column: 28, scope: !274)
!282 = !DILocation(line: 644, column: 28, scope: !274)
!283 = !DILocation(line: 645, column: 28, scope: !274)
!284 = !DILocation(line: 646, column: 28, scope: !274)
!285 = !DILocation(line: 647, column: 28, scope: !274)
!286 = !DILocation(line: 648, column: 28, scope: !274)
!287 = !DILocation(line: 649, column: 31, scope: !274)
!288 = !DILocation(line: 650, column: 29, scope: !274)
!289 = !DILocation(line: 652, column: 9, scope: !274)
!290 = distinct !DISubprogram(name: "CodegenCtx.resolve_type_expr", linkageName: "CodegenCtx.resolve_type_expr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!291 = !DILocation(line: 666, column: 33, scope: !290)
!292 = !DILocation(line: 668, column: 9, scope: !290)
!293 = !DILocation(line: 659, column: 17, scope: !290)
!294 = !DILocation(line: 661, column: 34, scope: !290)
!295 = !DILocation(line: 662, column: 36, scope: !290)
!296 = !DILocation(line: 663, column: 36, scope: !290)
!297 = !DILocation(line: 664, column: 35, scope: !290)
!298 = !DILocation(line: 665, column: 38, scope: !290)
!299 = distinct !DISubprogram(name: "CodegenCtx.error", linkageName: "CodegenCtx.error", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!300 = !DILocation(line: 674, column: 21, scope: !299)
!301 = distinct !DISubprogram(name: "CodegenCtx.register_enum_tag", linkageName: "CodegenCtx.register_enum_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!302 = distinct !DISubprogram(name: "CodegenCtx.register_enum_payload", linkageName: "CodegenCtx.register_enum_payload", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!303 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_tag", linkageName: "CodegenCtx.lookup_enum_tag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !304)
!304 = !{!305}
!305 = !DILocalVariable(name: "i", scope: !303, file: !1, line: 697, type: !7)
!306 = !DILocation(line: 697, column: 9, scope: !303)
!307 = !DILocation(line: 697, scope: !303)
!308 = !DILocation(line: 698, column: 9, scope: !303)
!309 = !DILocation(line: 699, column: 15, scope: !303)
!310 = !DILocation(line: 704, column: 9, scope: !303)
!311 = !DILocation(line: 701, column: 17, scope: !303)
!312 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_payload_type", linkageName: "CodegenCtx.lookup_enum_payload_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !313)
!313 = !{!314}
!314 = !DILocalVariable(name: "i", scope: !312, file: !1, line: 709, type: !7)
!315 = !DILocation(line: 709, column: 9, scope: !312)
!316 = !DILocation(line: 709, scope: !312)
!317 = !DILocation(line: 710, column: 9, scope: !312)
!318 = !DILocation(line: 711, column: 15, scope: !312)
!319 = !DILocation(line: 716, column: 9, scope: !312)
!320 = !DILocation(line: 713, column: 17, scope: !312)
!321 = distinct !DISubprogram(name: "CodegenCtx.register_struct_field", linkageName: "CodegenCtx.register_struct_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!322 = distinct !DISubprogram(name: "CodegenCtx.register_struct_count", linkageName: "CodegenCtx.register_struct_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!323 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_index", linkageName: "CodegenCtx.lookup_struct_field_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !324)
!324 = !{!325}
!325 = !DILocalVariable(name: "i", scope: !323, file: !1, line: 737, type: !7)
!326 = !DILocation(line: 737, column: 9, scope: !323)
!327 = !DILocation(line: 737, scope: !323)
!328 = !DILocation(line: 738, column: 9, scope: !323)
!329 = !DILocation(line: 739, column: 15, scope: !323)
!330 = !DILocation(line: 744, column: 9, scope: !323)
!331 = !DILocation(line: 741, column: 17, scope: !323)
!332 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_type", linkageName: "CodegenCtx.lookup_struct_field_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !333)
!333 = !{!334}
!334 = !DILocalVariable(name: "i", scope: !332, file: !1, line: 748, type: !7)
!335 = !DILocation(line: 748, column: 9, scope: !332)
!336 = !DILocation(line: 748, scope: !332)
!337 = !DILocation(line: 749, column: 9, scope: !332)
!338 = !DILocation(line: 750, column: 15, scope: !332)
!339 = !DILocation(line: 755, column: 9, scope: !332)
!340 = !DILocation(line: 752, column: 17, scope: !332)
!341 = distinct !DISubprogram(name: "CodegenCtx.resolve_vela_to_llvm_type", linkageName: "CodegenCtx.resolve_vela_to_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!342 = !DILocation(line: 759, column: 29, scope: !341)
!343 = !DILocation(line: 760, column: 29, scope: !341)
!344 = !DILocation(line: 761, column: 61, scope: !341)
!345 = !DILocation(line: 762, column: 45, scope: !341)
!346 = !DILocation(line: 763, column: 45, scope: !341)
!347 = !DILocation(line: 764, column: 45, scope: !341)
!348 = !DILocation(line: 765, column: 28, scope: !341)
!349 = !DILocation(line: 766, column: 28, scope: !341)
!350 = !DILocation(line: 767, column: 71, scope: !341)
!351 = !DILocation(line: 768, column: 46, scope: !341)
!352 = !DILocation(line: 771, column: 41, scope: !341)
!353 = !DILocation(line: 773, column: 55, scope: !341)
!354 = !DILocation(line: 774, column: 52, scope: !341)
!355 = !DILocation(line: 775, column: 9, scope: !341)
!356 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_field_count", linkageName: "CodegenCtx.lookup_struct_field_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !357)
!357 = !{!358}
!358 = !DILocalVariable(name: "i", scope: !356, file: !1, line: 802, type: !7)
!359 = !DILocation(line: 797, column: 9, scope: !360)
!360 = distinct !DISubprogram(name: "CodegenCtx.lookup_fn_type", linkageName: "CodegenCtx.lookup_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !361)
!361 = !{!362}
!362 = !DILocalVariable(name: "i", scope: !360, file: !1, line: 790, type: !7)
!363 = !DILocation(line: 802, column: 9, scope: !356)
!364 = !DILocation(line: 802, scope: !356)
!365 = !DILocation(line: 803, column: 9, scope: !356)
!366 = !DILocation(line: 804, column: 15, scope: !356)
!367 = !DILocation(line: 809, column: 9, scope: !356)
!368 = !DILocation(line: 806, column: 17, scope: !356)
!369 = distinct !DISubprogram(name: "CodegenCtx.lookup_enum_llvm_type", linkageName: "CodegenCtx.lookup_enum_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !370)
!370 = !{!371}
!371 = !DILocalVariable(name: "i", scope: !369, file: !1, line: 834, type: !7)
!372 = !DILocation(line: 825, column: 9, scope: !373)
!373 = distinct !DISubprogram(name: "CodegenCtx.lookup_struct_llvm_type", linkageName: "CodegenCtx.lookup_struct_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !374)
!374 = !{!375}
!375 = !DILocalVariable(name: "i", scope: !373, file: !1, line: 818, type: !7)
!376 = !DILocation(line: 834, column: 9, scope: !369)
!377 = !DILocation(line: 834, scope: !369)
!378 = !DILocation(line: 835, column: 9, scope: !369)
!379 = !DILocation(line: 836, column: 15, scope: !369)
!380 = !DILocation(line: 841, column: 9, scope: !369)
!381 = !DILocation(line: 838, column: 17, scope: !369)
!382 = distinct !DISubprogram(name: "CodegenCtx.resolve_fn_ret_llvm_type", linkageName: "CodegenCtx.resolve_fn_ret_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !383)
!383 = !{!384}
!384 = !DILocalVariable(name: "ret_type", scope: !382, file: !1, line: 778, type: !7)
!385 = !DILocation(line: 778, column: 9, scope: !382)
!386 = !DILocation(line: 778, scope: !382)
!387 = !DILocation(line: 779, column: 29, scope: !382)
!388 = !DILocation(line: 780, column: 9, scope: !382)
!389 = distinct !DISubprogram(name: "CodegenCtx.register_fn_type", linkageName: "CodegenCtx.register_fn_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!390 = !DILocation(line: 790, column: 9, scope: !360)
!391 = !DILocation(line: 790, scope: !360)
!392 = !DILocation(line: 791, column: 9, scope: !360)
!393 = !DILocation(line: 792, column: 15, scope: !360)
!394 = !DILocation(line: 794, column: 17, scope: !360)
!395 = distinct !DISubprogram(name: "CodegenCtx.register_struct_llvm_type", linkageName: "CodegenCtx.register_struct_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!396 = !DILocation(line: 818, column: 9, scope: !373)
!397 = !DILocation(line: 818, scope: !373)
!398 = !DILocation(line: 819, column: 9, scope: !373)
!399 = !DILocation(line: 820, column: 15, scope: !373)
!400 = !DILocation(line: 822, column: 17, scope: !373)
!401 = distinct !DISubprogram(name: "CodegenCtx.register_enum_llvm_type", linkageName: "CodegenCtx.register_enum_llvm_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!402 = distinct !DISubprogram(name: "CodegenCtx.enum_type_has_payload", linkageName: "CodegenCtx.enum_type_has_payload", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !403)
!403 = !{!404}
!404 = !DILocalVariable(name: "i", scope: !402, file: !1, line: 845, type: !7)
!405 = !DILocation(line: 845, column: 9, scope: !402)
!406 = !DILocation(line: 845, scope: !402)
!407 = !DILocation(line: 846, column: 9, scope: !402)
!408 = !DILocation(line: 847, column: 15, scope: !402)
!409 = !DILocation(line: 852, column: 9, scope: !402)
!410 = !DILocation(line: 849, column: 17, scope: !402)
!411 = distinct !DISubprogram(name: "CodegenCtx.pre_register_payload_enum_types", linkageName: "CodegenCtx.pre_register_payload_enum_types", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !412)
!412 = !{!413, !414, !415, !416, !417}
!413 = !DILocalVariable(name: "i", scope: !411, file: !1, line: 859, type: !7)
!414 = !DILocalVariable(name: "n", scope: !411, file: !1, line: 860, type: !7)
!415 = !DILocalVariable(name: "etypes", scope: !411, file: !1, line: 861, type: !7)
!416 = !DILocalVariable(name: "tn", scope: !411, file: !1, line: 865, type: !7)
!417 = !DILocalVariable(name: "et", scope: !411, file: !1, line: 867, type: !7)
!418 = !DILocation(line: 858, column: 34, scope: !411)
!419 = !DILocation(line: 859, column: 9, scope: !411)
!420 = !DILocation(line: 859, scope: !411)
!421 = !DILocation(line: 860, column: 9, scope: !411)
!422 = !DILocation(line: 860, scope: !411)
!423 = !DILocation(line: 861, column: 9, scope: !411)
!424 = !DILocation(line: 861, scope: !411)
!425 = !DILocation(line: 864, column: 9, scope: !411)
!426 = !DILocation(line: 865, column: 13, scope: !411)
!427 = !DILocation(line: 865, scope: !411)
!428 = !DILocation(line: 870, column: 15, scope: !411)
!429 = !DILocation(line: 867, column: 17, scope: !411)
!430 = !DILocation(line: 867, scope: !411)
!431 = distinct !DISubprogram(name: "codegen_target_is_avr", linkageName: "codegen_target_is_avr", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!432 = !DILocation(line: 880, column: 5, scope: !431)
!433 = distinct !DISubprogram(name: "codegen_target_is_bare_metal", linkageName: "codegen_target_is_bare_metal", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!434 = !DILocation(line: 884, column: 5, scope: !433)
!435 = distinct !DISubprogram(name: "codegen_target_ptr_bits", linkageName: "codegen_target_ptr_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!436 = !DILocation(line: 888, column: 5, scope: !435)
!437 = distinct !DISubprogram(name: "codegen_target_ty_size", linkageName: "codegen_target_ty_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !438)
!438 = !{!439}
!439 = !DILocalVariable(name: "bits", scope: !437, file: !1, line: 893, type: !7)
!440 = !DILocation(line: 893, column: 5, scope: !437)
!441 = !DILocation(line: 893, scope: !437)
!442 = !DILocation(line: 894, column: 21, scope: !437)
!443 = !DILocation(line: 895, column: 21, scope: !437)
!444 = !DILocation(line: 896, column: 5, scope: !437)
!445 = distinct !DISubprogram(name: "codegen_file", linkageName: "codegen_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !446)
!446 = !{!447, !448, !449, !450, !451}
!447 = !DILocalVariable(name: "ctx", scope: !445, file: !1, line: 906, type: !7)
!448 = !DILocalVariable(name: "decls", scope: !445, file: !1, line: 907, type: !7)
!449 = !DILocalVariable(name: "n", scope: !445, file: !1, line: 908, type: !7)
!450 = !DILocalVariable(name: "decl", scope: !445, file: !1, line: 911, type: !7)
!451 = !DILocalVariable(name: "decl", scope: !445, file: !1, line: 929, type: !7)
!452 = !DILocation(line: 906, column: 5, scope: !445)
!453 = !DILocation(line: 906, scope: !445)
!454 = !DILocation(line: 907, column: 5, scope: !445)
!455 = !DILocation(line: 907, scope: !445)
!456 = !DILocation(line: 908, column: 5, scope: !445)
!457 = !DILocation(line: 908, scope: !445)
!458 = !DILocation(line: 910, column: 5, scope: !445)
!459 = !DILocation(line: 911, column: 9, scope: !445)
!460 = !DILocation(line: 911, scope: !445)
!461 = !DILocation(line: 928, column: 5, scope: !445)
!462 = !DILocation(line: 929, column: 9, scope: !445)
!463 = !DILocation(line: 929, scope: !445)
!464 = !DILocation(line: 932, column: 5, scope: !445)
!465 = distinct !DISubprogram(name: "codegen_decls", linkageName: "codegen_decls", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !466)
!466 = !{!467, !468, !469}
!467 = !DILocalVariable(name: "n", scope: !465, file: !1, line: 938, type: !7)
!468 = !DILocalVariable(name: "decl", scope: !465, file: !1, line: 941, type: !7)
!469 = !DILocalVariable(name: "decl", scope: !465, file: !1, line: 959, type: !7)
!470 = !DILocation(line: 938, column: 5, scope: !465)
!471 = !DILocation(line: 938, scope: !465)
!472 = !DILocation(line: 940, column: 5, scope: !465)
!473 = !DILocation(line: 941, column: 9, scope: !465)
!474 = !DILocation(line: 941, scope: !465)
!475 = !DILocation(line: 958, column: 5, scope: !465)
!476 = !DILocation(line: 959, column: 9, scope: !465)
!477 = !DILocation(line: 959, scope: !465)

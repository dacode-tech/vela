; ModuleID = 'bootstrap/stage2/src/codegen/ffi_capabilities.vl'
source_filename = "bootstrap/stage2/src/codegen/ffi_capabilities.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"capabilities:\00" }>
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"onv=trap\00" }>
@.vstr.4 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.5 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"SandboxViolation\00" }>
@.vstr.6 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.9 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.10 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.11 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.13 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.14 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.15 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"f64\00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"usize\00" }>
@.vstr.17 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"isize\00" }>
@.vstr.18 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"Result\00" }>
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.24 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.25 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@__CAPS_INITED = global i64 0
@__caps_trap_fn_names = global i64 0
@__caps_trap_inner_names = global i64 0
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [63 x i8] }> <{ i64 62, [63 x i8] c"trap-mode foreign fn must return Result<T, SandboxViolation>: \00" }>
@.vstr.28 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"trap-mode foreign fn \00" }>
@.vstr.29 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c" inner type must be a scalar (i8..i64, u8..u64, bool, f64, raw ptr)\00" }>
@.vstr.30 = internal constant <{ i64, [63 x i8] }> <{ i64 62, [63 x i8] c"trap-mode foreign fn must return Result<T, SandboxViolation>: \00" }>
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.33 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c"vela: capabilities trap-mode FFI not yet supported with --typed-abi\00" }>
@.vstr.34 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"__vela_sigsys_check_violation\00" }>
@.vstr.35 = internal constant <{ i64, [62 x i8] }> <{ i64 61, [62 x i8] c"capabilities trap-mode FFI not yet supported with --typed-abi\00" }>
@.vstr.36 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"capabilities trap: missing foreign fn: \00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.38 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"caps.r.trunc32\00" }>
@.vstr.39 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"caps.r.sext32\00" }>
@.vstr.40 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.41 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"caps.r.trunc16\00" }>
@.vstr.42 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"caps.r.sext16\00" }>
@.vstr.43 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.44 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"caps.r.trunc8\00" }>
@.vstr.45 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"caps.r.sext8\00" }>
@.vstr.46 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"isize\00" }>
@.vstr.47 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"caps.r.trunci\00" }>
@.vstr.48 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"caps.r.sexti\00" }>
@.vstr.49 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"caps.nr\00" }>
@.vstr.50 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"caps.is_ok\00" }>
@.vstr.51 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"caps.ok\00" }>
@.vstr.52 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"caps.err\00" }>
@.vstr.53 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"caps.done\00" }>
@.vstr.54 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"caps.ok.sh\00" }>
@.vstr.55 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"caps.sv\00" }>
@.vstr.56 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"caps.sv.nr\00" }>
@.vstr.57 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"caps.sv.kind\00" }>
@.vstr.58 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"caps.sv.int\00" }>
@.vstr.59 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"caps.err.sh\00" }>
@.vstr.60 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"caps.err.enc\00" }>
@.vstr.61 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"caps.result\00" }>

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMBuildAlloca(i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, i64)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

declare i64 @LLVMBuildPhi(i64, i64, i64)

declare i64 @LLVMBuildShl(i64, i64, i64, i64)

declare i64 @LLVMBuildOr(i64, i64, i64, i64)

declare i64 @LLVMBuildZExt(i64, i64, i64, i64)

declare i64 @LLVMBuildSExt(i64, i64, i64, i64)

declare i64 @LLVMBuildTrunc(i64, i64, i64, i64)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, i64)

declare i64 @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @vela_phi_add_incoming2(i64, i64, i64, i64, i64)

declare i64 @vela_make_named_struct_typed(i64, i64, i64, i64)

declare i64 @vela_build_struct_gep(i64, i64, i64, i64, i64)

declare i64 @LLVMBuildMalloc(i64, i64, i64)

declare i64 @vela_make_struct_type_i64(i64, i64)

declare i64 @__libc_exit(i64)

declare i64 @eprintln(i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @codegen_target_ptr_bits(i64)

declare i64 @codegen_expr(i64, i64)

declare i64 @call_with_actual_fn_type(i64, i64, i64, i64, i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @strlen(i64)

declare i64 @byte_at(i64, i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @abi_is_typed()

define internal i64 @__cgi_caps_str_eq(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !9, !tbaa !10
  %call = call i64 @strlen(i64 %a1), !dbg !9
  %an = alloca i64, align 8, !dbg !9
  store i64 %call, ptr %an, align 8, !dbg !9
    #dbg_declare(ptr %an, !6, !DIExpression(), !14)
  %b2 = load i64, ptr %b, align 8, !dbg !9, !tbaa !10
  %call3 = call i64 @strlen(i64 %b2), !dbg !9
  %ne = icmp ne i64 %call, %call3, !dbg !9
  %ne.i64 = zext i1 %ne to i64, !dbg !9
  %cond = trunc i64 %ne.i64 to i1, !dbg !9
  br i1 %cond, label %then, label %else, !dbg !9

then:                                             ; preds = %entry
  ret i64 0, !dbg !15

else:                                             ; preds = %entry
  br label %merge, !dbg !15

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !16
  store i64 0, ptr %i, align 8, !dbg !16, !tbaa !10
    #dbg_declare(ptr %i, !8, !DIExpression(), !17)
  br label %while.cond, !dbg !18

while.cond:                                       ; preds = %merge17, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !18, !tbaa !10
  %lt = icmp slt i64 %i4, %call, !dbg !18
  %lt.i64 = zext i1 %lt to i64, !dbg !18
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !18
  br i1 %cond5, label %while.body, label %while.end, !dbg !18

while.body:                                       ; preds = %while.cond
  %a6 = load i64, ptr %a, align 8, !dbg !18, !tbaa !10
  %i7 = load i64, ptr %i, align 8, !dbg !18, !tbaa !10
  %call8 = call i64 @byte_at(i64 %a6, i64 %i7), !dbg !18
  %b9 = load i64, ptr %b, align 8, !dbg !18, !tbaa !10
  %i10 = load i64, ptr %i, align 8, !dbg !18, !tbaa !10
  %call11 = call i64 @byte_at(i64 %b9, i64 %i10), !dbg !18
  %ne12 = icmp ne i64 %call8, %call11, !dbg !18
  %ne.i6413 = zext i1 %ne12 to i64, !dbg !18
  %cond14 = trunc i64 %ne.i6413 to i1, !dbg !18
  br i1 %cond14, label %then15, label %else16, !dbg !18

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !19

then15:                                           ; preds = %while.body
  ret i64 0, !dbg !20

else16:                                           ; preds = %while.body
  br label %merge17, !dbg !20

merge17:                                          ; preds = %else16
  %i18 = load i64, ptr %i, align 8, !dbg !21, !tbaa !10
  %add = add i64 %i18, 1, !dbg !21
  store i64 %add, ptr %i, align 8, !dbg !21, !tbaa !10
  br label %while.cond, !dbg !21
}

define internal i64 @__cgi_caps_starts_with(i64 %0, i64 %1) !dbg !22 {
entry:
  %s = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %s, align 8, !dbg !19
  %prefix = alloca i64, align 8, !dbg !19
  store i64 %1, ptr %prefix, align 8, !dbg !19
  %s1 = load i64, ptr %s, align 8, !dbg !27, !tbaa !10
  %call = call i64 @strlen(i64 %s1), !dbg !27
  %sn = alloca i64, align 8, !dbg !27
  store i64 %call, ptr %sn, align 8, !dbg !27
    #dbg_declare(ptr %sn, !24, !DIExpression(), !28)
  %prefix2 = load i64, ptr %prefix, align 8, !dbg !29, !tbaa !10
  %call3 = call i64 @strlen(i64 %prefix2), !dbg !29
  %pn = alloca i64, align 8, !dbg !29
  store i64 %call3, ptr %pn, align 8, !dbg !29
    #dbg_declare(ptr %pn, !25, !DIExpression(), !30)
  %gt = icmp sgt i64 %call3, %call, !dbg !29
  %gt.i64 = zext i1 %gt to i64, !dbg !29
  %cond = trunc i64 %gt.i64 to i1, !dbg !29
  br i1 %cond, label %then, label %else, !dbg !29

then:                                             ; preds = %entry
  ret i64 0, !dbg !31

else:                                             ; preds = %entry
  br label %merge, !dbg !31

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !32
  store i64 0, ptr %i, align 8, !dbg !32, !tbaa !10
    #dbg_declare(ptr %i, !26, !DIExpression(), !33)
  br label %while.cond, !dbg !34

while.cond:                                       ; preds = %merge15, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !34, !tbaa !10
  %lt = icmp slt i64 %i4, %call3, !dbg !34
  %lt.i64 = zext i1 %lt to i64, !dbg !34
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !34
  br i1 %cond5, label %while.body, label %while.end, !dbg !34

while.body:                                       ; preds = %while.cond
  %s6 = load i64, ptr %s, align 8, !dbg !34, !tbaa !10
  %i7 = load i64, ptr %i, align 8, !dbg !34, !tbaa !10
  %call8 = call i64 @byte_at(i64 %s6, i64 %i7), !dbg !34
  %prefix9 = load i64, ptr %prefix, align 8, !dbg !34, !tbaa !10
  %i10 = load i64, ptr %i, align 8, !dbg !34, !tbaa !10
  %call11 = call i64 @byte_at(i64 %prefix9, i64 %i10), !dbg !34
  %ne = icmp ne i64 %call8, %call11, !dbg !34
  %ne.i64 = zext i1 %ne to i64, !dbg !34
  %cond12 = trunc i64 %ne.i64 to i1, !dbg !34
  br i1 %cond12, label %then13, label %else14, !dbg !34

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !35

then13:                                           ; preds = %while.body
  ret i64 0, !dbg !36

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !36

merge15:                                          ; preds = %else14
  %i16 = load i64, ptr %i, align 8, !dbg !37, !tbaa !10
  %add = add i64 %i16, 1, !dbg !37
  store i64 %add, ptr %i, align 8, !dbg !37, !tbaa !10
  br label %while.cond, !dbg !37
}

define internal i64 @__cgi_caps_match_lit(i64 %0, i64 %1, i64 %2) !dbg !38 {
entry:
  %s = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %s, align 8, !dbg !35
  %start = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %start, align 8, !dbg !35
  %lit = alloca i64, align 8, !dbg !35
  store i64 %2, ptr %lit, align 8, !dbg !35
  %s1 = load i64, ptr %s, align 8, !dbg !43, !tbaa !10
  %call = call i64 @strlen(i64 %s1), !dbg !43
  %sn = alloca i64, align 8, !dbg !43
  store i64 %call, ptr %sn, align 8, !dbg !43
    #dbg_declare(ptr %sn, !40, !DIExpression(), !44)
  %lit2 = load i64, ptr %lit, align 8, !dbg !45, !tbaa !10
  %call3 = call i64 @strlen(i64 %lit2), !dbg !45
  %ln = alloca i64, align 8, !dbg !45
  store i64 %call3, ptr %ln, align 8, !dbg !45
    #dbg_declare(ptr %ln, !41, !DIExpression(), !46)
  %start4 = load i64, ptr %start, align 8, !dbg !45, !tbaa !10
  %add = add i64 %start4, %call3, !dbg !45
  %gt = icmp sgt i64 %add, %call, !dbg !45
  %gt.i64 = zext i1 %gt to i64, !dbg !45
  %cond = trunc i64 %gt.i64 to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  ret i64 0, !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !48
  store i64 0, ptr %i, align 8, !dbg !48, !tbaa !10
    #dbg_declare(ptr %i, !42, !DIExpression(), !49)
  br label %while.cond, !dbg !50

while.cond:                                       ; preds = %merge18, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !50, !tbaa !10
  %lt = icmp slt i64 %i5, %call3, !dbg !50
  %lt.i64 = zext i1 %lt to i64, !dbg !50
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !50
  br i1 %cond6, label %while.body, label %while.end, !dbg !50

while.body:                                       ; preds = %while.cond
  %s7 = load i64, ptr %s, align 8, !dbg !50, !tbaa !10
  %start8 = load i64, ptr %start, align 8, !dbg !50, !tbaa !10
  %i9 = load i64, ptr %i, align 8, !dbg !50, !tbaa !10
  %add10 = add i64 %start8, %i9, !dbg !50
  %call11 = call i64 @byte_at(i64 %s7, i64 %add10), !dbg !50
  %lit12 = load i64, ptr %lit, align 8, !dbg !50, !tbaa !10
  %i13 = load i64, ptr %i, align 8, !dbg !50, !tbaa !10
  %call14 = call i64 @byte_at(i64 %lit12, i64 %i13), !dbg !50
  %ne = icmp ne i64 %call11, %call14, !dbg !50
  %ne.i64 = zext i1 %ne to i64, !dbg !50
  %cond15 = trunc i64 %ne.i64 to i1, !dbg !50
  br i1 %cond15, label %then16, label %else17, !dbg !50

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !51

then16:                                           ; preds = %while.body
  ret i64 0, !dbg !52

else17:                                           ; preds = %while.body
  br label %merge18, !dbg !52

merge18:                                          ; preds = %else17
  %i19 = load i64, ptr %i, align 8, !dbg !53, !tbaa !10
  %add20 = add i64 %i19, 1, !dbg !53
  store i64 %add20, ptr %i, align 8, !dbg !53, !tbaa !10
  br label %while.cond, !dbg !53
}

define internal i64 @__cgi_caps_find_semi(i64 %0, i64 %1) !dbg !54 {
entry:
  %s = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %s, align 8, !dbg !51
  %start = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %start, align 8, !dbg !51
  %s1 = load i64, ptr %s, align 8, !dbg !58, !tbaa !10
  %call = call i64 @strlen(i64 %s1), !dbg !58
  %sn = alloca i64, align 8, !dbg !58
  store i64 %call, ptr %sn, align 8, !dbg !58
    #dbg_declare(ptr %sn, !56, !DIExpression(), !59)
  %i = alloca i64, align 8, !dbg !60
  %start2 = load i64, ptr %start, align 8, !dbg !60, !tbaa !10
  store i64 %start2, ptr %i, align 8, !dbg !60, !tbaa !10
    #dbg_declare(ptr %i, !57, !DIExpression(), !61)
  br label %while.cond, !dbg !62

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !62, !tbaa !10
  %lt = icmp slt i64 %i3, %call, !dbg !62
  %lt.i64 = zext i1 %lt to i64, !dbg !62
  %cond = trunc i64 %lt.i64 to i1, !dbg !62
  br i1 %cond, label %while.body, label %while.end, !dbg !62

while.body:                                       ; preds = %while.cond
  %s4 = load i64, ptr %s, align 8, !dbg !62, !tbaa !10
  %i5 = load i64, ptr %i, align 8, !dbg !62, !tbaa !10
  %call6 = call i64 @byte_at(i64 %s4, i64 %i5), !dbg !62
  %eq = icmp eq i64 %call6, 59, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond7, label %then, label %else, !dbg !62

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !63

then:                                             ; preds = %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !64, !tbaa !10
  ret i64 %i8, !dbg !64

else:                                             ; preds = %while.body
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %i9 = load i64, ptr %i, align 8, !dbg !65, !tbaa !10
  %add = add i64 %i9, 1, !dbg !65
  store i64 %add, ptr %i, align 8, !dbg !65, !tbaa !10
  br label %while.cond, !dbg !65
}

define internal i64 @__cgi_caps_find_annot(i64 %0) !dbg !66 {
entry:
  %fb = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %fb, align 8, !dbg !63
  %fb1 = load i64, ptr %fb, align 8, !dbg !72, !tbaa !10
  %call = call i64 @ForeignBlockDecl.__field_get_annotations(i64 %fb1), !dbg !72
  %annots = alloca i64, align 8, !dbg !72
  store i64 %call, ptr %annots, align 8, !dbg !72
    #dbg_declare(ptr %annots, !68, !DIExpression(), !73)
  %call2 = call i64 @List.len(i64 %call), !dbg !74
  %n = alloca i64, align 8, !dbg !74
  store i64 %call2, ptr %n, align 8, !dbg !74
    #dbg_declare(ptr %n, !69, !DIExpression(), !75)
  %i = alloca i64, align 8, !dbg !76
  store i64 0, ptr %i, align 8, !dbg !76, !tbaa !10
    #dbg_declare(ptr %i, !70, !DIExpression(), !77)
  br label %while.cond, !dbg !78

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !78, !tbaa !10
  %lt = icmp slt i64 %i3, %call2, !dbg !78
  %lt.i64 = zext i1 %lt to i64, !dbg !78
  %cond = trunc i64 %lt.i64 to i1, !dbg !78
  br i1 %cond, label %while.body, label %while.end, !dbg !78

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !79, !tbaa !10
  %idx = call i64 @List.__index(i64 %call, i64 %i4), !dbg !79
  %a = alloca i64, align 8, !dbg !79
  store i64 %idx, ptr %a, align 8, !dbg !79
    #dbg_declare(ptr %a, !71, !DIExpression(), !80)
  %call5 = call i64 @__cgi_caps_starts_with(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !79
  %cond6 = trunc i64 %call5 to i1, !dbg !79
  br i1 %cond6, label %then, label %else, !dbg !79

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !81

then:                                             ; preds = %while.body
  ret i64 %idx, !dbg !82

else:                                             ; preds = %while.body
  br label %merge, !dbg !82

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !83, !tbaa !10
  %add = add i64 %i7, 1, !dbg !83
  store i64 %add, ptr %i, align 8, !dbg !83, !tbaa !10
  br label %while.cond, !dbg !83
}

declare i64 @ForeignBlockDecl.__field_get_annotations(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @__cgi_caps_is_trap(i64 %0) !dbg !84 {
entry:
  %encoded = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %encoded, align 8, !dbg !81
  %encoded1 = load i64, ptr %encoded, align 8, !dbg !81, !tbaa !10
  %call = call i64 @__cgi_caps_str_eq(i64 %encoded1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !81
  %cond = trunc i64 %call to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  ret i64 0, !dbg !89

else:                                             ; preds = %entry
  br label %merge, !dbg !89

merge:                                            ; preds = %else
  %encoded2 = load i64, ptr %encoded, align 8, !dbg !90, !tbaa !10
  %call3 = call i64 @strlen(i64 %encoded2), !dbg !90
  %sn = alloca i64, align 8, !dbg !90
  store i64 %call3, ptr %sn, align 8, !dbg !90
    #dbg_declare(ptr %sn, !86, !DIExpression(), !91)
  %pos = alloca i64, align 8, !dbg !92
  store i64 0, ptr %pos, align 8, !dbg !92, !tbaa !10
    #dbg_declare(ptr %pos, !87, !DIExpression(), !93)
  br label %while.cond, !dbg !94

while.cond:                                       ; preds = %merge15, %merge
  %pos4 = load i64, ptr %pos, align 8, !dbg !94, !tbaa !10
  %lt = icmp slt i64 %pos4, %call3, !dbg !94
  %lt.i64 = zext i1 %lt to i64, !dbg !94
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !94
  br i1 %cond5, label %while.body, label %while.end, !dbg !94

while.body:                                       ; preds = %while.cond
  %pos6 = load i64, ptr %pos, align 8, !dbg !95, !tbaa !10
  %eq = icmp eq i64 %pos6, 0, !dbg !95
  %eq.i64 = zext i1 %eq to i64, !dbg !95
  %or.l = trunc i64 %eq.i64 to i1, !dbg !95
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !95

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !96

or.rhs:                                           ; preds = %while.body
  %encoded7 = load i64, ptr %encoded, align 8, !dbg !95, !tbaa !10
  %pos8 = load i64, ptr %pos, align 8, !dbg !95, !tbaa !10
  %sub = sub i64 %pos8, 1, !dbg !95
  %call9 = call i64 @byte_at(i64 %encoded7, i64 %sub), !dbg !95
  %eq10 = icmp eq i64 %call9, 59, !dbg !95
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !95
  br label %or.merge, !dbg !95

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %eq.i6411, %or.rhs ], !dbg !95
  %at_boundary = alloca i64, align 8, !dbg !95
  store i64 %or, ptr %at_boundary, align 8, !dbg !95
    #dbg_declare(ptr %at_boundary, !88, !DIExpression(), !97)
  %cond12 = trunc i64 %or to i1, !dbg !95
  br i1 %cond12, label %then13, label %else14, !dbg !95

then13:                                           ; preds = %or.merge
  %encoded16 = load i64, ptr %encoded, align 8, !dbg !95, !tbaa !10
  %pos17 = load i64, ptr %pos, align 8, !dbg !95, !tbaa !10
  %call18 = call i64 @__cgi_caps_match_lit(i64 %encoded16, i64 %pos17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !95
  %cond19 = trunc i64 %call18 to i1, !dbg !95
  br i1 %cond19, label %then20, label %else21, !dbg !95

else14:                                           ; preds = %or.merge
  br label %merge15, !dbg !98

merge15:                                          ; preds = %else14, %merge22
  %ifval = phi i64 [ 0, %merge22 ], [ 0, %else14 ], !dbg !98
  %pos23 = load i64, ptr %pos, align 8, !dbg !99, !tbaa !10
  %add = add i64 %pos23, 1, !dbg !99
  store i64 %add, ptr %pos, align 8, !dbg !99, !tbaa !10
  br label %while.cond, !dbg !99

then20:                                           ; preds = %then13
  ret i64 1, !dbg !98

else21:                                           ; preds = %then13
  br label %merge22, !dbg !98

merge22:                                          ; preds = %else21
  br label %merge15, !dbg !98
}

define internal i64 @__cgi_caps_is_result_sv(i64 %0) !dbg !100 {
entry:
  %te = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %te, align 8, !dbg !96
  %te1 = load i64, ptr %te, align 8, !dbg !96, !tbaa !10
  %match.res = alloca i64, align 8, !dbg !96
  store i64 0, ptr %match.res, align 8, !dbg !96
  %tag = and i64 %te1, 255, !dbg !96
  %match.cmp = icmp eq i64 %tag, 1, !dbg !96
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !96

match.end:                                        ; preds = %match.end11
  %match.val20 = load i64, ptr %match.res, align 8, !dbg !105
  ret i64 %match.val20, !dbg !105

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !96
  %call = call i64 @GenericTypeExpr.__field_get_name(i64 %payload), !dbg !106
  %gname = alloca i64, align 8, !dbg !106
  store i64 %call, ptr %gname, align 8, !dbg !106
    #dbg_declare(ptr %gname, !102, !DIExpression(), !107)
  %call2 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !106
  %eq = icmp eq i64 %call2, 0, !dbg !106
  %eq.i64 = zext i1 %eq to i64, !dbg !106
  %cond = trunc i64 %eq.i64 to i1, !dbg !106
  br i1 %cond, label %then, label %else, !dbg !106

match.next:                                       ; preds = %entry
  br label %match.arm19, !dbg !108

then:                                             ; preds = %match.arm
  ret i64 0, !dbg !109

else:                                             ; preds = %match.arm
  br label %merge, !dbg !109

merge:                                            ; preds = %else
  %call3 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload), !dbg !110
  %targs = alloca i64, align 8, !dbg !110
  store i64 %call3, ptr %targs, align 8, !dbg !110
    #dbg_declare(ptr %targs, !103, !DIExpression(), !111)
  %call4 = call i64 @List.len(i64 %call3), !dbg !110
  %ne = icmp ne i64 %call4, 2, !dbg !110
  %ne.i64 = zext i1 %ne to i64, !dbg !110
  %cond5 = trunc i64 %ne.i64 to i1, !dbg !110
  br i1 %cond5, label %then6, label %else7, !dbg !110

then6:                                            ; preds = %merge
  ret i64 0, !dbg !112

else7:                                            ; preds = %merge
  br label %merge8, !dbg !112

merge8:                                           ; preds = %else7
  %idx = call i64 @List.__index(i64 %call3, i64 1), !dbg !113
  %second = alloca i64, align 8, !dbg !113
  store i64 %idx, ptr %second, align 8, !dbg !113
    #dbg_declare(ptr %second, !104, !DIExpression(), !114)
  %match.res9 = alloca i64, align 8, !dbg !113
  store i64 0, ptr %match.res9, align 8, !dbg !113
  %tag10 = and i64 %idx, 255, !dbg !113
  %match.cmp13 = icmp eq i64 %tag10, 0, !dbg !113
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !113

match.end11:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res9, align 8, !dbg !108
  store i64 %match.val, ptr %match.res, align 8, !dbg !108
  br label %match.end, !dbg !108

match.arm12:                                      ; preds = %merge8
  %payload15 = ashr i64 %idx, 8, !dbg !113
  %call16 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload15), !dbg !115
  %call17 = call i64 @__cgi_caps_str_eq(i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !115
  ret i64 %call17, !dbg !115

match.next14:                                     ; preds = %merge8
  br label %match.arm18, !dbg !115

match.arm18:                                      ; preds = %match.next14
  ret i64 0, !dbg !108

match.arm19:                                      ; preds = %match.next
  ret i64 0, !dbg !105
}

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @GenericTypeExpr.__field_get_type_args(i64)

declare i64 @NamedTypeExpr.__field_get_name(i64)

define internal i64 @__cgi_caps_scalar_ok(i64 %0) !dbg !116 {
entry:
  %te = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %te, align 8, !dbg !105
  %te1 = load i64, ptr %te, align 8, !dbg !105, !tbaa !10
  %match.res = alloca i64, align 8, !dbg !105
  store i64 0, ptr %match.res, align 8, !dbg !105
  %tag = and i64 %te1, 255, !dbg !105
  %match.cmp = icmp eq i64 %tag, 3, !dbg !105
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !105

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !119
  ret i64 0, !dbg !120

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !105
  ret i64 1, !dbg !121

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 0, !dbg !121
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !121

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %te1, 8, !dbg !121
  %call = call i64 @NamedTypeExpr.__field_get_name(i64 %payload5), !dbg !122
  %nm = alloca i64, align 8, !dbg !122
  store i64 %call, ptr %nm, align 8, !dbg !122
    #dbg_declare(ptr %nm, !118, !DIExpression(), !123)
  %call6 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !122
  %cond = trunc i64 %call6 to i1, !dbg !122
  br i1 %cond, label %then, label %else, !dbg !122

match.next4:                                      ; preds = %match.next
  br label %match.arm62, !dbg !124

then:                                             ; preds = %match.arm2
  ret i64 1, !dbg !125

else:                                             ; preds = %match.arm2
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  %call7 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !125
  %cond8 = trunc i64 %call7 to i1, !dbg !125
  br i1 %cond8, label %then9, label %else10, !dbg !125

then9:                                            ; preds = %merge
  ret i64 1, !dbg !126

else10:                                           ; preds = %merge
  br label %merge11, !dbg !126

merge11:                                          ; preds = %else10
  %call12 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !126
  %cond13 = trunc i64 %call12 to i1, !dbg !126
  br i1 %cond13, label %then14, label %else15, !dbg !126

then14:                                           ; preds = %merge11
  ret i64 1, !dbg !127

else15:                                           ; preds = %merge11
  br label %merge16, !dbg !127

merge16:                                          ; preds = %else15
  %call17 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !127
  %cond18 = trunc i64 %call17 to i1, !dbg !127
  br i1 %cond18, label %then19, label %else20, !dbg !127

then19:                                           ; preds = %merge16
  ret i64 1, !dbg !128

else20:                                           ; preds = %merge16
  br label %merge21, !dbg !128

merge21:                                          ; preds = %else20
  %call22 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !128
  %cond23 = trunc i64 %call22 to i1, !dbg !128
  br i1 %cond23, label %then24, label %else25, !dbg !128

then24:                                           ; preds = %merge21
  ret i64 1, !dbg !129

else25:                                           ; preds = %merge21
  br label %merge26, !dbg !129

merge26:                                          ; preds = %else25
  %call27 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !129
  %cond28 = trunc i64 %call27 to i1, !dbg !129
  br i1 %cond28, label %then29, label %else30, !dbg !129

then29:                                           ; preds = %merge26
  ret i64 1, !dbg !130

else30:                                           ; preds = %merge26
  br label %merge31, !dbg !130

merge31:                                          ; preds = %else30
  %call32 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !130
  %cond33 = trunc i64 %call32 to i1, !dbg !130
  br i1 %cond33, label %then34, label %else35, !dbg !130

then34:                                           ; preds = %merge31
  ret i64 1, !dbg !131

else35:                                           ; preds = %merge31
  br label %merge36, !dbg !131

merge36:                                          ; preds = %else35
  %call37 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !131
  %cond38 = trunc i64 %call37 to i1, !dbg !131
  br i1 %cond38, label %then39, label %else40, !dbg !131

then39:                                           ; preds = %merge36
  ret i64 1, !dbg !132

else40:                                           ; preds = %merge36
  br label %merge41, !dbg !132

merge41:                                          ; preds = %else40
  %call42 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !132
  %cond43 = trunc i64 %call42 to i1, !dbg !132
  br i1 %cond43, label %then44, label %else45, !dbg !132

then44:                                           ; preds = %merge41
  ret i64 1, !dbg !133

else45:                                           ; preds = %merge41
  br label %merge46, !dbg !133

merge46:                                          ; preds = %else45
  %call47 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !133
  %cond48 = trunc i64 %call47 to i1, !dbg !133
  br i1 %cond48, label %then49, label %else50, !dbg !133

then49:                                           ; preds = %merge46
  ret i64 1, !dbg !134

else50:                                           ; preds = %merge46
  br label %merge51, !dbg !134

merge51:                                          ; preds = %else50
  %call52 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !134
  %cond53 = trunc i64 %call52 to i1, !dbg !134
  br i1 %cond53, label %then54, label %else55, !dbg !134

then54:                                           ; preds = %merge51
  ret i64 1, !dbg !135

else55:                                           ; preds = %merge51
  br label %merge56, !dbg !135

merge56:                                          ; preds = %else55
  %call57 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !135
  %cond58 = trunc i64 %call57 to i1, !dbg !135
  br i1 %cond58, label %then59, label %else60, !dbg !135

then59:                                           ; preds = %merge56
  ret i64 1, !dbg !136

else60:                                           ; preds = %merge56
  br label %merge61, !dbg !136

merge61:                                          ; preds = %else60
  ret i64 0, !dbg !124

match.arm62:                                      ; preds = %match.next4
  ret i64 0, !dbg !119
}

define i64 @caps_lower_inner_t_to_llvm(i64 %0, i64 %1) !dbg !137 {
entry:
  %ctx = alloca i64, align 8, !dbg !120
  store i64 %0, ptr %ctx, align 8, !dbg !120
  %te = alloca i64, align 8, !dbg !120
  store i64 %1, ptr %te, align 8, !dbg !120
  %te1 = load i64, ptr %te, align 8, !dbg !120, !tbaa !10
  %match.res = alloca i64, align 8, !dbg !120
  store i64 0, ptr %match.res, align 8, !dbg !120
  %tag = and i64 %te1, 255, !dbg !120
  %match.cmp = icmp eq i64 %tag, 1, !dbg !120
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !120

match.end:                                        ; preds = %match.end11
  %match.val26 = load i64, ptr %match.res, align 8, !dbg !142
  ret i64 0, !dbg !143

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !120
  %call = call i64 @GenericTypeExpr.__field_get_name(i64 %payload), !dbg !144
  %gname = alloca i64, align 8, !dbg !144
  store i64 %call, ptr %gname, align 8, !dbg !144
    #dbg_declare(ptr %gname, !139, !DIExpression(), !145)
  %call2 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !144
  %eq = icmp eq i64 %call2, 0, !dbg !144
  %eq.i64 = zext i1 %eq to i64, !dbg !144
  %cond = trunc i64 %eq.i64 to i1, !dbg !144
  br i1 %cond, label %then, label %else, !dbg !144

match.next:                                       ; preds = %entry
  br label %match.arm25, !dbg !146

then:                                             ; preds = %match.arm
  ret i64 0, !dbg !147

else:                                             ; preds = %match.arm
  br label %merge, !dbg !147

merge:                                            ; preds = %else
  %call3 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload), !dbg !148
  %targs = alloca i64, align 8, !dbg !148
  store i64 %call3, ptr %targs, align 8, !dbg !148
    #dbg_declare(ptr %targs, !140, !DIExpression(), !149)
  %call4 = call i64 @List.len(i64 %call3), !dbg !148
  %lt = icmp slt i64 %call4, 1, !dbg !148
  %lt.i64 = zext i1 %lt to i64, !dbg !148
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !148
  br i1 %cond5, label %then6, label %else7, !dbg !148

then6:                                            ; preds = %merge
  ret i64 0, !dbg !150

else7:                                            ; preds = %merge
  br label %merge8, !dbg !150

merge8:                                           ; preds = %else7
  %idx = call i64 @List.__index(i64 %call3, i64 0), !dbg !151
  %inner = alloca i64, align 8, !dbg !151
  store i64 %idx, ptr %inner, align 8, !dbg !151
    #dbg_declare(ptr %inner, !141, !DIExpression(), !152)
  %match.res9 = alloca i64, align 8, !dbg !151
  store i64 0, ptr %match.res9, align 8, !dbg !151
  %tag10 = and i64 %idx, 255, !dbg !151
  %match.cmp13 = icmp eq i64 %tag10, 3, !dbg !151
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !151

match.end11:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res9, align 8, !dbg !146
  store i64 %match.val, ptr %match.res, align 8, !dbg !146
  br label %match.end, !dbg !146

match.arm12:                                      ; preds = %merge8
  %payload15 = ashr i64 %idx, 8, !dbg !151
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !153, !tbaa !10
  %s.ptr = inttoptr i64 %ctx16 to ptr, !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13, !dbg !153
  %ty_ptr = load i64, ptr %field, align 8, !dbg !153
  ret i64 %ty_ptr, !dbg !153

match.next14:                                     ; preds = %merge8
  %match.cmp18 = icmp eq i64 %tag10, 0, !dbg !153
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !153

match.arm17:                                      ; preds = %match.next14
  %payload20 = ashr i64 %idx, 8, !dbg !153
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !154, !tbaa !10
  %call22 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload20), !dbg !154
  %call23 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx21, i64 %call22), !dbg !154
  ret i64 %call23, !dbg !154

match.next19:                                     ; preds = %match.next14
  br label %match.arm24, !dbg !154

match.arm24:                                      ; preds = %match.next19
  ret i64 0, !dbg !146

match.arm25:                                      ; preds = %match.next
  ret i64 0, !dbg !142
}

declare i64 @CodegenCtx.resolve_vela_to_llvm_type(i64, i64)

define i64 @caps_inner_t_name(i64 %0) !dbg !155 {
entry:
  %te = alloca i64, align 8, !dbg !143
  store i64 %0, ptr %te, align 8, !dbg !143
  %te1 = load i64, ptr %te, align 8, !dbg !143, !tbaa !10
  %match.res = alloca i64, align 8, !dbg !143
  store i64 0, ptr %match.res, align 8, !dbg !143
  %tag = and i64 %te1, 255, !dbg !143
  %match.cmp = icmp eq i64 %tag, 1, !dbg !143
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !143

match.end:                                        ; preds = %match.end11
  %match.val19 = load i64, ptr %match.res, align 8, !dbg !160
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !161

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !143
  %call = call i64 @GenericTypeExpr.__field_get_name(i64 %payload), !dbg !162
  %gname = alloca i64, align 8, !dbg !162
  store i64 %call, ptr %gname, align 8, !dbg !162
    #dbg_declare(ptr %gname, !157, !DIExpression(), !163)
  %call2 = call i64 @__cgi_caps_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !162
  %eq = icmp eq i64 %call2, 0, !dbg !162
  %eq.i64 = zext i1 %eq to i64, !dbg !162
  %cond = trunc i64 %eq.i64 to i1, !dbg !162
  br i1 %cond, label %then, label %else, !dbg !162

match.next:                                       ; preds = %entry
  br label %match.arm18, !dbg !164

then:                                             ; preds = %match.arm
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !165

else:                                             ; preds = %match.arm
  br label %merge, !dbg !165

merge:                                            ; preds = %else
  %call3 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload), !dbg !166
  %targs = alloca i64, align 8, !dbg !166
  store i64 %call3, ptr %targs, align 8, !dbg !166
    #dbg_declare(ptr %targs, !158, !DIExpression(), !167)
  %call4 = call i64 @List.len(i64 %call3), !dbg !166
  %lt = icmp slt i64 %call4, 1, !dbg !166
  %lt.i64 = zext i1 %lt to i64, !dbg !166
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !166
  br i1 %cond5, label %then6, label %else7, !dbg !166

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !168

else7:                                            ; preds = %merge
  br label %merge8, !dbg !168

merge8:                                           ; preds = %else7
  %idx = call i64 @List.__index(i64 %call3, i64 0), !dbg !169
  %inner = alloca i64, align 8, !dbg !169
  store i64 %idx, ptr %inner, align 8, !dbg !169
    #dbg_declare(ptr %inner, !159, !DIExpression(), !170)
  %match.res9 = alloca i64, align 8, !dbg !169
  store i64 0, ptr %match.res9, align 8, !dbg !169
  %tag10 = and i64 %idx, 255, !dbg !169
  %match.cmp13 = icmp eq i64 %tag10, 0, !dbg !169
  br i1 %match.cmp13, label %match.arm12, label %match.next14, !dbg !169

match.end11:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res9, align 8, !dbg !164
  store i64 %match.val, ptr %match.res, align 8, !dbg !164
  br label %match.end, !dbg !164

match.arm12:                                      ; preds = %merge8
  %payload15 = ashr i64 %idx, 8, !dbg !169
  %call16 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload15), !dbg !171
  ret i64 %call16, !dbg !171

match.next14:                                     ; preds = %merge8
  br label %match.arm17, !dbg !171

match.arm17:                                      ; preds = %match.next14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !164

match.arm18:                                      ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !160
}

define internal i64 @__cgi_caps_inner_is_void(i64 %0) !dbg !172 {
entry:
  %te = alloca i64, align 8, !dbg !161
  store i64 %0, ptr %te, align 8, !dbg !161
  %te1 = load i64, ptr %te, align 8, !dbg !161, !tbaa !10
  %match.res = alloca i64, align 8, !dbg !161
  store i64 0, ptr %match.res, align 8, !dbg !161
  %tag = and i64 %te1, 255, !dbg !161
  %match.cmp = icmp eq i64 %tag, 1, !dbg !161
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !161

match.end:                                        ; preds = %match.end5
  %match.val14 = load i64, ptr %match.res, align 8, !dbg !176
  ret i64 0, !dbg !177

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !161
  %call = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload), !dbg !178
  %targs = alloca i64, align 8, !dbg !178
  store i64 %call, ptr %targs, align 8, !dbg !178
    #dbg_declare(ptr %targs, !174, !DIExpression(), !179)
  %call2 = call i64 @List.len(i64 %call), !dbg !178
  %lt = icmp slt i64 %call2, 1, !dbg !178
  %lt.i64 = zext i1 %lt to i64, !dbg !178
  %cond = trunc i64 %lt.i64 to i1, !dbg !178
  br i1 %cond, label %then, label %else, !dbg !178

match.next:                                       ; preds = %entry
  br label %match.arm13, !dbg !180

then:                                             ; preds = %match.arm
  ret i64 0, !dbg !181

else:                                             ; preds = %match.arm
  br label %merge, !dbg !181

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %call, i64 0), !dbg !182
  %inner = alloca i64, align 8, !dbg !182
  store i64 %idx, ptr %inner, align 8, !dbg !182
    #dbg_declare(ptr %inner, !175, !DIExpression(), !183)
  %match.res3 = alloca i64, align 8, !dbg !182
  store i64 0, ptr %match.res3, align 8, !dbg !182
  %tag4 = and i64 %idx, 255, !dbg !182
  %match.cmp7 = icmp eq i64 %tag4, 0, !dbg !182
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !182

match.end5:                                       ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !180
  store i64 %match.val, ptr %match.res, align 8, !dbg !180
  br label %match.end, !dbg !180

match.arm6:                                       ; preds = %merge
  %payload9 = ashr i64 %idx, 8, !dbg !182
  %call10 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload9), !dbg !184
  %call11 = call i64 @__cgi_caps_str_eq(i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !184
  ret i64 %call11, !dbg !184

match.next8:                                      ; preds = %merge
  br label %match.arm12, !dbg !184

match.arm12:                                      ; preds = %match.next8
  ret i64 0, !dbg !180

match.arm13:                                      ; preds = %match.next
  ret i64 0, !dbg !176
}

define internal i64 @__cgi_caps_ensure_init() !dbg !185 {
entry:
  %__CAPS_INITED = load i64, ptr @__CAPS_INITED, align 8, !dbg !177, !tbaa !10
  %ne = icmp ne i64 %__CAPS_INITED, 0, !dbg !177
  %ne.i64 = zext i1 %ne to i64, !dbg !177
  %cond = trunc i64 %ne.i64 to i1, !dbg !177
  br i1 %cond, label %then, label %else, !dbg !177

then:                                             ; preds = %entry
  ret i64 0, !dbg !186

else:                                             ; preds = %entry
  br label %merge, !dbg !186

merge:                                            ; preds = %else
  store i64 1, ptr @__CAPS_INITED, align 8, !dbg !187, !tbaa !10
  %call = call i64 @List.new(), !dbg !188
  store i64 %call, ptr @__caps_trap_fn_names, align 8, !dbg !188, !tbaa !10
  %call1 = call i64 @List.new(), !dbg !189
  store i64 %call1, ptr @__caps_trap_inner_names, align 8, !dbg !189, !tbaa !10
  ret i64 %call1, !dbg !189
}

declare i64 @List.new()

define i64 @CodegenCtx.register_capabilities_foreign_block(i64 %0, i64 %1) !dbg !190 {
entry:
  %self = alloca i64, align 8, !dbg !189
  store i64 %0, ptr %self, align 8, !dbg !189
  %fb = alloca i64, align 8, !dbg !189
  store i64 %1, ptr %fb, align 8, !dbg !189
  %call = call i64 @__cgi_caps_ensure_init(), !dbg !189
  %fb1 = load i64, ptr %fb, align 8, !dbg !202, !tbaa !10
  %call2 = call i64 @__cgi_caps_find_annot(i64 %fb1), !dbg !202
  %encoded = alloca i64, align 8, !dbg !202
  store i64 %call2, ptr %encoded, align 8, !dbg !202
    #dbg_declare(ptr %encoded, !192, !DIExpression(), !203)
  %call3 = call i64 @__cgi_caps_str_eq(i64 %call2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !202
  %cond = trunc i64 %call3 to i1, !dbg !202
  br i1 %cond, label %then, label %else, !dbg !202

then:                                             ; preds = %entry
  ret i64 0, !dbg !204

else:                                             ; preds = %entry
  br label %merge, !dbg !204

merge:                                            ; preds = %else
  %call4 = call i64 @__cgi_caps_is_trap(i64 %call2), !dbg !204
  %eq = icmp eq i64 %call4, 0, !dbg !204
  %eq.i64 = zext i1 %eq to i64, !dbg !204
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !204
  br i1 %cond5, label %then6, label %else7, !dbg !204

then6:                                            ; preds = %merge
  ret i64 0, !dbg !205

else7:                                            ; preds = %merge
  br label %merge8, !dbg !205

merge8:                                           ; preds = %else7
  %fb9 = load i64, ptr %fb, align 8, !dbg !206, !tbaa !10
  %call10 = call i64 @ForeignBlockDecl.__field_get_funcs(i64 %fb9), !dbg !206
  %funcs = alloca i64, align 8, !dbg !206
  store i64 %call10, ptr %funcs, align 8, !dbg !206
    #dbg_declare(ptr %funcs, !193, !DIExpression(), !207)
  %call11 = call i64 @List.len(i64 %call10), !dbg !208
  %fcount = alloca i64, align 8, !dbg !208
  store i64 %call11, ptr %fcount, align 8, !dbg !208
    #dbg_declare(ptr %fcount, !194, !DIExpression(), !209)
  %eq12 = icmp eq i64 %call11, 0, !dbg !208
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !208
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !208
  br i1 %cond14, label %then15, label %else16, !dbg !208

then15:                                           ; preds = %merge8
  ret i64 0, !dbg !210

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !210

merge17:                                          ; preds = %else16
  %fi = alloca i64, align 8, !dbg !211
  store i64 0, ptr %fi, align 8, !dbg !211, !tbaa !10
    #dbg_declare(ptr %fi, !195, !DIExpression(), !212)
  br label %while.cond, !dbg !213

while.cond:                                       ; preds = %match.end71, %then24, %merge17
  %fi18 = load i64, ptr %fi, align 8, !dbg !213, !tbaa !10
  %lt = icmp slt i64 %fi18, %call11, !dbg !213
  %lt.i64 = zext i1 %lt to i64, !dbg !213
  %cond19 = trunc i64 %lt.i64 to i1, !dbg !213
  br i1 %cond19, label %while.body, label %while.end, !dbg !213

while.body:                                       ; preds = %while.cond
  %fi20 = load i64, ptr %fi, align 8, !dbg !214, !tbaa !10
  %idx = call i64 @List.__index(i64 %call10, i64 %fi20), !dbg !214
  %fd = alloca i64, align 8, !dbg !214
  store i64 %idx, ptr %fd, align 8, !dbg !214
    #dbg_declare(ptr %fd, !196, !DIExpression(), !215)
  %call21 = call i64 @ForeignFnDecl.__field_get_name(i64 %idx), !dbg !216
  %fname = alloca i64, align 8, !dbg !216
  store i64 %call21, ptr %fname, align 8, !dbg !216
    #dbg_declare(ptr %fname, !197, !DIExpression(), !217)
  %call22 = call i64 @is_capabilities_trap_foreign_fn(i64 %call21), !dbg !216
  %cond23 = trunc i64 %call22 to i1, !dbg !216
  br i1 %cond23, label %then24, label %else25, !dbg !216

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !218

then24:                                           ; preds = %while.body
  %fi27 = load i64, ptr %fi, align 8, !dbg !219, !tbaa !10
  %add = add i64 %fi27, 1, !dbg !219
  store i64 %add, ptr %fi, align 8, !dbg !219, !tbaa !10
  br label %while.cond, !dbg !220

else25:                                           ; preds = %while.body
  br label %merge26, !dbg !220

merge26:                                          ; preds = %else25, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else25 ], !dbg !220
  %call28 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %idx), !dbg !221
  %fret = alloca i64, align 8, !dbg !221
  store i64 %call28, ptr %fret, align 8, !dbg !221
    #dbg_declare(ptr %fret, !198, !DIExpression(), !222)
  %match.res = alloca i64, align 8, !dbg !221
  store i64 0, ptr %match.res, align 8, !dbg !221
  %tag = and i64 %call28, 255, !dbg !221
  %tag.val = call i64 @Option.Some(), !dbg !221
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !221
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !221

post.cont:                                        ; No predecessors!
  br label %merge26, !dbg !220

match.end:                                        ; preds = %match.arm61, %match.next, %merge35
  %match.val67 = load i64, ptr %match.res, align 8, !dbg !223
  %__caps_trap_fn_names = load i64, ptr @__caps_trap_fn_names, align 8, !dbg !223, !tbaa !10
  %call68 = call i64 @List.push(i64 %__caps_trap_fn_names, i64 %call21), !dbg !223
  %inner_name = alloca i64, align 8, !dbg !224
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %inner_name, align 8, !dbg !224, !tbaa !10
    #dbg_declare(ptr %inner_name, !201, !DIExpression(), !225)
  %match.res69 = alloca i64, align 8, !dbg !224
  store i64 0, ptr %match.res69, align 8, !dbg !224
  %tag70 = and i64 %call28, 255, !dbg !224
  %tag.val73 = call i64 @Option.Some(), !dbg !224
  %match.cmp74 = icmp eq i64 %tag70, %tag.val73, !dbg !224
  br i1 %match.cmp74, label %match.arm72, label %match.next75, !dbg !224

match.arm:                                        ; preds = %merge26
  %payload = ashr i64 %call28, 8, !dbg !221
  %call29 = call i64 @__cgi_caps_is_result_sv(i64 %payload), !dbg !221
  %eq30 = icmp eq i64 %call29, 0, !dbg !221
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !221
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !221
  br i1 %cond32, label %then33, label %else34, !dbg !221

match.next:                                       ; preds = %merge26
  %tag.val62 = call i64 @Option.None(), !dbg !223
  %match.cmp63 = icmp eq i64 %tag, %tag.val62, !dbg !223
  br i1 %match.cmp63, label %match.arm61, label %match.end, !dbg !223

then33:                                           ; preds = %match.arm
  %self36 = load i64, ptr %self, align 8, !dbg !221, !tbaa !10
  %call37 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %call21), !dbg !221
  %call38 = call i64 @CodegenCtx.error(i64 %self36, i64 %call37), !dbg !221
  br label %merge35, !dbg !221

else34:                                           ; preds = %match.arm
  %match.res39 = alloca i64, align 8, !dbg !221
  store i64 0, ptr %match.res39, align 8, !dbg !221
  %tag40 = and i64 %payload, 255, !dbg !221
  %match.cmp43 = icmp eq i64 %tag40, 1, !dbg !221
  br i1 %match.cmp43, label %match.arm42, label %match.next44, !dbg !221

merge35:                                          ; preds = %match.end41, %then33
  %ifval60 = phi i64 [ %call38, %then33 ], [ %match.val, %match.end41 ], !dbg !223
  store i64 %ifval60, ptr %match.res, align 8, !dbg !223
  br label %match.end, !dbg !223

match.end41:                                      ; preds = %match.arm59, %merge54
  %match.val = load i64, ptr %match.res39, align 8, !dbg !223
  br label %merge35, !dbg !223

match.arm42:                                      ; preds = %else34
  %payload45 = ashr i64 %payload, 8, !dbg !221
  %call46 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload45), !dbg !226
  %targs = alloca i64, align 8, !dbg !226
  store i64 %call46, ptr %targs, align 8, !dbg !226
    #dbg_declare(ptr %targs, !199, !DIExpression(), !227)
  %idx47 = call i64 @List.__index(i64 %call46, i64 0), !dbg !223
  %inner = alloca i64, align 8, !dbg !223
  store i64 %idx47, ptr %inner, align 8, !dbg !223
    #dbg_declare(ptr %inner, !200, !DIExpression(), !228)
  %call48 = call i64 @__cgi_caps_scalar_ok(i64 %idx47), !dbg !223
  %eq49 = icmp eq i64 %call48, 0, !dbg !223
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !223
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !223
  br i1 %cond51, label %then52, label %else53, !dbg !223

match.next44:                                     ; preds = %else34
  br label %match.arm59, !dbg !223

then52:                                           ; preds = %match.arm42
  %self55 = load i64, ptr %self, align 8, !dbg !223, !tbaa !10
  %call56 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %call21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !223
  %call57 = call i64 @CodegenCtx.error(i64 %self55, i64 %call56), !dbg !223
  br label %merge54, !dbg !223

else53:                                           ; preds = %match.arm42
  br label %merge54, !dbg !223

merge54:                                          ; preds = %else53, %then52
  %ifval58 = phi i64 [ %call57, %then52 ], [ 0, %else53 ], !dbg !223
  store i64 %ifval58, ptr %match.res39, align 8, !dbg !223
  br label %match.end41, !dbg !223

match.arm59:                                      ; preds = %match.next44
  br label %match.end41, !dbg !223

match.arm61:                                      ; preds = %match.next
  %self64 = load i64, ptr %self, align 8, !dbg !223, !tbaa !10
  %call65 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %call21), !dbg !223
  %call66 = call i64 @CodegenCtx.error(i64 %self64, i64 %call65), !dbg !223
  store i64 %call66, ptr %match.res, align 8, !dbg !223
  br label %match.end, !dbg !223

match.end71:                                      ; preds = %match.arm78, %match.next75, %match.arm72
  %match.val81 = load i64, ptr %match.res69, align 8, !dbg !229
  %__caps_trap_inner_names = load i64, ptr @__caps_trap_inner_names, align 8, !dbg !229, !tbaa !10
  %inner_name82 = load i64, ptr %inner_name, align 8, !dbg !229, !tbaa !10
  %call83 = call i64 @List.push(i64 %__caps_trap_inner_names, i64 %inner_name82), !dbg !229
  %fi84 = load i64, ptr %fi, align 8, !dbg !218, !tbaa !10
  %add85 = add i64 %fi84, 1, !dbg !218
  store i64 %add85, ptr %fi, align 8, !dbg !218, !tbaa !10
  br label %while.cond, !dbg !218

match.arm72:                                      ; preds = %match.end
  %payload76 = ashr i64 %call28, 8, !dbg !224
  %call77 = call i64 @caps_inner_t_name(i64 %payload76), !dbg !229
  store i64 %call77, ptr %inner_name, align 8, !dbg !229, !tbaa !10
  store i64 %call77, ptr %match.res69, align 8, !dbg !229
  br label %match.end71, !dbg !229

match.next75:                                     ; preds = %match.end
  %tag.val79 = call i64 @Option.None(), !dbg !229
  %match.cmp80 = icmp eq i64 %tag70, %tag.val79, !dbg !229
  br i1 %match.cmp80, label %match.arm78, label %match.end71, !dbg !229

match.arm78:                                      ; preds = %match.next75
  br label %match.end71, !dbg !229
}

declare i64 @ForeignBlockDecl.__field_get_funcs(i64)

declare i64 @ForeignFnDecl.__field_get_name(i64)

define i64 @is_capabilities_trap_foreign_fn(i64 %0) !dbg !230 {
entry:
  %fname = alloca i64, align 8, !dbg !218
  store i64 %0, ptr %fname, align 8, !dbg !218
  %call = call i64 @__cgi_caps_ensure_init(), !dbg !218
  %i = alloca i64, align 8, !dbg !233
  %__caps_trap_fn_names = load i64, ptr @__caps_trap_fn_names, align 8, !dbg !233, !tbaa !10
  %call1 = call i64 @List.len(i64 %__caps_trap_fn_names), !dbg !233
  store i64 %call1, ptr %i, align 8, !dbg !233, !tbaa !10
    #dbg_declare(ptr %i, !232, !DIExpression(), !234)
  br label %while.cond, !dbg !235

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !235, !tbaa !10
  %gt = icmp sgt i64 %i2, 0, !dbg !235
  %gt.i64 = zext i1 %gt to i64, !dbg !235
  %cond = trunc i64 %gt.i64 to i1, !dbg !235
  br i1 %cond, label %while.body, label %while.end, !dbg !235

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !236, !tbaa !10
  %sub = sub i64 %i3, 1, !dbg !236
  store i64 %sub, ptr %i, align 8, !dbg !236, !tbaa !10
  %__caps_trap_fn_names4 = load i64, ptr @__caps_trap_fn_names, align 8, !dbg !236, !tbaa !10
  %i5 = load i64, ptr %i, align 8, !dbg !236, !tbaa !10
  %idx = call i64 @List.__index(i64 %__caps_trap_fn_names4, i64 %i5), !dbg !236
  %fname6 = load i64, ptr %fname, align 8, !dbg !236, !tbaa !10
  %call7 = call i64 @__cgi_caps_str_eq(i64 %idx, i64 %fname6), !dbg !236
  %cond8 = trunc i64 %call7 to i1, !dbg !236
  br i1 %cond8, label %then, label %else, !dbg !236

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !237

then:                                             ; preds = %while.body
  ret i64 1, !dbg !238

else:                                             ; preds = %while.body
  br label %merge, !dbg !238

merge:                                            ; preds = %else
  br label %while.cond, !dbg !238
}

declare i64 @ForeignFnDecl.__field_get_ret_type(i64)

declare i64 @Option.Some()

declare i64 @CodegenCtx.error(i64, i64)

declare i64 @Option.None()

declare i64 @List.push(i64, i64)

define i64 @caps_trap_inner_name(i64 %0) !dbg !239 {
entry:
  %fname = alloca i64, align 8, !dbg !237
  store i64 %0, ptr %fname, align 8, !dbg !237
  %call = call i64 @__cgi_caps_ensure_init(), !dbg !237
  %i = alloca i64, align 8, !dbg !242
  %__caps_trap_fn_names = load i64, ptr @__caps_trap_fn_names, align 8, !dbg !242, !tbaa !10
  %call1 = call i64 @List.len(i64 %__caps_trap_fn_names), !dbg !242
  store i64 %call1, ptr %i, align 8, !dbg !242, !tbaa !10
    #dbg_declare(ptr %i, !241, !DIExpression(), !243)
  br label %while.cond, !dbg !244

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !244, !tbaa !10
  %gt = icmp sgt i64 %i2, 0, !dbg !244
  %gt.i64 = zext i1 %gt to i64, !dbg !244
  %cond = trunc i64 %gt.i64 to i1, !dbg !244
  br i1 %cond, label %while.body, label %while.end, !dbg !244

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !245, !tbaa !10
  %sub = sub i64 %i3, 1, !dbg !245
  store i64 %sub, ptr %i, align 8, !dbg !245, !tbaa !10
  %__caps_trap_fn_names4 = load i64, ptr @__caps_trap_fn_names, align 8, !dbg !245, !tbaa !10
  %i5 = load i64, ptr %i, align 8, !dbg !245, !tbaa !10
  %idx = call i64 @List.__index(i64 %__caps_trap_fn_names4, i64 %i5), !dbg !245
  %fname6 = load i64, ptr %fname, align 8, !dbg !245, !tbaa !10
  %call7 = call i64 @__cgi_caps_str_eq(i64 %idx, i64 %fname6), !dbg !245
  %cond8 = trunc i64 %call7 to i1, !dbg !245
  br i1 %cond8, label %then, label %else, !dbg !245

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), !dbg !246

then:                                             ; preds = %while.body
  %__caps_trap_inner_names = load i64, ptr @__caps_trap_inner_names, align 8, !dbg !247, !tbaa !10
  %i9 = load i64, ptr %i, align 8, !dbg !247, !tbaa !10
  %idx10 = call i64 @List.__index(i64 %__caps_trap_inner_names, i64 %i9), !dbg !247
  ret i64 %idx10, !dbg !247

else:                                             ; preds = %while.body
  br label %merge, !dbg !247

merge:                                            ; preds = %else
  br label %while.cond, !dbg !247
}

define i64 @reset_capabilities_registry() !dbg !248 {
entry:
  %call = call i64 @List.new(), !dbg !249
  store i64 %call, ptr @__caps_trap_fn_names, align 8, !dbg !249, !tbaa !10
  %call1 = call i64 @List.new(), !dbg !250
  store i64 %call1, ptr @__caps_trap_inner_names, align 8, !dbg !250, !tbaa !10
  store i64 1, ptr @__CAPS_INITED, align 8, !dbg !251, !tbaa !10
  ret i64 1, !dbg !251
}

define i64 @pre_register_capabilities_foreign_blocks(i64 %0, i64 %1) !dbg !252 {
entry:
  %ctx = alloca i64, align 8, !dbg !251
  store i64 %0, ptr %ctx, align 8, !dbg !251
  %decls = alloca i64, align 8, !dbg !251
  store i64 %1, ptr %decls, align 8, !dbg !251
  %decls1 = load i64, ptr %decls, align 8, !dbg !258, !tbaa !10
  %tlen = call i64 @__typed_list_len(i64 %decls1), !dbg !258
  %n = alloca i64, align 8, !dbg !258
  store i64 %tlen, ptr %n, align 8, !dbg !258
    #dbg_declare(ptr %n, !254, !DIExpression(), !259)
  %has_trap_block = alloca i64, align 8, !dbg !260
  store i64 0, ptr %has_trap_block, align 8, !dbg !260, !tbaa !10
    #dbg_declare(ptr %has_trap_block, !255, !DIExpression(), !261)
  %i = alloca i64, align 8, !dbg !262
  store i64 0, ptr %i, align 8, !dbg !262
  br label %for.cond, !dbg !262

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !262
  %cmp = icmp slt i64 %i2, %tlen, !dbg !262
  br i1 %cmp, label %for.body, label %for.end, !dbg !262

for.body:                                         ; preds = %for.cond
  %decls3 = load i64, ptr %decls, align 8, !dbg !263, !tbaa !10
  %i4 = load i64, ptr %i, align 8, !dbg !263, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %decls3, i64 %i4), !dbg !263
  %decl = alloca i64, align 8, !dbg !263
  store i64 %tget, ptr %decl, align 8, !dbg !263
    #dbg_declare(ptr %decl, !256, !DIExpression(), !264)
  %match.res = alloca i64, align 8, !dbg !263
  store i64 0, ptr %match.res, align 8, !dbg !263
  %tag = and i64 %tget, 255, !dbg !263
  %match.cmp = icmp eq i64 %tag, 14, !dbg !263
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !263

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !265
  %i.next = add i64 %i.cur, 1, !dbg !265
  store i64 %i.next, ptr %i, align 8, !dbg !265
  br label %for.cond, !dbg !265

for.end:                                          ; preds = %for.cond
  %has_trap_block9 = load i64, ptr %has_trap_block, align 8, !dbg !265, !tbaa !10
  %and.l = trunc i64 %has_trap_block9 to i1, !dbg !265
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !265

match.end:                                        ; preds = %match.arm8, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !265
  br label %for.inc, !dbg !265

match.arm:                                        ; preds = %for.body
  %payload = ashr i64 %tget, 8, !dbg !263
  %call = call i64 @__cgi_caps_find_annot(i64 %payload), !dbg !266
  %enc = alloca i64, align 8, !dbg !266
  store i64 %call, ptr %enc, align 8, !dbg !266
    #dbg_declare(ptr %enc, !257, !DIExpression(), !267)
  %call5 = call i64 @__cgi_caps_is_trap(i64 %call), !dbg !266
  %cond = trunc i64 %call5 to i1, !dbg !266
  br i1 %cond, label %then, label %else, !dbg !266

match.next:                                       ; preds = %for.body
  br label %match.arm8, !dbg !265

then:                                             ; preds = %match.arm
  store i64 1, ptr %has_trap_block, align 8, !dbg !265, !tbaa !10
  br label %merge, !dbg !265

else:                                             ; preds = %match.arm
  br label %merge, !dbg !265

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !265
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !265, !tbaa !10
  %call7 = call i64 @CodegenCtx.register_capabilities_foreign_block(i64 %ctx6, i64 %payload), !dbg !265
  store i64 %call7, ptr %match.res, align 8, !dbg !265
  br label %match.end, !dbg !265

match.arm8:                                       ; preds = %match.next
  br label %match.end, !dbg !265

and.rhs:                                          ; preds = %for.end
  %call10 = call i64 @abi_is_typed(), !dbg !265
  %ne = icmp ne i64 %call10, 0, !dbg !265
  %ne.i64 = zext i1 %ne to i64, !dbg !265
  %and.r = trunc i64 %ne.i64 to i1, !dbg !265
  br label %and.merge, !dbg !265

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %ne.i64, %and.rhs ], !dbg !265
  %cond11 = trunc i64 %and to i1, !dbg !265
  br i1 %cond11, label %then12, label %else13, !dbg !265

then12:                                           ; preds = %and.merge
  %call15 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !265
  %call16 = call i64 @__libc_exit(i64 1), !dbg !265
  br label %merge14, !dbg !265

else13:                                           ; preds = %and.merge
  br label %merge14, !dbg !265

merge14:                                          ; preds = %else13, %then12
  %ifval17 = phi i64 [ %call16, %then12 ], [ 0, %else13 ], !dbg !265
  ret i64 %ifval17, !dbg !265
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @__cgi_caps_get_check_fn(i64 %0) !dbg !268 {
entry:
  %ctx = alloca i64, align 8, !dbg !265
  store i64 %0, ptr %ctx, align 8, !dbg !265
  %name = alloca i64, align 8, !dbg !273
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !273
    #dbg_declare(ptr %name, !270, !DIExpression(), !274)
  %fn_val = alloca i64, align 8, !dbg !275
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !275, !tbaa !10
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !275
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !275
  %module = load i64, ptr %field, align 8, !dbg !275
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !275
  store i64 %call, ptr %fn_val, align 8, !dbg !275, !tbaa !10
    #dbg_declare(ptr %fn_val, !271, !DIExpression(), !276)
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !275, !tbaa !10
  %ne = icmp ne i64 %fn_val2, 0, !dbg !275
  %ne.i64 = zext i1 %ne to i64, !dbg !275
  %cond = trunc i64 %ne.i64 to i1, !dbg !275
  br i1 %cond, label %then, label %else, !dbg !275

then:                                             ; preds = %entry
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !277, !tbaa !10
  ret i64 %fn_val3, !dbg !277

else:                                             ; preds = %entry
  br label %merge, !dbg !277

merge:                                            ; preds = %else
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !278, !tbaa !10
  %s.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !278
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 10, !dbg !278
  %ty_i64 = load i64, ptr %field6, align 8, !dbg !278
  %call7 = call i64 @vela_make_fn_type_typed(i64 %ty_i64, i64 0, i64 0), !dbg !278
  %ty = alloca i64, align 8, !dbg !278
  store i64 %call7, ptr %ty, align 8, !dbg !278
    #dbg_declare(ptr %ty, !272, !DIExpression(), !279)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !280, !tbaa !10
  %s.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !280
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !280
  %module11 = load i64, ptr %field10, align 8, !dbg !280
  %call12 = call i64 @LLVMAddFunction(i64 %module11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 %call7), !dbg !280
  ret i64 %call12, !dbg !280
}

define internal i64 @__cgi_caps_get_check_fn_ty(i64 %0) !dbg !281 {
entry:
  %ctx = alloca i64, align 8, !dbg !280
  store i64 %0, ptr %ctx, align 8, !dbg !280
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !282, !tbaa !10
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !282
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !282
  %ty_i64 = load i64, ptr %field, align 8, !dbg !282
  %call = call i64 @vela_make_fn_type_typed(i64 %ty_i64, i64 0, i64 0), !dbg !282
  ret i64 %call, !dbg !282
}

define internal i64 @__cgi_caps_get_sv_type(i64 %0) !dbg !283 {
entry:
  %ctx = alloca i64, align 8, !dbg !282
  store i64 %0, ptr %ctx, align 8, !dbg !282
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !284, !tbaa !10
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !284
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !284
  %llvm_ctx = load i64, ptr %field, align 8, !dbg !284
  %call = call i64 @vela_make_struct_type_i64(i64 %llvm_ctx, i64 2), !dbg !284
  ret i64 %call, !dbg !284
}

define i64 @codegen_capabilities_trap_call(i64 %0, i64 %1, i64 %2) !dbg !285 {
entry:
  %ctx = alloca i64, align 8, !dbg !284
  store i64 %0, ptr %ctx, align 8, !dbg !284
  %fname = alloca i64, align 8, !dbg !284
  store i64 %1, ptr %fname, align 8, !dbg !284
  %e = alloca i64, align 8, !dbg !284
  store i64 %2, ptr %e, align 8, !dbg !284
  %call = call i64 @abi_is_typed(), !dbg !284
  %ne = icmp ne i64 %call, 0, !dbg !284
  %ne.i64 = zext i1 %ne to i64, !dbg !284
  %cond = trunc i64 %ne.i64 to i1, !dbg !284
  br i1 %cond, label %then, label %else, !dbg !284

then:                                             ; preds = %entry
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !284, !tbaa !10
  %call2 = call i64 @CodegenCtx.error(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [62 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !284
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !322, !tbaa !10
  %s.ptr = inttoptr i64 %ctx3 to ptr, !dbg !322
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !322
  %ty_i64 = load i64, ptr %field, align 8, !dbg !322
  %call4 = call i64 @LLVMConstInt(i64 %ty_i64, i64 0, i64 0), !dbg !322
  ret i64 %call4, !dbg !322

else:                                             ; preds = %entry
  br label %merge, !dbg !322

merge:                                            ; preds = %else
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !323, !tbaa !10
  %fname6 = load i64, ptr %fname, align 8, !dbg !323, !tbaa !10
  %call7 = call i64 @CodegenCtx.lookup_foreign_fn_val(i64 %ctx5, i64 %fname6), !dbg !323
  %fn_val = alloca i64, align 8, !dbg !323
  store i64 %call7, ptr %fn_val, align 8, !dbg !323
    #dbg_declare(ptr %fn_val, !287, !DIExpression(), !324)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !325, !tbaa !10
  %fname9 = load i64, ptr %fname, align 8, !dbg !325, !tbaa !10
  %call10 = call i64 @CodegenCtx.lookup_foreign_fn_ty(i64 %ctx8, i64 %fname9), !dbg !325
  %fn_ty = alloca i64, align 8, !dbg !325
  store i64 %call10, ptr %fn_ty, align 8, !dbg !325
    #dbg_declare(ptr %fn_ty, !288, !DIExpression(), !326)
  %eq = icmp eq i64 %call7, 0, !dbg !325
  %eq.i64 = zext i1 %eq to i64, !dbg !325
  %or.l = trunc i64 %eq.i64 to i1, !dbg !325
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !325

or.rhs:                                           ; preds = %merge
  %eq11 = icmp eq i64 %call10, 0, !dbg !325
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !325
  br label %or.merge, !dbg !325

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i6412, %or.rhs ], !dbg !325
  %cond13 = trunc i64 %or to i1, !dbg !325
  br i1 %cond13, label %then14, label %else15, !dbg !325

then14:                                           ; preds = %or.merge
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !325, !tbaa !10
  %fname18 = load i64, ptr %fname, align 8, !dbg !325, !tbaa !10
  %call19 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 %fname18), !dbg !325
  %call20 = call i64 @CodegenCtx.error(i64 %ctx17, i64 %call19), !dbg !325
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !327, !tbaa !10
  %s.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !327
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 10, !dbg !327
  %ty_i6424 = load i64, ptr %field23, align 8, !dbg !327
  %call25 = call i64 @LLVMConstInt(i64 %ty_i6424, i64 0, i64 0), !dbg !327
  ret i64 %call25, !dbg !327

else15:                                           ; preds = %or.merge
  br label %merge16, !dbg !327

merge16:                                          ; preds = %else15
  %e26 = load i64, ptr %e, align 8, !dbg !328, !tbaa !10
  %s.ptr27 = inttoptr i64 %e26 to ptr, !dbg !328
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 2, !dbg !328
  %args = load i64, ptr %field28, align 8, !dbg !328
  %args29 = alloca i64, align 8, !dbg !328
  store i64 %args, ptr %args29, align 8, !dbg !328
    #dbg_declare(ptr %args29, !289, !DIExpression(), !329)
  %call30 = call i64 @List.len(i64 %args), !dbg !330
  %arg_count = alloca i64, align 8, !dbg !330
  store i64 %call30, ptr %arg_count, align 8, !dbg !330
    #dbg_declare(ptr %arg_count, !290, !DIExpression(), !331)
  %arg_vals = alloca i64, align 8, !dbg !332
  %call31 = call i64 @List.new(), !dbg !332
  store i64 %call31, ptr %arg_vals, align 8, !dbg !332, !tbaa !10
    #dbg_declare(ptr %arg_vals, !291, !DIExpression(), !333)
  %ai = alloca i64, align 8, !dbg !334
  store i64 0, ptr %ai, align 8, !dbg !334, !tbaa !10
    #dbg_declare(ptr %ai, !292, !DIExpression(), !335)
  br label %while.cond, !dbg !336

while.cond:                                       ; preds = %merge43, %merge16
  %ai32 = load i64, ptr %ai, align 8, !dbg !336, !tbaa !10
  %lt = icmp slt i64 %ai32, %call30, !dbg !336
  %lt.i64 = zext i1 %lt to i64, !dbg !336
  %cond33 = trunc i64 %lt.i64 to i1, !dbg !336
  br i1 %cond33, label %while.body, label %while.end, !dbg !336

while.body:                                       ; preds = %while.cond
  %v = alloca i64, align 8, !dbg !337
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !337, !tbaa !10
  %ai35 = load i64, ptr %ai, align 8, !dbg !337, !tbaa !10
  %idx = call i64 @List.__index(i64 %args, i64 %ai35), !dbg !337
  %call36 = call i64 @codegen_expr(i64 %ctx34, i64 %idx), !dbg !337
  store i64 %call36, ptr %v, align 8, !dbg !337, !tbaa !10
    #dbg_declare(ptr %v, !293, !DIExpression(), !338)
  %v37 = load i64, ptr %v, align 8, !dbg !337, !tbaa !10
  %eq38 = icmp eq i64 %v37, 0, !dbg !337
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !337
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !337
  br i1 %cond40, label %then41, label %else42, !dbg !337

while.end:                                        ; preds = %while.cond
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !339, !tbaa !10
  %arg_vals54 = load i64, ptr %arg_vals, align 8, !dbg !339, !tbaa !10
  %ref = load ptr, ptr %arg_vals, align 8, !dbg !339, !tbaa !340
  %call55 = call i64 @call_with_actual_fn_type(i64 %ctx53, i64 %call7, i64 %call10, ptr %ref, i64 %call30), !dbg !339
  %raw_ret_zext = alloca i64, align 8, !dbg !339
  store i64 %call55, ptr %raw_ret_zext, align 8, !dbg !339
    #dbg_declare(ptr %raw_ret_zext, !294, !DIExpression(), !342)
  %fname56 = load i64, ptr %fname, align 8, !dbg !343, !tbaa !10
  %call57 = call i64 @caps_trap_inner_name(i64 %fname56), !dbg !343
  %inner_name = alloca i64, align 8, !dbg !343
  store i64 %call57, ptr %inner_name, align 8, !dbg !343
    #dbg_declare(ptr %inner_name, !295, !DIExpression(), !344)
  %raw_ret = alloca i64, align 8, !dbg !345
  store i64 %call55, ptr %raw_ret, align 8, !dbg !345, !tbaa !10
    #dbg_declare(ptr %raw_ret, !296, !DIExpression(), !346)
  %call58 = call i64 @__cgi_caps_str_eq(i64 %call57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !345
  %cond59 = trunc i64 %call58 to i1, !dbg !345
  br i1 %cond59, label %then60, label %else61, !dbg !345

then41:                                           ; preds = %while.body
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !347, !tbaa !10
  %s.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !347
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 10, !dbg !347
  %ty_i6447 = load i64, ptr %field46, align 8, !dbg !347
  %call48 = call i64 @LLVMConstInt(i64 %ty_i6447, i64 0, i64 0), !dbg !347
  store i64 %call48, ptr %v, align 8, !dbg !347, !tbaa !10
  br label %merge43, !dbg !347

else42:                                           ; preds = %while.body
  br label %merge43, !dbg !347

merge43:                                          ; preds = %else42, %then41
  %ifval = phi i64 [ %call48, %then41 ], [ 0, %else42 ], !dbg !347
  %arg_vals49 = load i64, ptr %arg_vals, align 8, !dbg !347, !tbaa !10
  %v50 = load i64, ptr %v, align 8, !dbg !347, !tbaa !10
  %call51 = call i64 @List.push(i64 %arg_vals49, i64 %v50), !dbg !347
  %ai52 = load i64, ptr %ai, align 8, !dbg !348, !tbaa !10
  %add = add i64 %ai52, 1, !dbg !348
  store i64 %add, ptr %ai, align 8, !dbg !348, !tbaa !10
  br label %while.cond, !dbg !348

then60:                                           ; preds = %while.end
  %ctx63 = load i64, ptr %ctx, align 8, !dbg !349, !tbaa !10
  %s.ptr64 = inttoptr i64 %ctx63 to ptr, !dbg !349
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 2, !dbg !349
  %builder = load i64, ptr %field65, align 8, !dbg !349
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !349, !tbaa !10
  %s.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !349
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 9, !dbg !349
  %ty_i32 = load i64, ptr %field68, align 8, !dbg !349
  %call69 = call i64 @LLVMBuildTrunc(i64 %builder, i64 %call55, i64 %ty_i32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !349
  %trunc32 = alloca i64, align 8, !dbg !349
  store i64 %call69, ptr %trunc32, align 8, !dbg !349
    #dbg_declare(ptr %trunc32, !297, !DIExpression(), !350)
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !351, !tbaa !10
  %s.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !351
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 2, !dbg !351
  %builder73 = load i64, ptr %field72, align 8, !dbg !351
  %ctx74 = load i64, ptr %ctx, align 8, !dbg !351, !tbaa !10
  %s.ptr75 = inttoptr i64 %ctx74 to ptr, !dbg !351
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 10, !dbg !351
  %ty_i6477 = load i64, ptr %field76, align 8, !dbg !351
  %call78 = call i64 @LLVMBuildSExt(i64 %builder73, i64 %call69, i64 %ty_i6477, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !351
  store i64 %call78, ptr %raw_ret, align 8, !dbg !351, !tbaa !10
  br label %merge62, !dbg !351

else61:                                           ; preds = %while.end
  %call79 = call i64 @__cgi_caps_str_eq(i64 %call57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !351
  %cond80 = trunc i64 %call79 to i1, !dbg !351
  br i1 %cond80, label %then81, label %else82, !dbg !351

merge62:                                          ; preds = %merge83, %then60
  %ifval158 = phi i64 [ %call78, %then60 ], [ %ifval157, %merge83 ], !dbg !352
  %ctx159 = load i64, ptr %ctx, align 8, !dbg !353, !tbaa !10
  %call160 = call i64 @__cgi_caps_get_check_fn(i64 %ctx159), !dbg !353
  %check_fn = alloca i64, align 8, !dbg !353
  store i64 %call160, ptr %check_fn, align 8, !dbg !353
    #dbg_declare(ptr %check_fn, !301, !DIExpression(), !354)
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !355, !tbaa !10
  %call162 = call i64 @__cgi_caps_get_check_fn_ty(i64 %ctx161), !dbg !355
  %check_ty = alloca i64, align 8, !dbg !355
  store i64 %call162, ptr %check_ty, align 8, !dbg !355
    #dbg_declare(ptr %check_ty, !302, !DIExpression(), !356)
  %no_args = alloca i64, align 8, !dbg !357
  %call163 = call i64 @List.new(), !dbg !357
  store i64 %call163, ptr %no_args, align 8, !dbg !357, !tbaa !10
    #dbg_declare(ptr %no_args, !303, !DIExpression(), !358)
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !359, !tbaa !10
  %s.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !359
  %field166 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr165, i32 0, i32 2, !dbg !359
  %builder167 = load i64, ptr %field166, align 8, !dbg !359
  %no_args168 = load i64, ptr %no_args, align 8, !dbg !359, !tbaa !10
  %call169 = call i64 @vela_build_call(i64 %builder167, i64 %call162, i64 %call160, i64 %no_args168, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !359
  %syscall_nr = alloca i64, align 8, !dbg !359
  store i64 %call169, ptr %syscall_nr, align 8, !dbg !359
    #dbg_declare(ptr %syscall_nr, !304, !DIExpression(), !360)
  %ctx170 = load i64, ptr %ctx, align 8, !dbg !361, !tbaa !10
  %s.ptr171 = inttoptr i64 %ctx170 to ptr, !dbg !361
  %field172 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr171, i32 0, i32 10, !dbg !361
  %ty_i64173 = load i64, ptr %field172, align 8, !dbg !361
  %call174 = call i64 @LLVMConstInt(i64 %ty_i64173, i64 -1, i64 0), !dbg !361
  %neg1 = alloca i64, align 8, !dbg !361
  store i64 %call174, ptr %neg1, align 8, !dbg !361
    #dbg_declare(ptr %neg1, !305, !DIExpression(), !362)
  %ctx175 = load i64, ptr %ctx, align 8, !dbg !363, !tbaa !10
  %s.ptr176 = inttoptr i64 %ctx175 to ptr, !dbg !363
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr176, i32 0, i32 2, !dbg !363
  %builder178 = load i64, ptr %field177, align 8, !dbg !363
  %call179 = call i64 @LLVMBuildICmp(i64 %builder178, i64 32, i64 %call169, i64 %call174, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !363
  %is_ok = alloca i64, align 8, !dbg !363
  store i64 %call179, ptr %is_ok, align 8, !dbg !363
    #dbg_declare(ptr %is_ok, !306, !DIExpression(), !364)
  %ctx180 = load i64, ptr %ctx, align 8, !dbg !365, !tbaa !10
  %s.ptr181 = inttoptr i64 %ctx180 to ptr, !dbg !365
  %field182 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr181, i32 0, i32 22, !dbg !365
  %current_fn = load i64, ptr %field182, align 8, !dbg !365
  %current_fn183 = alloca i64, align 8, !dbg !365
  store i64 %current_fn, ptr %current_fn183, align 8, !dbg !365
    #dbg_declare(ptr %current_fn183, !307, !DIExpression(), !366)
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !367, !tbaa !10
  %s.ptr185 = inttoptr i64 %ctx184 to ptr, !dbg !367
  %field186 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr185, i32 0, i32 0, !dbg !367
  %llvm_ctx = load i64, ptr %field186, align 8, !dbg !367
  %call187 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !367
  %ok_bb = alloca i64, align 8, !dbg !367
  store i64 %call187, ptr %ok_bb, align 8, !dbg !367
    #dbg_declare(ptr %ok_bb, !308, !DIExpression(), !368)
  %ctx188 = load i64, ptr %ctx, align 8, !dbg !369, !tbaa !10
  %s.ptr189 = inttoptr i64 %ctx188 to ptr, !dbg !369
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr189, i32 0, i32 0, !dbg !369
  %llvm_ctx191 = load i64, ptr %field190, align 8, !dbg !369
  %call192 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx191, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !369
  %err_bb = alloca i64, align 8, !dbg !369
  store i64 %call192, ptr %err_bb, align 8, !dbg !369
    #dbg_declare(ptr %err_bb, !309, !DIExpression(), !370)
  %ctx193 = load i64, ptr %ctx, align 8, !dbg !371, !tbaa !10
  %s.ptr194 = inttoptr i64 %ctx193 to ptr, !dbg !371
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr194, i32 0, i32 0, !dbg !371
  %llvm_ctx196 = load i64, ptr %field195, align 8, !dbg !371
  %call197 = call i64 @LLVMAppendBasicBlockInContext(i64 %llvm_ctx196, i64 %current_fn, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !371
  %done_bb = alloca i64, align 8, !dbg !371
  store i64 %call197, ptr %done_bb, align 8, !dbg !371
    #dbg_declare(ptr %done_bb, !310, !DIExpression(), !372)
  %ctx198 = load i64, ptr %ctx, align 8, !dbg !371, !tbaa !10
  %s.ptr199 = inttoptr i64 %ctx198 to ptr, !dbg !371
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr199, i32 0, i32 2, !dbg !371
  %builder201 = load i64, ptr %field200, align 8, !dbg !371
  %call202 = call i64 @LLVMBuildCondBr(i64 %builder201, i64 %call179, i64 %call187, i64 %call192), !dbg !371
  %ctx203 = load i64, ptr %ctx, align 8, !dbg !371, !tbaa !10
  %s.ptr204 = inttoptr i64 %ctx203 to ptr, !dbg !371
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr204, i32 0, i32 2, !dbg !371
  %builder206 = load i64, ptr %field205, align 8, !dbg !371
  %call207 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder206, i64 %call187), !dbg !371
  %ctx208 = load i64, ptr %ctx, align 8, !dbg !373, !tbaa !10
  %s.ptr209 = inttoptr i64 %ctx208 to ptr, !dbg !373
  %field210 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr209, i32 0, i32 10, !dbg !373
  %ty_i64211 = load i64, ptr %field210, align 8, !dbg !373
  %call212 = call i64 @LLVMConstInt(i64 %ty_i64211, i64 8, i64 0), !dbg !373
  %eight = alloca i64, align 8, !dbg !373
  store i64 %call212, ptr %eight, align 8, !dbg !373
    #dbg_declare(ptr %eight, !311, !DIExpression(), !374)
  %ctx213 = load i64, ptr %ctx, align 8, !dbg !375, !tbaa !10
  %s.ptr214 = inttoptr i64 %ctx213 to ptr, !dbg !375
  %field215 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr214, i32 0, i32 2, !dbg !375
  %builder216 = load i64, ptr %field215, align 8, !dbg !375
  %raw_ret217 = load i64, ptr %raw_ret, align 8, !dbg !375, !tbaa !10
  %call218 = call i64 @LLVMBuildShl(i64 %builder216, i64 %raw_ret217, i64 %call212, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !375
  %ok_shifted = alloca i64, align 8, !dbg !375
  store i64 %call218, ptr %ok_shifted, align 8, !dbg !375
    #dbg_declare(ptr %ok_shifted, !312, !DIExpression(), !376)
  %ctx219 = load i64, ptr %ctx, align 8, !dbg !375, !tbaa !10
  %s.ptr220 = inttoptr i64 %ctx219 to ptr, !dbg !375
  %field221 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr220, i32 0, i32 2, !dbg !375
  %builder222 = load i64, ptr %field221, align 8, !dbg !375
  %call223 = call i64 @LLVMBuildBr(i64 %builder222, i64 %call197), !dbg !375
  %ctx224 = load i64, ptr %ctx, align 8, !dbg !375, !tbaa !10
  %s.ptr225 = inttoptr i64 %ctx224 to ptr, !dbg !375
  %field226 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr225, i32 0, i32 2, !dbg !375
  %builder227 = load i64, ptr %field226, align 8, !dbg !375
  %call228 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder227, i64 %call192), !dbg !375
  %ctx229 = load i64, ptr %ctx, align 8, !dbg !377, !tbaa !10
  %call230 = call i64 @__cgi_caps_get_sv_type(i64 %ctx229), !dbg !377
  %sv_ty = alloca i64, align 8, !dbg !377
  store i64 %call230, ptr %sv_ty, align 8, !dbg !377
    #dbg_declare(ptr %sv_ty, !313, !DIExpression(), !378)
  %ctx231 = load i64, ptr %ctx, align 8, !dbg !379, !tbaa !10
  %s.ptr232 = inttoptr i64 %ctx231 to ptr, !dbg !379
  %field233 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr232, i32 0, i32 2, !dbg !379
  %builder234 = load i64, ptr %field233, align 8, !dbg !379
  %call235 = call i64 @LLVMBuildMalloc(i64 %builder234, i64 %call230, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !379
  %sv_ptr = alloca i64, align 8, !dbg !379
  store i64 %call235, ptr %sv_ptr, align 8, !dbg !379
    #dbg_declare(ptr %sv_ptr, !314, !DIExpression(), !380)
  %ctx236 = load i64, ptr %ctx, align 8, !dbg !381, !tbaa !10
  %s.ptr237 = inttoptr i64 %ctx236 to ptr, !dbg !381
  %field238 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr237, i32 0, i32 2, !dbg !381
  %builder239 = load i64, ptr %field238, align 8, !dbg !381
  %call240 = call i64 @vela_build_struct_gep(i64 %builder239, i64 %call230, i64 %call235, i64 0, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !381
  %gep0 = alloca i64, align 8, !dbg !381
  store i64 %call240, ptr %gep0, align 8, !dbg !381
    #dbg_declare(ptr %gep0, !315, !DIExpression(), !382)
  %ctx241 = load i64, ptr %ctx, align 8, !dbg !381, !tbaa !10
  %s.ptr242 = inttoptr i64 %ctx241 to ptr, !dbg !381
  %field243 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr242, i32 0, i32 2, !dbg !381
  %builder244 = load i64, ptr %field243, align 8, !dbg !381
  %call245 = call i64 @LLVMBuildStore(i64 %builder244, i64 %call169, i64 %call240), !dbg !381
  %ctx246 = load i64, ptr %ctx, align 8, !dbg !383, !tbaa !10
  %s.ptr247 = inttoptr i64 %ctx246 to ptr, !dbg !383
  %field248 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr247, i32 0, i32 2, !dbg !383
  %builder249 = load i64, ptr %field248, align 8, !dbg !383
  %call250 = call i64 @vela_build_struct_gep(i64 %builder249, i64 %call230, i64 %call235, i64 1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !383
  %gep1 = alloca i64, align 8, !dbg !383
  store i64 %call250, ptr %gep1, align 8, !dbg !383
    #dbg_declare(ptr %gep1, !316, !DIExpression(), !384)
  %ctx251 = load i64, ptr %ctx, align 8, !dbg !383, !tbaa !10
  %s.ptr252 = inttoptr i64 %ctx251 to ptr, !dbg !383
  %field253 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr252, i32 0, i32 2, !dbg !383
  %builder254 = load i64, ptr %field253, align 8, !dbg !383
  %ctx255 = load i64, ptr %ctx, align 8, !dbg !383, !tbaa !10
  %s.ptr256 = inttoptr i64 %ctx255 to ptr, !dbg !383
  %field257 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr256, i32 0, i32 10, !dbg !383
  %ty_i64258 = load i64, ptr %field257, align 8, !dbg !383
  %call259 = call i64 @LLVMConstInt(i64 %ty_i64258, i64 0, i64 0), !dbg !383
  %call260 = call i64 @LLVMBuildStore(i64 %builder254, i64 %call259, i64 %call250), !dbg !383
  %ctx261 = load i64, ptr %ctx, align 8, !dbg !385, !tbaa !10
  %s.ptr262 = inttoptr i64 %ctx261 to ptr, !dbg !385
  %field263 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr262, i32 0, i32 2, !dbg !385
  %builder264 = load i64, ptr %field263, align 8, !dbg !385
  %ctx265 = load i64, ptr %ctx, align 8, !dbg !385, !tbaa !10
  %s.ptr266 = inttoptr i64 %ctx265 to ptr, !dbg !385
  %field267 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr266, i32 0, i32 10, !dbg !385
  %ty_i64268 = load i64, ptr %field267, align 8, !dbg !385
  %call269 = call i64 @LLVMBuildPtrToInt(i64 %builder264, i64 %call235, i64 %ty_i64268, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !385
  %ptr_int = alloca i64, align 8, !dbg !385
  store i64 %call269, ptr %ptr_int, align 8, !dbg !385
    #dbg_declare(ptr %ptr_int, !317, !DIExpression(), !386)
  %ctx270 = load i64, ptr %ctx, align 8, !dbg !387, !tbaa !10
  %s.ptr271 = inttoptr i64 %ctx270 to ptr, !dbg !387
  %field272 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr271, i32 0, i32 2, !dbg !387
  %builder273 = load i64, ptr %field272, align 8, !dbg !387
  %call274 = call i64 @LLVMBuildShl(i64 %builder273, i64 %call269, i64 %call212, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !387
  %err_shifted = alloca i64, align 8, !dbg !387
  store i64 %call274, ptr %err_shifted, align 8, !dbg !387
    #dbg_declare(ptr %err_shifted, !318, !DIExpression(), !388)
  %ctx275 = load i64, ptr %ctx, align 8, !dbg !389, !tbaa !10
  %s.ptr276 = inttoptr i64 %ctx275 to ptr, !dbg !389
  %field277 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr276, i32 0, i32 10, !dbg !389
  %ty_i64278 = load i64, ptr %field277, align 8, !dbg !389
  %call279 = call i64 @LLVMConstInt(i64 %ty_i64278, i64 1, i64 0), !dbg !389
  %one = alloca i64, align 8, !dbg !389
  store i64 %call279, ptr %one, align 8, !dbg !389
    #dbg_declare(ptr %one, !319, !DIExpression(), !390)
  %ctx280 = load i64, ptr %ctx, align 8, !dbg !391, !tbaa !10
  %s.ptr281 = inttoptr i64 %ctx280 to ptr, !dbg !391
  %field282 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr281, i32 0, i32 2, !dbg !391
  %builder283 = load i64, ptr %field282, align 8, !dbg !391
  %call284 = call i64 @LLVMBuildOr(i64 %builder283, i64 %call274, i64 %call279, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !391
  %err_val = alloca i64, align 8, !dbg !391
  store i64 %call284, ptr %err_val, align 8, !dbg !391
    #dbg_declare(ptr %err_val, !320, !DIExpression(), !392)
  %ctx285 = load i64, ptr %ctx, align 8, !dbg !391, !tbaa !10
  %s.ptr286 = inttoptr i64 %ctx285 to ptr, !dbg !391
  %field287 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr286, i32 0, i32 2, !dbg !391
  %builder288 = load i64, ptr %field287, align 8, !dbg !391
  %call289 = call i64 @LLVMBuildBr(i64 %builder288, i64 %call197), !dbg !391
  %ctx290 = load i64, ptr %ctx, align 8, !dbg !391, !tbaa !10
  %s.ptr291 = inttoptr i64 %ctx290 to ptr, !dbg !391
  %field292 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr291, i32 0, i32 2, !dbg !391
  %builder293 = load i64, ptr %field292, align 8, !dbg !391
  %call294 = call i64 @LLVMPositionBuilderAtEnd(i64 %builder293, i64 %call197), !dbg !391
  %ctx295 = load i64, ptr %ctx, align 8, !dbg !393, !tbaa !10
  %s.ptr296 = inttoptr i64 %ctx295 to ptr, !dbg !393
  %field297 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr296, i32 0, i32 2, !dbg !393
  %builder298 = load i64, ptr %field297, align 8, !dbg !393
  %ctx299 = load i64, ptr %ctx, align 8, !dbg !393, !tbaa !10
  %s.ptr300 = inttoptr i64 %ctx299 to ptr, !dbg !393
  %field301 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr300, i32 0, i32 10, !dbg !393
  %ty_i64302 = load i64, ptr %field301, align 8, !dbg !393
  %call303 = call i64 @LLVMBuildPhi(i64 %builder298, i64 %ty_i64302, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !393
  %phi = alloca i64, align 8, !dbg !393
  store i64 %call303, ptr %phi, align 8, !dbg !393
    #dbg_declare(ptr %phi, !321, !DIExpression(), !394)
  %call304 = call i64 @vela_phi_add_incoming2(i64 %call303, i64 %call218, i64 %call187, i64 %call284, i64 %call192), !dbg !393
  ret i64 %call303, !dbg !395

then81:                                           ; preds = %else61
  %ctx84 = load i64, ptr %ctx, align 8, !dbg !396, !tbaa !10
  %s.ptr85 = inttoptr i64 %ctx84 to ptr, !dbg !396
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 2, !dbg !396
  %builder87 = load i64, ptr %field86, align 8, !dbg !396
  %ctx88 = load i64, ptr %ctx, align 8, !dbg !396, !tbaa !10
  %s.ptr89 = inttoptr i64 %ctx88 to ptr, !dbg !396
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 8, !dbg !396
  %ty_i16 = load i64, ptr %field90, align 8, !dbg !396
  %call91 = call i64 @LLVMBuildTrunc(i64 %builder87, i64 %call55, i64 %ty_i16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !396
  %trunc16 = alloca i64, align 8, !dbg !396
  store i64 %call91, ptr %trunc16, align 8, !dbg !396
    #dbg_declare(ptr %trunc16, !298, !DIExpression(), !397)
  %ctx92 = load i64, ptr %ctx, align 8, !dbg !398, !tbaa !10
  %s.ptr93 = inttoptr i64 %ctx92 to ptr, !dbg !398
  %field94 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr93, i32 0, i32 2, !dbg !398
  %builder95 = load i64, ptr %field94, align 8, !dbg !398
  %ctx96 = load i64, ptr %ctx, align 8, !dbg !398, !tbaa !10
  %s.ptr97 = inttoptr i64 %ctx96 to ptr, !dbg !398
  %field98 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr97, i32 0, i32 10, !dbg !398
  %ty_i6499 = load i64, ptr %field98, align 8, !dbg !398
  %call100 = call i64 @LLVMBuildSExt(i64 %builder95, i64 %call91, i64 %ty_i6499, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !398
  store i64 %call100, ptr %raw_ret, align 8, !dbg !398, !tbaa !10
  br label %merge83, !dbg !398

else82:                                           ; preds = %else61
  %call101 = call i64 @__cgi_caps_str_eq(i64 %call57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !398
  %cond102 = trunc i64 %call101 to i1, !dbg !398
  br i1 %cond102, label %then103, label %else104, !dbg !398

merge83:                                          ; preds = %merge105, %then81
  %ifval157 = phi i64 [ %call100, %then81 ], [ %ifval156, %merge105 ], !dbg !352
  br label %merge62, !dbg !352

then103:                                          ; preds = %else82
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !399, !tbaa !10
  %s.ptr107 = inttoptr i64 %ctx106 to ptr, !dbg !399
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 2, !dbg !399
  %builder109 = load i64, ptr %field108, align 8, !dbg !399
  %ctx110 = load i64, ptr %ctx, align 8, !dbg !399, !tbaa !10
  %s.ptr111 = inttoptr i64 %ctx110 to ptr, !dbg !399
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 7, !dbg !399
  %ty_i8 = load i64, ptr %field112, align 8, !dbg !399
  %call113 = call i64 @LLVMBuildTrunc(i64 %builder109, i64 %call55, i64 %ty_i8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !399
  %trunc8 = alloca i64, align 8, !dbg !399
  store i64 %call113, ptr %trunc8, align 8, !dbg !399
    #dbg_declare(ptr %trunc8, !299, !DIExpression(), !400)
  %ctx114 = load i64, ptr %ctx, align 8, !dbg !401, !tbaa !10
  %s.ptr115 = inttoptr i64 %ctx114 to ptr, !dbg !401
  %field116 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr115, i32 0, i32 2, !dbg !401
  %builder117 = load i64, ptr %field116, align 8, !dbg !401
  %ctx118 = load i64, ptr %ctx, align 8, !dbg !401, !tbaa !10
  %s.ptr119 = inttoptr i64 %ctx118 to ptr, !dbg !401
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr119, i32 0, i32 10, !dbg !401
  %ty_i64121 = load i64, ptr %field120, align 8, !dbg !401
  %call122 = call i64 @LLVMBuildSExt(i64 %builder117, i64 %call113, i64 %ty_i64121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !401
  store i64 %call122, ptr %raw_ret, align 8, !dbg !401, !tbaa !10
  br label %merge105, !dbg !401

else104:                                          ; preds = %else82
  %call123 = call i64 @__cgi_caps_str_eq(i64 %call57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !401
  %cond124 = trunc i64 %call123 to i1, !dbg !401
  br i1 %cond124, label %then125, label %else126, !dbg !401

merge105:                                         ; preds = %merge127, %then103
  %ifval156 = phi i64 [ %call122, %then103 ], [ %ifval155, %merge127 ], !dbg !352
  br label %merge83, !dbg !352

then125:                                          ; preds = %else104
  %ctx128 = load i64, ptr %ctx, align 8, !dbg !401, !tbaa !10
  %call129 = call i64 @codegen_target_ptr_bits(i64 %ctx128), !dbg !401
  %eq130 = icmp eq i64 %call129, 32, !dbg !401
  %eq.i64131 = zext i1 %eq130 to i64, !dbg !401
  %cond132 = trunc i64 %eq.i64131 to i1, !dbg !401
  br i1 %cond132, label %then133, label %else134, !dbg !401

else126:                                          ; preds = %else104
  br label %merge127, !dbg !352

merge127:                                         ; preds = %else126, %merge135
  %ifval155 = phi i64 [ %ifval154, %merge135 ], [ 0, %else126 ], !dbg !352
  br label %merge105, !dbg !352

then133:                                          ; preds = %then125
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !402, !tbaa !10
  %s.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !402
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 2, !dbg !402
  %builder139 = load i64, ptr %field138, align 8, !dbg !402
  %ctx140 = load i64, ptr %ctx, align 8, !dbg !402, !tbaa !10
  %s.ptr141 = inttoptr i64 %ctx140 to ptr, !dbg !402
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 9, !dbg !402
  %ty_i32143 = load i64, ptr %field142, align 8, !dbg !402
  %call144 = call i64 @LLVMBuildTrunc(i64 %builder139, i64 %call55, i64 %ty_i32143, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !402
  %trunc_i = alloca i64, align 8, !dbg !402
  store i64 %call144, ptr %trunc_i, align 8, !dbg !402
    #dbg_declare(ptr %trunc_i, !300, !DIExpression(), !403)
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !352, !tbaa !10
  %s.ptr146 = inttoptr i64 %ctx145 to ptr, !dbg !352
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 2, !dbg !352
  %builder148 = load i64, ptr %field147, align 8, !dbg !352
  %ctx149 = load i64, ptr %ctx, align 8, !dbg !352, !tbaa !10
  %s.ptr150 = inttoptr i64 %ctx149 to ptr, !dbg !352
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 10, !dbg !352
  %ty_i64152 = load i64, ptr %field151, align 8, !dbg !352
  %call153 = call i64 @LLVMBuildSExt(i64 %builder148, i64 %call144, i64 %ty_i64152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !352
  store i64 %call153, ptr %raw_ret, align 8, !dbg !352, !tbaa !10
  br label %merge135, !dbg !352

else134:                                          ; preds = %then125
  br label %merge135, !dbg !352

merge135:                                         ; preds = %else134, %then133
  %ifval154 = phi i64 [ %call153, %then133 ], [ 0, %else134 ], !dbg !352
  br label %merge127, !dbg !352
}

declare i64 @CodegenCtx.lookup_foreign_fn_val(i64, i64)

declare i64 @CodegenCtx.lookup_foreign_fn_ty(i64, i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/ffi_capabilities.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__cgi_caps_str_eq", linkageName: "__cgi_caps_str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "an", scope: !2, file: !1, line: 69, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 71, type: !7)
!9 = !DILocation(line: 69, column: 5, scope: !2)
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = !DILocation(line: 69, scope: !2)
!15 = !DILocation(line: 70, column: 26, scope: !2)
!16 = !DILocation(line: 71, column: 5, scope: !2)
!17 = !DILocation(line: 71, scope: !2)
!18 = !DILocation(line: 72, column: 5, scope: !2)
!19 = !DILocation(line: 76, column: 5, scope: !2)
!20 = !DILocation(line: 73, column: 45, scope: !2)
!21 = !DILocation(line: 74, column: 11, scope: !2)
!22 = distinct !DISubprogram(name: "__cgi_caps_starts_with", linkageName: "__cgi_caps_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !25, !26}
!24 = !DILocalVariable(name: "sn", scope: !22, file: !1, line: 80, type: !7)
!25 = !DILocalVariable(name: "pn", scope: !22, file: !1, line: 81, type: !7)
!26 = !DILocalVariable(name: "i", scope: !22, file: !1, line: 83, type: !7)
!27 = !DILocation(line: 80, column: 5, scope: !22)
!28 = !DILocation(line: 80, scope: !22)
!29 = !DILocation(line: 81, column: 5, scope: !22)
!30 = !DILocation(line: 81, scope: !22)
!31 = !DILocation(line: 82, column: 18, scope: !22)
!32 = !DILocation(line: 83, column: 5, scope: !22)
!33 = !DILocation(line: 83, scope: !22)
!34 = !DILocation(line: 84, column: 5, scope: !22)
!35 = !DILocation(line: 88, column: 5, scope: !22)
!36 = !DILocation(line: 85, column: 50, scope: !22)
!37 = !DILocation(line: 86, column: 11, scope: !22)
!38 = distinct !DISubprogram(name: "__cgi_caps_match_lit", linkageName: "__cgi_caps_match_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40, !41, !42}
!40 = !DILocalVariable(name: "sn", scope: !38, file: !1, line: 92, type: !7)
!41 = !DILocalVariable(name: "ln", scope: !38, file: !1, line: 93, type: !7)
!42 = !DILocalVariable(name: "i", scope: !38, file: !1, line: 95, type: !7)
!43 = !DILocation(line: 92, column: 5, scope: !38)
!44 = !DILocation(line: 92, scope: !38)
!45 = !DILocation(line: 93, column: 5, scope: !38)
!46 = !DILocation(line: 93, scope: !38)
!47 = !DILocation(line: 94, column: 26, scope: !38)
!48 = !DILocation(line: 95, column: 5, scope: !38)
!49 = !DILocation(line: 95, scope: !38)
!50 = !DILocation(line: 96, column: 5, scope: !38)
!51 = !DILocation(line: 100, column: 5, scope: !38)
!52 = !DILocation(line: 97, column: 55, scope: !38)
!53 = !DILocation(line: 98, column: 11, scope: !38)
!54 = distinct !DISubprogram(name: "__cgi_caps_find_semi", linkageName: "__cgi_caps_find_semi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !57}
!56 = !DILocalVariable(name: "sn", scope: !54, file: !1, line: 104, type: !7)
!57 = !DILocalVariable(name: "i", scope: !54, file: !1, line: 105, type: !7)
!58 = !DILocation(line: 104, column: 5, scope: !54)
!59 = !DILocation(line: 104, scope: !54)
!60 = !DILocation(line: 105, column: 5, scope: !54)
!61 = !DILocation(line: 105, scope: !54)
!62 = !DILocation(line: 106, column: 5, scope: !54)
!63 = !DILocation(line: 110, column: 5, scope: !54)
!64 = !DILocation(line: 107, column: 34, scope: !54)
!65 = !DILocation(line: 108, column: 11, scope: !54)
!66 = distinct !DISubprogram(name: "__cgi_caps_find_annot", linkageName: "__cgi_caps_find_annot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !69, !70, !71}
!68 = !DILocalVariable(name: "annots", scope: !66, file: !1, line: 116, type: !7)
!69 = !DILocalVariable(name: "n", scope: !66, file: !1, line: 117, type: !7)
!70 = !DILocalVariable(name: "i", scope: !66, file: !1, line: 118, type: !7)
!71 = !DILocalVariable(name: "a", scope: !66, file: !1, line: 120, type: !7)
!72 = !DILocation(line: 116, column: 5, scope: !66)
!73 = !DILocation(line: 116, scope: !66)
!74 = !DILocation(line: 117, column: 5, scope: !66)
!75 = !DILocation(line: 117, scope: !66)
!76 = !DILocation(line: 118, column: 5, scope: !66)
!77 = !DILocation(line: 118, scope: !66)
!78 = !DILocation(line: 119, column: 5, scope: !66)
!79 = !DILocation(line: 120, column: 9, scope: !66)
!80 = !DILocation(line: 120, scope: !66)
!81 = !DILocation(line: 124, column: 5, scope: !66)
!82 = !DILocation(line: 121, column: 57, scope: !66)
!83 = !DILocation(line: 122, column: 11, scope: !66)
!84 = distinct !DISubprogram(name: "__cgi_caps_is_trap", linkageName: "__cgi_caps_is_trap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87, !88}
!86 = !DILocalVariable(name: "sn", scope: !84, file: !1, line: 133, type: !7)
!87 = !DILocalVariable(name: "pos", scope: !84, file: !1, line: 134, type: !7)
!88 = !DILocalVariable(name: "at_boundary", scope: !84, file: !1, line: 136, type: !7)
!89 = !DILocation(line: 131, column: 41, scope: !84)
!90 = !DILocation(line: 133, column: 5, scope: !84)
!91 = !DILocation(line: 133, scope: !84)
!92 = !DILocation(line: 134, column: 5, scope: !84)
!93 = !DILocation(line: 134, scope: !84)
!94 = !DILocation(line: 135, column: 5, scope: !84)
!95 = !DILocation(line: 136, column: 9, scope: !84)
!96 = !DILocation(line: 144, column: 5, scope: !84)
!97 = !DILocation(line: 136, scope: !84)
!98 = !DILocation(line: 139, column: 17, scope: !84)
!99 = !DILocation(line: 142, column: 13, scope: !84)
!100 = distinct !DISubprogram(name: "__cgi_caps_is_result_sv", linkageName: "__cgi_caps_is_result_sv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102, !103, !104}
!102 = !DILocalVariable(name: "gname", scope: !100, file: !1, line: 155, type: !7)
!103 = !DILocalVariable(name: "targs", scope: !100, file: !1, line: 157, type: !7)
!104 = !DILocalVariable(name: "second", scope: !100, file: !1, line: 159, type: !7)
!105 = !DILocation(line: 167, column: 16, scope: !100)
!106 = !DILocation(line: 155, column: 13, scope: !100)
!107 = !DILocation(line: 155, scope: !100)
!108 = !DILocation(line: 164, column: 24, scope: !100)
!109 = !DILocation(line: 156, column: 62, scope: !100)
!110 = !DILocation(line: 157, column: 13, scope: !100)
!111 = !DILocation(line: 157, scope: !100)
!112 = !DILocation(line: 158, column: 39, scope: !100)
!113 = !DILocation(line: 159, column: 13, scope: !100)
!114 = !DILocation(line: 159, scope: !100)
!115 = !DILocation(line: 162, column: 21, scope: !100)
!116 = distinct !DISubprogram(name: "__cgi_caps_scalar_ok", linkageName: "__cgi_caps_scalar_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !117)
!117 = !{!118}
!118 = !DILocalVariable(name: "nm", scope: !116, file: !1, line: 176, type: !7)
!119 = !DILocation(line: 193, column: 16, scope: !116)
!120 = !DILocation(line: 195, column: 5, scope: !116)
!121 = !DILocation(line: 174, column: 33, scope: !116)
!122 = !DILocation(line: 176, column: 13, scope: !116)
!123 = !DILocation(line: 176, scope: !116)
!124 = !DILocation(line: 191, column: 13, scope: !116)
!125 = !DILocation(line: 177, column: 46, scope: !116)
!126 = !DILocation(line: 178, column: 47, scope: !116)
!127 = !DILocation(line: 179, column: 47, scope: !116)
!128 = !DILocation(line: 180, column: 47, scope: !116)
!129 = !DILocation(line: 181, column: 46, scope: !116)
!130 = !DILocation(line: 182, column: 47, scope: !116)
!131 = !DILocation(line: 183, column: 47, scope: !116)
!132 = !DILocation(line: 184, column: 47, scope: !116)
!133 = !DILocation(line: 185, column: 48, scope: !116)
!134 = !DILocation(line: 188, column: 47, scope: !116)
!135 = !DILocation(line: 189, column: 49, scope: !116)
!136 = !DILocation(line: 190, column: 49, scope: !116)
!137 = distinct !DISubprogram(name: "caps_lower_inner_t_to_llvm", linkageName: "caps_lower_inner_t_to_llvm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139, !140, !141}
!139 = !DILocalVariable(name: "gname", scope: !137, file: !1, line: 204, type: !7)
!140 = !DILocalVariable(name: "targs", scope: !137, file: !1, line: 206, type: !7)
!141 = !DILocalVariable(name: "inner", scope: !137, file: !1, line: 208, type: !7)
!142 = !DILocation(line: 217, column: 16, scope: !137)
!143 = !DILocation(line: 219, column: 5, scope: !137)
!144 = !DILocation(line: 204, column: 13, scope: !137)
!145 = !DILocation(line: 204, scope: !137)
!146 = !DILocation(line: 214, column: 24, scope: !137)
!147 = !DILocation(line: 205, column: 62, scope: !137)
!148 = !DILocation(line: 206, column: 13, scope: !137)
!149 = !DILocation(line: 206, scope: !137)
!150 = !DILocation(line: 207, column: 38, scope: !137)
!151 = !DILocation(line: 208, column: 13, scope: !137)
!152 = !DILocation(line: 208, scope: !137)
!153 = !DILocation(line: 210, column: 41, scope: !137)
!154 = !DILocation(line: 212, column: 21, scope: !137)
!155 = distinct !DISubprogram(name: "caps_inner_t_name", linkageName: "caps_inner_t_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157, !158, !159}
!157 = !DILocalVariable(name: "gname", scope: !155, file: !1, line: 229, type: !7)
!158 = !DILocalVariable(name: "targs", scope: !155, file: !1, line: 231, type: !7)
!159 = !DILocalVariable(name: "inner", scope: !155, file: !1, line: 233, type: !7)
!160 = !DILocation(line: 239, column: 16, scope: !155)
!161 = !DILocation(line: 241, column: 5, scope: !155)
!162 = !DILocation(line: 229, column: 13, scope: !155)
!163 = !DILocation(line: 229, scope: !155)
!164 = !DILocation(line: 236, column: 24, scope: !155)
!165 = !DILocation(line: 230, column: 62, scope: !155)
!166 = !DILocation(line: 231, column: 13, scope: !155)
!167 = !DILocation(line: 231, scope: !155)
!168 = !DILocation(line: 232, column: 38, scope: !155)
!169 = !DILocation(line: 233, column: 13, scope: !155)
!170 = !DILocation(line: 233, scope: !155)
!171 = !DILocation(line: 235, column: 40, scope: !155)
!172 = distinct !DISubprogram(name: "__cgi_caps_inner_is_void", linkageName: "__cgi_caps_inner_is_void", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !173)
!173 = !{!174, !175}
!174 = !DILocalVariable(name: "targs", scope: !172, file: !1, line: 248, type: !7)
!175 = !DILocalVariable(name: "inner", scope: !172, file: !1, line: 250, type: !7)
!176 = !DILocation(line: 258, column: 16, scope: !172)
!177 = !DILocation(line: 260, column: 5, scope: !172)
!178 = !DILocation(line: 248, column: 13, scope: !172)
!179 = !DILocation(line: 248, scope: !172)
!180 = !DILocation(line: 255, column: 24, scope: !172)
!181 = !DILocation(line: 249, column: 38, scope: !172)
!182 = !DILocation(line: 250, column: 13, scope: !172)
!183 = !DILocation(line: 250, scope: !172)
!184 = !DILocation(line: 253, column: 21, scope: !172)
!185 = distinct !DISubprogram(name: "__cgi_caps_ensure_init", linkageName: "__cgi_caps_ensure_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!186 = !DILocation(line: 272, column: 29, scope: !185)
!187 = !DILocation(line: 273, column: 19, scope: !185)
!188 = !DILocation(line: 274, column: 26, scope: !185)
!189 = !DILocation(line: 275, column: 29, scope: !185)
!190 = distinct !DISubprogram(name: "CodegenCtx.register_capabilities_foreign_block", linkageName: "CodegenCtx.register_capabilities_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !191)
!191 = !{!192, !193, !194, !195, !196, !197, !198, !199, !200, !201}
!192 = !DILocalVariable(name: "encoded", scope: !190, file: !1, line: 288, type: !7)
!193 = !DILocalVariable(name: "funcs", scope: !190, file: !1, line: 292, type: !7)
!194 = !DILocalVariable(name: "fcount", scope: !190, file: !1, line: 293, type: !7)
!195 = !DILocalVariable(name: "fi", scope: !190, file: !1, line: 296, type: !7)
!196 = !DILocalVariable(name: "fd", scope: !190, file: !1, line: 298, type: !7)
!197 = !DILocalVariable(name: "fname", scope: !190, file: !1, line: 299, type: !7)
!198 = !DILocalVariable(name: "fret", scope: !190, file: !1, line: 305, type: !7)
!199 = !DILocalVariable(name: "targs", scope: !190, file: !1, line: 319, type: !7)
!200 = !DILocalVariable(name: "inner", scope: !190, file: !1, line: 320, type: !7)
!201 = !DILocalVariable(name: "inner_name", scope: !190, file: !1, line: 345, type: !7)
!202 = !DILocation(line: 288, column: 9, scope: !190)
!203 = !DILocation(line: 288, scope: !190)
!204 = !DILocation(line: 289, column: 45, scope: !190)
!205 = !DILocation(line: 290, column: 51, scope: !190)
!206 = !DILocation(line: 292, column: 9, scope: !190)
!207 = !DILocation(line: 292, scope: !190)
!208 = !DILocation(line: 293, column: 9, scope: !190)
!209 = !DILocation(line: 293, scope: !190)
!210 = !DILocation(line: 294, column: 26, scope: !190)
!211 = !DILocation(line: 296, column: 9, scope: !190)
!212 = !DILocation(line: 296, scope: !190)
!213 = !DILocation(line: 297, column: 9, scope: !190)
!214 = !DILocation(line: 298, column: 13, scope: !190)
!215 = !DILocation(line: 298, scope: !190)
!216 = !DILocation(line: 299, column: 13, scope: !190)
!217 = !DILocation(line: 299, scope: !190)
!218 = !DILocation(line: 351, column: 16, scope: !190)
!219 = !DILocation(line: 302, column: 20, scope: !190)
!220 = !DILocation(line: 303, column: 17, scope: !190)
!221 = !DILocation(line: 305, column: 13, scope: !190)
!222 = !DILocation(line: 305, scope: !190)
!223 = !DILocation(line: 320, column: 33, scope: !190)
!224 = !DILocation(line: 345, column: 13, scope: !190)
!225 = !DILocation(line: 345, scope: !190)
!226 = !DILocation(line: 319, column: 33, scope: !190)
!227 = !DILocation(line: 319, scope: !190)
!228 = !DILocation(line: 320, scope: !190)
!229 = !DILocation(line: 347, column: 50, scope: !190)
!230 = distinct !DISubprogram(name: "is_capabilities_trap_foreign_fn", linkageName: "is_capabilities_trap_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !231)
!231 = !{!232}
!232 = !DILocalVariable(name: "i", scope: !230, file: !1, line: 359, type: !7)
!233 = !DILocation(line: 359, column: 5, scope: !230)
!234 = !DILocation(line: 359, scope: !230)
!235 = !DILocation(line: 360, column: 5, scope: !230)
!236 = !DILocation(line: 361, column: 11, scope: !230)
!237 = !DILocation(line: 364, column: 5, scope: !230)
!238 = !DILocation(line: 362, column: 64, scope: !230)
!239 = distinct !DISubprogram(name: "caps_trap_inner_name", linkageName: "caps_trap_inner_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !240)
!240 = !{!241}
!241 = !DILocalVariable(name: "i", scope: !239, file: !1, line: 371, type: !7)
!242 = !DILocation(line: 371, column: 5, scope: !239)
!243 = !DILocation(line: 371, scope: !239)
!244 = !DILocation(line: 372, column: 5, scope: !239)
!245 = !DILocation(line: 373, column: 11, scope: !239)
!246 = !DILocation(line: 378, column: 5, scope: !239)
!247 = !DILocation(line: 375, column: 13, scope: !239)
!248 = distinct !DISubprogram(name: "reset_capabilities_registry", linkageName: "reset_capabilities_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!249 = !DILocation(line: 383, column: 26, scope: !248)
!250 = !DILocation(line: 384, column: 29, scope: !248)
!251 = !DILocation(line: 385, column: 19, scope: !248)
!252 = distinct !DISubprogram(name: "pre_register_capabilities_foreign_blocks", linkageName: "pre_register_capabilities_foreign_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !253)
!253 = !{!254, !255, !256, !257}
!254 = !DILocalVariable(name: "n", scope: !252, file: !1, line: 391, type: !7)
!255 = !DILocalVariable(name: "has_trap_block", scope: !252, file: !1, line: 392, type: !7)
!256 = !DILocalVariable(name: "decl", scope: !252, file: !1, line: 394, type: !7)
!257 = !DILocalVariable(name: "enc", scope: !252, file: !1, line: 397, type: !7)
!258 = !DILocation(line: 391, column: 5, scope: !252)
!259 = !DILocation(line: 391, scope: !252)
!260 = !DILocation(line: 392, column: 5, scope: !252)
!261 = !DILocation(line: 392, scope: !252)
!262 = !DILocation(line: 393, column: 5, scope: !252)
!263 = !DILocation(line: 394, column: 9, scope: !252)
!264 = !DILocation(line: 394, scope: !252)
!265 = !DILocation(line: 399, column: 36, scope: !252)
!266 = !DILocation(line: 397, column: 17, scope: !252)
!267 = !DILocation(line: 397, scope: !252)
!268 = distinct !DISubprogram(name: "__cgi_caps_get_check_fn", linkageName: "__cgi_caps_get_check_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !269)
!269 = !{!270, !271, !272}
!270 = !DILocalVariable(name: "name", scope: !268, file: !1, line: 422, type: !7)
!271 = !DILocalVariable(name: "fn_val", scope: !268, file: !1, line: 423, type: !7)
!272 = !DILocalVariable(name: "ty", scope: !268, file: !1, line: 425, type: !7)
!273 = !DILocation(line: 422, column: 5, scope: !268)
!274 = !DILocation(line: 422, scope: !268)
!275 = !DILocation(line: 423, column: 5, scope: !268)
!276 = !DILocation(line: 423, scope: !268)
!277 = !DILocation(line: 424, column: 22, scope: !268)
!278 = !DILocation(line: 425, column: 5, scope: !268)
!279 = !DILocation(line: 425, scope: !268)
!280 = !DILocation(line: 426, column: 5, scope: !268)
!281 = distinct !DISubprogram(name: "__cgi_caps_get_check_fn_ty", linkageName: "__cgi_caps_get_check_fn_ty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!282 = !DILocation(line: 430, column: 5, scope: !281)
!283 = distinct !DISubprogram(name: "__cgi_caps_get_sv_type", linkageName: "__cgi_caps_get_sv_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!284 = !DILocation(line: 439, column: 5, scope: !283)
!285 = distinct !DISubprogram(name: "codegen_capabilities_trap_call", linkageName: "codegen_capabilities_trap_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !286)
!286 = !{!287, !288, !289, !290, !291, !292, !293, !294, !295, !296, !297, !298, !299, !300, !301, !302, !303, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313, !314, !315, !316, !317, !318, !319, !320, !321}
!287 = !DILocalVariable(name: "fn_val", scope: !285, file: !1, line: 457, type: !7)
!288 = !DILocalVariable(name: "fn_ty", scope: !285, file: !1, line: 458, type: !7)
!289 = !DILocalVariable(name: "args", scope: !285, file: !1, line: 465, type: !7)
!290 = !DILocalVariable(name: "arg_count", scope: !285, file: !1, line: 466, type: !7)
!291 = !DILocalVariable(name: "arg_vals", scope: !285, file: !1, line: 467, type: !7)
!292 = !DILocalVariable(name: "ai", scope: !285, file: !1, line: 468, type: !7)
!293 = !DILocalVariable(name: "v", scope: !285, file: !1, line: 470, type: !7)
!294 = !DILocalVariable(name: "raw_ret_zext", scope: !285, file: !1, line: 477, type: !7)
!295 = !DILocalVariable(name: "inner_name", scope: !285, file: !1, line: 484, type: !7)
!296 = !DILocalVariable(name: "raw_ret", scope: !285, file: !1, line: 485, type: !7)
!297 = !DILocalVariable(name: "trunc32", scope: !285, file: !1, line: 487, type: !7)
!298 = !DILocalVariable(name: "trunc16", scope: !285, file: !1, line: 490, type: !7)
!299 = !DILocalVariable(name: "trunc8", scope: !285, file: !1, line: 493, type: !7)
!300 = !DILocalVariable(name: "trunc_i", scope: !285, file: !1, line: 501, type: !7)
!301 = !DILocalVariable(name: "check_fn", scope: !285, file: !1, line: 507, type: !7)
!302 = !DILocalVariable(name: "check_ty", scope: !285, file: !1, line: 508, type: !7)
!303 = !DILocalVariable(name: "no_args", scope: !285, file: !1, line: 509, type: !7)
!304 = !DILocalVariable(name: "syscall_nr", scope: !285, file: !1, line: 510, type: !7)
!305 = !DILocalVariable(name: "neg1", scope: !285, file: !1, line: 513, type: !7)
!306 = !DILocalVariable(name: "is_ok", scope: !285, file: !1, line: 514, type: !7)
!307 = !DILocalVariable(name: "current_fn", scope: !285, file: !1, line: 517, type: !7)
!308 = !DILocalVariable(name: "ok_bb", scope: !285, file: !1, line: 518, type: !7)
!309 = !DILocalVariable(name: "err_bb", scope: !285, file: !1, line: 519, type: !7)
!310 = !DILocalVariable(name: "done_bb", scope: !285, file: !1, line: 520, type: !7)
!311 = !DILocalVariable(name: "eight", scope: !285, file: !1, line: 526, type: !7)
!312 = !DILocalVariable(name: "ok_shifted", scope: !285, file: !1, line: 527, type: !7)
!313 = !DILocalVariable(name: "sv_ty", scope: !285, file: !1, line: 537, type: !7)
!314 = !DILocalVariable(name: "sv_ptr", scope: !285, file: !1, line: 538, type: !7)
!315 = !DILocalVariable(name: "gep0", scope: !285, file: !1, line: 540, type: !7)
!316 = !DILocalVariable(name: "gep1", scope: !285, file: !1, line: 543, type: !7)
!317 = !DILocalVariable(name: "ptr_int", scope: !285, file: !1, line: 546, type: !7)
!318 = !DILocalVariable(name: "err_shifted", scope: !285, file: !1, line: 547, type: !7)
!319 = !DILocalVariable(name: "one", scope: !285, file: !1, line: 548, type: !7)
!320 = !DILocalVariable(name: "err_val", scope: !285, file: !1, line: 549, type: !7)
!321 = !DILocalVariable(name: "phi", scope: !285, file: !1, line: 554, type: !7)
!322 = !DILocation(line: 452, column: 9, scope: !285)
!323 = !DILocation(line: 457, column: 5, scope: !285)
!324 = !DILocation(line: 457, scope: !285)
!325 = !DILocation(line: 458, column: 5, scope: !285)
!326 = !DILocation(line: 458, scope: !285)
!327 = !DILocation(line: 461, column: 9, scope: !285)
!328 = !DILocation(line: 465, column: 5, scope: !285)
!329 = !DILocation(line: 465, scope: !285)
!330 = !DILocation(line: 466, column: 5, scope: !285)
!331 = !DILocation(line: 466, scope: !285)
!332 = !DILocation(line: 467, column: 5, scope: !285)
!333 = !DILocation(line: 467, scope: !285)
!334 = !DILocation(line: 468, column: 5, scope: !285)
!335 = !DILocation(line: 468, scope: !285)
!336 = !DILocation(line: 469, column: 5, scope: !285)
!337 = !DILocation(line: 470, column: 9, scope: !285)
!338 = !DILocation(line: 470, scope: !285)
!339 = !DILocation(line: 477, column: 5, scope: !285)
!340 = !{!341, !341, i64 0}
!341 = !{!"vela_ptr", !12, i64 0}
!342 = !DILocation(line: 477, scope: !285)
!343 = !DILocation(line: 484, column: 5, scope: !285)
!344 = !DILocation(line: 484, scope: !285)
!345 = !DILocation(line: 485, column: 5, scope: !285)
!346 = !DILocation(line: 485, scope: !285)
!347 = !DILocation(line: 471, column: 23, scope: !285)
!348 = !DILocation(line: 473, column: 12, scope: !285)
!349 = !DILocation(line: 487, column: 9, scope: !285)
!350 = !DILocation(line: 487, scope: !285)
!351 = !DILocation(line: 488, column: 17, scope: !285)
!352 = !DILocation(line: 502, column: 21, scope: !285)
!353 = !DILocation(line: 507, column: 5, scope: !285)
!354 = !DILocation(line: 507, scope: !285)
!355 = !DILocation(line: 508, column: 5, scope: !285)
!356 = !DILocation(line: 508, scope: !285)
!357 = !DILocation(line: 509, column: 5, scope: !285)
!358 = !DILocation(line: 509, scope: !285)
!359 = !DILocation(line: 510, column: 5, scope: !285)
!360 = !DILocation(line: 510, scope: !285)
!361 = !DILocation(line: 513, column: 5, scope: !285)
!362 = !DILocation(line: 513, scope: !285)
!363 = !DILocation(line: 514, column: 5, scope: !285)
!364 = !DILocation(line: 514, scope: !285)
!365 = !DILocation(line: 517, column: 5, scope: !285)
!366 = !DILocation(line: 517, scope: !285)
!367 = !DILocation(line: 518, column: 5, scope: !285)
!368 = !DILocation(line: 518, scope: !285)
!369 = !DILocation(line: 519, column: 5, scope: !285)
!370 = !DILocation(line: 519, scope: !285)
!371 = !DILocation(line: 520, column: 5, scope: !285)
!372 = !DILocation(line: 520, scope: !285)
!373 = !DILocation(line: 526, column: 5, scope: !285)
!374 = !DILocation(line: 526, scope: !285)
!375 = !DILocation(line: 527, column: 5, scope: !285)
!376 = !DILocation(line: 527, scope: !285)
!377 = !DILocation(line: 537, column: 5, scope: !285)
!378 = !DILocation(line: 537, scope: !285)
!379 = !DILocation(line: 538, column: 5, scope: !285)
!380 = !DILocation(line: 538, scope: !285)
!381 = !DILocation(line: 540, column: 5, scope: !285)
!382 = !DILocation(line: 540, scope: !285)
!383 = !DILocation(line: 543, column: 5, scope: !285)
!384 = !DILocation(line: 543, scope: !285)
!385 = !DILocation(line: 546, column: 5, scope: !285)
!386 = !DILocation(line: 546, scope: !285)
!387 = !DILocation(line: 547, column: 5, scope: !285)
!388 = !DILocation(line: 547, scope: !285)
!389 = !DILocation(line: 548, column: 5, scope: !285)
!390 = !DILocation(line: 548, scope: !285)
!391 = !DILocation(line: 549, column: 5, scope: !285)
!392 = !DILocation(line: 549, scope: !285)
!393 = !DILocation(line: 554, column: 5, scope: !285)
!394 = !DILocation(line: 554, scope: !285)
!395 = !DILocation(line: 556, column: 5, scope: !285)
!396 = !DILocation(line: 490, column: 9, scope: !285)
!397 = !DILocation(line: 490, scope: !285)
!398 = !DILocation(line: 491, column: 17, scope: !285)
!399 = !DILocation(line: 493, column: 9, scope: !285)
!400 = !DILocation(line: 493, scope: !285)
!401 = !DILocation(line: 494, column: 17, scope: !285)
!402 = !DILocation(line: 501, column: 13, scope: !285)
!403 = !DILocation(line: 501, scope: !285)

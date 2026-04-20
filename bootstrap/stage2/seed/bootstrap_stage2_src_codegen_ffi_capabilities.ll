; ModuleID = 'bootstrap/stage2/src/codegen/ffi_capabilities.vl'
source_filename = "bootstrap/stage2/src/codegen/ffi_capabilities.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%TypeExpr = type { i8, i64 }
%Decl = type { i8, i64 }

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
@.vstr.19 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@__CAPS_INITED = global i64 0
@__caps_trap_fn_names = global i64 0
@.vstr.20 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.21 = internal constant <{ i64, [63 x i8] }> <{ i64 62, [63 x i8] c"trap-mode foreign fn must return Result<T, SandboxViolation>: \00" }>
@.vstr.22 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"trap-mode foreign fn \00" }>
@.vstr.23 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c" inner type must be a scalar (i8..i64, u8..u64, bool, f64, raw ptr)\00" }>
@.vstr.24 = internal constant <{ i64, [63 x i8] }> <{ i64 62, [63 x i8] c"trap-mode foreign fn must return Result<T, SandboxViolation>: \00" }>
@.vstr.25 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c"vela: capabilities trap-mode FFI not yet supported with --typed-abi\00" }>
@.vstr.26 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"__vela_sigsys_check_violation\00" }>
@.vstr.27 = internal constant <{ i64, [62 x i8] }> <{ i64 61, [62 x i8] c"capabilities trap-mode FFI not yet supported with --typed-abi\00" }>
@.vstr.28 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"capabilities trap: missing foreign fn: \00" }>
@.vstr.29 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"caps.nr\00" }>
@.vstr.30 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"caps.is_ok\00" }>
@.vstr.31 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"caps.ok\00" }>
@.vstr.32 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"caps.err\00" }>
@.vstr.33 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"caps.done\00" }>
@.vstr.34 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"caps.ok.sh\00" }>
@.vstr.35 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"caps.sv\00" }>
@.vstr.36 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"caps.sv.nr\00" }>
@.vstr.37 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"caps.sv.kind\00" }>
@.vstr.38 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"caps.sv.int\00" }>
@.vstr.39 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"caps.err.sh\00" }>
@.vstr.40 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"caps.err.enc\00" }>
@.vstr.41 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"caps.result\00" }>

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, ptr)

declare i64 @LLVMAddFunction(i64, ptr, i64)

declare i64 @LLVMBuildAlloca(i64, i64, ptr)

declare i64 @LLVMBuildLoad2(i64, i64, i64, ptr)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, ptr)

declare i64 @LLVMBuildICmp(i64, i64, i64, i64, ptr)

declare i64 @LLVMBuildBr(i64, i64)

declare i64 @LLVMBuildCondBr(i64, i64, i64, i64)

declare i64 @LLVMBuildPhi(i64, i64, ptr)

declare i64 @LLVMBuildShl(i64, i64, i64, ptr)

declare i64 @LLVMBuildOr(i64, i64, i64, ptr)

declare i64 @LLVMBuildZExt(i64, i64, i64, ptr)

declare i64 @LLVMAppendBasicBlockInContext(i64, i64, ptr)

declare void @LLVMPositionBuilderAtEnd(i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, ptr)

declare void @vela_phi_add_incoming2(i64, i64, i64, i64, i64)

declare i64 @vela_make_named_struct_typed(i64, ptr, i64, i64)

declare i64 @vela_build_struct_gep(i64, i64, i64, i64, ptr)

declare i64 @LLVMBuildMalloc(i64, i64, ptr)

declare i64 @vela_make_struct_type_i64(i64, i64)

declare void @__libc_exit(i32)

declare void @eprintln(ptr)

declare i64 @codegen_target_ty_size(ptr)

declare i64 @codegen_expr(ptr, ptr)

declare i64 @call_with_actual_fn_type(ptr, i64, i64, ptr, i64)

declare ptr @vela_str_concat3(ptr, ptr, ptr)

declare i64 @strlen(ptr)

declare i64 @byte_at(ptr, i64)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @abi_is_typed()

define internal i1 @__cgi_caps_str_eq(ptr %0, ptr %1) !dbg !2 {
entry:
  %a = alloca ptr, align 8
  store ptr %0, ptr %a, align 8
  %b = alloca ptr, align 8
  store ptr %1, ptr %b, align 8
  %a1 = load ptr, ptr %a, align 8, !dbg !9
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !9
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !9
  %call = call i64 @strlen(ptr %a.ptr), !dbg !9
  %an = alloca i64, align 8, !dbg !9
  store i64 %call, ptr %an, align 8, !dbg !9
    #dbg_declare(ptr %an, !6, !DIExpression(), !10)
  %b2 = load ptr, ptr %b, align 8, !dbg !9
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !9
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !9
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !9
  %ne = icmp ne i64 %call, %call5, !dbg !9
  %ne.i64 = zext i1 %ne to i64, !dbg !9
  %cond = trunc i64 %ne.i64 to i1, !dbg !9
  br i1 %cond, label %then, label %else, !dbg !9

then:                                             ; preds = %entry
  ret i1 false, !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !12
  store i64 0, ptr %i, align 8, !dbg !12
    #dbg_declare(ptr %i, !8, !DIExpression(), !13)
  br label %while.cond, !dbg !14

while.cond:                                       ; preds = %merge23, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !14
  %lt = icmp slt i64 %i6, %call, !dbg !14
  %lt.i64 = zext i1 %lt to i64, !dbg !14
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !14
  br i1 %cond7, label %while.body, label %while.end, !dbg !14

while.body:                                       ; preds = %while.cond
  %a8 = load ptr, ptr %a, align 8, !dbg !14
  %v.i649 = ptrtoint ptr %a8 to i64, !dbg !14
  %i10 = load i64, ptr %i, align 8, !dbg !14
  %a.ptr11 = inttoptr i64 %v.i649 to ptr, !dbg !14
  %call12 = call i64 @byte_at(ptr %a.ptr11, i64 %i10), !dbg !14
  %b13 = load ptr, ptr %b, align 8, !dbg !14
  %v.i6414 = ptrtoint ptr %b13 to i64, !dbg !14
  %i15 = load i64, ptr %i, align 8, !dbg !14
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !14
  %call17 = call i64 @byte_at(ptr %a.ptr16, i64 %i15), !dbg !14
  %ne18 = icmp ne i64 %call12, %call17, !dbg !14
  %ne.i6419 = zext i1 %ne18 to i64, !dbg !14
  %cond20 = trunc i64 %ne.i6419 to i1, !dbg !14
  br i1 %cond20, label %then21, label %else22, !dbg !14

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !15

then21:                                           ; preds = %while.body
  ret i1 false, !dbg !16

else22:                                           ; preds = %while.body
  br label %merge23, !dbg !16

merge23:                                          ; preds = %else22
  %i24 = load i64, ptr %i, align 8, !dbg !17
  %add = add i64 %i24, 1, !dbg !17
  store i64 %add, ptr %i, align 8, !dbg !17
  br label %while.cond, !dbg !17
}

define internal i1 @__cgi_caps_starts_with(ptr %0, ptr %1) !dbg !18 {
entry:
  %s = alloca ptr, align 8, !dbg !15
  store ptr %0, ptr %s, align 8, !dbg !15
  %prefix = alloca ptr, align 8, !dbg !15
  store ptr %1, ptr %prefix, align 8, !dbg !15
  %s1 = load ptr, ptr %s, align 8, !dbg !23
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !23
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !23
  %call = call i64 @strlen(ptr %a.ptr), !dbg !23
  %sn = alloca i64, align 8, !dbg !23
  store i64 %call, ptr %sn, align 8, !dbg !23
    #dbg_declare(ptr %sn, !20, !DIExpression(), !24)
  %prefix2 = load ptr, ptr %prefix, align 8, !dbg !25
  %v.i643 = ptrtoint ptr %prefix2 to i64, !dbg !25
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !25
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !25
  %pn = alloca i64, align 8, !dbg !25
  store i64 %call5, ptr %pn, align 8, !dbg !25
    #dbg_declare(ptr %pn, !21, !DIExpression(), !26)
  %gt = icmp sgt i64 %call5, %call, !dbg !25
  %gt.i64 = zext i1 %gt to i64, !dbg !25
  %cond = trunc i64 %gt.i64 to i1, !dbg !25
  br i1 %cond, label %then, label %else, !dbg !25

then:                                             ; preds = %entry
  ret i1 false, !dbg !27

else:                                             ; preds = %entry
  br label %merge, !dbg !27

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !28
  store i64 0, ptr %i, align 8, !dbg !28
    #dbg_declare(ptr %i, !22, !DIExpression(), !29)
  br label %while.cond, !dbg !30

while.cond:                                       ; preds = %merge21, %merge
  %i6 = load i64, ptr %i, align 8, !dbg !30
  %lt = icmp slt i64 %i6, %call5, !dbg !30
  %lt.i64 = zext i1 %lt to i64, !dbg !30
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !30
  br i1 %cond7, label %while.body, label %while.end, !dbg !30

while.body:                                       ; preds = %while.cond
  %s8 = load ptr, ptr %s, align 8, !dbg !30
  %v.i649 = ptrtoint ptr %s8 to i64, !dbg !30
  %i10 = load i64, ptr %i, align 8, !dbg !30
  %a.ptr11 = inttoptr i64 %v.i649 to ptr, !dbg !30
  %call12 = call i64 @byte_at(ptr %a.ptr11, i64 %i10), !dbg !30
  %prefix13 = load ptr, ptr %prefix, align 8, !dbg !30
  %v.i6414 = ptrtoint ptr %prefix13 to i64, !dbg !30
  %i15 = load i64, ptr %i, align 8, !dbg !30
  %a.ptr16 = inttoptr i64 %v.i6414 to ptr, !dbg !30
  %call17 = call i64 @byte_at(ptr %a.ptr16, i64 %i15), !dbg !30
  %ne = icmp ne i64 %call12, %call17, !dbg !30
  %ne.i64 = zext i1 %ne to i64, !dbg !30
  %cond18 = trunc i64 %ne.i64 to i1, !dbg !30
  br i1 %cond18, label %then19, label %else20, !dbg !30

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !31

then19:                                           ; preds = %while.body
  ret i1 false, !dbg !32

else20:                                           ; preds = %while.body
  br label %merge21, !dbg !32

merge21:                                          ; preds = %else20
  %i22 = load i64, ptr %i, align 8, !dbg !33
  %add = add i64 %i22, 1, !dbg !33
  store i64 %add, ptr %i, align 8, !dbg !33
  br label %while.cond, !dbg !33
}

define internal i1 @__cgi_caps_match_lit(ptr %0, i64 %1, ptr %2) !dbg !34 {
entry:
  %s = alloca ptr, align 8, !dbg !31
  store ptr %0, ptr %s, align 8, !dbg !31
  %start = alloca i64, align 8, !dbg !31
  store i64 %1, ptr %start, align 8, !dbg !31
  %lit = alloca ptr, align 8, !dbg !31
  store ptr %2, ptr %lit, align 8, !dbg !31
  %s1 = load ptr, ptr %s, align 8, !dbg !39
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !39
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !39
  %call = call i64 @strlen(ptr %a.ptr), !dbg !39
  %sn = alloca i64, align 8, !dbg !39
  store i64 %call, ptr %sn, align 8, !dbg !39
    #dbg_declare(ptr %sn, !36, !DIExpression(), !40)
  %lit2 = load ptr, ptr %lit, align 8, !dbg !41
  %v.i643 = ptrtoint ptr %lit2 to i64, !dbg !41
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !41
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !41
  %ln = alloca i64, align 8, !dbg !41
  store i64 %call5, ptr %ln, align 8, !dbg !41
    #dbg_declare(ptr %ln, !37, !DIExpression(), !42)
  %start6 = load i64, ptr %start, align 8, !dbg !41
  %add = add i64 %start6, %call5, !dbg !41
  %gt = icmp sgt i64 %add, %call, !dbg !41
  %gt.i64 = zext i1 %gt to i64, !dbg !41
  %cond = trunc i64 %gt.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret i1 false, !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !44
  store i64 0, ptr %i, align 8, !dbg !44
    #dbg_declare(ptr %i, !38, !DIExpression(), !45)
  br label %while.cond, !dbg !46

while.cond:                                       ; preds = %merge24, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !46
  %lt = icmp slt i64 %i7, %call5, !dbg !46
  %lt.i64 = zext i1 %lt to i64, !dbg !46
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !46
  br i1 %cond8, label %while.body, label %while.end, !dbg !46

while.body:                                       ; preds = %while.cond
  %s9 = load ptr, ptr %s, align 8, !dbg !46
  %v.i6410 = ptrtoint ptr %s9 to i64, !dbg !46
  %start11 = load i64, ptr %start, align 8, !dbg !46
  %i12 = load i64, ptr %i, align 8, !dbg !46
  %add13 = add i64 %start11, %i12, !dbg !46
  %a.ptr14 = inttoptr i64 %v.i6410 to ptr, !dbg !46
  %call15 = call i64 @byte_at(ptr %a.ptr14, i64 %add13), !dbg !46
  %lit16 = load ptr, ptr %lit, align 8, !dbg !46
  %v.i6417 = ptrtoint ptr %lit16 to i64, !dbg !46
  %i18 = load i64, ptr %i, align 8, !dbg !46
  %a.ptr19 = inttoptr i64 %v.i6417 to ptr, !dbg !46
  %call20 = call i64 @byte_at(ptr %a.ptr19, i64 %i18), !dbg !46
  %ne = icmp ne i64 %call15, %call20, !dbg !46
  %ne.i64 = zext i1 %ne to i64, !dbg !46
  %cond21 = trunc i64 %ne.i64 to i1, !dbg !46
  br i1 %cond21, label %then22, label %else23, !dbg !46

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !47

then22:                                           ; preds = %while.body
  ret i1 false, !dbg !48

else23:                                           ; preds = %while.body
  br label %merge24, !dbg !48

merge24:                                          ; preds = %else23
  %i25 = load i64, ptr %i, align 8, !dbg !49
  %add26 = add i64 %i25, 1, !dbg !49
  store i64 %add26, ptr %i, align 8, !dbg !49
  br label %while.cond, !dbg !49
}

define internal i64 @__cgi_caps_find_semi(ptr %0, i64 %1) !dbg !50 {
entry:
  %s = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %s, align 8, !dbg !47
  %start = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %start, align 8, !dbg !47
  %s1 = load ptr, ptr %s, align 8, !dbg !54
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !54
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !54
  %call = call i64 @strlen(ptr %a.ptr), !dbg !54
  %sn = alloca i64, align 8, !dbg !54
  store i64 %call, ptr %sn, align 8, !dbg !54
    #dbg_declare(ptr %sn, !52, !DIExpression(), !55)
  %i = alloca i64, align 8, !dbg !56
  %start2 = load i64, ptr %start, align 8, !dbg !56
  store i64 %start2, ptr %i, align 8, !dbg !56
    #dbg_declare(ptr %i, !53, !DIExpression(), !57)
  br label %while.cond, !dbg !58

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !58
  %lt = icmp slt i64 %i3, %call, !dbg !58
  %lt.i64 = zext i1 %lt to i64, !dbg !58
  %cond = trunc i64 %lt.i64 to i1, !dbg !58
  br i1 %cond, label %while.body, label %while.end, !dbg !58

while.body:                                       ; preds = %while.cond
  %s4 = load ptr, ptr %s, align 8, !dbg !58
  %v.i645 = ptrtoint ptr %s4 to i64, !dbg !58
  %i6 = load i64, ptr %i, align 8, !dbg !58
  %a.ptr7 = inttoptr i64 %v.i645 to ptr, !dbg !58
  %call8 = call i64 @byte_at(ptr %a.ptr7, i64 %i6), !dbg !58
  %eq = icmp eq i64 %call8, 59, !dbg !58
  %eq.i64 = zext i1 %eq to i64, !dbg !58
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !58
  br i1 %cond9, label %then, label %else, !dbg !58

while.end:                                        ; preds = %while.cond
  ret i64 %call, !dbg !59

then:                                             ; preds = %while.body
  %i10 = load i64, ptr %i, align 8, !dbg !60
  ret i64 %i10, !dbg !60

else:                                             ; preds = %while.body
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  %i11 = load i64, ptr %i, align 8, !dbg !61
  %add = add i64 %i11, 1, !dbg !61
  store i64 %add, ptr %i, align 8, !dbg !61
  br label %while.cond, !dbg !61
}

define internal ptr @__cgi_caps_find_annot(ptr %0) !dbg !62 {
entry:
  %fb = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %fb, align 8, !dbg !59
  %fb1 = load i64, ptr %fb, align 8, !dbg !68
  %call = call i64 @ForeignBlockDecl.__field_get_annotations(i64 %fb1), !dbg !68
  %annots = alloca i64, align 8, !dbg !68
  store i64 %call, ptr %annots, align 8, !dbg !68
    #dbg_declare(ptr %annots, !64, !DIExpression(), !69)
  %call2 = call i64 @List.len(i64 %call), !dbg !70
  %n = alloca i64, align 8, !dbg !70
  store i64 %call2, ptr %n, align 8, !dbg !70
    #dbg_declare(ptr %n, !65, !DIExpression(), !71)
  %i = alloca i64, align 8, !dbg !72
  store i64 0, ptr %i, align 8, !dbg !72
    #dbg_declare(ptr %i, !66, !DIExpression(), !73)
  br label %while.cond, !dbg !74

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !74
  %lt = icmp slt i64 %i3, %call2, !dbg !74
  %lt.i64 = zext i1 %lt to i64, !dbg !74
  %cond = trunc i64 %lt.i64 to i1, !dbg !74
  br i1 %cond, label %while.body, label %while.end, !dbg !74

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !75
  %idx = call i64 @List.__index(i64 %call, i64 %i4), !dbg !75
  %a = alloca i64, align 8, !dbg !75
  store i64 %idx, ptr %a, align 8, !dbg !75
    #dbg_declare(ptr %a, !67, !DIExpression(), !76)
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !75
  %call5 = call i1 @__cgi_caps_starts_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !75
  %p.nat = zext i1 %call5 to i64, !dbg !75
  %cond6 = trunc i64 %p.nat to i1, !dbg !75
  br i1 %cond6, label %then, label %else, !dbg !75

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !77

then:                                             ; preds = %while.body
  %ret.ptr = inttoptr i64 %idx to ptr, !dbg !78
  ret ptr %ret.ptr, !dbg !78

else:                                             ; preds = %while.body
  br label %merge, !dbg !78

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !79
  %add = add i64 %i7, 1, !dbg !79
  store i64 %add, ptr %i, align 8, !dbg !79
  br label %while.cond, !dbg !79
}

declare i64 @ForeignBlockDecl.__field_get_annotations(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i1 @__cgi_caps_is_trap(ptr %0) !dbg !80 {
entry:
  %encoded = alloca ptr, align 8, !dbg !77
  store ptr %0, ptr %encoded, align 8, !dbg !77
  %encoded1 = load ptr, ptr %encoded, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %encoded1 to i64, !dbg !77
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %call = call i1 @__cgi_caps_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !77
  %p.nat = zext i1 %call to i64, !dbg !77
  %cond = trunc i64 %p.nat to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  ret i1 false, !dbg !85

else:                                             ; preds = %entry
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %encoded2 = load ptr, ptr %encoded, align 8, !dbg !86
  %v.i643 = ptrtoint ptr %encoded2 to i64, !dbg !86
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !86
  %call5 = call i64 @strlen(ptr %a.ptr4), !dbg !86
  %sn = alloca i64, align 8, !dbg !86
  store i64 %call5, ptr %sn, align 8, !dbg !86
    #dbg_declare(ptr %sn, !82, !DIExpression(), !87)
  %pos = alloca i64, align 8, !dbg !88
  store i64 0, ptr %pos, align 8, !dbg !88
    #dbg_declare(ptr %pos, !83, !DIExpression(), !89)
  br label %while.cond, !dbg !90

while.cond:                                       ; preds = %merge19, %merge
  %pos6 = load i64, ptr %pos, align 8, !dbg !90
  %lt = icmp slt i64 %pos6, %call5, !dbg !90
  %lt.i64 = zext i1 %lt to i64, !dbg !90
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !90
  br i1 %cond7, label %while.body, label %while.end, !dbg !90

while.body:                                       ; preds = %while.cond
  %pos8 = load i64, ptr %pos, align 8, !dbg !91
  %eq = icmp eq i64 %pos8, 0, !dbg !91
  %eq.i64 = zext i1 %eq to i64, !dbg !91
  %or.l = trunc i64 %eq.i64 to i1, !dbg !91
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !91

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !92

or.rhs:                                           ; preds = %while.body
  %encoded9 = load ptr, ptr %encoded, align 8, !dbg !91
  %v.i6410 = ptrtoint ptr %encoded9 to i64, !dbg !91
  %pos11 = load i64, ptr %pos, align 8, !dbg !91
  %sub = sub i64 %pos11, 1, !dbg !91
  %a.ptr12 = inttoptr i64 %v.i6410 to ptr, !dbg !91
  %call13 = call i64 @byte_at(ptr %a.ptr12, i64 %sub), !dbg !91
  %eq14 = icmp eq i64 %call13, 59, !dbg !91
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !91
  br label %or.merge, !dbg !91

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %eq.i6415, %or.rhs ], !dbg !91
  %at_boundary = alloca i64, align 8, !dbg !91
  store i64 %or, ptr %at_boundary, align 8, !dbg !91
    #dbg_declare(ptr %at_boundary, !84, !DIExpression(), !93)
  %cond16 = trunc i64 %or to i1, !dbg !91
  br i1 %cond16, label %then17, label %else18, !dbg !91

then17:                                           ; preds = %or.merge
  %encoded20 = load ptr, ptr %encoded, align 8, !dbg !91
  %v.i6421 = ptrtoint ptr %encoded20 to i64, !dbg !91
  %pos22 = load i64, ptr %pos, align 8, !dbg !91
  %a.ptr23 = inttoptr i64 %v.i6421 to ptr, !dbg !91
  %call24 = call i1 @__cgi_caps_match_lit(ptr %a.ptr23, i64 %pos22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !91
  %p.nat25 = zext i1 %call24 to i64, !dbg !91
  %cond26 = trunc i64 %p.nat25 to i1, !dbg !91
  br i1 %cond26, label %then27, label %else28, !dbg !91

else18:                                           ; preds = %or.merge
  br label %merge19, !dbg !94

merge19:                                          ; preds = %else18, %merge29
  %ifval = phi i64 [ 0, %merge29 ], [ 0, %else18 ], !dbg !94
  %pos30 = load i64, ptr %pos, align 8, !dbg !95
  %add = add i64 %pos30, 1, !dbg !95
  store i64 %add, ptr %pos, align 8, !dbg !95
  br label %while.cond, !dbg !95

then27:                                           ; preds = %then17
  ret i1 true, !dbg !94

else28:                                           ; preds = %then17
  br label %merge29, !dbg !94

merge29:                                          ; preds = %else28
  br label %merge19, !dbg !94
}

define internal i1 @__cgi_caps_is_result_sv(ptr %0) !dbg !96 {
entry:
  %te = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %te, align 8, !dbg !92
  %te1 = load ptr, ptr %te, align 8, !dbg !92
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !92
  %match.res = alloca i64, align 8, !dbg !92
  store i64 0, ptr %match.res, align 8, !dbg !92
  %is.null = icmp eq i64 %v.i64, 0, !dbg !92
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !92

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !92
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !92
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !92
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !92
  br label %tag.done, !dbg !92

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !92
  br label %tag.done, !dbg !92

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !92
  %ctor.ptr = call ptr @TypeExpr.Generic(), !dbg !92
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !92
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !92
  %ctag = zext i8 %ctag.i8 to i64, !dbg !92
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !92
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !92

match.end:                                        ; preds = %match.end20
  %match.val37 = load i64, ptr %match.res, align 8, !dbg !101
  %r.i138 = trunc i64 %match.val37 to i1, !dbg !101
  ret i1 %r.i138, !dbg !101

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !92
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !92
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !92
  %call = call i64 @GenericTypeExpr.__field_get_name(i64 %payload), !dbg !102
  %gname = alloca i64, align 8, !dbg !102
  store i64 %call, ptr %gname, align 8, !dbg !102
    #dbg_declare(ptr %gname, !98, !DIExpression(), !103)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !102
  %call2 = call i1 @__cgi_caps_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !102
  %p.nat = zext i1 %call2 to i64, !dbg !102
  %eq = icmp eq i64 %p.nat, 0, !dbg !102
  %eq.i64 = zext i1 %eq to i64, !dbg !102
  %cond = trunc i64 %eq.i64 to i1, !dbg !102
  br i1 %cond, label %then, label %else, !dbg !102

match.next:                                       ; preds = %tag.done
  br label %match.arm36, !dbg !104

then:                                             ; preds = %match.arm
  ret i1 false, !dbg !105

else:                                             ; preds = %match.arm
  br label %merge, !dbg !105

merge:                                            ; preds = %else
  %call3 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload), !dbg !106
  %targs = alloca i64, align 8, !dbg !106
  store i64 %call3, ptr %targs, align 8, !dbg !106
    #dbg_declare(ptr %targs, !99, !DIExpression(), !107)
  %call4 = call i64 @List.len(i64 %call3), !dbg !106
  %ne = icmp ne i64 %call4, 2, !dbg !106
  %ne.i64 = zext i1 %ne to i64, !dbg !106
  %cond5 = trunc i64 %ne.i64 to i1, !dbg !106
  br i1 %cond5, label %then6, label %else7, !dbg !106

then6:                                            ; preds = %merge
  ret i1 false, !dbg !108

else7:                                            ; preds = %merge
  br label %merge8, !dbg !108

merge8:                                           ; preds = %else7
  %idx = call i64 @List.__index(i64 %call3, i64 1), !dbg !109
  %second = alloca i64, align 8, !dbg !109
  store i64 %idx, ptr %second, align 8, !dbg !109
    #dbg_declare(ptr %second, !100, !DIExpression(), !110)
  %match.res9 = alloca i64, align 8, !dbg !109
  store i64 0, ptr %match.res9, align 8, !dbg !109
  %is.null10 = icmp eq i64 %idx, 0, !dbg !109
  br i1 %is.null10, label %tag.null12, label %tag.gep11, !dbg !109

tag.gep11:                                        ; preds = %merge8
  %subj.ptr14 = inttoptr i64 %idx to ptr, !dbg !109
  %tag.ptr15 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr14, i32 0, i32 0, !dbg !109
  %tag.i816 = load i8, ptr %tag.ptr15, align 1, !dbg !109
  %tag.ext17 = zext i8 %tag.i816 to i64, !dbg !109
  br label %tag.done13, !dbg !109

tag.null12:                                       ; preds = %merge8
  %tag.mask18 = and i64 %idx, 255, !dbg !109
  br label %tag.done13, !dbg !109

tag.done13:                                       ; preds = %tag.null12, %tag.gep11
  %tag19 = phi i64 [ %tag.ext17, %tag.gep11 ], [ %tag.mask18, %tag.null12 ], !dbg !109
  %ctor.ptr22 = call ptr @TypeExpr.Named(), !dbg !109
  %ctag.ptr23 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr22, i32 0, i32 0, !dbg !109
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !109
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !109
  %match.cmp26 = icmp eq i64 %tag19, %ctag25, !dbg !109
  br i1 %match.cmp26, label %match.arm21, label %match.next27, !dbg !109

match.end20:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res9, align 8, !dbg !104
  store i64 %match.val, ptr %match.res, align 8, !dbg !104
  br label %match.end, !dbg !104

match.arm21:                                      ; preds = %tag.done13
  %subj.ptr228 = inttoptr i64 %idx to ptr, !dbg !109
  %pay.ptr29 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr228, i32 0, i32 1, !dbg !109
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !109
  %call31 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload30), !dbg !111
  %a.ptr32 = inttoptr i64 %call31 to ptr, !dbg !111
  %call33 = call i1 @__cgi_caps_str_eq(ptr %a.ptr32, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !111
  %p.nat34 = zext i1 %call33 to i64, !dbg !111
  %r.i1 = trunc i64 %p.nat34 to i1, !dbg !111
  ret i1 %r.i1, !dbg !111

match.next27:                                     ; preds = %tag.done13
  br label %match.arm35, !dbg !111

match.arm35:                                      ; preds = %match.next27
  ret i1 false, !dbg !104

match.arm36:                                      ; preds = %match.next
  ret i1 false, !dbg !101
}

declare i64 @TypeExpr.Generic()

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @GenericTypeExpr.__field_get_type_args(i64)

declare i64 @TypeExpr.Named()

declare i64 @NamedTypeExpr.__field_get_name(i64)

define internal i1 @__cgi_caps_scalar_ok(ptr %0) !dbg !112 {
entry:
  %te = alloca ptr, align 8, !dbg !101
  store ptr %0, ptr %te, align 8, !dbg !101
  %te1 = load ptr, ptr %te, align 8, !dbg !101
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !101
  %match.res = alloca i64, align 8, !dbg !101
  store i64 0, ptr %match.res, align 8, !dbg !101
  %is.null = icmp eq i64 %v.i64, 0, !dbg !101
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !101

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !101
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !101
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !101
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !101
  br label %tag.done, !dbg !101

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !101
  br label %tag.done, !dbg !101

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !101
  %ctor.ptr = call ptr @TypeExpr.RawPtr(), !dbg !101
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !101
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !101
  %ctag = zext i8 %ctag.i8 to i64, !dbg !101
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !101
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !101

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !115
  ret i1 false, !dbg !116

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !101
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !101
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !101
  ret i1 true, !dbg !117

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @TypeExpr.Named(), !dbg !117
  %ctag.ptr4 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !117
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !117
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !117
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !117
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !117

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !117
  %pay.ptr10 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr29, i32 0, i32 1, !dbg !117
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !117
  %call = call i64 @NamedTypeExpr.__field_get_name(i64 %payload11), !dbg !118
  %nm = alloca i64, align 8, !dbg !118
  store i64 %call, ptr %nm, align 8, !dbg !118
    #dbg_declare(ptr %nm, !114, !DIExpression(), !119)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !118
  %call12 = call i1 @__cgi_caps_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !118
  %p.nat = zext i1 %call12 to i64, !dbg !118
  %cond = trunc i64 %p.nat to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

match.next8:                                      ; preds = %match.next
  br label %match.arm90, !dbg !120

then:                                             ; preds = %match.arm2
  ret i1 true, !dbg !121

else:                                             ; preds = %match.arm2
  br label %merge, !dbg !121

merge:                                            ; preds = %else
  %a.ptr13 = inttoptr i64 %call to ptr, !dbg !121
  %call14 = call i1 @__cgi_caps_str_eq(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !121
  %p.nat15 = zext i1 %call14 to i64, !dbg !121
  %cond16 = trunc i64 %p.nat15 to i1, !dbg !121
  br i1 %cond16, label %then17, label %else18, !dbg !121

then17:                                           ; preds = %merge
  ret i1 true, !dbg !122

else18:                                           ; preds = %merge
  br label %merge19, !dbg !122

merge19:                                          ; preds = %else18
  %a.ptr20 = inttoptr i64 %call to ptr, !dbg !122
  %call21 = call i1 @__cgi_caps_str_eq(ptr %a.ptr20, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !122
  %p.nat22 = zext i1 %call21 to i64, !dbg !122
  %cond23 = trunc i64 %p.nat22 to i1, !dbg !122
  br i1 %cond23, label %then24, label %else25, !dbg !122

then24:                                           ; preds = %merge19
  ret i1 true, !dbg !123

else25:                                           ; preds = %merge19
  br label %merge26, !dbg !123

merge26:                                          ; preds = %else25
  %a.ptr27 = inttoptr i64 %call to ptr, !dbg !123
  %call28 = call i1 @__cgi_caps_str_eq(ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !123
  %p.nat29 = zext i1 %call28 to i64, !dbg !123
  %cond30 = trunc i64 %p.nat29 to i1, !dbg !123
  br i1 %cond30, label %then31, label %else32, !dbg !123

then31:                                           ; preds = %merge26
  ret i1 true, !dbg !124

else32:                                           ; preds = %merge26
  br label %merge33, !dbg !124

merge33:                                          ; preds = %else32
  %a.ptr34 = inttoptr i64 %call to ptr, !dbg !124
  %call35 = call i1 @__cgi_caps_str_eq(ptr %a.ptr34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !124
  %p.nat36 = zext i1 %call35 to i64, !dbg !124
  %cond37 = trunc i64 %p.nat36 to i1, !dbg !124
  br i1 %cond37, label %then38, label %else39, !dbg !124

then38:                                           ; preds = %merge33
  ret i1 true, !dbg !125

else39:                                           ; preds = %merge33
  br label %merge40, !dbg !125

merge40:                                          ; preds = %else39
  %a.ptr41 = inttoptr i64 %call to ptr, !dbg !125
  %call42 = call i1 @__cgi_caps_str_eq(ptr %a.ptr41, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !125
  %p.nat43 = zext i1 %call42 to i64, !dbg !125
  %cond44 = trunc i64 %p.nat43 to i1, !dbg !125
  br i1 %cond44, label %then45, label %else46, !dbg !125

then45:                                           ; preds = %merge40
  ret i1 true, !dbg !126

else46:                                           ; preds = %merge40
  br label %merge47, !dbg !126

merge47:                                          ; preds = %else46
  %a.ptr48 = inttoptr i64 %call to ptr, !dbg !126
  %call49 = call i1 @__cgi_caps_str_eq(ptr %a.ptr48, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %p.nat50 = zext i1 %call49 to i64, !dbg !126
  %cond51 = trunc i64 %p.nat50 to i1, !dbg !126
  br i1 %cond51, label %then52, label %else53, !dbg !126

then52:                                           ; preds = %merge47
  ret i1 true, !dbg !127

else53:                                           ; preds = %merge47
  br label %merge54, !dbg !127

merge54:                                          ; preds = %else53
  %a.ptr55 = inttoptr i64 %call to ptr, !dbg !127
  %call56 = call i1 @__cgi_caps_str_eq(ptr %a.ptr55, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !127
  %p.nat57 = zext i1 %call56 to i64, !dbg !127
  %cond58 = trunc i64 %p.nat57 to i1, !dbg !127
  br i1 %cond58, label %then59, label %else60, !dbg !127

then59:                                           ; preds = %merge54
  ret i1 true, !dbg !128

else60:                                           ; preds = %merge54
  br label %merge61, !dbg !128

merge61:                                          ; preds = %else60
  %a.ptr62 = inttoptr i64 %call to ptr, !dbg !128
  %call63 = call i1 @__cgi_caps_str_eq(ptr %a.ptr62, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !128
  %p.nat64 = zext i1 %call63 to i64, !dbg !128
  %cond65 = trunc i64 %p.nat64 to i1, !dbg !128
  br i1 %cond65, label %then66, label %else67, !dbg !128

then66:                                           ; preds = %merge61
  ret i1 true, !dbg !129

else67:                                           ; preds = %merge61
  br label %merge68, !dbg !129

merge68:                                          ; preds = %else67
  %a.ptr69 = inttoptr i64 %call to ptr, !dbg !129
  %call70 = call i1 @__cgi_caps_str_eq(ptr %a.ptr69, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !129
  %p.nat71 = zext i1 %call70 to i64, !dbg !129
  %cond72 = trunc i64 %p.nat71 to i1, !dbg !129
  br i1 %cond72, label %then73, label %else74, !dbg !129

then73:                                           ; preds = %merge68
  ret i1 true, !dbg !130

else74:                                           ; preds = %merge68
  br label %merge75, !dbg !130

merge75:                                          ; preds = %else74
  %a.ptr76 = inttoptr i64 %call to ptr, !dbg !130
  %call77 = call i1 @__cgi_caps_str_eq(ptr %a.ptr76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !130
  %p.nat78 = zext i1 %call77 to i64, !dbg !130
  %cond79 = trunc i64 %p.nat78 to i1, !dbg !130
  br i1 %cond79, label %then80, label %else81, !dbg !130

then80:                                           ; preds = %merge75
  ret i1 true, !dbg !131

else81:                                           ; preds = %merge75
  br label %merge82, !dbg !131

merge82:                                          ; preds = %else81
  %a.ptr83 = inttoptr i64 %call to ptr, !dbg !131
  %call84 = call i1 @__cgi_caps_str_eq(ptr %a.ptr83, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !131
  %p.nat85 = zext i1 %call84 to i64, !dbg !131
  %cond86 = trunc i64 %p.nat85 to i1, !dbg !131
  br i1 %cond86, label %then87, label %else88, !dbg !131

then87:                                           ; preds = %merge82
  ret i1 true, !dbg !132

else88:                                           ; preds = %merge82
  br label %merge89, !dbg !132

merge89:                                          ; preds = %else88
  ret i1 false, !dbg !120

match.arm90:                                      ; preds = %match.next8
  ret i1 false, !dbg !115
}

declare i64 @TypeExpr.RawPtr()

define i64 @caps_lower_inner_t_to_llvm(ptr %0, ptr %1) !dbg !133 {
entry:
  %ctx = alloca ptr, align 8, !dbg !116
  store ptr %0, ptr %ctx, align 8, !dbg !116
  %te = alloca ptr, align 8, !dbg !116
  store ptr %1, ptr %te, align 8, !dbg !116
  %te1 = load ptr, ptr %te, align 8, !dbg !116
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !116
  %match.res = alloca i64, align 8, !dbg !116
  store i64 0, ptr %match.res, align 8, !dbg !116
  %is.null = icmp eq i64 %v.i64, 0, !dbg !116
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !116

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !116
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !116
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !116
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !116
  br label %tag.done, !dbg !116

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !116
  br label %tag.done, !dbg !116

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !116
  %ctor.ptr = call ptr @TypeExpr.Generic(), !dbg !116
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !116
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !116
  %ctag = zext i8 %ctag.i8 to i64, !dbg !116
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !116
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !116

match.end:                                        ; preds = %match.end20
  %match.val47 = load i64, ptr %match.res, align 8, !dbg !138
  ret i64 0, !dbg !139

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !116
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !116
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !116
  %call = call i64 @GenericTypeExpr.__field_get_name(i64 %payload), !dbg !140
  %gname = alloca i64, align 8, !dbg !140
  store i64 %call, ptr %gname, align 8, !dbg !140
    #dbg_declare(ptr %gname, !135, !DIExpression(), !141)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !140
  %call2 = call i1 @__cgi_caps_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !140
  %p.nat = zext i1 %call2 to i64, !dbg !140
  %eq = icmp eq i64 %p.nat, 0, !dbg !140
  %eq.i64 = zext i1 %eq to i64, !dbg !140
  %cond = trunc i64 %eq.i64 to i1, !dbg !140
  br i1 %cond, label %then, label %else, !dbg !140

match.next:                                       ; preds = %tag.done
  br label %match.arm46, !dbg !142

then:                                             ; preds = %match.arm
  ret i64 0, !dbg !143

else:                                             ; preds = %match.arm
  br label %merge, !dbg !143

merge:                                            ; preds = %else
  %call3 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload), !dbg !144
  %targs = alloca i64, align 8, !dbg !144
  store i64 %call3, ptr %targs, align 8, !dbg !144
    #dbg_declare(ptr %targs, !136, !DIExpression(), !145)
  %call4 = call i64 @List.len(i64 %call3), !dbg !144
  %lt = icmp slt i64 %call4, 1, !dbg !144
  %lt.i64 = zext i1 %lt to i64, !dbg !144
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !144
  br i1 %cond5, label %then6, label %else7, !dbg !144

then6:                                            ; preds = %merge
  ret i64 0, !dbg !146

else7:                                            ; preds = %merge
  br label %merge8, !dbg !146

merge8:                                           ; preds = %else7
  %idx = call i64 @List.__index(i64 %call3, i64 0), !dbg !147
  %inner = alloca i64, align 8, !dbg !147
  store i64 %idx, ptr %inner, align 8, !dbg !147
    #dbg_declare(ptr %inner, !137, !DIExpression(), !148)
  %match.res9 = alloca i64, align 8, !dbg !147
  store i64 0, ptr %match.res9, align 8, !dbg !147
  %is.null10 = icmp eq i64 %idx, 0, !dbg !147
  br i1 %is.null10, label %tag.null12, label %tag.gep11, !dbg !147

tag.gep11:                                        ; preds = %merge8
  %subj.ptr14 = inttoptr i64 %idx to ptr, !dbg !147
  %tag.ptr15 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr14, i32 0, i32 0, !dbg !147
  %tag.i816 = load i8, ptr %tag.ptr15, align 1, !dbg !147
  %tag.ext17 = zext i8 %tag.i816 to i64, !dbg !147
  br label %tag.done13, !dbg !147

tag.null12:                                       ; preds = %merge8
  %tag.mask18 = and i64 %idx, 255, !dbg !147
  br label %tag.done13, !dbg !147

tag.done13:                                       ; preds = %tag.null12, %tag.gep11
  %tag19 = phi i64 [ %tag.ext17, %tag.gep11 ], [ %tag.mask18, %tag.null12 ], !dbg !147
  %ctor.ptr22 = call ptr @TypeExpr.RawPtr(), !dbg !147
  %ctag.ptr23 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr22, i32 0, i32 0, !dbg !147
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !147
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !147
  %match.cmp26 = icmp eq i64 %tag19, %ctag25, !dbg !147
  br i1 %match.cmp26, label %match.arm21, label %match.next27, !dbg !147

match.end20:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res9, align 8, !dbg !142
  store i64 %match.val, ptr %match.res, align 8, !dbg !142
  br label %match.end, !dbg !142

match.arm21:                                      ; preds = %tag.done13
  %subj.ptr228 = inttoptr i64 %idx to ptr, !dbg !147
  %pay.ptr29 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr228, i32 0, i32 1, !dbg !147
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !147
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !149
  %xm.ptr = inttoptr i64 %ctx31 to ptr, !dbg !149
  %fget = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr), !dbg !149
  ret i64 %fget, !dbg !149

match.next27:                                     ; preds = %tag.done13
  %ctor.ptr33 = call ptr @TypeExpr.Named(), !dbg !149
  %ctag.ptr34 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr33, i32 0, i32 0, !dbg !149
  %ctag.i835 = load i8, ptr %ctag.ptr34, align 1, !dbg !149
  %ctag36 = zext i8 %ctag.i835 to i64, !dbg !149
  %match.cmp37 = icmp eq i64 %tag19, %ctag36, !dbg !149
  br i1 %match.cmp37, label %match.arm32, label %match.next38, !dbg !149

match.arm32:                                      ; preds = %match.next27
  %subj.ptr239 = inttoptr i64 %idx to ptr, !dbg !149
  %pay.ptr40 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr239, i32 0, i32 1, !dbg !149
  %payload41 = load i64, ptr %pay.ptr40, align 8, !dbg !149
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !150
  %call43 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload41), !dbg !150
  %call44 = call i64 @CodegenCtx.resolve_vela_to_llvm_type(i64 %ctx42, i64 %call43), !dbg !150
  ret i64 %call44, !dbg !150

match.next38:                                     ; preds = %match.next27
  br label %match.arm45, !dbg !150

match.arm45:                                      ; preds = %match.next38
  ret i64 0, !dbg !142

match.arm46:                                      ; preds = %match.next
  ret i64 0, !dbg !138
}

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

declare i64 @CodegenCtx.resolve_vela_to_llvm_type(i64, i64)

define internal i1 @__cgi_caps_inner_is_void(ptr %0) !dbg !151 {
entry:
  %te = alloca ptr, align 8, !dbg !139
  store ptr %0, ptr %te, align 8, !dbg !139
  %te1 = load ptr, ptr %te, align 8, !dbg !139
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !139
  %match.res = alloca i64, align 8, !dbg !139
  store i64 0, ptr %match.res, align 8, !dbg !139
  %is.null = icmp eq i64 %v.i64, 0, !dbg !139
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !139

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !139
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !139
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !139
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !139
  br label %tag.done, !dbg !139

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !139
  br label %tag.done, !dbg !139

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !139
  %ctor.ptr = call ptr @TypeExpr.Generic(), !dbg !139
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !139
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !139
  %ctag = zext i8 %ctag.i8 to i64, !dbg !139
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !139
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !139

match.end:                                        ; preds = %match.end14
  %match.val29 = load i64, ptr %match.res, align 8, !dbg !155
  ret i1 false, !dbg !156

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !139
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !139
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !139
  %call = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload), !dbg !157
  %targs = alloca i64, align 8, !dbg !157
  store i64 %call, ptr %targs, align 8, !dbg !157
    #dbg_declare(ptr %targs, !153, !DIExpression(), !158)
  %call2 = call i64 @List.len(i64 %call), !dbg !157
  %lt = icmp slt i64 %call2, 1, !dbg !157
  %lt.i64 = zext i1 %lt to i64, !dbg !157
  %cond = trunc i64 %lt.i64 to i1, !dbg !157
  br i1 %cond, label %then, label %else, !dbg !157

match.next:                                       ; preds = %tag.done
  br label %match.arm28, !dbg !159

then:                                             ; preds = %match.arm
  ret i1 false, !dbg !160

else:                                             ; preds = %match.arm
  br label %merge, !dbg !160

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %call, i64 0), !dbg !161
  %inner = alloca i64, align 8, !dbg !161
  store i64 %idx, ptr %inner, align 8, !dbg !161
    #dbg_declare(ptr %inner, !154, !DIExpression(), !162)
  %match.res3 = alloca i64, align 8, !dbg !161
  store i64 0, ptr %match.res3, align 8, !dbg !161
  %is.null4 = icmp eq i64 %idx, 0, !dbg !161
  br i1 %is.null4, label %tag.null6, label %tag.gep5, !dbg !161

tag.gep5:                                         ; preds = %merge
  %subj.ptr8 = inttoptr i64 %idx to ptr, !dbg !161
  %tag.ptr9 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr8, i32 0, i32 0, !dbg !161
  %tag.i810 = load i8, ptr %tag.ptr9, align 1, !dbg !161
  %tag.ext11 = zext i8 %tag.i810 to i64, !dbg !161
  br label %tag.done7, !dbg !161

tag.null6:                                        ; preds = %merge
  %tag.mask12 = and i64 %idx, 255, !dbg !161
  br label %tag.done7, !dbg !161

tag.done7:                                        ; preds = %tag.null6, %tag.gep5
  %tag13 = phi i64 [ %tag.ext11, %tag.gep5 ], [ %tag.mask12, %tag.null6 ], !dbg !161
  %ctor.ptr16 = call ptr @TypeExpr.Named(), !dbg !161
  %ctag.ptr17 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr16, i32 0, i32 0, !dbg !161
  %ctag.i818 = load i8, ptr %ctag.ptr17, align 1, !dbg !161
  %ctag19 = zext i8 %ctag.i818 to i64, !dbg !161
  %match.cmp20 = icmp eq i64 %tag13, %ctag19, !dbg !161
  br i1 %match.cmp20, label %match.arm15, label %match.next21, !dbg !161

match.end14:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !159
  store i64 %match.val, ptr %match.res, align 8, !dbg !159
  br label %match.end, !dbg !159

match.arm15:                                      ; preds = %tag.done7
  %subj.ptr222 = inttoptr i64 %idx to ptr, !dbg !161
  %pay.ptr23 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr222, i32 0, i32 1, !dbg !161
  %payload24 = load i64, ptr %pay.ptr23, align 8, !dbg !161
  %call25 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload24), !dbg !163
  %a.ptr = inttoptr i64 %call25 to ptr, !dbg !163
  %call26 = call i1 @__cgi_caps_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !163
  %p.nat = zext i1 %call26 to i64, !dbg !163
  %r.i1 = trunc i64 %p.nat to i1, !dbg !163
  ret i1 %r.i1, !dbg !163

match.next21:                                     ; preds = %tag.done7
  br label %match.arm27, !dbg !163

match.arm27:                                      ; preds = %match.next21
  ret i1 false, !dbg !159

match.arm28:                                      ; preds = %match.next
  ret i1 false, !dbg !155
}

define internal void @__cgi_caps_ensure_init() !dbg !164 {
entry:
  %__CAPS_INITED = load i64, ptr @__CAPS_INITED, align 8, !dbg !156
  %ne = icmp ne i64 %__CAPS_INITED, 0, !dbg !156
  %ne.i64 = zext i1 %ne to i64, !dbg !156
  %cond = trunc i64 %ne.i64 to i1, !dbg !156
  br i1 %cond, label %then, label %else, !dbg !156

then:                                             ; preds = %entry
  ret void, !dbg !165

else:                                             ; preds = %entry
  br label %merge, !dbg !165

merge:                                            ; preds = %else
  store i64 1, ptr @__CAPS_INITED, align 8, !dbg !166
  %call = call i64 @List.new(), !dbg !167
  store i64 %call, ptr @__caps_trap_fn_names, align 8, !dbg !167
  ret void, !dbg !167
}

declare i64 @List.new()

define void @CodegenCtx.register_capabilities_foreign_block(ptr %0, ptr %1) !dbg !168 {
entry:
  %self = alloca ptr, align 8, !dbg !167
  store ptr %0, ptr %self, align 8, !dbg !167
  %fb = alloca ptr, align 8, !dbg !167
  store ptr %1, ptr %fb, align 8, !dbg !167
  call void @__cgi_caps_ensure_init(), !dbg !167
  %fb1 = load i64, ptr %fb, align 8, !dbg !179
  %a.ptr = inttoptr i64 %fb1 to ptr, !dbg !179
  %call = call ptr @__cgi_caps_find_annot(ptr %a.ptr), !dbg !179
  %r.nat = ptrtoint ptr %call to i64, !dbg !179
  %encoded = alloca i64, align 8, !dbg !179
  store i64 %r.nat, ptr %encoded, align 8, !dbg !179
    #dbg_declare(ptr %encoded, !170, !DIExpression(), !180)
  %a.ptr2 = inttoptr i64 %r.nat to ptr, !dbg !179
  %call3 = call i1 @__cgi_caps_str_eq(ptr %a.ptr2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !179
  %p.nat = zext i1 %call3 to i64, !dbg !179
  %cond = trunc i64 %p.nat to i1, !dbg !179
  br i1 %cond, label %then, label %else, !dbg !179

then:                                             ; preds = %entry
  ret void, !dbg !181

else:                                             ; preds = %entry
  br label %merge, !dbg !181

merge:                                            ; preds = %else
  %a.ptr4 = inttoptr i64 %r.nat to ptr, !dbg !181
  %call5 = call i1 @__cgi_caps_is_trap(ptr %a.ptr4), !dbg !181
  %p.nat6 = zext i1 %call5 to i64, !dbg !181
  %eq = icmp eq i64 %p.nat6, 0, !dbg !181
  %eq.i64 = zext i1 %eq to i64, !dbg !181
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !181
  br i1 %cond7, label %then8, label %else9, !dbg !181

then8:                                            ; preds = %merge
  ret void, !dbg !182

else9:                                            ; preds = %merge
  br label %merge10, !dbg !182

merge10:                                          ; preds = %else9
  %fb11 = load i64, ptr %fb, align 8, !dbg !183
  %call12 = call i64 @ForeignBlockDecl.__field_get_funcs(i64 %fb11), !dbg !183
  %funcs = alloca i64, align 8, !dbg !183
  store i64 %call12, ptr %funcs, align 8, !dbg !183
    #dbg_declare(ptr %funcs, !171, !DIExpression(), !184)
  %call13 = call i64 @List.len(i64 %call12), !dbg !185
  %fcount = alloca i64, align 8, !dbg !185
  store i64 %call13, ptr %fcount, align 8, !dbg !185
    #dbg_declare(ptr %fcount, !172, !DIExpression(), !186)
  %eq14 = icmp eq i64 %call13, 0, !dbg !185
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !185
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !185
  br i1 %cond16, label %then17, label %else18, !dbg !185

then17:                                           ; preds = %merge10
  ret void, !dbg !187

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !187

merge19:                                          ; preds = %else18
  %fi = alloca i64, align 8, !dbg !188
  store i64 0, ptr %fi, align 8, !dbg !188
    #dbg_declare(ptr %fi, !173, !DIExpression(), !189)
  br label %while.cond, !dbg !190

while.cond:                                       ; preds = %match.end, %then28, %merge19
  %fi20 = load i64, ptr %fi, align 8, !dbg !190
  %lt = icmp slt i64 %fi20, %call13, !dbg !190
  %lt.i64 = zext i1 %lt to i64, !dbg !190
  %cond21 = trunc i64 %lt.i64 to i1, !dbg !190
  br i1 %cond21, label %while.body, label %while.end, !dbg !190

while.body:                                       ; preds = %while.cond
  %fi22 = load i64, ptr %fi, align 8, !dbg !191
  %idx = call i64 @List.__index(i64 %call12, i64 %fi22), !dbg !191
  %fd = alloca i64, align 8, !dbg !191
  store i64 %idx, ptr %fd, align 8, !dbg !191
    #dbg_declare(ptr %fd, !174, !DIExpression(), !192)
  %call23 = call i64 @ForeignFnDecl.__field_get_name(i64 %idx), !dbg !193
  %fname = alloca i64, align 8, !dbg !193
  store i64 %call23, ptr %fname, align 8, !dbg !193
    #dbg_declare(ptr %fname, !175, !DIExpression(), !194)
  %a.ptr24 = inttoptr i64 %call23 to ptr, !dbg !193
  %call25 = call i1 @is_capabilities_trap_foreign_fn(ptr %a.ptr24), !dbg !193
  %p.nat26 = zext i1 %call25 to i64, !dbg !193
  %cond27 = trunc i64 %p.nat26 to i1, !dbg !193
  br i1 %cond27, label %then28, label %else29, !dbg !193

while.end:                                        ; preds = %while.cond
  ret void, !dbg !195

then28:                                           ; preds = %while.body
  %fi31 = load i64, ptr %fi, align 8, !dbg !196
  %add = add i64 %fi31, 1, !dbg !196
  store i64 %add, ptr %fi, align 8, !dbg !196
  br label %while.cond, !dbg !197

else29:                                           ; preds = %while.body
  br label %merge30, !dbg !197

merge30:                                          ; preds = %else29, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else29 ], !dbg !197
  %call32 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %idx), !dbg !198
  %fret = alloca i64, align 8, !dbg !198
  store i64 %call32, ptr %fret, align 8, !dbg !198
    #dbg_declare(ptr %fret, !176, !DIExpression(), !199)
  %match.res = alloca i64, align 8, !dbg !198
  store i64 0, ptr %match.res, align 8, !dbg !198
  %tag = and i64 %call32, 255, !dbg !198
  %tag.val = call i64 @Option.Some(), !dbg !198
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !198
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !198

post.cont:                                        ; No predecessors!
  br label %merge30, !dbg !197

match.end:                                        ; preds = %match.arm73, %match.next, %merge41
  %match.val81 = load i64, ptr %match.res, align 8, !dbg !200
  %__caps_trap_fn_names = load i64, ptr @__caps_trap_fn_names, align 8, !dbg !200
  %call82 = call i64 @List.push(i64 %__caps_trap_fn_names, i64 %call23), !dbg !200
  %fi83 = load i64, ptr %fi, align 8, !dbg !195
  %add84 = add i64 %fi83, 1, !dbg !195
  store i64 %add84, ptr %fi, align 8, !dbg !195
  br label %while.cond, !dbg !195

match.arm:                                        ; preds = %merge30
  %payload = ashr i64 %call32, 8, !dbg !198
  %a.ptr33 = inttoptr i64 %payload to ptr, !dbg !198
  %call34 = call i1 @__cgi_caps_is_result_sv(ptr %a.ptr33), !dbg !198
  %p.nat35 = zext i1 %call34 to i64, !dbg !198
  %eq36 = icmp eq i64 %p.nat35, 0, !dbg !198
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !198
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !198
  br i1 %cond38, label %then39, label %else40, !dbg !198

match.next:                                       ; preds = %merge30
  %tag.val74 = call i64 @Option.None(), !dbg !200
  %match.cmp75 = icmp eq i64 %tag, %tag.val74, !dbg !200
  br i1 %match.cmp75, label %match.arm73, label %match.end, !dbg !200

then39:                                           ; preds = %match.arm
  %self42 = load i64, ptr %self, align 8, !dbg !198
  %a.ptr43 = inttoptr i64 %call23 to ptr, !dbg !198
  %call44 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), ptr %a.ptr43), !dbg !198
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !198
  %call46 = call i64 @CodegenCtx.error(i64 %self42, i64 %r.nat45), !dbg !198
  br label %merge41, !dbg !198

else40:                                           ; preds = %match.arm
  %match.res47 = alloca i64, align 8, !dbg !198
  store i64 0, ptr %match.res47, align 8, !dbg !198
  %is.null = icmp eq i64 %payload, 0, !dbg !198
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !198

merge41:                                          ; preds = %match.end49, %then39
  %ifval72 = phi i64 [ %call46, %then39 ], [ %match.val, %match.end49 ], !dbg !200
  store i64 %ifval72, ptr %match.res, align 8, !dbg !200
  br label %match.end, !dbg !200

tag.gep:                                          ; preds = %else40
  %subj.ptr = inttoptr i64 %payload to ptr, !dbg !198
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !198
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !198
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !198
  br label %tag.done, !dbg !198

tag.null:                                         ; preds = %else40
  %tag.mask = and i64 %payload, 255, !dbg !198
  br label %tag.done, !dbg !198

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag48 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !198
  %ctor.ptr = call ptr @TypeExpr.Generic(), !dbg !198
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !198
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !198
  %ctag = zext i8 %ctag.i8 to i64, !dbg !198
  %match.cmp51 = icmp eq i64 %tag48, %ctag, !dbg !198
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !198

match.end49:                                      ; preds = %match.arm71, %merge64
  %match.val = load i64, ptr %match.res47, align 8, !dbg !200
  br label %merge41, !dbg !200

match.arm50:                                      ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %payload to ptr, !dbg !198
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !198
  %payload53 = load i64, ptr %pay.ptr, align 8, !dbg !198
  %call54 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload53), !dbg !201
  %targs = alloca i64, align 8, !dbg !201
  store i64 %call54, ptr %targs, align 8, !dbg !201
    #dbg_declare(ptr %targs, !177, !DIExpression(), !202)
  %idx55 = call i64 @List.__index(i64 %call54, i64 0), !dbg !200
  %inner = alloca i64, align 8, !dbg !200
  store i64 %idx55, ptr %inner, align 8, !dbg !200
    #dbg_declare(ptr %inner, !178, !DIExpression(), !203)
  %a.ptr56 = inttoptr i64 %idx55 to ptr, !dbg !200
  %call57 = call i1 @__cgi_caps_scalar_ok(ptr %a.ptr56), !dbg !200
  %p.nat58 = zext i1 %call57 to i64, !dbg !200
  %eq59 = icmp eq i64 %p.nat58, 0, !dbg !200
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !200
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !200
  br i1 %cond61, label %then62, label %else63, !dbg !200

match.next52:                                     ; preds = %tag.done
  br label %match.arm71, !dbg !200

then62:                                           ; preds = %match.arm50
  %self65 = load i64, ptr %self, align 8, !dbg !200
  %a.ptr66 = inttoptr i64 %call23 to ptr, !dbg !200
  %call67 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), ptr %a.ptr66, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !200
  %r.nat68 = ptrtoint ptr %call67 to i64, !dbg !200
  %call69 = call i64 @CodegenCtx.error(i64 %self65, i64 %r.nat68), !dbg !200
  br label %merge64, !dbg !200

else63:                                           ; preds = %match.arm50
  br label %merge64, !dbg !200

merge64:                                          ; preds = %else63, %then62
  %ifval70 = phi i64 [ %call69, %then62 ], [ 0, %else63 ], !dbg !200
  store i64 %ifval70, ptr %match.res47, align 8, !dbg !200
  br label %match.end49, !dbg !200

match.arm71:                                      ; preds = %match.next52
  br label %match.end49, !dbg !200

match.arm73:                                      ; preds = %match.next
  %self76 = load i64, ptr %self, align 8, !dbg !200
  %a.ptr77 = inttoptr i64 %call23 to ptr, !dbg !200
  %call78 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), ptr %a.ptr77), !dbg !200
  %r.nat79 = ptrtoint ptr %call78 to i64, !dbg !200
  %call80 = call i64 @CodegenCtx.error(i64 %self76, i64 %r.nat79), !dbg !200
  store i64 %call80, ptr %match.res, align 8, !dbg !200
  br label %match.end, !dbg !200
}

declare i64 @ForeignBlockDecl.__field_get_funcs(i64)

declare i64 @ForeignFnDecl.__field_get_name(i64)

define i1 @is_capabilities_trap_foreign_fn(ptr %0) !dbg !204 {
entry:
  %fname = alloca ptr, align 8, !dbg !195
  store ptr %0, ptr %fname, align 8, !dbg !195
  call void @__cgi_caps_ensure_init(), !dbg !195
  %i = alloca i64, align 8, !dbg !207
  %__caps_trap_fn_names = load i64, ptr @__caps_trap_fn_names, align 8, !dbg !207
  %call = call i64 @List.len(i64 %__caps_trap_fn_names), !dbg !207
  store i64 %call, ptr %i, align 8, !dbg !207
    #dbg_declare(ptr %i, !206, !DIExpression(), !208)
  br label %while.cond, !dbg !209

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !209
  %gt = icmp sgt i64 %i1, 0, !dbg !209
  %gt.i64 = zext i1 %gt to i64, !dbg !209
  %cond = trunc i64 %gt.i64 to i1, !dbg !209
  br i1 %cond, label %while.body, label %while.end, !dbg !209

while.body:                                       ; preds = %while.cond
  %i2 = load i64, ptr %i, align 8, !dbg !210
  %sub = sub i64 %i2, 1, !dbg !210
  store i64 %sub, ptr %i, align 8, !dbg !210
  %__caps_trap_fn_names3 = load i64, ptr @__caps_trap_fn_names, align 8, !dbg !210
  %i4 = load i64, ptr %i, align 8, !dbg !210
  %idx = call i64 @List.__index(i64 %__caps_trap_fn_names3, i64 %i4), !dbg !210
  %fname5 = load ptr, ptr %fname, align 8, !dbg !210
  %v.i64 = ptrtoint ptr %fname5 to i64, !dbg !210
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !210
  %a.ptr6 = inttoptr i64 %v.i64 to ptr, !dbg !210
  %call7 = call i1 @__cgi_caps_str_eq(ptr %a.ptr, ptr %a.ptr6), !dbg !210
  %p.nat = zext i1 %call7 to i64, !dbg !210
  %cond8 = trunc i64 %p.nat to i1, !dbg !210
  br i1 %cond8, label %then, label %else, !dbg !210

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !211

then:                                             ; preds = %while.body
  ret i1 true, !dbg !212

else:                                             ; preds = %while.body
  br label %merge, !dbg !212

merge:                                            ; preds = %else
  br label %while.cond, !dbg !212
}

declare i64 @ForeignFnDecl.__field_get_ret_type(i64)

declare i64 @Option.Some()

declare i64 @CodegenCtx.error(i64, i64)

declare i64 @Option.None()

declare i64 @List.push(i64, i64)

define void @reset_capabilities_registry() !dbg !213 {
entry:
  %call = call i64 @List.new(), !dbg !214
  store i64 %call, ptr @__caps_trap_fn_names, align 8, !dbg !214
  store i64 1, ptr @__CAPS_INITED, align 8, !dbg !215
  ret void, !dbg !215
}

define void @pre_register_capabilities_foreign_blocks(ptr %0, ptr %1) !dbg !216 {
entry:
  %ctx = alloca ptr, align 8, !dbg !215
  store ptr %0, ptr %ctx, align 8, !dbg !215
  %decls = alloca ptr, align 8, !dbg !215
  store ptr %1, ptr %decls, align 8, !dbg !215
  %decls1 = load i64, ptr %decls, align 8, !dbg !222
  %call = call i64 @List.len(i64 %decls1), !dbg !222
  %n = alloca i64, align 8, !dbg !222
  store i64 %call, ptr %n, align 8, !dbg !222
    #dbg_declare(ptr %n, !218, !DIExpression(), !223)
  %has_trap_block = alloca i64, align 8, !dbg !224
  store i64 0, ptr %has_trap_block, align 8, !dbg !224
    #dbg_declare(ptr %has_trap_block, !219, !DIExpression(), !225)
  %i = alloca i64, align 8, !dbg !226
  store i64 0, ptr %i, align 8, !dbg !226
  br label %for.cond, !dbg !226

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !226
  %cmp = icmp slt i64 %i2, %call, !dbg !226
  br i1 %cmp, label %for.body, label %for.end, !dbg !226

for.body:                                         ; preds = %for.cond
  %decls3 = load i64, ptr %decls, align 8, !dbg !227
  %i4 = load i64, ptr %i, align 8, !dbg !227
  %idx = call i64 @List.__index(i64 %decls3, i64 %i4), !dbg !227
  %decl = alloca i64, align 8, !dbg !227
  store i64 %idx, ptr %decl, align 8, !dbg !227
    #dbg_declare(ptr %decl, !220, !DIExpression(), !228)
  %match.res = alloca i64, align 8, !dbg !227
  store i64 0, ptr %match.res, align 8, !dbg !227
  %is.null = icmp eq i64 %idx, 0, !dbg !227
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !227

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !229
  %i.next = add i64 %i.cur, 1, !dbg !229
  store i64 %i.next, ptr %i, align 8, !dbg !229
  br label %for.cond, !dbg !229

for.end:                                          ; preds = %for.cond
  %has_trap_block12 = load i64, ptr %has_trap_block, align 8, !dbg !229
  %and.l = trunc i64 %has_trap_block12 to i1, !dbg !229
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !229

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !227
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !227
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !227
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !227
  br label %tag.done, !dbg !227

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !227
  br label %tag.done, !dbg !227

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !227
  %ctor.ptr = call ptr @Decl.ForeignBlock(), !dbg !227
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !227
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !227
  %ctag = zext i8 %ctag.i8 to i64, !dbg !227
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !227
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !227

match.end:                                        ; preds = %match.arm11, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !229
  br label %for.inc, !dbg !229

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !227
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !227
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !227
  %a.ptr = inttoptr i64 %payload to ptr, !dbg !230
  %call5 = call ptr @__cgi_caps_find_annot(ptr %a.ptr), !dbg !230
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !230
  %enc = alloca i64, align 8, !dbg !230
  store i64 %r.nat, ptr %enc, align 8, !dbg !230
    #dbg_declare(ptr %enc, !221, !DIExpression(), !231)
  %a.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !230
  %call7 = call i1 @__cgi_caps_is_trap(ptr %a.ptr6), !dbg !230
  %p.nat = zext i1 %call7 to i64, !dbg !230
  %cond = trunc i64 %p.nat to i1, !dbg !230
  br i1 %cond, label %then, label %else, !dbg !230

match.next:                                       ; preds = %tag.done
  br label %match.arm11, !dbg !229

then:                                             ; preds = %match.arm
  store i64 1, ptr %has_trap_block, align 8, !dbg !229
  br label %merge, !dbg !229

else:                                             ; preds = %match.arm
  br label %merge, !dbg !229

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !229
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !229
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !229
  %a.ptr10 = inttoptr i64 %payload to ptr, !dbg !229
  call void @CodegenCtx.register_capabilities_foreign_block(ptr %a.ptr9, ptr %a.ptr10), !dbg !229
  store i64 0, ptr %match.res, align 8, !dbg !229
  br label %match.end, !dbg !229

match.arm11:                                      ; preds = %match.next
  br label %match.end, !dbg !229

and.rhs:                                          ; preds = %for.end
  %call13 = call i64 @abi_is_typed(), !dbg !229
  %ne = icmp ne i64 %call13, 0, !dbg !229
  %ne.i64 = zext i1 %ne to i64, !dbg !229
  %and.r = trunc i64 %ne.i64 to i1, !dbg !229
  br label %and.merge, !dbg !229

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %ne.i64, %and.rhs ], !dbg !229
  %cond14 = trunc i64 %and to i1, !dbg !229
  br i1 %cond14, label %then15, label %else16, !dbg !229

then15:                                           ; preds = %and.merge
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !229
  call void @__libc_exit(i32 1), !dbg !229
  br label %merge17, !dbg !229

else16:                                           ; preds = %and.merge
  br label %merge17, !dbg !229

merge17:                                          ; preds = %else16, %then15
  %ifval18 = phi i64 [ 0, %then15 ], [ 0, %else16 ], !dbg !229
  ret void, !dbg !229
}

declare i64 @Decl.ForeignBlock()

define internal i64 @__cgi_caps_get_check_fn(ptr %0) !dbg !232 {
entry:
  %ctx = alloca ptr, align 8, !dbg !229
  store ptr %0, ptr %ctx, align 8, !dbg !229
  %name = alloca i64, align 8, !dbg !237
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !237
    #dbg_declare(ptr %name, !234, !DIExpression(), !238)
  %fn_val = alloca i64, align 8, !dbg !239
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !239
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !239
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !239
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !239
  store i64 %call, ptr %fn_val, align 8, !dbg !239
    #dbg_declare(ptr %fn_val, !235, !DIExpression(), !240)
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !239
  %ne = icmp ne i64 %fn_val2, 0, !dbg !239
  %ne.i64 = zext i1 %ne to i64, !dbg !239
  %cond = trunc i64 %ne.i64 to i1, !dbg !239
  br i1 %cond, label %then, label %else, !dbg !239

then:                                             ; preds = %entry
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !241
  ret i64 %fn_val3, !dbg !241

else:                                             ; preds = %entry
  br label %merge, !dbg !241

merge:                                            ; preds = %else
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !242
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !242
  %fget6 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr5), !dbg !242
  %call7 = call i64 @vela_make_fn_type_typed(i64 %fget6, i64 0, i64 0), !dbg !242
  %ty = alloca i64, align 8, !dbg !242
  store i64 %call7, ptr %ty, align 8, !dbg !242
    #dbg_declare(ptr %ty, !236, !DIExpression(), !243)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !244
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !244
  %fget10 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr9), !dbg !244
  %call11 = call i64 @LLVMAddFunction(i64 %fget10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), i64 %call7), !dbg !244
  ret i64 %call11, !dbg !244
}

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

define internal i64 @__cgi_caps_get_check_fn_ty(ptr %0) !dbg !245 {
entry:
  %ctx = alloca ptr, align 8, !dbg !244
  store ptr %0, ptr %ctx, align 8, !dbg !244
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !246
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !246
  %fget = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr), !dbg !246
  %call = call i64 @vela_make_fn_type_typed(i64 %fget, i64 0, i64 0), !dbg !246
  ret i64 %call, !dbg !246
}

define internal i64 @__cgi_caps_get_sv_type(ptr %0) !dbg !247 {
entry:
  %ctx = alloca ptr, align 8, !dbg !246
  store ptr %0, ptr %ctx, align 8, !dbg !246
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !248
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !248
  %fget = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr), !dbg !248
  %call = call i64 @vela_make_struct_type_i64(i64 %fget, i64 2), !dbg !248
  ret i64 %call, !dbg !248
}

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

define i64 @codegen_capabilities_trap_call(ptr %0, ptr %1, ptr %2) !dbg !249 {
entry:
  %ctx = alloca ptr, align 8, !dbg !248
  store ptr %0, ptr %ctx, align 8, !dbg !248
  %fname = alloca ptr, align 8, !dbg !248
  store ptr %1, ptr %fname, align 8, !dbg !248
  %e = alloca ptr, align 8, !dbg !248
  store ptr %2, ptr %e, align 8, !dbg !248
  %call = call i64 @abi_is_typed(), !dbg !248
  %ne = icmp ne i64 %call, 0, !dbg !248
  %ne.i64 = zext i1 %ne to i64, !dbg !248
  %cond = trunc i64 %ne.i64 to i1, !dbg !248
  br i1 %cond, label %then, label %else, !dbg !248

then:                                             ; preds = %entry
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !248
  %call2 = call i64 @CodegenCtx.error(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [62 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !248
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !280
  %xm.ptr = inttoptr i64 %ctx3 to ptr, !dbg !280
  %fget = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr), !dbg !280
  %call4 = call i64 @LLVMConstInt(i64 %fget, i64 0, i64 0), !dbg !280
  ret i64 %call4, !dbg !280

else:                                             ; preds = %entry
  br label %merge, !dbg !280

merge:                                            ; preds = %else
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !281
  %fname6 = load ptr, ptr %fname, align 8, !dbg !281
  %v.i64 = ptrtoint ptr %fname6 to i64, !dbg !281
  %call7 = call i64 @CodegenCtx.lookup_foreign_fn_val(i64 %ctx5, i64 %v.i64), !dbg !281
  %fn_val = alloca i64, align 8, !dbg !281
  store i64 %call7, ptr %fn_val, align 8, !dbg !281
    #dbg_declare(ptr %fn_val, !251, !DIExpression(), !282)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !283
  %fname9 = load ptr, ptr %fname, align 8, !dbg !283
  %v.i6410 = ptrtoint ptr %fname9 to i64, !dbg !283
  %call11 = call i64 @CodegenCtx.lookup_foreign_fn_ty(i64 %ctx8, i64 %v.i6410), !dbg !283
  %fn_ty = alloca i64, align 8, !dbg !283
  store i64 %call11, ptr %fn_ty, align 8, !dbg !283
    #dbg_declare(ptr %fn_ty, !252, !DIExpression(), !284)
  %eq = icmp eq i64 %call7, 0, !dbg !283
  %eq.i64 = zext i1 %eq to i64, !dbg !283
  %or.l = trunc i64 %eq.i64 to i1, !dbg !283
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !283

or.rhs:                                           ; preds = %merge
  %eq12 = icmp eq i64 %call11, 0, !dbg !283
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !283
  br label %or.merge, !dbg !283

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i6413, %or.rhs ], !dbg !283
  %cond14 = trunc i64 %or to i1, !dbg !283
  br i1 %cond14, label %then15, label %else16, !dbg !283

then15:                                           ; preds = %or.merge
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !283
  %fname19 = load ptr, ptr %fname, align 8, !dbg !283
  %v.i6420 = ptrtoint ptr %fname19 to i64, !dbg !283
  %a.ptr = inttoptr i64 %v.i6420 to ptr, !dbg !283
  %call21 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !283
  %r.nat = ptrtoint ptr %call21 to i64, !dbg !283
  %call22 = call i64 @CodegenCtx.error(i64 %ctx18, i64 %r.nat), !dbg !283
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !285
  %xm.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !285
  %fget25 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr24), !dbg !285
  %call26 = call i64 @LLVMConstInt(i64 %fget25, i64 0, i64 0), !dbg !285
  ret i64 %call26, !dbg !285

else16:                                           ; preds = %or.merge
  br label %merge17, !dbg !285

merge17:                                          ; preds = %else16
  %e27 = load i64, ptr %e, align 8, !dbg !286
  %xm.ptr28 = inttoptr i64 %e27 to ptr, !dbg !286
  %fget29 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr28), !dbg !286
  %args = alloca i64, align 8, !dbg !286
  store i64 %fget29, ptr %args, align 8, !dbg !286
    #dbg_declare(ptr %args, !253, !DIExpression(), !287)
  %call30 = call i64 @List.len(i64 %fget29), !dbg !288
  %arg_count = alloca i64, align 8, !dbg !288
  store i64 %call30, ptr %arg_count, align 8, !dbg !288
    #dbg_declare(ptr %arg_count, !254, !DIExpression(), !289)
  %arg_vals = alloca i64, align 8, !dbg !290
  %call31 = call i64 @List.new(), !dbg !290
  store i64 %call31, ptr %arg_vals, align 8, !dbg !290
    #dbg_declare(ptr %arg_vals, !255, !DIExpression(), !291)
  %ai = alloca i64, align 8, !dbg !292
  store i64 0, ptr %ai, align 8, !dbg !292
    #dbg_declare(ptr %ai, !256, !DIExpression(), !293)
  br label %while.cond, !dbg !294

while.cond:                                       ; preds = %merge45, %merge17
  %ai32 = load i64, ptr %ai, align 8, !dbg !294
  %lt = icmp slt i64 %ai32, %call30, !dbg !294
  %lt.i64 = zext i1 %lt to i64, !dbg !294
  %cond33 = trunc i64 %lt.i64 to i1, !dbg !294
  br i1 %cond33, label %while.body, label %while.end, !dbg !294

while.body:                                       ; preds = %while.cond
  %v = alloca i64, align 8, !dbg !295
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !295
  %ai35 = load i64, ptr %ai, align 8, !dbg !295
  %idx = call i64 @List.__index(i64 %fget29, i64 %ai35), !dbg !295
  %a.ptr36 = inttoptr i64 %ctx34 to ptr, !dbg !295
  %a.ptr37 = inttoptr i64 %idx to ptr, !dbg !295
  %call38 = call i64 @codegen_expr(ptr %a.ptr36, ptr %a.ptr37), !dbg !295
  store i64 %call38, ptr %v, align 8, !dbg !295
    #dbg_declare(ptr %v, !257, !DIExpression(), !296)
  %v39 = load i64, ptr %v, align 8, !dbg !295
  %eq40 = icmp eq i64 %v39, 0, !dbg !295
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !295
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !295
  br i1 %cond42, label %then43, label %else44, !dbg !295

while.end:                                        ; preds = %while.cond
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !297
  %arg_vals55 = load i64, ptr %arg_vals, align 8, !dbg !297
  %a.ptr56 = inttoptr i64 %ctx54 to ptr, !dbg !297
  %a.ptr57 = inttoptr i64 %arg_vals55 to ptr, !dbg !297
  %call58 = call i64 @call_with_actual_fn_type(ptr %a.ptr56, i64 %call7, i64 %call11, ptr %a.ptr57, i64 %call30), !dbg !297
  %raw_ret = alloca i64, align 8, !dbg !297
  store i64 %call58, ptr %raw_ret, align 8, !dbg !297
    #dbg_declare(ptr %raw_ret, !258, !DIExpression(), !298)
  %ctx59 = load i64, ptr %ctx, align 8, !dbg !299
  %a.ptr60 = inttoptr i64 %ctx59 to ptr, !dbg !299
  %call61 = call i64 @__cgi_caps_get_check_fn(ptr %a.ptr60), !dbg !299
  %check_fn = alloca i64, align 8, !dbg !299
  store i64 %call61, ptr %check_fn, align 8, !dbg !299
    #dbg_declare(ptr %check_fn, !259, !DIExpression(), !300)
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !301
  %a.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !301
  %call64 = call i64 @__cgi_caps_get_check_fn_ty(ptr %a.ptr63), !dbg !301
  %check_ty = alloca i64, align 8, !dbg !301
  store i64 %call64, ptr %check_ty, align 8, !dbg !301
    #dbg_declare(ptr %check_ty, !260, !DIExpression(), !302)
  %no_args = alloca i64, align 8, !dbg !303
  %call65 = call i64 @List.new(), !dbg !303
  store i64 %call65, ptr %no_args, align 8, !dbg !303
    #dbg_declare(ptr %no_args, !261, !DIExpression(), !304)
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !305
  %xm.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !305
  %fget68 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr67), !dbg !305
  %no_args69 = load i64, ptr %no_args, align 8, !dbg !305
  %call70 = call i64 @vela_build_call(i64 %fget68, i64 %call64, i64 %call61, i64 %no_args69, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !305
  %syscall_nr = alloca i64, align 8, !dbg !305
  store i64 %call70, ptr %syscall_nr, align 8, !dbg !305
    #dbg_declare(ptr %syscall_nr, !262, !DIExpression(), !306)
  %ctx71 = load i64, ptr %ctx, align 8, !dbg !307
  %xm.ptr72 = inttoptr i64 %ctx71 to ptr, !dbg !307
  %fget73 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr72), !dbg !307
  %call74 = call i64 @LLVMConstInt(i64 %fget73, i64 -1, i64 0), !dbg !307
  %neg1 = alloca i64, align 8, !dbg !307
  store i64 %call74, ptr %neg1, align 8, !dbg !307
    #dbg_declare(ptr %neg1, !263, !DIExpression(), !308)
  %ctx75 = load i64, ptr %ctx, align 8, !dbg !309
  %xm.ptr76 = inttoptr i64 %ctx75 to ptr, !dbg !309
  %fget77 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr76), !dbg !309
  %call78 = call i64 @LLVMBuildICmp(i64 %fget77, i64 32, i64 %call70, i64 %call74, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !309
  %is_ok = alloca i64, align 8, !dbg !309
  store i64 %call78, ptr %is_ok, align 8, !dbg !309
    #dbg_declare(ptr %is_ok, !264, !DIExpression(), !310)
  %ctx79 = load i64, ptr %ctx, align 8, !dbg !311
  %xm.ptr80 = inttoptr i64 %ctx79 to ptr, !dbg !311
  %fget81 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr80), !dbg !311
  %current_fn = alloca i64, align 8, !dbg !311
  store i64 %fget81, ptr %current_fn, align 8, !dbg !311
    #dbg_declare(ptr %current_fn, !265, !DIExpression(), !312)
  %ctx82 = load i64, ptr %ctx, align 8, !dbg !313
  %xm.ptr83 = inttoptr i64 %ctx82 to ptr, !dbg !313
  %fget84 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr83), !dbg !313
  %call85 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget84, i64 %fget81, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !313
  %ok_bb = alloca i64, align 8, !dbg !313
  store i64 %call85, ptr %ok_bb, align 8, !dbg !313
    #dbg_declare(ptr %ok_bb, !266, !DIExpression(), !314)
  %ctx86 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr87 = inttoptr i64 %ctx86 to ptr, !dbg !315
  %fget88 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr87), !dbg !315
  %call89 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget88, i64 %fget81, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !315
  %err_bb = alloca i64, align 8, !dbg !315
  store i64 %call89, ptr %err_bb, align 8, !dbg !315
    #dbg_declare(ptr %err_bb, !267, !DIExpression(), !316)
  %ctx90 = load i64, ptr %ctx, align 8, !dbg !317
  %xm.ptr91 = inttoptr i64 %ctx90 to ptr, !dbg !317
  %fget92 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr91), !dbg !317
  %call93 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget92, i64 %fget81, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !317
  %done_bb = alloca i64, align 8, !dbg !317
  store i64 %call93, ptr %done_bb, align 8, !dbg !317
    #dbg_declare(ptr %done_bb, !268, !DIExpression(), !318)
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !317
  %xm.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !317
  %fget96 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr95), !dbg !317
  %call97 = call i64 @LLVMBuildCondBr(i64 %fget96, i64 %call78, i64 %call85, i64 %call89), !dbg !317
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !317
  %xm.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !317
  %fget100 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr99), !dbg !317
  call void @LLVMPositionBuilderAtEnd(i64 %fget100, i64 %call85), !dbg !317
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !319
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !319
  %fget103 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr102), !dbg !319
  %call104 = call i64 @LLVMConstInt(i64 %fget103, i64 8, i64 0), !dbg !319
  %eight = alloca i64, align 8, !dbg !319
  store i64 %call104, ptr %eight, align 8, !dbg !319
    #dbg_declare(ptr %eight, !269, !DIExpression(), !320)
  %ctx105 = load i64, ptr %ctx, align 8, !dbg !321
  %xm.ptr106 = inttoptr i64 %ctx105 to ptr, !dbg !321
  %fget107 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr106), !dbg !321
  %call108 = call i64 @LLVMBuildShl(i64 %fget107, i64 %call58, i64 %call104, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !321
  %ok_shifted = alloca i64, align 8, !dbg !321
  store i64 %call108, ptr %ok_shifted, align 8, !dbg !321
    #dbg_declare(ptr %ok_shifted, !270, !DIExpression(), !322)
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !321
  %xm.ptr110 = inttoptr i64 %ctx109 to ptr, !dbg !321
  %fget111 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr110), !dbg !321
  %call112 = call i64 @LLVMBuildBr(i64 %fget111, i64 %call93), !dbg !321
  %ctx113 = load i64, ptr %ctx, align 8, !dbg !321
  %xm.ptr114 = inttoptr i64 %ctx113 to ptr, !dbg !321
  %fget115 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr114), !dbg !321
  call void @LLVMPositionBuilderAtEnd(i64 %fget115, i64 %call89), !dbg !321
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !323
  %a.ptr117 = inttoptr i64 %ctx116 to ptr, !dbg !323
  %call118 = call i64 @__cgi_caps_get_sv_type(ptr %a.ptr117), !dbg !323
  %sv_ty = alloca i64, align 8, !dbg !323
  store i64 %call118, ptr %sv_ty, align 8, !dbg !323
    #dbg_declare(ptr %sv_ty, !271, !DIExpression(), !324)
  %ctx119 = load i64, ptr %ctx, align 8, !dbg !325
  %xm.ptr120 = inttoptr i64 %ctx119 to ptr, !dbg !325
  %fget121 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr120), !dbg !325
  %call122 = call i64 @LLVMBuildMalloc(i64 %fget121, i64 %call118, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !325
  %sv_ptr = alloca i64, align 8, !dbg !325
  store i64 %call122, ptr %sv_ptr, align 8, !dbg !325
    #dbg_declare(ptr %sv_ptr, !272, !DIExpression(), !326)
  %ctx123 = load i64, ptr %ctx, align 8, !dbg !327
  %xm.ptr124 = inttoptr i64 %ctx123 to ptr, !dbg !327
  %fget125 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr124), !dbg !327
  %call126 = call i64 @vela_build_struct_gep(i64 %fget125, i64 %call118, i64 %call122, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !327
  %gep0 = alloca i64, align 8, !dbg !327
  store i64 %call126, ptr %gep0, align 8, !dbg !327
    #dbg_declare(ptr %gep0, !273, !DIExpression(), !328)
  %ctx127 = load i64, ptr %ctx, align 8, !dbg !327
  %xm.ptr128 = inttoptr i64 %ctx127 to ptr, !dbg !327
  %fget129 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr128), !dbg !327
  %call130 = call i64 @LLVMBuildStore(i64 %fget129, i64 %call70, i64 %call126), !dbg !327
  %ctx131 = load i64, ptr %ctx, align 8, !dbg !329
  %xm.ptr132 = inttoptr i64 %ctx131 to ptr, !dbg !329
  %fget133 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr132), !dbg !329
  %call134 = call i64 @vela_build_struct_gep(i64 %fget133, i64 %call118, i64 %call122, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !329
  %gep1 = alloca i64, align 8, !dbg !329
  store i64 %call134, ptr %gep1, align 8, !dbg !329
    #dbg_declare(ptr %gep1, !274, !DIExpression(), !330)
  %ctx135 = load i64, ptr %ctx, align 8, !dbg !329
  %xm.ptr136 = inttoptr i64 %ctx135 to ptr, !dbg !329
  %fget137 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr136), !dbg !329
  %ctx138 = load i64, ptr %ctx, align 8, !dbg !329
  %xm.ptr139 = inttoptr i64 %ctx138 to ptr, !dbg !329
  %fget140 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr139), !dbg !329
  %call141 = call i64 @LLVMConstInt(i64 %fget140, i64 0, i64 0), !dbg !329
  %call142 = call i64 @LLVMBuildStore(i64 %fget137, i64 %call141, i64 %call134), !dbg !329
  %ctx143 = load i64, ptr %ctx, align 8, !dbg !331
  %xm.ptr144 = inttoptr i64 %ctx143 to ptr, !dbg !331
  %fget145 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr144), !dbg !331
  %ctx146 = load i64, ptr %ctx, align 8, !dbg !331
  %xm.ptr147 = inttoptr i64 %ctx146 to ptr, !dbg !331
  %fget148 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr147), !dbg !331
  %call149 = call i64 @LLVMBuildPtrToInt(i64 %fget145, i64 %call122, i64 %fget148, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !331
  %ptr_int = alloca i64, align 8, !dbg !331
  store i64 %call149, ptr %ptr_int, align 8, !dbg !331
    #dbg_declare(ptr %ptr_int, !275, !DIExpression(), !332)
  %ctx150 = load i64, ptr %ctx, align 8, !dbg !333
  %xm.ptr151 = inttoptr i64 %ctx150 to ptr, !dbg !333
  %fget152 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr151), !dbg !333
  %call153 = call i64 @LLVMBuildShl(i64 %fget152, i64 %call149, i64 %call104, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !333
  %err_shifted = alloca i64, align 8, !dbg !333
  store i64 %call153, ptr %err_shifted, align 8, !dbg !333
    #dbg_declare(ptr %err_shifted, !276, !DIExpression(), !334)
  %ctx154 = load i64, ptr %ctx, align 8, !dbg !335
  %xm.ptr155 = inttoptr i64 %ctx154 to ptr, !dbg !335
  %fget156 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr155), !dbg !335
  %call157 = call i64 @LLVMConstInt(i64 %fget156, i64 1, i64 0), !dbg !335
  %one = alloca i64, align 8, !dbg !335
  store i64 %call157, ptr %one, align 8, !dbg !335
    #dbg_declare(ptr %one, !277, !DIExpression(), !336)
  %ctx158 = load i64, ptr %ctx, align 8, !dbg !337
  %xm.ptr159 = inttoptr i64 %ctx158 to ptr, !dbg !337
  %fget160 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr159), !dbg !337
  %call161 = call i64 @LLVMBuildOr(i64 %fget160, i64 %call153, i64 %call157, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !337
  %err_val = alloca i64, align 8, !dbg !337
  store i64 %call161, ptr %err_val, align 8, !dbg !337
    #dbg_declare(ptr %err_val, !278, !DIExpression(), !338)
  %ctx162 = load i64, ptr %ctx, align 8, !dbg !337
  %xm.ptr163 = inttoptr i64 %ctx162 to ptr, !dbg !337
  %fget164 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr163), !dbg !337
  %call165 = call i64 @LLVMBuildBr(i64 %fget164, i64 %call93), !dbg !337
  %ctx166 = load i64, ptr %ctx, align 8, !dbg !337
  %xm.ptr167 = inttoptr i64 %ctx166 to ptr, !dbg !337
  %fget168 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr167), !dbg !337
  call void @LLVMPositionBuilderAtEnd(i64 %fget168, i64 %call93), !dbg !337
  %ctx169 = load i64, ptr %ctx, align 8, !dbg !339
  %xm.ptr170 = inttoptr i64 %ctx169 to ptr, !dbg !339
  %fget171 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr170), !dbg !339
  %ctx172 = load i64, ptr %ctx, align 8, !dbg !339
  %xm.ptr173 = inttoptr i64 %ctx172 to ptr, !dbg !339
  %fget174 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr173), !dbg !339
  %call175 = call i64 @LLVMBuildPhi(i64 %fget171, i64 %fget174, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !339
  %phi = alloca i64, align 8, !dbg !339
  store i64 %call175, ptr %phi, align 8, !dbg !339
    #dbg_declare(ptr %phi, !279, !DIExpression(), !340)
  call void @vela_phi_add_incoming2(i64 %call175, i64 %call108, i64 %call85, i64 %call161, i64 %call89), !dbg !339
  ret i64 %call175, !dbg !341

then43:                                           ; preds = %while.body
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !342
  %xm.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !342
  %fget48 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr47), !dbg !342
  %call49 = call i64 @LLVMConstInt(i64 %fget48, i64 0, i64 0), !dbg !342
  store i64 %call49, ptr %v, align 8, !dbg !342
  br label %merge45, !dbg !342

else44:                                           ; preds = %while.body
  br label %merge45, !dbg !342

merge45:                                          ; preds = %else44, %then43
  %ifval = phi i64 [ %call49, %then43 ], [ 0, %else44 ], !dbg !342
  %arg_vals50 = load i64, ptr %arg_vals, align 8, !dbg !342
  %v51 = load i64, ptr %v, align 8, !dbg !342
  %call52 = call i64 @List.push(i64 %arg_vals50, i64 %v51), !dbg !342
  %ai53 = load i64, ptr %ai, align 8, !dbg !343
  %add = add i64 %ai53, 1, !dbg !343
  store i64 %add, ptr %ai, align 8, !dbg !343
  br label %while.cond, !dbg !343
}

declare i64 @CodegenCtx.lookup_foreign_fn_val(i64, i64)

declare i64 @CodegenCtx.lookup_foreign_fn_ty(i64, i64)

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.__field_get_current_fn(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/ffi_capabilities.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__cgi_caps_str_eq", linkageName: "__cgi_caps_str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "an", scope: !2, file: !1, line: 66, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 68, type: !7)
!9 = !DILocation(line: 66, column: 5, scope: !2)
!10 = !DILocation(line: 66, scope: !2)
!11 = !DILocation(line: 67, column: 26, scope: !2)
!12 = !DILocation(line: 68, column: 5, scope: !2)
!13 = !DILocation(line: 68, scope: !2)
!14 = !DILocation(line: 69, column: 5, scope: !2)
!15 = !DILocation(line: 73, column: 5, scope: !2)
!16 = !DILocation(line: 70, column: 45, scope: !2)
!17 = !DILocation(line: 71, column: 11, scope: !2)
!18 = distinct !DISubprogram(name: "__cgi_caps_starts_with", linkageName: "__cgi_caps_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !21, !22}
!20 = !DILocalVariable(name: "sn", scope: !18, file: !1, line: 77, type: !7)
!21 = !DILocalVariable(name: "pn", scope: !18, file: !1, line: 78, type: !7)
!22 = !DILocalVariable(name: "i", scope: !18, file: !1, line: 80, type: !7)
!23 = !DILocation(line: 77, column: 5, scope: !18)
!24 = !DILocation(line: 77, scope: !18)
!25 = !DILocation(line: 78, column: 5, scope: !18)
!26 = !DILocation(line: 78, scope: !18)
!27 = !DILocation(line: 79, column: 18, scope: !18)
!28 = !DILocation(line: 80, column: 5, scope: !18)
!29 = !DILocation(line: 80, scope: !18)
!30 = !DILocation(line: 81, column: 5, scope: !18)
!31 = !DILocation(line: 85, column: 5, scope: !18)
!32 = !DILocation(line: 82, column: 50, scope: !18)
!33 = !DILocation(line: 83, column: 11, scope: !18)
!34 = distinct !DISubprogram(name: "__cgi_caps_match_lit", linkageName: "__cgi_caps_match_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36, !37, !38}
!36 = !DILocalVariable(name: "sn", scope: !34, file: !1, line: 89, type: !7)
!37 = !DILocalVariable(name: "ln", scope: !34, file: !1, line: 90, type: !7)
!38 = !DILocalVariable(name: "i", scope: !34, file: !1, line: 92, type: !7)
!39 = !DILocation(line: 89, column: 5, scope: !34)
!40 = !DILocation(line: 89, scope: !34)
!41 = !DILocation(line: 90, column: 5, scope: !34)
!42 = !DILocation(line: 90, scope: !34)
!43 = !DILocation(line: 91, column: 26, scope: !34)
!44 = !DILocation(line: 92, column: 5, scope: !34)
!45 = !DILocation(line: 92, scope: !34)
!46 = !DILocation(line: 93, column: 5, scope: !34)
!47 = !DILocation(line: 97, column: 5, scope: !34)
!48 = !DILocation(line: 94, column: 55, scope: !34)
!49 = !DILocation(line: 95, column: 11, scope: !34)
!50 = distinct !DISubprogram(name: "__cgi_caps_find_semi", linkageName: "__cgi_caps_find_semi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53}
!52 = !DILocalVariable(name: "sn", scope: !50, file: !1, line: 101, type: !7)
!53 = !DILocalVariable(name: "i", scope: !50, file: !1, line: 102, type: !7)
!54 = !DILocation(line: 101, column: 5, scope: !50)
!55 = !DILocation(line: 101, scope: !50)
!56 = !DILocation(line: 102, column: 5, scope: !50)
!57 = !DILocation(line: 102, scope: !50)
!58 = !DILocation(line: 103, column: 5, scope: !50)
!59 = !DILocation(line: 107, column: 5, scope: !50)
!60 = !DILocation(line: 104, column: 34, scope: !50)
!61 = !DILocation(line: 105, column: 11, scope: !50)
!62 = distinct !DISubprogram(name: "__cgi_caps_find_annot", linkageName: "__cgi_caps_find_annot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !65, !66, !67}
!64 = !DILocalVariable(name: "annots", scope: !62, file: !1, line: 113, type: !7)
!65 = !DILocalVariable(name: "n", scope: !62, file: !1, line: 114, type: !7)
!66 = !DILocalVariable(name: "i", scope: !62, file: !1, line: 115, type: !7)
!67 = !DILocalVariable(name: "a", scope: !62, file: !1, line: 117, type: !7)
!68 = !DILocation(line: 113, column: 5, scope: !62)
!69 = !DILocation(line: 113, scope: !62)
!70 = !DILocation(line: 114, column: 5, scope: !62)
!71 = !DILocation(line: 114, scope: !62)
!72 = !DILocation(line: 115, column: 5, scope: !62)
!73 = !DILocation(line: 115, scope: !62)
!74 = !DILocation(line: 116, column: 5, scope: !62)
!75 = !DILocation(line: 117, column: 9, scope: !62)
!76 = !DILocation(line: 117, scope: !62)
!77 = !DILocation(line: 121, column: 5, scope: !62)
!78 = !DILocation(line: 118, column: 57, scope: !62)
!79 = !DILocation(line: 119, column: 11, scope: !62)
!80 = distinct !DISubprogram(name: "__cgi_caps_is_trap", linkageName: "__cgi_caps_is_trap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83, !84}
!82 = !DILocalVariable(name: "sn", scope: !80, file: !1, line: 130, type: !7)
!83 = !DILocalVariable(name: "pos", scope: !80, file: !1, line: 131, type: !7)
!84 = !DILocalVariable(name: "at_boundary", scope: !80, file: !1, line: 133, type: !7)
!85 = !DILocation(line: 128, column: 41, scope: !80)
!86 = !DILocation(line: 130, column: 5, scope: !80)
!87 = !DILocation(line: 130, scope: !80)
!88 = !DILocation(line: 131, column: 5, scope: !80)
!89 = !DILocation(line: 131, scope: !80)
!90 = !DILocation(line: 132, column: 5, scope: !80)
!91 = !DILocation(line: 133, column: 9, scope: !80)
!92 = !DILocation(line: 141, column: 5, scope: !80)
!93 = !DILocation(line: 133, scope: !80)
!94 = !DILocation(line: 136, column: 17, scope: !80)
!95 = !DILocation(line: 139, column: 13, scope: !80)
!96 = distinct !DISubprogram(name: "__cgi_caps_is_result_sv", linkageName: "__cgi_caps_is_result_sv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98, !99, !100}
!98 = !DILocalVariable(name: "gname", scope: !96, file: !1, line: 152, type: !7)
!99 = !DILocalVariable(name: "targs", scope: !96, file: !1, line: 154, type: !7)
!100 = !DILocalVariable(name: "second", scope: !96, file: !1, line: 156, type: !7)
!101 = !DILocation(line: 164, column: 16, scope: !96)
!102 = !DILocation(line: 152, column: 13, scope: !96)
!103 = !DILocation(line: 152, scope: !96)
!104 = !DILocation(line: 161, column: 24, scope: !96)
!105 = !DILocation(line: 153, column: 62, scope: !96)
!106 = !DILocation(line: 154, column: 13, scope: !96)
!107 = !DILocation(line: 154, scope: !96)
!108 = !DILocation(line: 155, column: 39, scope: !96)
!109 = !DILocation(line: 156, column: 13, scope: !96)
!110 = !DILocation(line: 156, scope: !96)
!111 = !DILocation(line: 159, column: 21, scope: !96)
!112 = distinct !DISubprogram(name: "__cgi_caps_scalar_ok", linkageName: "__cgi_caps_scalar_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114}
!114 = !DILocalVariable(name: "nm", scope: !112, file: !1, line: 173, type: !7)
!115 = !DILocation(line: 190, column: 16, scope: !112)
!116 = !DILocation(line: 192, column: 5, scope: !112)
!117 = !DILocation(line: 171, column: 33, scope: !112)
!118 = !DILocation(line: 173, column: 13, scope: !112)
!119 = !DILocation(line: 173, scope: !112)
!120 = !DILocation(line: 188, column: 13, scope: !112)
!121 = !DILocation(line: 174, column: 46, scope: !112)
!122 = !DILocation(line: 175, column: 47, scope: !112)
!123 = !DILocation(line: 176, column: 47, scope: !112)
!124 = !DILocation(line: 177, column: 47, scope: !112)
!125 = !DILocation(line: 178, column: 46, scope: !112)
!126 = !DILocation(line: 179, column: 47, scope: !112)
!127 = !DILocation(line: 180, column: 47, scope: !112)
!128 = !DILocation(line: 181, column: 47, scope: !112)
!129 = !DILocation(line: 182, column: 48, scope: !112)
!130 = !DILocation(line: 185, column: 47, scope: !112)
!131 = !DILocation(line: 186, column: 49, scope: !112)
!132 = !DILocation(line: 187, column: 49, scope: !112)
!133 = distinct !DISubprogram(name: "caps_lower_inner_t_to_llvm", linkageName: "caps_lower_inner_t_to_llvm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136, !137}
!135 = !DILocalVariable(name: "gname", scope: !133, file: !1, line: 201, type: !7)
!136 = !DILocalVariable(name: "targs", scope: !133, file: !1, line: 203, type: !7)
!137 = !DILocalVariable(name: "inner", scope: !133, file: !1, line: 205, type: !7)
!138 = !DILocation(line: 214, column: 16, scope: !133)
!139 = !DILocation(line: 216, column: 5, scope: !133)
!140 = !DILocation(line: 201, column: 13, scope: !133)
!141 = !DILocation(line: 201, scope: !133)
!142 = !DILocation(line: 211, column: 24, scope: !133)
!143 = !DILocation(line: 202, column: 62, scope: !133)
!144 = !DILocation(line: 203, column: 13, scope: !133)
!145 = !DILocation(line: 203, scope: !133)
!146 = !DILocation(line: 204, column: 38, scope: !133)
!147 = !DILocation(line: 205, column: 13, scope: !133)
!148 = !DILocation(line: 205, scope: !133)
!149 = !DILocation(line: 207, column: 41, scope: !133)
!150 = !DILocation(line: 209, column: 21, scope: !133)
!151 = distinct !DISubprogram(name: "__cgi_caps_inner_is_void", linkageName: "__cgi_caps_inner_is_void", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153, !154}
!153 = !DILocalVariable(name: "targs", scope: !151, file: !1, line: 223, type: !7)
!154 = !DILocalVariable(name: "inner", scope: !151, file: !1, line: 225, type: !7)
!155 = !DILocation(line: 233, column: 16, scope: !151)
!156 = !DILocation(line: 235, column: 5, scope: !151)
!157 = !DILocation(line: 223, column: 13, scope: !151)
!158 = !DILocation(line: 223, scope: !151)
!159 = !DILocation(line: 230, column: 24, scope: !151)
!160 = !DILocation(line: 224, column: 38, scope: !151)
!161 = !DILocation(line: 225, column: 13, scope: !151)
!162 = !DILocation(line: 225, scope: !151)
!163 = !DILocation(line: 228, column: 21, scope: !151)
!164 = distinct !DISubprogram(name: "__cgi_caps_ensure_init", linkageName: "__cgi_caps_ensure_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!165 = !DILocation(line: 246, column: 29, scope: !164)
!166 = !DILocation(line: 247, column: 19, scope: !164)
!167 = !DILocation(line: 248, column: 26, scope: !164)
!168 = distinct !DISubprogram(name: "CodegenCtx.register_capabilities_foreign_block", linkageName: "CodegenCtx.register_capabilities_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !169)
!169 = !{!170, !171, !172, !173, !174, !175, !176, !177, !178}
!170 = !DILocalVariable(name: "encoded", scope: !168, file: !1, line: 261, type: !7)
!171 = !DILocalVariable(name: "funcs", scope: !168, file: !1, line: 265, type: !7)
!172 = !DILocalVariable(name: "fcount", scope: !168, file: !1, line: 266, type: !7)
!173 = !DILocalVariable(name: "fi", scope: !168, file: !1, line: 269, type: !7)
!174 = !DILocalVariable(name: "fd", scope: !168, file: !1, line: 271, type: !7)
!175 = !DILocalVariable(name: "fname", scope: !168, file: !1, line: 272, type: !7)
!176 = !DILocalVariable(name: "fret", scope: !168, file: !1, line: 278, type: !7)
!177 = !DILocalVariable(name: "targs", scope: !168, file: !1, line: 292, type: !7)
!178 = !DILocalVariable(name: "inner", scope: !168, file: !1, line: 293, type: !7)
!179 = !DILocation(line: 261, column: 9, scope: !168)
!180 = !DILocation(line: 261, scope: !168)
!181 = !DILocation(line: 262, column: 45, scope: !168)
!182 = !DILocation(line: 263, column: 51, scope: !168)
!183 = !DILocation(line: 265, column: 9, scope: !168)
!184 = !DILocation(line: 265, scope: !168)
!185 = !DILocation(line: 266, column: 9, scope: !168)
!186 = !DILocation(line: 266, scope: !168)
!187 = !DILocation(line: 267, column: 26, scope: !168)
!188 = !DILocation(line: 269, column: 9, scope: !168)
!189 = !DILocation(line: 269, scope: !168)
!190 = !DILocation(line: 270, column: 9, scope: !168)
!191 = !DILocation(line: 271, column: 13, scope: !168)
!192 = !DILocation(line: 271, scope: !168)
!193 = !DILocation(line: 272, column: 13, scope: !168)
!194 = !DILocation(line: 272, scope: !168)
!195 = !DILocation(line: 313, column: 16, scope: !168)
!196 = !DILocation(line: 275, column: 20, scope: !168)
!197 = !DILocation(line: 276, column: 17, scope: !168)
!198 = !DILocation(line: 278, column: 13, scope: !168)
!199 = !DILocation(line: 278, scope: !168)
!200 = !DILocation(line: 293, column: 33, scope: !168)
!201 = !DILocation(line: 292, column: 33, scope: !168)
!202 = !DILocation(line: 292, scope: !168)
!203 = !DILocation(line: 293, scope: !168)
!204 = distinct !DISubprogram(name: "is_capabilities_trap_foreign_fn", linkageName: "is_capabilities_trap_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !205)
!205 = !{!206}
!206 = !DILocalVariable(name: "i", scope: !204, file: !1, line: 321, type: !7)
!207 = !DILocation(line: 321, column: 5, scope: !204)
!208 = !DILocation(line: 321, scope: !204)
!209 = !DILocation(line: 322, column: 5, scope: !204)
!210 = !DILocation(line: 323, column: 11, scope: !204)
!211 = !DILocation(line: 326, column: 5, scope: !204)
!212 = !DILocation(line: 324, column: 64, scope: !204)
!213 = distinct !DISubprogram(name: "reset_capabilities_registry", linkageName: "reset_capabilities_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!214 = !DILocation(line: 331, column: 26, scope: !213)
!215 = !DILocation(line: 332, column: 19, scope: !213)
!216 = distinct !DISubprogram(name: "pre_register_capabilities_foreign_blocks", linkageName: "pre_register_capabilities_foreign_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !217)
!217 = !{!218, !219, !220, !221}
!218 = !DILocalVariable(name: "n", scope: !216, file: !1, line: 338, type: !7)
!219 = !DILocalVariable(name: "has_trap_block", scope: !216, file: !1, line: 339, type: !7)
!220 = !DILocalVariable(name: "decl", scope: !216, file: !1, line: 341, type: !7)
!221 = !DILocalVariable(name: "enc", scope: !216, file: !1, line: 344, type: !7)
!222 = !DILocation(line: 338, column: 5, scope: !216)
!223 = !DILocation(line: 338, scope: !216)
!224 = !DILocation(line: 339, column: 5, scope: !216)
!225 = !DILocation(line: 339, scope: !216)
!226 = !DILocation(line: 340, column: 5, scope: !216)
!227 = !DILocation(line: 341, column: 9, scope: !216)
!228 = !DILocation(line: 341, scope: !216)
!229 = !DILocation(line: 346, column: 36, scope: !216)
!230 = !DILocation(line: 344, column: 17, scope: !216)
!231 = !DILocation(line: 344, scope: !216)
!232 = distinct !DISubprogram(name: "__cgi_caps_get_check_fn", linkageName: "__cgi_caps_get_check_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !233)
!233 = !{!234, !235, !236}
!234 = !DILocalVariable(name: "name", scope: !232, file: !1, line: 369, type: !7)
!235 = !DILocalVariable(name: "fn_val", scope: !232, file: !1, line: 370, type: !7)
!236 = !DILocalVariable(name: "ty", scope: !232, file: !1, line: 372, type: !7)
!237 = !DILocation(line: 369, column: 5, scope: !232)
!238 = !DILocation(line: 369, scope: !232)
!239 = !DILocation(line: 370, column: 5, scope: !232)
!240 = !DILocation(line: 370, scope: !232)
!241 = !DILocation(line: 371, column: 22, scope: !232)
!242 = !DILocation(line: 372, column: 5, scope: !232)
!243 = !DILocation(line: 372, scope: !232)
!244 = !DILocation(line: 373, column: 5, scope: !232)
!245 = distinct !DISubprogram(name: "__cgi_caps_get_check_fn_ty", linkageName: "__cgi_caps_get_check_fn_ty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!246 = !DILocation(line: 377, column: 5, scope: !245)
!247 = distinct !DISubprogram(name: "__cgi_caps_get_sv_type", linkageName: "__cgi_caps_get_sv_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!248 = !DILocation(line: 386, column: 5, scope: !247)
!249 = distinct !DISubprogram(name: "codegen_capabilities_trap_call", linkageName: "codegen_capabilities_trap_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !250)
!250 = !{!251, !252, !253, !254, !255, !256, !257, !258, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269, !270, !271, !272, !273, !274, !275, !276, !277, !278, !279}
!251 = !DILocalVariable(name: "fn_val", scope: !249, file: !1, line: 404, type: !7)
!252 = !DILocalVariable(name: "fn_ty", scope: !249, file: !1, line: 405, type: !7)
!253 = !DILocalVariable(name: "args", scope: !249, file: !1, line: 412, type: !7)
!254 = !DILocalVariable(name: "arg_count", scope: !249, file: !1, line: 413, type: !7)
!255 = !DILocalVariable(name: "arg_vals", scope: !249, file: !1, line: 414, type: !7)
!256 = !DILocalVariable(name: "ai", scope: !249, file: !1, line: 415, type: !7)
!257 = !DILocalVariable(name: "v", scope: !249, file: !1, line: 417, type: !7)
!258 = !DILocalVariable(name: "raw_ret", scope: !249, file: !1, line: 424, type: !7)
!259 = !DILocalVariable(name: "check_fn", scope: !249, file: !1, line: 427, type: !7)
!260 = !DILocalVariable(name: "check_ty", scope: !249, file: !1, line: 428, type: !7)
!261 = !DILocalVariable(name: "no_args", scope: !249, file: !1, line: 429, type: !7)
!262 = !DILocalVariable(name: "syscall_nr", scope: !249, file: !1, line: 430, type: !7)
!263 = !DILocalVariable(name: "neg1", scope: !249, file: !1, line: 433, type: !7)
!264 = !DILocalVariable(name: "is_ok", scope: !249, file: !1, line: 434, type: !7)
!265 = !DILocalVariable(name: "current_fn", scope: !249, file: !1, line: 437, type: !7)
!266 = !DILocalVariable(name: "ok_bb", scope: !249, file: !1, line: 438, type: !7)
!267 = !DILocalVariable(name: "err_bb", scope: !249, file: !1, line: 439, type: !7)
!268 = !DILocalVariable(name: "done_bb", scope: !249, file: !1, line: 440, type: !7)
!269 = !DILocalVariable(name: "eight", scope: !249, file: !1, line: 446, type: !7)
!270 = !DILocalVariable(name: "ok_shifted", scope: !249, file: !1, line: 447, type: !7)
!271 = !DILocalVariable(name: "sv_ty", scope: !249, file: !1, line: 457, type: !7)
!272 = !DILocalVariable(name: "sv_ptr", scope: !249, file: !1, line: 458, type: !7)
!273 = !DILocalVariable(name: "gep0", scope: !249, file: !1, line: 460, type: !7)
!274 = !DILocalVariable(name: "gep1", scope: !249, file: !1, line: 463, type: !7)
!275 = !DILocalVariable(name: "ptr_int", scope: !249, file: !1, line: 466, type: !7)
!276 = !DILocalVariable(name: "err_shifted", scope: !249, file: !1, line: 467, type: !7)
!277 = !DILocalVariable(name: "one", scope: !249, file: !1, line: 468, type: !7)
!278 = !DILocalVariable(name: "err_val", scope: !249, file: !1, line: 469, type: !7)
!279 = !DILocalVariable(name: "phi", scope: !249, file: !1, line: 474, type: !7)
!280 = !DILocation(line: 399, column: 9, scope: !249)
!281 = !DILocation(line: 404, column: 5, scope: !249)
!282 = !DILocation(line: 404, scope: !249)
!283 = !DILocation(line: 405, column: 5, scope: !249)
!284 = !DILocation(line: 405, scope: !249)
!285 = !DILocation(line: 408, column: 9, scope: !249)
!286 = !DILocation(line: 412, column: 5, scope: !249)
!287 = !DILocation(line: 412, scope: !249)
!288 = !DILocation(line: 413, column: 5, scope: !249)
!289 = !DILocation(line: 413, scope: !249)
!290 = !DILocation(line: 414, column: 5, scope: !249)
!291 = !DILocation(line: 414, scope: !249)
!292 = !DILocation(line: 415, column: 5, scope: !249)
!293 = !DILocation(line: 415, scope: !249)
!294 = !DILocation(line: 416, column: 5, scope: !249)
!295 = !DILocation(line: 417, column: 9, scope: !249)
!296 = !DILocation(line: 417, scope: !249)
!297 = !DILocation(line: 424, column: 5, scope: !249)
!298 = !DILocation(line: 424, scope: !249)
!299 = !DILocation(line: 427, column: 5, scope: !249)
!300 = !DILocation(line: 427, scope: !249)
!301 = !DILocation(line: 428, column: 5, scope: !249)
!302 = !DILocation(line: 428, scope: !249)
!303 = !DILocation(line: 429, column: 5, scope: !249)
!304 = !DILocation(line: 429, scope: !249)
!305 = !DILocation(line: 430, column: 5, scope: !249)
!306 = !DILocation(line: 430, scope: !249)
!307 = !DILocation(line: 433, column: 5, scope: !249)
!308 = !DILocation(line: 433, scope: !249)
!309 = !DILocation(line: 434, column: 5, scope: !249)
!310 = !DILocation(line: 434, scope: !249)
!311 = !DILocation(line: 437, column: 5, scope: !249)
!312 = !DILocation(line: 437, scope: !249)
!313 = !DILocation(line: 438, column: 5, scope: !249)
!314 = !DILocation(line: 438, scope: !249)
!315 = !DILocation(line: 439, column: 5, scope: !249)
!316 = !DILocation(line: 439, scope: !249)
!317 = !DILocation(line: 440, column: 5, scope: !249)
!318 = !DILocation(line: 440, scope: !249)
!319 = !DILocation(line: 446, column: 5, scope: !249)
!320 = !DILocation(line: 446, scope: !249)
!321 = !DILocation(line: 447, column: 5, scope: !249)
!322 = !DILocation(line: 447, scope: !249)
!323 = !DILocation(line: 457, column: 5, scope: !249)
!324 = !DILocation(line: 457, scope: !249)
!325 = !DILocation(line: 458, column: 5, scope: !249)
!326 = !DILocation(line: 458, scope: !249)
!327 = !DILocation(line: 460, column: 5, scope: !249)
!328 = !DILocation(line: 460, scope: !249)
!329 = !DILocation(line: 463, column: 5, scope: !249)
!330 = !DILocation(line: 463, scope: !249)
!331 = !DILocation(line: 466, column: 5, scope: !249)
!332 = !DILocation(line: 466, scope: !249)
!333 = !DILocation(line: 467, column: 5, scope: !249)
!334 = !DILocation(line: 467, scope: !249)
!335 = !DILocation(line: 468, column: 5, scope: !249)
!336 = !DILocation(line: 468, scope: !249)
!337 = !DILocation(line: 469, column: 5, scope: !249)
!338 = !DILocation(line: 469, scope: !249)
!339 = !DILocation(line: 474, column: 5, scope: !249)
!340 = !DILocation(line: 474, scope: !249)
!341 = !DILocation(line: 476, column: 5, scope: !249)
!342 = !DILocation(line: 418, column: 23, scope: !249)
!343 = !DILocation(line: 420, column: 12, scope: !249)

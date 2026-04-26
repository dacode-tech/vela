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

declare i64 @LLVMBuildSExt(i64, i64, i64, ptr)

declare i64 @LLVMBuildTrunc(i64, i64, i64, ptr)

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

declare i64 @codegen_target_ptr_bits(ptr)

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

declare ptr @TypeExpr.Generic(i64)

declare i64 @GenericTypeExpr.__field_get_name(i64)

declare i64 @GenericTypeExpr.__field_get_type_args(i64)

declare ptr @TypeExpr.Named(i64)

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

define ptr @caps_inner_t_name(ptr %0) !dbg !151 {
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

match.end:                                        ; preds = %match.end20
  %match.val34 = load i64, ptr %match.res, align 8, !dbg !156
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !157

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !139
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !139
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !139
  %call = call i64 @GenericTypeExpr.__field_get_name(i64 %payload), !dbg !158
  %gname = alloca i64, align 8, !dbg !158
  store i64 %call, ptr %gname, align 8, !dbg !158
    #dbg_declare(ptr %gname, !153, !DIExpression(), !159)
  %a.ptr = inttoptr i64 %call to ptr, !dbg !158
  %call2 = call i1 @__cgi_caps_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !158
  %p.nat = zext i1 %call2 to i64, !dbg !158
  %eq = icmp eq i64 %p.nat, 0, !dbg !158
  %eq.i64 = zext i1 %eq to i64, !dbg !158
  %cond = trunc i64 %eq.i64 to i1, !dbg !158
  br i1 %cond, label %then, label %else, !dbg !158

match.next:                                       ; preds = %tag.done
  br label %match.arm33, !dbg !160

then:                                             ; preds = %match.arm
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !161

else:                                             ; preds = %match.arm
  br label %merge, !dbg !161

merge:                                            ; preds = %else
  %call3 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload), !dbg !162
  %targs = alloca i64, align 8, !dbg !162
  store i64 %call3, ptr %targs, align 8, !dbg !162
    #dbg_declare(ptr %targs, !154, !DIExpression(), !163)
  %call4 = call i64 @List.len(i64 %call3), !dbg !162
  %lt = icmp slt i64 %call4, 1, !dbg !162
  %lt.i64 = zext i1 %lt to i64, !dbg !162
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !162
  br i1 %cond5, label %then6, label %else7, !dbg !162

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !164

else7:                                            ; preds = %merge
  br label %merge8, !dbg !164

merge8:                                           ; preds = %else7
  %idx = call i64 @List.__index(i64 %call3, i64 0), !dbg !165
  %inner = alloca i64, align 8, !dbg !165
  store i64 %idx, ptr %inner, align 8, !dbg !165
    #dbg_declare(ptr %inner, !155, !DIExpression(), !166)
  %match.res9 = alloca i64, align 8, !dbg !165
  store i64 0, ptr %match.res9, align 8, !dbg !165
  %is.null10 = icmp eq i64 %idx, 0, !dbg !165
  br i1 %is.null10, label %tag.null12, label %tag.gep11, !dbg !165

tag.gep11:                                        ; preds = %merge8
  %subj.ptr14 = inttoptr i64 %idx to ptr, !dbg !165
  %tag.ptr15 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr14, i32 0, i32 0, !dbg !165
  %tag.i816 = load i8, ptr %tag.ptr15, align 1, !dbg !165
  %tag.ext17 = zext i8 %tag.i816 to i64, !dbg !165
  br label %tag.done13, !dbg !165

tag.null12:                                       ; preds = %merge8
  %tag.mask18 = and i64 %idx, 255, !dbg !165
  br label %tag.done13, !dbg !165

tag.done13:                                       ; preds = %tag.null12, %tag.gep11
  %tag19 = phi i64 [ %tag.ext17, %tag.gep11 ], [ %tag.mask18, %tag.null12 ], !dbg !165
  %ctor.ptr22 = call ptr @TypeExpr.Named(), !dbg !165
  %ctag.ptr23 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr22, i32 0, i32 0, !dbg !165
  %ctag.i824 = load i8, ptr %ctag.ptr23, align 1, !dbg !165
  %ctag25 = zext i8 %ctag.i824 to i64, !dbg !165
  %match.cmp26 = icmp eq i64 %tag19, %ctag25, !dbg !165
  br i1 %match.cmp26, label %match.arm21, label %match.next27, !dbg !165

match.end20:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res9, align 8, !dbg !160
  store i64 %match.val, ptr %match.res, align 8, !dbg !160
  br label %match.end, !dbg !160

match.arm21:                                      ; preds = %tag.done13
  %subj.ptr228 = inttoptr i64 %idx to ptr, !dbg !165
  %pay.ptr29 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr228, i32 0, i32 1, !dbg !165
  %payload30 = load i64, ptr %pay.ptr29, align 8, !dbg !165
  %call31 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload30), !dbg !167
  %ret.ptr = inttoptr i64 %call31 to ptr, !dbg !167
  ret ptr %ret.ptr, !dbg !167

match.next27:                                     ; preds = %tag.done13
  br label %match.arm32, !dbg !167

match.arm32:                                      ; preds = %match.next27
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !160

match.arm33:                                      ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !156
}

define internal i1 @__cgi_caps_inner_is_void(ptr %0) !dbg !168 {
entry:
  %te = alloca ptr, align 8, !dbg !157
  store ptr %0, ptr %te, align 8, !dbg !157
  %te1 = load ptr, ptr %te, align 8, !dbg !157
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !157
  %match.res = alloca i64, align 8, !dbg !157
  store i64 0, ptr %match.res, align 8, !dbg !157
  %is.null = icmp eq i64 %v.i64, 0, !dbg !157
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !157

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !157
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !157
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !157
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !157
  br label %tag.done, !dbg !157

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !157
  br label %tag.done, !dbg !157

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !157
  %ctor.ptr = call ptr @TypeExpr.Generic(), !dbg !157
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !157
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !157
  %ctag = zext i8 %ctag.i8 to i64, !dbg !157
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !157
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !157

match.end:                                        ; preds = %match.end14
  %match.val29 = load i64, ptr %match.res, align 8, !dbg !172
  ret i1 false, !dbg !173

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !157
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !157
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !157
  %call = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload), !dbg !174
  %targs = alloca i64, align 8, !dbg !174
  store i64 %call, ptr %targs, align 8, !dbg !174
    #dbg_declare(ptr %targs, !170, !DIExpression(), !175)
  %call2 = call i64 @List.len(i64 %call), !dbg !174
  %lt = icmp slt i64 %call2, 1, !dbg !174
  %lt.i64 = zext i1 %lt to i64, !dbg !174
  %cond = trunc i64 %lt.i64 to i1, !dbg !174
  br i1 %cond, label %then, label %else, !dbg !174

match.next:                                       ; preds = %tag.done
  br label %match.arm28, !dbg !176

then:                                             ; preds = %match.arm
  ret i1 false, !dbg !177

else:                                             ; preds = %match.arm
  br label %merge, !dbg !177

merge:                                            ; preds = %else
  %idx = call i64 @List.__index(i64 %call, i64 0), !dbg !178
  %inner = alloca i64, align 8, !dbg !178
  store i64 %idx, ptr %inner, align 8, !dbg !178
    #dbg_declare(ptr %inner, !171, !DIExpression(), !179)
  %match.res3 = alloca i64, align 8, !dbg !178
  store i64 0, ptr %match.res3, align 8, !dbg !178
  %is.null4 = icmp eq i64 %idx, 0, !dbg !178
  br i1 %is.null4, label %tag.null6, label %tag.gep5, !dbg !178

tag.gep5:                                         ; preds = %merge
  %subj.ptr8 = inttoptr i64 %idx to ptr, !dbg !178
  %tag.ptr9 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr8, i32 0, i32 0, !dbg !178
  %tag.i810 = load i8, ptr %tag.ptr9, align 1, !dbg !178
  %tag.ext11 = zext i8 %tag.i810 to i64, !dbg !178
  br label %tag.done7, !dbg !178

tag.null6:                                        ; preds = %merge
  %tag.mask12 = and i64 %idx, 255, !dbg !178
  br label %tag.done7, !dbg !178

tag.done7:                                        ; preds = %tag.null6, %tag.gep5
  %tag13 = phi i64 [ %tag.ext11, %tag.gep5 ], [ %tag.mask12, %tag.null6 ], !dbg !178
  %ctor.ptr16 = call ptr @TypeExpr.Named(), !dbg !178
  %ctag.ptr17 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr16, i32 0, i32 0, !dbg !178
  %ctag.i818 = load i8, ptr %ctag.ptr17, align 1, !dbg !178
  %ctag19 = zext i8 %ctag.i818 to i64, !dbg !178
  %match.cmp20 = icmp eq i64 %tag13, %ctag19, !dbg !178
  br i1 %match.cmp20, label %match.arm15, label %match.next21, !dbg !178

match.end14:                                      ; No predecessors!
  %match.val = load i64, ptr %match.res3, align 8, !dbg !176
  store i64 %match.val, ptr %match.res, align 8, !dbg !176
  br label %match.end, !dbg !176

match.arm15:                                      ; preds = %tag.done7
  %subj.ptr222 = inttoptr i64 %idx to ptr, !dbg !178
  %pay.ptr23 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr222, i32 0, i32 1, !dbg !178
  %payload24 = load i64, ptr %pay.ptr23, align 8, !dbg !178
  %call25 = call i64 @NamedTypeExpr.__field_get_name(i64 %payload24), !dbg !180
  %a.ptr = inttoptr i64 %call25 to ptr, !dbg !180
  %call26 = call i1 @__cgi_caps_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr)), !dbg !180
  %p.nat = zext i1 %call26 to i64, !dbg !180
  %r.i1 = trunc i64 %p.nat to i1, !dbg !180
  ret i1 %r.i1, !dbg !180

match.next21:                                     ; preds = %tag.done7
  br label %match.arm27, !dbg !180

match.arm27:                                      ; preds = %match.next21
  ret i1 false, !dbg !176

match.arm28:                                      ; preds = %match.next
  ret i1 false, !dbg !172
}

define internal void @__cgi_caps_ensure_init() !dbg !181 {
entry:
  %__CAPS_INITED = load i64, ptr @__CAPS_INITED, align 8, !dbg !173
  %ne = icmp ne i64 %__CAPS_INITED, 0, !dbg !173
  %ne.i64 = zext i1 %ne to i64, !dbg !173
  %cond = trunc i64 %ne.i64 to i1, !dbg !173
  br i1 %cond, label %then, label %else, !dbg !173

then:                                             ; preds = %entry
  ret void, !dbg !182

else:                                             ; preds = %entry
  br label %merge, !dbg !182

merge:                                            ; preds = %else
  store i64 1, ptr @__CAPS_INITED, align 8, !dbg !183
  %call = call i64 @List.new(), !dbg !184
  store i64 %call, ptr @__caps_trap_fn_names, align 8, !dbg !184
  %call1 = call i64 @List.new(), !dbg !185
  store i64 %call1, ptr @__caps_trap_inner_names, align 8, !dbg !185
  ret void, !dbg !185
}

declare i64 @List.new()

define void @CodegenCtx.register_capabilities_foreign_block(ptr %0, ptr %1) !dbg !186 {
entry:
  %self = alloca ptr, align 8, !dbg !185
  store ptr %0, ptr %self, align 8, !dbg !185
  %fb = alloca ptr, align 8, !dbg !185
  store ptr %1, ptr %fb, align 8, !dbg !185
  call void @__cgi_caps_ensure_init(), !dbg !185
  %fb1 = load i64, ptr %fb, align 8, !dbg !198
  %a.ptr = inttoptr i64 %fb1 to ptr, !dbg !198
  %call = call ptr @__cgi_caps_find_annot(ptr %a.ptr), !dbg !198
  %r.nat = ptrtoint ptr %call to i64, !dbg !198
  %encoded = alloca i64, align 8, !dbg !198
  store i64 %r.nat, ptr %encoded, align 8, !dbg !198
    #dbg_declare(ptr %encoded, !188, !DIExpression(), !199)
  %a.ptr2 = inttoptr i64 %r.nat to ptr, !dbg !198
  %call3 = call i1 @__cgi_caps_str_eq(ptr %a.ptr2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !198
  %p.nat = zext i1 %call3 to i64, !dbg !198
  %cond = trunc i64 %p.nat to i1, !dbg !198
  br i1 %cond, label %then, label %else, !dbg !198

then:                                             ; preds = %entry
  ret void, !dbg !200

else:                                             ; preds = %entry
  br label %merge, !dbg !200

merge:                                            ; preds = %else
  %a.ptr4 = inttoptr i64 %r.nat to ptr, !dbg !200
  %call5 = call i1 @__cgi_caps_is_trap(ptr %a.ptr4), !dbg !200
  %p.nat6 = zext i1 %call5 to i64, !dbg !200
  %eq = icmp eq i64 %p.nat6, 0, !dbg !200
  %eq.i64 = zext i1 %eq to i64, !dbg !200
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !200
  br i1 %cond7, label %then8, label %else9, !dbg !200

then8:                                            ; preds = %merge
  ret void, !dbg !201

else9:                                            ; preds = %merge
  br label %merge10, !dbg !201

merge10:                                          ; preds = %else9
  %fb11 = load i64, ptr %fb, align 8, !dbg !202
  %call12 = call i64 @ForeignBlockDecl.__field_get_funcs(i64 %fb11), !dbg !202
  %funcs = alloca i64, align 8, !dbg !202
  store i64 %call12, ptr %funcs, align 8, !dbg !202
    #dbg_declare(ptr %funcs, !189, !DIExpression(), !203)
  %call13 = call i64 @List.len(i64 %call12), !dbg !204
  %fcount = alloca i64, align 8, !dbg !204
  store i64 %call13, ptr %fcount, align 8, !dbg !204
    #dbg_declare(ptr %fcount, !190, !DIExpression(), !205)
  %eq14 = icmp eq i64 %call13, 0, !dbg !204
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !204
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !204
  br i1 %cond16, label %then17, label %else18, !dbg !204

then17:                                           ; preds = %merge10
  ret void, !dbg !206

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !206

merge19:                                          ; preds = %else18
  %fi = alloca i64, align 8, !dbg !207
  store i64 0, ptr %fi, align 8, !dbg !207
    #dbg_declare(ptr %fi, !191, !DIExpression(), !208)
  br label %while.cond, !dbg !209

while.cond:                                       ; preds = %match.end85, %then28, %merge19
  %fi20 = load i64, ptr %fi, align 8, !dbg !209
  %lt = icmp slt i64 %fi20, %call13, !dbg !209
  %lt.i64 = zext i1 %lt to i64, !dbg !209
  %cond21 = trunc i64 %lt.i64 to i1, !dbg !209
  br i1 %cond21, label %while.body, label %while.end, !dbg !209

while.body:                                       ; preds = %while.cond
  %fi22 = load i64, ptr %fi, align 8, !dbg !210
  %idx = call i64 @List.__index(i64 %call12, i64 %fi22), !dbg !210
  %fd = alloca i64, align 8, !dbg !210
  store i64 %idx, ptr %fd, align 8, !dbg !210
    #dbg_declare(ptr %fd, !192, !DIExpression(), !211)
  %call23 = call i64 @ForeignFnDecl.__field_get_name(i64 %idx), !dbg !212
  %fname = alloca i64, align 8, !dbg !212
  store i64 %call23, ptr %fname, align 8, !dbg !212
    #dbg_declare(ptr %fname, !193, !DIExpression(), !213)
  %a.ptr24 = inttoptr i64 %call23 to ptr, !dbg !212
  %call25 = call i1 @is_capabilities_trap_foreign_fn(ptr %a.ptr24), !dbg !212
  %p.nat26 = zext i1 %call25 to i64, !dbg !212
  %cond27 = trunc i64 %p.nat26 to i1, !dbg !212
  br i1 %cond27, label %then28, label %else29, !dbg !212

while.end:                                        ; preds = %while.cond
  ret void, !dbg !214

then28:                                           ; preds = %while.body
  %fi31 = load i64, ptr %fi, align 8, !dbg !215
  %add = add i64 %fi31, 1, !dbg !215
  store i64 %add, ptr %fi, align 8, !dbg !215
  br label %while.cond, !dbg !216

else29:                                           ; preds = %while.body
  br label %merge30, !dbg !216

merge30:                                          ; preds = %else29, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else29 ], !dbg !216
  %call32 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %idx), !dbg !217
  %fret = alloca i64, align 8, !dbg !217
  store i64 %call32, ptr %fret, align 8, !dbg !217
    #dbg_declare(ptr %fret, !194, !DIExpression(), !218)
  %match.res = alloca i64, align 8, !dbg !217
  store i64 0, ptr %match.res, align 8, !dbg !217
  %tag = and i64 %call32, 255, !dbg !217
  %tag.val = call i64 @Option.Some(), !dbg !217
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !217
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !217

post.cont:                                        ; No predecessors!
  br label %merge30, !dbg !216

match.end:                                        ; preds = %match.arm73, %match.next, %merge41
  %match.val81 = load i64, ptr %match.res, align 8, !dbg !219
  %__caps_trap_fn_names = load i64, ptr @__caps_trap_fn_names, align 8, !dbg !219
  %call82 = call i64 @List.push(i64 %__caps_trap_fn_names, i64 %call23), !dbg !219
  %inner_name = alloca ptr, align 8, !dbg !220
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %inner_name, align 8, !dbg !220
    #dbg_declare(ptr %inner_name, !197, !DIExpression(), !221)
  %match.res83 = alloca i64, align 8, !dbg !220
  store i64 0, ptr %match.res83, align 8, !dbg !220
  %tag84 = and i64 %call32, 255, !dbg !220
  %tag.val87 = call i64 @Option.Some(), !dbg !220
  %match.cmp88 = icmp eq i64 %tag84, %tag.val87, !dbg !220
  br i1 %match.cmp88, label %match.arm86, label %match.next89, !dbg !220

match.arm:                                        ; preds = %merge30
  %payload = ashr i64 %call32, 8, !dbg !217
  %a.ptr33 = inttoptr i64 %payload to ptr, !dbg !217
  %call34 = call i1 @__cgi_caps_is_result_sv(ptr %a.ptr33), !dbg !217
  %p.nat35 = zext i1 %call34 to i64, !dbg !217
  %eq36 = icmp eq i64 %p.nat35, 0, !dbg !217
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !217
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !217
  br i1 %cond38, label %then39, label %else40, !dbg !217

match.next:                                       ; preds = %merge30
  %tag.val74 = call i64 @Option.None(), !dbg !219
  %match.cmp75 = icmp eq i64 %tag, %tag.val74, !dbg !219
  br i1 %match.cmp75, label %match.arm73, label %match.end, !dbg !219

then39:                                           ; preds = %match.arm
  %self42 = load i64, ptr %self, align 8, !dbg !217
  %a.ptr43 = inttoptr i64 %call23 to ptr, !dbg !217
  %call44 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), ptr %a.ptr43), !dbg !217
  %r.nat45 = ptrtoint ptr %call44 to i64, !dbg !217
  %call46 = call i64 @CodegenCtx.error(i64 %self42, i64 %r.nat45), !dbg !217
  br label %merge41, !dbg !217

else40:                                           ; preds = %match.arm
  %match.res47 = alloca i64, align 8, !dbg !217
  store i64 0, ptr %match.res47, align 8, !dbg !217
  %is.null = icmp eq i64 %payload, 0, !dbg !217
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !217

merge41:                                          ; preds = %match.end49, %then39
  %ifval72 = phi i64 [ %call46, %then39 ], [ %match.val, %match.end49 ], !dbg !219
  store i64 %ifval72, ptr %match.res, align 8, !dbg !219
  br label %match.end, !dbg !219

tag.gep:                                          ; preds = %else40
  %subj.ptr = inttoptr i64 %payload to ptr, !dbg !217
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !217
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !217
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !217
  br label %tag.done, !dbg !217

tag.null:                                         ; preds = %else40
  %tag.mask = and i64 %payload, 255, !dbg !217
  br label %tag.done, !dbg !217

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag48 = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !217
  %ctor.ptr = call ptr @TypeExpr.Generic(), !dbg !217
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !217
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !217
  %ctag = zext i8 %ctag.i8 to i64, !dbg !217
  %match.cmp51 = icmp eq i64 %tag48, %ctag, !dbg !217
  br i1 %match.cmp51, label %match.arm50, label %match.next52, !dbg !217

match.end49:                                      ; preds = %match.arm71, %merge64
  %match.val = load i64, ptr %match.res47, align 8, !dbg !219
  br label %merge41, !dbg !219

match.arm50:                                      ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %payload to ptr, !dbg !217
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !217
  %payload53 = load i64, ptr %pay.ptr, align 8, !dbg !217
  %call54 = call i64 @GenericTypeExpr.__field_get_type_args(i64 %payload53), !dbg !222
  %targs = alloca i64, align 8, !dbg !222
  store i64 %call54, ptr %targs, align 8, !dbg !222
    #dbg_declare(ptr %targs, !195, !DIExpression(), !223)
  %idx55 = call i64 @List.__index(i64 %call54, i64 0), !dbg !219
  %inner = alloca i64, align 8, !dbg !219
  store i64 %idx55, ptr %inner, align 8, !dbg !219
    #dbg_declare(ptr %inner, !196, !DIExpression(), !224)
  %a.ptr56 = inttoptr i64 %idx55 to ptr, !dbg !219
  %call57 = call i1 @__cgi_caps_scalar_ok(ptr %a.ptr56), !dbg !219
  %p.nat58 = zext i1 %call57 to i64, !dbg !219
  %eq59 = icmp eq i64 %p.nat58, 0, !dbg !219
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !219
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !219
  br i1 %cond61, label %then62, label %else63, !dbg !219

match.next52:                                     ; preds = %tag.done
  br label %match.arm71, !dbg !219

then62:                                           ; preds = %match.arm50
  %self65 = load i64, ptr %self, align 8, !dbg !219
  %a.ptr66 = inttoptr i64 %call23 to ptr, !dbg !219
  %call67 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), ptr %a.ptr66, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !219
  %r.nat68 = ptrtoint ptr %call67 to i64, !dbg !219
  %call69 = call i64 @CodegenCtx.error(i64 %self65, i64 %r.nat68), !dbg !219
  br label %merge64, !dbg !219

else63:                                           ; preds = %match.arm50
  br label %merge64, !dbg !219

merge64:                                          ; preds = %else63, %then62
  %ifval70 = phi i64 [ %call69, %then62 ], [ 0, %else63 ], !dbg !219
  store i64 %ifval70, ptr %match.res47, align 8, !dbg !219
  br label %match.end49, !dbg !219

match.arm71:                                      ; preds = %match.next52
  br label %match.end49, !dbg !219

match.arm73:                                      ; preds = %match.next
  %self76 = load i64, ptr %self, align 8, !dbg !219
  %a.ptr77 = inttoptr i64 %call23 to ptr, !dbg !219
  %call78 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [63 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), ptr %a.ptr77), !dbg !219
  %r.nat79 = ptrtoint ptr %call78 to i64, !dbg !219
  %call80 = call i64 @CodegenCtx.error(i64 %self76, i64 %r.nat79), !dbg !219
  store i64 %call80, ptr %match.res, align 8, !dbg !219
  br label %match.end, !dbg !219

match.end85:                                      ; preds = %match.arm94, %match.next89, %match.arm86
  %match.val97 = load i64, ptr %match.res83, align 8, !dbg !225
  %__caps_trap_inner_names = load i64, ptr @__caps_trap_inner_names, align 8, !dbg !225
  %inner_name98 = load ptr, ptr %inner_name, align 8, !dbg !225
  %v.i64 = ptrtoint ptr %inner_name98 to i64, !dbg !225
  %call99 = call i64 @List.push(i64 %__caps_trap_inner_names, i64 %v.i64), !dbg !225
  %fi100 = load i64, ptr %fi, align 8, !dbg !214
  %add101 = add i64 %fi100, 1, !dbg !214
  store i64 %add101, ptr %fi, align 8, !dbg !214
  br label %while.cond, !dbg !214

match.arm86:                                      ; preds = %match.end
  %payload90 = ashr i64 %call32, 8, !dbg !220
  %a.ptr91 = inttoptr i64 %payload90 to ptr, !dbg !225
  %call92 = call ptr @caps_inner_t_name(ptr %a.ptr91), !dbg !225
  %r.nat93 = ptrtoint ptr %call92 to i64, !dbg !225
  store i64 %r.nat93, ptr %inner_name, align 8, !dbg !225
  store i64 %r.nat93, ptr %match.res83, align 8, !dbg !225
  br label %match.end85, !dbg !225

match.next89:                                     ; preds = %match.end
  %tag.val95 = call i64 @Option.None(), !dbg !225
  %match.cmp96 = icmp eq i64 %tag84, %tag.val95, !dbg !225
  br i1 %match.cmp96, label %match.arm94, label %match.end85, !dbg !225

match.arm94:                                      ; preds = %match.next89
  br label %match.end85, !dbg !225
}

declare i64 @ForeignBlockDecl.__field_get_funcs(i64)

declare i64 @ForeignFnDecl.__field_get_name(i64)

define i1 @is_capabilities_trap_foreign_fn(ptr %0) !dbg !226 {
entry:
  %fname = alloca ptr, align 8, !dbg !214
  store ptr %0, ptr %fname, align 8, !dbg !214
  call void @__cgi_caps_ensure_init(), !dbg !214
  %i = alloca i64, align 8, !dbg !229
  %__caps_trap_fn_names = load i64, ptr @__caps_trap_fn_names, align 8, !dbg !229
  %call = call i64 @List.len(i64 %__caps_trap_fn_names), !dbg !229
  store i64 %call, ptr %i, align 8, !dbg !229
    #dbg_declare(ptr %i, !228, !DIExpression(), !230)
  br label %while.cond, !dbg !231

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !231
  %gt = icmp sgt i64 %i1, 0, !dbg !231
  %gt.i64 = zext i1 %gt to i64, !dbg !231
  %cond = trunc i64 %gt.i64 to i1, !dbg !231
  br i1 %cond, label %while.body, label %while.end, !dbg !231

while.body:                                       ; preds = %while.cond
  %i2 = load i64, ptr %i, align 8, !dbg !232
  %sub = sub i64 %i2, 1, !dbg !232
  store i64 %sub, ptr %i, align 8, !dbg !232
  %__caps_trap_fn_names3 = load i64, ptr @__caps_trap_fn_names, align 8, !dbg !232
  %i4 = load i64, ptr %i, align 8, !dbg !232
  %idx = call i64 @List.__index(i64 %__caps_trap_fn_names3, i64 %i4), !dbg !232
  %fname5 = load ptr, ptr %fname, align 8, !dbg !232
  %v.i64 = ptrtoint ptr %fname5 to i64, !dbg !232
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !232
  %a.ptr6 = inttoptr i64 %v.i64 to ptr, !dbg !232
  %call7 = call i1 @__cgi_caps_str_eq(ptr %a.ptr, ptr %a.ptr6), !dbg !232
  %p.nat = zext i1 %call7 to i64, !dbg !232
  %cond8 = trunc i64 %p.nat to i1, !dbg !232
  br i1 %cond8, label %then, label %else, !dbg !232

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !233

then:                                             ; preds = %while.body
  ret i1 true, !dbg !234

else:                                             ; preds = %while.body
  br label %merge, !dbg !234

merge:                                            ; preds = %else
  br label %while.cond, !dbg !234
}

declare i64 @ForeignFnDecl.__field_get_ret_type(i64)

declare i64 @Option.Some()

declare i64 @CodegenCtx.error(i64, i64)

declare i64 @Option.None()

declare i64 @List.push(i64, i64)

define ptr @caps_trap_inner_name(ptr %0) !dbg !235 {
entry:
  %fname = alloca ptr, align 8, !dbg !233
  store ptr %0, ptr %fname, align 8, !dbg !233
  call void @__cgi_caps_ensure_init(), !dbg !233
  %i = alloca i64, align 8, !dbg !238
  %__caps_trap_fn_names = load i64, ptr @__caps_trap_fn_names, align 8, !dbg !238
  %call = call i64 @List.len(i64 %__caps_trap_fn_names), !dbg !238
  store i64 %call, ptr %i, align 8, !dbg !238
    #dbg_declare(ptr %i, !237, !DIExpression(), !239)
  br label %while.cond, !dbg !240

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !240
  %gt = icmp sgt i64 %i1, 0, !dbg !240
  %gt.i64 = zext i1 %gt to i64, !dbg !240
  %cond = trunc i64 %gt.i64 to i1, !dbg !240
  br i1 %cond, label %while.body, label %while.end, !dbg !240

while.body:                                       ; preds = %while.cond
  %i2 = load i64, ptr %i, align 8, !dbg !241
  %sub = sub i64 %i2, 1, !dbg !241
  store i64 %sub, ptr %i, align 8, !dbg !241
  %__caps_trap_fn_names3 = load i64, ptr @__caps_trap_fn_names, align 8, !dbg !241
  %i4 = load i64, ptr %i, align 8, !dbg !241
  %idx = call i64 @List.__index(i64 %__caps_trap_fn_names3, i64 %i4), !dbg !241
  %fname5 = load ptr, ptr %fname, align 8, !dbg !241
  %v.i64 = ptrtoint ptr %fname5 to i64, !dbg !241
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !241
  %a.ptr6 = inttoptr i64 %v.i64 to ptr, !dbg !241
  %call7 = call i1 @__cgi_caps_str_eq(ptr %a.ptr, ptr %a.ptr6), !dbg !241
  %p.nat = zext i1 %call7 to i64, !dbg !241
  %cond8 = trunc i64 %p.nat to i1, !dbg !241
  br i1 %cond8, label %then, label %else, !dbg !241

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), !dbg !242

then:                                             ; preds = %while.body
  %__caps_trap_inner_names = load i64, ptr @__caps_trap_inner_names, align 8, !dbg !243
  %i9 = load i64, ptr %i, align 8, !dbg !243
  %idx10 = call i64 @List.__index(i64 %__caps_trap_inner_names, i64 %i9), !dbg !243
  %ret.ptr = inttoptr i64 %idx10 to ptr, !dbg !243
  ret ptr %ret.ptr, !dbg !243

else:                                             ; preds = %while.body
  br label %merge, !dbg !243

merge:                                            ; preds = %else
  br label %while.cond, !dbg !243
}

define void @reset_capabilities_registry() !dbg !244 {
entry:
  %call = call i64 @List.new(), !dbg !245
  store i64 %call, ptr @__caps_trap_fn_names, align 8, !dbg !245
  %call1 = call i64 @List.new(), !dbg !246
  store i64 %call1, ptr @__caps_trap_inner_names, align 8, !dbg !246
  store i64 1, ptr @__CAPS_INITED, align 8, !dbg !247
  ret void, !dbg !247
}

define void @pre_register_capabilities_foreign_blocks(ptr %0, ptr %1) !dbg !248 {
entry:
  %ctx = alloca ptr, align 8, !dbg !247
  store ptr %0, ptr %ctx, align 8, !dbg !247
  %decls = alloca ptr, align 8, !dbg !247
  store ptr %1, ptr %decls, align 8, !dbg !247
  %decls1 = load i64, ptr %decls, align 8, !dbg !254
  %call = call i64 @List.len(i64 %decls1), !dbg !254
  %n = alloca i64, align 8, !dbg !254
  store i64 %call, ptr %n, align 8, !dbg !254
    #dbg_declare(ptr %n, !250, !DIExpression(), !255)
  %has_trap_block = alloca i64, align 8, !dbg !256
  store i64 0, ptr %has_trap_block, align 8, !dbg !256
    #dbg_declare(ptr %has_trap_block, !251, !DIExpression(), !257)
  %i = alloca i64, align 8, !dbg !258
  store i64 0, ptr %i, align 8, !dbg !258
  br label %for.cond, !dbg !258

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !258
  %cmp = icmp slt i64 %i2, %call, !dbg !258
  br i1 %cmp, label %for.body, label %for.end, !dbg !258

for.body:                                         ; preds = %for.cond
  %decls3 = load i64, ptr %decls, align 8, !dbg !259
  %i4 = load i64, ptr %i, align 8, !dbg !259
  %idx = call i64 @List.__index(i64 %decls3, i64 %i4), !dbg !259
  %decl = alloca i64, align 8, !dbg !259
  store i64 %idx, ptr %decl, align 8, !dbg !259
    #dbg_declare(ptr %decl, !252, !DIExpression(), !260)
  %match.res = alloca i64, align 8, !dbg !259
  store i64 0, ptr %match.res, align 8, !dbg !259
  %is.null = icmp eq i64 %idx, 0, !dbg !259
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !259

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !261
  %i.next = add i64 %i.cur, 1, !dbg !261
  store i64 %i.next, ptr %i, align 8, !dbg !261
  br label %for.cond, !dbg !261

for.end:                                          ; preds = %for.cond
  %has_trap_block12 = load i64, ptr %has_trap_block, align 8, !dbg !261
  %and.l = trunc i64 %has_trap_block12 to i1, !dbg !261
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !261

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !259
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !259
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !259
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !259
  br label %tag.done, !dbg !259

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !259
  br label %tag.done, !dbg !259

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !259
  %ctor.ptr = call ptr @Decl.ForeignBlock(), !dbg !259
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !259
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !259
  %ctag = zext i8 %ctag.i8 to i64, !dbg !259
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !259
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !259

match.end:                                        ; preds = %match.arm11, %merge
  %match.val = load i64, ptr %match.res, align 8, !dbg !261
  br label %for.inc, !dbg !261

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !259
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !259
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !259
  %a.ptr = inttoptr i64 %payload to ptr, !dbg !262
  %call5 = call ptr @__cgi_caps_find_annot(ptr %a.ptr), !dbg !262
  %r.nat = ptrtoint ptr %call5 to i64, !dbg !262
  %enc = alloca i64, align 8, !dbg !262
  store i64 %r.nat, ptr %enc, align 8, !dbg !262
    #dbg_declare(ptr %enc, !253, !DIExpression(), !263)
  %a.ptr6 = inttoptr i64 %r.nat to ptr, !dbg !262
  %call7 = call i1 @__cgi_caps_is_trap(ptr %a.ptr6), !dbg !262
  %p.nat = zext i1 %call7 to i64, !dbg !262
  %cond = trunc i64 %p.nat to i1, !dbg !262
  br i1 %cond, label %then, label %else, !dbg !262

match.next:                                       ; preds = %tag.done
  br label %match.arm11, !dbg !261

then:                                             ; preds = %match.arm
  store i64 1, ptr %has_trap_block, align 8, !dbg !261
  br label %merge, !dbg !261

else:                                             ; preds = %match.arm
  br label %merge, !dbg !261

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !261
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !261
  %a.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !261
  %a.ptr10 = inttoptr i64 %payload to ptr, !dbg !261
  call void @CodegenCtx.register_capabilities_foreign_block(ptr %a.ptr9, ptr %a.ptr10), !dbg !261
  store i64 0, ptr %match.res, align 8, !dbg !261
  br label %match.end, !dbg !261

match.arm11:                                      ; preds = %match.next
  br label %match.end, !dbg !261

and.rhs:                                          ; preds = %for.end
  %call13 = call i64 @abi_is_typed(), !dbg !261
  %ne = icmp ne i64 %call13, 0, !dbg !261
  %ne.i64 = zext i1 %ne to i64, !dbg !261
  %and.r = trunc i64 %ne.i64 to i1, !dbg !261
  br label %and.merge, !dbg !261

and.merge:                                        ; preds = %and.rhs, %for.end
  %and = phi i64 [ 0, %for.end ], [ %ne.i64, %and.rhs ], !dbg !261
  %cond14 = trunc i64 %and to i1, !dbg !261
  br i1 %cond14, label %then15, label %else16, !dbg !261

then15:                                           ; preds = %and.merge
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !261
  call void @__libc_exit(i32 1), !dbg !261
  br label %merge17, !dbg !261

else16:                                           ; preds = %and.merge
  br label %merge17, !dbg !261

merge17:                                          ; preds = %else16, %then15
  %ifval18 = phi i64 [ 0, %then15 ], [ 0, %else16 ], !dbg !261
  ret void, !dbg !261
}

declare i64 @Decl.ForeignBlock()

define internal i64 @__cgi_caps_get_check_fn(ptr %0) !dbg !264 {
entry:
  %ctx = alloca ptr, align 8, !dbg !261
  store ptr %0, ptr %ctx, align 8, !dbg !261
  %name = alloca i64, align 8, !dbg !269
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !269
    #dbg_declare(ptr %name, !266, !DIExpression(), !270)
  %fn_val = alloca i64, align 8, !dbg !271
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !271
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !271
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !271
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !271
  store i64 %call, ptr %fn_val, align 8, !dbg !271
    #dbg_declare(ptr %fn_val, !267, !DIExpression(), !272)
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !271
  %ne = icmp ne i64 %fn_val2, 0, !dbg !271
  %ne.i64 = zext i1 %ne to i64, !dbg !271
  %cond = trunc i64 %ne.i64 to i1, !dbg !271
  br i1 %cond, label %then, label %else, !dbg !271

then:                                             ; preds = %entry
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !273
  ret i64 %fn_val3, !dbg !273

else:                                             ; preds = %entry
  br label %merge, !dbg !273

merge:                                            ; preds = %else
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !274
  %xm.ptr5 = inttoptr i64 %ctx4 to ptr, !dbg !274
  %fget6 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr5), !dbg !274
  %call7 = call i64 @vela_make_fn_type_typed(i64 %fget6, i64 0, i64 0), !dbg !274
  %ty = alloca i64, align 8, !dbg !274
  store i64 %call7, ptr %ty, align 8, !dbg !274
    #dbg_declare(ptr %ty, !268, !DIExpression(), !275)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !276
  %xm.ptr9 = inttoptr i64 %ctx8 to ptr, !dbg !276
  %fget10 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr9), !dbg !276
  %call11 = call i64 @LLVMAddFunction(i64 %fget10, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), i64 %call7), !dbg !276
  ret i64 %call11, !dbg !276
}

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

define internal i64 @__cgi_caps_get_check_fn_ty(ptr %0) !dbg !277 {
entry:
  %ctx = alloca ptr, align 8, !dbg !276
  store ptr %0, ptr %ctx, align 8, !dbg !276
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !278
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !278
  %fget = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr), !dbg !278
  %call = call i64 @vela_make_fn_type_typed(i64 %fget, i64 0, i64 0), !dbg !278
  ret i64 %call, !dbg !278
}

define internal i64 @__cgi_caps_get_sv_type(ptr %0) !dbg !279 {
entry:
  %ctx = alloca ptr, align 8, !dbg !278
  store ptr %0, ptr %ctx, align 8, !dbg !278
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !280
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !280
  %fget = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr), !dbg !280
  %call = call i64 @vela_make_struct_type_i64(i64 %fget, i64 2), !dbg !280
  ret i64 %call, !dbg !280
}

declare i64 @CodegenCtx.__field_get_llvm_ctx(i64)

define i64 @codegen_capabilities_trap_call(ptr %0, ptr %1, ptr %2) !dbg !281 {
entry:
  %ctx = alloca ptr, align 8, !dbg !280
  store ptr %0, ptr %ctx, align 8, !dbg !280
  %fname = alloca ptr, align 8, !dbg !280
  store ptr %1, ptr %fname, align 8, !dbg !280
  %e = alloca ptr, align 8, !dbg !280
  store ptr %2, ptr %e, align 8, !dbg !280
  %call = call i64 @abi_is_typed(), !dbg !280
  %ne = icmp ne i64 %call, 0, !dbg !280
  %ne.i64 = zext i1 %ne to i64, !dbg !280
  %cond = trunc i64 %ne.i64 to i1, !dbg !280
  br i1 %cond, label %then, label %else, !dbg !280

then:                                             ; preds = %entry
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !280
  %call2 = call i64 @CodegenCtx.error(i64 %ctx1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [62 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !280
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !318
  %xm.ptr = inttoptr i64 %ctx3 to ptr, !dbg !318
  %fget = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr), !dbg !318
  %call4 = call i64 @LLVMConstInt(i64 %fget, i64 0, i64 0), !dbg !318
  ret i64 %call4, !dbg !318

else:                                             ; preds = %entry
  br label %merge, !dbg !318

merge:                                            ; preds = %else
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !319
  %fname6 = load ptr, ptr %fname, align 8, !dbg !319
  %v.i64 = ptrtoint ptr %fname6 to i64, !dbg !319
  %call7 = call i64 @CodegenCtx.lookup_foreign_fn_val(i64 %ctx5, i64 %v.i64), !dbg !319
  %fn_val = alloca i64, align 8, !dbg !319
  store i64 %call7, ptr %fn_val, align 8, !dbg !319
    #dbg_declare(ptr %fn_val, !283, !DIExpression(), !320)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !321
  %fname9 = load ptr, ptr %fname, align 8, !dbg !321
  %v.i6410 = ptrtoint ptr %fname9 to i64, !dbg !321
  %call11 = call i64 @CodegenCtx.lookup_foreign_fn_ty(i64 %ctx8, i64 %v.i6410), !dbg !321
  %fn_ty = alloca i64, align 8, !dbg !321
  store i64 %call11, ptr %fn_ty, align 8, !dbg !321
    #dbg_declare(ptr %fn_ty, !284, !DIExpression(), !322)
  %eq = icmp eq i64 %call7, 0, !dbg !321
  %eq.i64 = zext i1 %eq to i64, !dbg !321
  %or.l = trunc i64 %eq.i64 to i1, !dbg !321
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !321

or.rhs:                                           ; preds = %merge
  %eq12 = icmp eq i64 %call11, 0, !dbg !321
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !321
  br label %or.merge, !dbg !321

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i6413, %or.rhs ], !dbg !321
  %cond14 = trunc i64 %or to i1, !dbg !321
  br i1 %cond14, label %then15, label %else16, !dbg !321

then15:                                           ; preds = %or.merge
  %ctx18 = load i64, ptr %ctx, align 8, !dbg !321
  %fname19 = load ptr, ptr %fname, align 8, !dbg !321
  %v.i6420 = ptrtoint ptr %fname19 to i64, !dbg !321
  %a.ptr = inttoptr i64 %v.i6420 to ptr, !dbg !321
  %call21 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), ptr %a.ptr), !dbg !321
  %r.nat = ptrtoint ptr %call21 to i64, !dbg !321
  %call22 = call i64 @CodegenCtx.error(i64 %ctx18, i64 %r.nat), !dbg !321
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !323
  %xm.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !323
  %fget25 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr24), !dbg !323
  %call26 = call i64 @LLVMConstInt(i64 %fget25, i64 0, i64 0), !dbg !323
  ret i64 %call26, !dbg !323

else16:                                           ; preds = %or.merge
  br label %merge17, !dbg !323

merge17:                                          ; preds = %else16
  %e27 = load i64, ptr %e, align 8, !dbg !324
  %xm.ptr28 = inttoptr i64 %e27 to ptr, !dbg !324
  %fget29 = call i64 @CallExpr.__field_get_args(ptr %xm.ptr28), !dbg !324
  %args = alloca i64, align 8, !dbg !324
  store i64 %fget29, ptr %args, align 8, !dbg !324
    #dbg_declare(ptr %args, !285, !DIExpression(), !325)
  %call30 = call i64 @List.len(i64 %fget29), !dbg !326
  %arg_count = alloca i64, align 8, !dbg !326
  store i64 %call30, ptr %arg_count, align 8, !dbg !326
    #dbg_declare(ptr %arg_count, !286, !DIExpression(), !327)
  %arg_vals = alloca i64, align 8, !dbg !328
  %call31 = call i64 @List.new(), !dbg !328
  store i64 %call31, ptr %arg_vals, align 8, !dbg !328
    #dbg_declare(ptr %arg_vals, !287, !DIExpression(), !329)
  %ai = alloca i64, align 8, !dbg !330
  store i64 0, ptr %ai, align 8, !dbg !330
    #dbg_declare(ptr %ai, !288, !DIExpression(), !331)
  br label %while.cond, !dbg !332

while.cond:                                       ; preds = %merge45, %merge17
  %ai32 = load i64, ptr %ai, align 8, !dbg !332
  %lt = icmp slt i64 %ai32, %call30, !dbg !332
  %lt.i64 = zext i1 %lt to i64, !dbg !332
  %cond33 = trunc i64 %lt.i64 to i1, !dbg !332
  br i1 %cond33, label %while.body, label %while.end, !dbg !332

while.body:                                       ; preds = %while.cond
  %v = alloca i64, align 8, !dbg !333
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !333
  %ai35 = load i64, ptr %ai, align 8, !dbg !333
  %idx = call i64 @List.__index(i64 %fget29, i64 %ai35), !dbg !333
  %a.ptr36 = inttoptr i64 %ctx34 to ptr, !dbg !333
  %a.ptr37 = inttoptr i64 %idx to ptr, !dbg !333
  %call38 = call i64 @codegen_expr(ptr %a.ptr36, ptr %a.ptr37), !dbg !333
  store i64 %call38, ptr %v, align 8, !dbg !333
    #dbg_declare(ptr %v, !289, !DIExpression(), !334)
  %v39 = load i64, ptr %v, align 8, !dbg !333
  %eq40 = icmp eq i64 %v39, 0, !dbg !333
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !333
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !333
  br i1 %cond42, label %then43, label %else44, !dbg !333

while.end:                                        ; preds = %while.cond
  %ctx54 = load i64, ptr %ctx, align 8, !dbg !335
  %arg_vals55 = load i64, ptr %arg_vals, align 8, !dbg !335
  %a.ptr56 = inttoptr i64 %ctx54 to ptr, !dbg !335
  %a.ptr57 = inttoptr i64 %arg_vals55 to ptr, !dbg !335
  %call58 = call i64 @call_with_actual_fn_type(ptr %a.ptr56, i64 %call7, i64 %call11, ptr %a.ptr57, i64 %call30), !dbg !335
  %raw_ret_zext = alloca i64, align 8, !dbg !335
  store i64 %call58, ptr %raw_ret_zext, align 8, !dbg !335
    #dbg_declare(ptr %raw_ret_zext, !290, !DIExpression(), !336)
  %fname59 = load ptr, ptr %fname, align 8, !dbg !337
  %v.i6460 = ptrtoint ptr %fname59 to i64, !dbg !337
  %a.ptr61 = inttoptr i64 %v.i6460 to ptr, !dbg !337
  %call62 = call ptr @caps_trap_inner_name(ptr %a.ptr61), !dbg !337
  %r.nat63 = ptrtoint ptr %call62 to i64, !dbg !337
  %inner_name = alloca i64, align 8, !dbg !337
  store i64 %r.nat63, ptr %inner_name, align 8, !dbg !337
    #dbg_declare(ptr %inner_name, !291, !DIExpression(), !338)
  %raw_ret = alloca i64, align 8, !dbg !339
  store i64 %call58, ptr %raw_ret, align 8, !dbg !339
    #dbg_declare(ptr %raw_ret, !292, !DIExpression(), !340)
  %a.ptr64 = inttoptr i64 %r.nat63 to ptr, !dbg !339
  %call65 = call i1 @__cgi_caps_str_eq(ptr %a.ptr64, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !339
  %p.nat = zext i1 %call65 to i64, !dbg !339
  %cond66 = trunc i64 %p.nat to i1, !dbg !339
  br i1 %cond66, label %then67, label %else68, !dbg !339

then43:                                           ; preds = %while.body
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !341
  %xm.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !341
  %fget48 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr47), !dbg !341
  %call49 = call i64 @LLVMConstInt(i64 %fget48, i64 0, i64 0), !dbg !341
  store i64 %call49, ptr %v, align 8, !dbg !341
  br label %merge45, !dbg !341

else44:                                           ; preds = %while.body
  br label %merge45, !dbg !341

merge45:                                          ; preds = %else44, %then43
  %ifval = phi i64 [ %call49, %then43 ], [ 0, %else44 ], !dbg !341
  %arg_vals50 = load i64, ptr %arg_vals, align 8, !dbg !341
  %v51 = load i64, ptr %v, align 8, !dbg !341
  %call52 = call i64 @List.push(i64 %arg_vals50, i64 %v51), !dbg !341
  %ai53 = load i64, ptr %ai, align 8, !dbg !342
  %add = add i64 %ai53, 1, !dbg !342
  store i64 %add, ptr %ai, align 8, !dbg !342
  br label %while.cond, !dbg !342

then67:                                           ; preds = %while.end
  %ctx70 = load i64, ptr %ctx, align 8, !dbg !343
  %xm.ptr71 = inttoptr i64 %ctx70 to ptr, !dbg !343
  %fget72 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr71), !dbg !343
  %ctx73 = load i64, ptr %ctx, align 8, !dbg !343
  %xm.ptr74 = inttoptr i64 %ctx73 to ptr, !dbg !343
  %fget75 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr74), !dbg !343
  %call76 = call i64 @LLVMBuildTrunc(i64 %fget72, i64 %call58, i64 %fget75, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !343
  %trunc32 = alloca i64, align 8, !dbg !343
  store i64 %call76, ptr %trunc32, align 8, !dbg !343
    #dbg_declare(ptr %trunc32, !293, !DIExpression(), !344)
  %ctx77 = load i64, ptr %ctx, align 8, !dbg !345
  %xm.ptr78 = inttoptr i64 %ctx77 to ptr, !dbg !345
  %fget79 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr78), !dbg !345
  %ctx80 = load i64, ptr %ctx, align 8, !dbg !345
  %xm.ptr81 = inttoptr i64 %ctx80 to ptr, !dbg !345
  %fget82 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr81), !dbg !345
  %call83 = call i64 @LLVMBuildSExt(i64 %fget79, i64 %call76, i64 %fget82, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !345
  store i64 %call83, ptr %raw_ret, align 8, !dbg !345
  br label %merge69, !dbg !345

else68:                                           ; preds = %while.end
  %a.ptr84 = inttoptr i64 %r.nat63 to ptr, !dbg !345
  %call85 = call i1 @__cgi_caps_str_eq(ptr %a.ptr84, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !345
  %p.nat86 = zext i1 %call85 to i64, !dbg !345
  %cond87 = trunc i64 %p.nat86 to i1, !dbg !345
  br i1 %cond87, label %then88, label %else89, !dbg !345

merge69:                                          ; preds = %merge90, %then67
  %ifval160 = phi i64 [ %call83, %then67 ], [ %ifval159, %merge90 ], !dbg !346
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !347
  %a.ptr162 = inttoptr i64 %ctx161 to ptr, !dbg !347
  %call163 = call i64 @__cgi_caps_get_check_fn(ptr %a.ptr162), !dbg !347
  %check_fn = alloca i64, align 8, !dbg !347
  store i64 %call163, ptr %check_fn, align 8, !dbg !347
    #dbg_declare(ptr %check_fn, !297, !DIExpression(), !348)
  %ctx164 = load i64, ptr %ctx, align 8, !dbg !349
  %a.ptr165 = inttoptr i64 %ctx164 to ptr, !dbg !349
  %call166 = call i64 @__cgi_caps_get_check_fn_ty(ptr %a.ptr165), !dbg !349
  %check_ty = alloca i64, align 8, !dbg !349
  store i64 %call166, ptr %check_ty, align 8, !dbg !349
    #dbg_declare(ptr %check_ty, !298, !DIExpression(), !350)
  %no_args = alloca i64, align 8, !dbg !351
  %call167 = call i64 @List.new(), !dbg !351
  store i64 %call167, ptr %no_args, align 8, !dbg !351
    #dbg_declare(ptr %no_args, !299, !DIExpression(), !352)
  %ctx168 = load i64, ptr %ctx, align 8, !dbg !353
  %xm.ptr169 = inttoptr i64 %ctx168 to ptr, !dbg !353
  %fget170 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr169), !dbg !353
  %no_args171 = load i64, ptr %no_args, align 8, !dbg !353
  %call172 = call i64 @vela_build_call(i64 %fget170, i64 %call166, i64 %call163, i64 %no_args171, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !353
  %syscall_nr = alloca i64, align 8, !dbg !353
  store i64 %call172, ptr %syscall_nr, align 8, !dbg !353
    #dbg_declare(ptr %syscall_nr, !300, !DIExpression(), !354)
  %ctx173 = load i64, ptr %ctx, align 8, !dbg !355
  %xm.ptr174 = inttoptr i64 %ctx173 to ptr, !dbg !355
  %fget175 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr174), !dbg !355
  %call176 = call i64 @LLVMConstInt(i64 %fget175, i64 -1, i64 0), !dbg !355
  %neg1 = alloca i64, align 8, !dbg !355
  store i64 %call176, ptr %neg1, align 8, !dbg !355
    #dbg_declare(ptr %neg1, !301, !DIExpression(), !356)
  %ctx177 = load i64, ptr %ctx, align 8, !dbg !357
  %xm.ptr178 = inttoptr i64 %ctx177 to ptr, !dbg !357
  %fget179 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr178), !dbg !357
  %call180 = call i64 @LLVMBuildICmp(i64 %fget179, i64 32, i64 %call172, i64 %call176, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !357
  %is_ok = alloca i64, align 8, !dbg !357
  store i64 %call180, ptr %is_ok, align 8, !dbg !357
    #dbg_declare(ptr %is_ok, !302, !DIExpression(), !358)
  %ctx181 = load i64, ptr %ctx, align 8, !dbg !359
  %xm.ptr182 = inttoptr i64 %ctx181 to ptr, !dbg !359
  %fget183 = call i64 @CodegenCtx.__field_get_current_fn(ptr %xm.ptr182), !dbg !359
  %current_fn = alloca i64, align 8, !dbg !359
  store i64 %fget183, ptr %current_fn, align 8, !dbg !359
    #dbg_declare(ptr %current_fn, !303, !DIExpression(), !360)
  %ctx184 = load i64, ptr %ctx, align 8, !dbg !361
  %xm.ptr185 = inttoptr i64 %ctx184 to ptr, !dbg !361
  %fget186 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr185), !dbg !361
  %call187 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget186, i64 %fget183, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !361
  %ok_bb = alloca i64, align 8, !dbg !361
  store i64 %call187, ptr %ok_bb, align 8, !dbg !361
    #dbg_declare(ptr %ok_bb, !304, !DIExpression(), !362)
  %ctx188 = load i64, ptr %ctx, align 8, !dbg !363
  %xm.ptr189 = inttoptr i64 %ctx188 to ptr, !dbg !363
  %fget190 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr189), !dbg !363
  %call191 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget190, i64 %fget183, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !363
  %err_bb = alloca i64, align 8, !dbg !363
  store i64 %call191, ptr %err_bb, align 8, !dbg !363
    #dbg_declare(ptr %err_bb, !305, !DIExpression(), !364)
  %ctx192 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr193 = inttoptr i64 %ctx192 to ptr, !dbg !365
  %fget194 = call i64 @CodegenCtx.__field_get_llvm_ctx(ptr %xm.ptr193), !dbg !365
  %call195 = call i64 @LLVMAppendBasicBlockInContext(i64 %fget194, i64 %fget183, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !365
  %done_bb = alloca i64, align 8, !dbg !365
  store i64 %call195, ptr %done_bb, align 8, !dbg !365
    #dbg_declare(ptr %done_bb, !306, !DIExpression(), !366)
  %ctx196 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr197 = inttoptr i64 %ctx196 to ptr, !dbg !365
  %fget198 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr197), !dbg !365
  %call199 = call i64 @LLVMBuildCondBr(i64 %fget198, i64 %call180, i64 %call187, i64 %call191), !dbg !365
  %ctx200 = load i64, ptr %ctx, align 8, !dbg !365
  %xm.ptr201 = inttoptr i64 %ctx200 to ptr, !dbg !365
  %fget202 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr201), !dbg !365
  call void @LLVMPositionBuilderAtEnd(i64 %fget202, i64 %call187), !dbg !365
  %ctx203 = load i64, ptr %ctx, align 8, !dbg !367
  %xm.ptr204 = inttoptr i64 %ctx203 to ptr, !dbg !367
  %fget205 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr204), !dbg !367
  %call206 = call i64 @LLVMConstInt(i64 %fget205, i64 8, i64 0), !dbg !367
  %eight = alloca i64, align 8, !dbg !367
  store i64 %call206, ptr %eight, align 8, !dbg !367
    #dbg_declare(ptr %eight, !307, !DIExpression(), !368)
  %ctx207 = load i64, ptr %ctx, align 8, !dbg !369
  %xm.ptr208 = inttoptr i64 %ctx207 to ptr, !dbg !369
  %fget209 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr208), !dbg !369
  %raw_ret210 = load i64, ptr %raw_ret, align 8, !dbg !369
  %call211 = call i64 @LLVMBuildShl(i64 %fget209, i64 %raw_ret210, i64 %call206, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !369
  %ok_shifted = alloca i64, align 8, !dbg !369
  store i64 %call211, ptr %ok_shifted, align 8, !dbg !369
    #dbg_declare(ptr %ok_shifted, !308, !DIExpression(), !370)
  %ctx212 = load i64, ptr %ctx, align 8, !dbg !369
  %xm.ptr213 = inttoptr i64 %ctx212 to ptr, !dbg !369
  %fget214 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr213), !dbg !369
  %call215 = call i64 @LLVMBuildBr(i64 %fget214, i64 %call195), !dbg !369
  %ctx216 = load i64, ptr %ctx, align 8, !dbg !369
  %xm.ptr217 = inttoptr i64 %ctx216 to ptr, !dbg !369
  %fget218 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr217), !dbg !369
  call void @LLVMPositionBuilderAtEnd(i64 %fget218, i64 %call191), !dbg !369
  %ctx219 = load i64, ptr %ctx, align 8, !dbg !371
  %a.ptr220 = inttoptr i64 %ctx219 to ptr, !dbg !371
  %call221 = call i64 @__cgi_caps_get_sv_type(ptr %a.ptr220), !dbg !371
  %sv_ty = alloca i64, align 8, !dbg !371
  store i64 %call221, ptr %sv_ty, align 8, !dbg !371
    #dbg_declare(ptr %sv_ty, !309, !DIExpression(), !372)
  %ctx222 = load i64, ptr %ctx, align 8, !dbg !373
  %xm.ptr223 = inttoptr i64 %ctx222 to ptr, !dbg !373
  %fget224 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr223), !dbg !373
  %call225 = call i64 @LLVMBuildMalloc(i64 %fget224, i64 %call221, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !373
  %sv_ptr = alloca i64, align 8, !dbg !373
  store i64 %call225, ptr %sv_ptr, align 8, !dbg !373
    #dbg_declare(ptr %sv_ptr, !310, !DIExpression(), !374)
  %ctx226 = load i64, ptr %ctx, align 8, !dbg !375
  %xm.ptr227 = inttoptr i64 %ctx226 to ptr, !dbg !375
  %fget228 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr227), !dbg !375
  %call229 = call i64 @vela_build_struct_gep(i64 %fget228, i64 %call221, i64 %call225, i64 0, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !375
  %gep0 = alloca i64, align 8, !dbg !375
  store i64 %call229, ptr %gep0, align 8, !dbg !375
    #dbg_declare(ptr %gep0, !311, !DIExpression(), !376)
  %ctx230 = load i64, ptr %ctx, align 8, !dbg !375
  %xm.ptr231 = inttoptr i64 %ctx230 to ptr, !dbg !375
  %fget232 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr231), !dbg !375
  %call233 = call i64 @LLVMBuildStore(i64 %fget232, i64 %call172, i64 %call229), !dbg !375
  %ctx234 = load i64, ptr %ctx, align 8, !dbg !377
  %xm.ptr235 = inttoptr i64 %ctx234 to ptr, !dbg !377
  %fget236 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr235), !dbg !377
  %call237 = call i64 @vela_build_struct_gep(i64 %fget236, i64 %call221, i64 %call225, i64 1, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !377
  %gep1 = alloca i64, align 8, !dbg !377
  store i64 %call237, ptr %gep1, align 8, !dbg !377
    #dbg_declare(ptr %gep1, !312, !DIExpression(), !378)
  %ctx238 = load i64, ptr %ctx, align 8, !dbg !377
  %xm.ptr239 = inttoptr i64 %ctx238 to ptr, !dbg !377
  %fget240 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr239), !dbg !377
  %ctx241 = load i64, ptr %ctx, align 8, !dbg !377
  %xm.ptr242 = inttoptr i64 %ctx241 to ptr, !dbg !377
  %fget243 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr242), !dbg !377
  %call244 = call i64 @LLVMConstInt(i64 %fget243, i64 0, i64 0), !dbg !377
  %call245 = call i64 @LLVMBuildStore(i64 %fget240, i64 %call244, i64 %call237), !dbg !377
  %ctx246 = load i64, ptr %ctx, align 8, !dbg !379
  %xm.ptr247 = inttoptr i64 %ctx246 to ptr, !dbg !379
  %fget248 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr247), !dbg !379
  %ctx249 = load i64, ptr %ctx, align 8, !dbg !379
  %xm.ptr250 = inttoptr i64 %ctx249 to ptr, !dbg !379
  %fget251 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr250), !dbg !379
  %call252 = call i64 @LLVMBuildPtrToInt(i64 %fget248, i64 %call225, i64 %fget251, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !379
  %ptr_int = alloca i64, align 8, !dbg !379
  store i64 %call252, ptr %ptr_int, align 8, !dbg !379
    #dbg_declare(ptr %ptr_int, !313, !DIExpression(), !380)
  %ctx253 = load i64, ptr %ctx, align 8, !dbg !381
  %xm.ptr254 = inttoptr i64 %ctx253 to ptr, !dbg !381
  %fget255 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr254), !dbg !381
  %call256 = call i64 @LLVMBuildShl(i64 %fget255, i64 %call252, i64 %call206, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !381
  %err_shifted = alloca i64, align 8, !dbg !381
  store i64 %call256, ptr %err_shifted, align 8, !dbg !381
    #dbg_declare(ptr %err_shifted, !314, !DIExpression(), !382)
  %ctx257 = load i64, ptr %ctx, align 8, !dbg !383
  %xm.ptr258 = inttoptr i64 %ctx257 to ptr, !dbg !383
  %fget259 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr258), !dbg !383
  %call260 = call i64 @LLVMConstInt(i64 %fget259, i64 1, i64 0), !dbg !383
  %one = alloca i64, align 8, !dbg !383
  store i64 %call260, ptr %one, align 8, !dbg !383
    #dbg_declare(ptr %one, !315, !DIExpression(), !384)
  %ctx261 = load i64, ptr %ctx, align 8, !dbg !385
  %xm.ptr262 = inttoptr i64 %ctx261 to ptr, !dbg !385
  %fget263 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr262), !dbg !385
  %call264 = call i64 @LLVMBuildOr(i64 %fget263, i64 %call256, i64 %call260, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr)), !dbg !385
  %err_val = alloca i64, align 8, !dbg !385
  store i64 %call264, ptr %err_val, align 8, !dbg !385
    #dbg_declare(ptr %err_val, !316, !DIExpression(), !386)
  %ctx265 = load i64, ptr %ctx, align 8, !dbg !385
  %xm.ptr266 = inttoptr i64 %ctx265 to ptr, !dbg !385
  %fget267 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr266), !dbg !385
  %call268 = call i64 @LLVMBuildBr(i64 %fget267, i64 %call195), !dbg !385
  %ctx269 = load i64, ptr %ctx, align 8, !dbg !385
  %xm.ptr270 = inttoptr i64 %ctx269 to ptr, !dbg !385
  %fget271 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr270), !dbg !385
  call void @LLVMPositionBuilderAtEnd(i64 %fget271, i64 %call195), !dbg !385
  %ctx272 = load i64, ptr %ctx, align 8, !dbg !387
  %xm.ptr273 = inttoptr i64 %ctx272 to ptr, !dbg !387
  %fget274 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr273), !dbg !387
  %ctx275 = load i64, ptr %ctx, align 8, !dbg !387
  %xm.ptr276 = inttoptr i64 %ctx275 to ptr, !dbg !387
  %fget277 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr276), !dbg !387
  %call278 = call i64 @LLVMBuildPhi(i64 %fget274, i64 %fget277, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr)), !dbg !387
  %phi = alloca i64, align 8, !dbg !387
  store i64 %call278, ptr %phi, align 8, !dbg !387
    #dbg_declare(ptr %phi, !317, !DIExpression(), !388)
  call void @vela_phi_add_incoming2(i64 %call278, i64 %call211, i64 %call187, i64 %call264, i64 %call191), !dbg !387
  ret i64 %call278, !dbg !389

then88:                                           ; preds = %else68
  %ctx91 = load i64, ptr %ctx, align 8, !dbg !390
  %xm.ptr92 = inttoptr i64 %ctx91 to ptr, !dbg !390
  %fget93 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr92), !dbg !390
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !390
  %xm.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !390
  %fget96 = call i64 @CodegenCtx.__field_get_ty_i16(ptr %xm.ptr95), !dbg !390
  %call97 = call i64 @LLVMBuildTrunc(i64 %fget93, i64 %call58, i64 %fget96, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !390
  %trunc16 = alloca i64, align 8, !dbg !390
  store i64 %call97, ptr %trunc16, align 8, !dbg !390
    #dbg_declare(ptr %trunc16, !294, !DIExpression(), !391)
  %ctx98 = load i64, ptr %ctx, align 8, !dbg !392
  %xm.ptr99 = inttoptr i64 %ctx98 to ptr, !dbg !392
  %fget100 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr99), !dbg !392
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !392
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !392
  %fget103 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr102), !dbg !392
  %call104 = call i64 @LLVMBuildSExt(i64 %fget100, i64 %call97, i64 %fget103, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !392
  store i64 %call104, ptr %raw_ret, align 8, !dbg !392
  br label %merge90, !dbg !392

else89:                                           ; preds = %else68
  %a.ptr105 = inttoptr i64 %r.nat63 to ptr, !dbg !392
  %call106 = call i1 @__cgi_caps_str_eq(ptr %a.ptr105, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr)), !dbg !392
  %p.nat107 = zext i1 %call106 to i64, !dbg !392
  %cond108 = trunc i64 %p.nat107 to i1, !dbg !392
  br i1 %cond108, label %then109, label %else110, !dbg !392

merge90:                                          ; preds = %merge111, %then88
  %ifval159 = phi i64 [ %call104, %then88 ], [ %ifval158, %merge111 ], !dbg !346
  br label %merge69, !dbg !346

then109:                                          ; preds = %else89
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !393
  %xm.ptr113 = inttoptr i64 %ctx112 to ptr, !dbg !393
  %fget114 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr113), !dbg !393
  %ctx115 = load i64, ptr %ctx, align 8, !dbg !393
  %xm.ptr116 = inttoptr i64 %ctx115 to ptr, !dbg !393
  %fget117 = call i64 @CodegenCtx.__field_get_ty_i8(ptr %xm.ptr116), !dbg !393
  %call118 = call i64 @LLVMBuildTrunc(i64 %fget114, i64 %call58, i64 %fget117, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !393
  %trunc8 = alloca i64, align 8, !dbg !393
  store i64 %call118, ptr %trunc8, align 8, !dbg !393
    #dbg_declare(ptr %trunc8, !295, !DIExpression(), !394)
  %ctx119 = load i64, ptr %ctx, align 8, !dbg !395
  %xm.ptr120 = inttoptr i64 %ctx119 to ptr, !dbg !395
  %fget121 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr120), !dbg !395
  %ctx122 = load i64, ptr %ctx, align 8, !dbg !395
  %xm.ptr123 = inttoptr i64 %ctx122 to ptr, !dbg !395
  %fget124 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr123), !dbg !395
  %call125 = call i64 @LLVMBuildSExt(i64 %fget121, i64 %call118, i64 %fget124, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !395
  store i64 %call125, ptr %raw_ret, align 8, !dbg !395
  br label %merge111, !dbg !395

else110:                                          ; preds = %else89
  %a.ptr126 = inttoptr i64 %r.nat63 to ptr, !dbg !395
  %call127 = call i1 @__cgi_caps_str_eq(ptr %a.ptr126, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !395
  %p.nat128 = zext i1 %call127 to i64, !dbg !395
  %cond129 = trunc i64 %p.nat128 to i1, !dbg !395
  br i1 %cond129, label %then130, label %else131, !dbg !395

merge111:                                         ; preds = %merge132, %then109
  %ifval158 = phi i64 [ %call125, %then109 ], [ %ifval157, %merge132 ], !dbg !346
  br label %merge90, !dbg !346

then130:                                          ; preds = %else110
  %ctx133 = load i64, ptr %ctx, align 8, !dbg !395
  %a.ptr134 = inttoptr i64 %ctx133 to ptr, !dbg !395
  %call135 = call i64 @codegen_target_ptr_bits(ptr %a.ptr134), !dbg !395
  %eq136 = icmp eq i64 %call135, 32, !dbg !395
  %eq.i64137 = zext i1 %eq136 to i64, !dbg !395
  %cond138 = trunc i64 %eq.i64137 to i1, !dbg !395
  br i1 %cond138, label %then139, label %else140, !dbg !395

else131:                                          ; preds = %else110
  br label %merge132, !dbg !346

merge132:                                         ; preds = %else131, %merge141
  %ifval157 = phi i64 [ %ifval156, %merge141 ], [ 0, %else131 ], !dbg !346
  br label %merge111, !dbg !346

then139:                                          ; preds = %then130
  %ctx142 = load i64, ptr %ctx, align 8, !dbg !396
  %xm.ptr143 = inttoptr i64 %ctx142 to ptr, !dbg !396
  %fget144 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr143), !dbg !396
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !396
  %xm.ptr146 = inttoptr i64 %ctx145 to ptr, !dbg !396
  %fget147 = call i64 @CodegenCtx.__field_get_ty_i32(ptr %xm.ptr146), !dbg !396
  %call148 = call i64 @LLVMBuildTrunc(i64 %fget144, i64 %call58, i64 %fget147, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !396
  %trunc_i = alloca i64, align 8, !dbg !396
  store i64 %call148, ptr %trunc_i, align 8, !dbg !396
    #dbg_declare(ptr %trunc_i, !296, !DIExpression(), !397)
  %ctx149 = load i64, ptr %ctx, align 8, !dbg !346
  %xm.ptr150 = inttoptr i64 %ctx149 to ptr, !dbg !346
  %fget151 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr150), !dbg !346
  %ctx152 = load i64, ptr %ctx, align 8, !dbg !346
  %xm.ptr153 = inttoptr i64 %ctx152 to ptr, !dbg !346
  %fget154 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr153), !dbg !346
  %call155 = call i64 @LLVMBuildSExt(i64 %fget151, i64 %call148, i64 %fget154, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !346
  store i64 %call155, ptr %raw_ret, align 8, !dbg !346
  br label %merge141, !dbg !346

else140:                                          ; preds = %then130
  br label %merge141, !dbg !346

merge141:                                         ; preds = %else140, %then139
  %ifval156 = phi i64 [ %call155, %then139 ], [ 0, %else140 ], !dbg !346
  br label %merge132, !dbg !346
}

declare i64 @CodegenCtx.lookup_foreign_fn_val(i64, i64)

declare i64 @CodegenCtx.lookup_foreign_fn_ty(i64, i64)

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.__field_get_ty_i32(i64)

declare i64 @CodegenCtx.__field_get_ty_i16(i64)

declare i64 @CodegenCtx.__field_get_ty_i8(i64)

declare i64 @CodegenCtx.__field_get_current_fn(i64)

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
!10 = !DILocation(line: 69, scope: !2)
!11 = !DILocation(line: 70, column: 26, scope: !2)
!12 = !DILocation(line: 71, column: 5, scope: !2)
!13 = !DILocation(line: 71, scope: !2)
!14 = !DILocation(line: 72, column: 5, scope: !2)
!15 = !DILocation(line: 76, column: 5, scope: !2)
!16 = !DILocation(line: 73, column: 45, scope: !2)
!17 = !DILocation(line: 74, column: 11, scope: !2)
!18 = distinct !DISubprogram(name: "__cgi_caps_starts_with", linkageName: "__cgi_caps_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !21, !22}
!20 = !DILocalVariable(name: "sn", scope: !18, file: !1, line: 80, type: !7)
!21 = !DILocalVariable(name: "pn", scope: !18, file: !1, line: 81, type: !7)
!22 = !DILocalVariable(name: "i", scope: !18, file: !1, line: 83, type: !7)
!23 = !DILocation(line: 80, column: 5, scope: !18)
!24 = !DILocation(line: 80, scope: !18)
!25 = !DILocation(line: 81, column: 5, scope: !18)
!26 = !DILocation(line: 81, scope: !18)
!27 = !DILocation(line: 82, column: 18, scope: !18)
!28 = !DILocation(line: 83, column: 5, scope: !18)
!29 = !DILocation(line: 83, scope: !18)
!30 = !DILocation(line: 84, column: 5, scope: !18)
!31 = !DILocation(line: 88, column: 5, scope: !18)
!32 = !DILocation(line: 85, column: 50, scope: !18)
!33 = !DILocation(line: 86, column: 11, scope: !18)
!34 = distinct !DISubprogram(name: "__cgi_caps_match_lit", linkageName: "__cgi_caps_match_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36, !37, !38}
!36 = !DILocalVariable(name: "sn", scope: !34, file: !1, line: 92, type: !7)
!37 = !DILocalVariable(name: "ln", scope: !34, file: !1, line: 93, type: !7)
!38 = !DILocalVariable(name: "i", scope: !34, file: !1, line: 95, type: !7)
!39 = !DILocation(line: 92, column: 5, scope: !34)
!40 = !DILocation(line: 92, scope: !34)
!41 = !DILocation(line: 93, column: 5, scope: !34)
!42 = !DILocation(line: 93, scope: !34)
!43 = !DILocation(line: 94, column: 26, scope: !34)
!44 = !DILocation(line: 95, column: 5, scope: !34)
!45 = !DILocation(line: 95, scope: !34)
!46 = !DILocation(line: 96, column: 5, scope: !34)
!47 = !DILocation(line: 100, column: 5, scope: !34)
!48 = !DILocation(line: 97, column: 55, scope: !34)
!49 = !DILocation(line: 98, column: 11, scope: !34)
!50 = distinct !DISubprogram(name: "__cgi_caps_find_semi", linkageName: "__cgi_caps_find_semi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53}
!52 = !DILocalVariable(name: "sn", scope: !50, file: !1, line: 104, type: !7)
!53 = !DILocalVariable(name: "i", scope: !50, file: !1, line: 105, type: !7)
!54 = !DILocation(line: 104, column: 5, scope: !50)
!55 = !DILocation(line: 104, scope: !50)
!56 = !DILocation(line: 105, column: 5, scope: !50)
!57 = !DILocation(line: 105, scope: !50)
!58 = !DILocation(line: 106, column: 5, scope: !50)
!59 = !DILocation(line: 110, column: 5, scope: !50)
!60 = !DILocation(line: 107, column: 34, scope: !50)
!61 = !DILocation(line: 108, column: 11, scope: !50)
!62 = distinct !DISubprogram(name: "__cgi_caps_find_annot", linkageName: "__cgi_caps_find_annot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !65, !66, !67}
!64 = !DILocalVariable(name: "annots", scope: !62, file: !1, line: 116, type: !7)
!65 = !DILocalVariable(name: "n", scope: !62, file: !1, line: 117, type: !7)
!66 = !DILocalVariable(name: "i", scope: !62, file: !1, line: 118, type: !7)
!67 = !DILocalVariable(name: "a", scope: !62, file: !1, line: 120, type: !7)
!68 = !DILocation(line: 116, column: 5, scope: !62)
!69 = !DILocation(line: 116, scope: !62)
!70 = !DILocation(line: 117, column: 5, scope: !62)
!71 = !DILocation(line: 117, scope: !62)
!72 = !DILocation(line: 118, column: 5, scope: !62)
!73 = !DILocation(line: 118, scope: !62)
!74 = !DILocation(line: 119, column: 5, scope: !62)
!75 = !DILocation(line: 120, column: 9, scope: !62)
!76 = !DILocation(line: 120, scope: !62)
!77 = !DILocation(line: 124, column: 5, scope: !62)
!78 = !DILocation(line: 121, column: 57, scope: !62)
!79 = !DILocation(line: 122, column: 11, scope: !62)
!80 = distinct !DISubprogram(name: "__cgi_caps_is_trap", linkageName: "__cgi_caps_is_trap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83, !84}
!82 = !DILocalVariable(name: "sn", scope: !80, file: !1, line: 133, type: !7)
!83 = !DILocalVariable(name: "pos", scope: !80, file: !1, line: 134, type: !7)
!84 = !DILocalVariable(name: "at_boundary", scope: !80, file: !1, line: 136, type: !7)
!85 = !DILocation(line: 131, column: 41, scope: !80)
!86 = !DILocation(line: 133, column: 5, scope: !80)
!87 = !DILocation(line: 133, scope: !80)
!88 = !DILocation(line: 134, column: 5, scope: !80)
!89 = !DILocation(line: 134, scope: !80)
!90 = !DILocation(line: 135, column: 5, scope: !80)
!91 = !DILocation(line: 136, column: 9, scope: !80)
!92 = !DILocation(line: 144, column: 5, scope: !80)
!93 = !DILocation(line: 136, scope: !80)
!94 = !DILocation(line: 139, column: 17, scope: !80)
!95 = !DILocation(line: 142, column: 13, scope: !80)
!96 = distinct !DISubprogram(name: "__cgi_caps_is_result_sv", linkageName: "__cgi_caps_is_result_sv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98, !99, !100}
!98 = !DILocalVariable(name: "gname", scope: !96, file: !1, line: 155, type: !7)
!99 = !DILocalVariable(name: "targs", scope: !96, file: !1, line: 157, type: !7)
!100 = !DILocalVariable(name: "second", scope: !96, file: !1, line: 159, type: !7)
!101 = !DILocation(line: 167, column: 16, scope: !96)
!102 = !DILocation(line: 155, column: 13, scope: !96)
!103 = !DILocation(line: 155, scope: !96)
!104 = !DILocation(line: 164, column: 24, scope: !96)
!105 = !DILocation(line: 156, column: 62, scope: !96)
!106 = !DILocation(line: 157, column: 13, scope: !96)
!107 = !DILocation(line: 157, scope: !96)
!108 = !DILocation(line: 158, column: 39, scope: !96)
!109 = !DILocation(line: 159, column: 13, scope: !96)
!110 = !DILocation(line: 159, scope: !96)
!111 = !DILocation(line: 162, column: 21, scope: !96)
!112 = distinct !DISubprogram(name: "__cgi_caps_scalar_ok", linkageName: "__cgi_caps_scalar_ok", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !113)
!113 = !{!114}
!114 = !DILocalVariable(name: "nm", scope: !112, file: !1, line: 176, type: !7)
!115 = !DILocation(line: 193, column: 16, scope: !112)
!116 = !DILocation(line: 195, column: 5, scope: !112)
!117 = !DILocation(line: 174, column: 33, scope: !112)
!118 = !DILocation(line: 176, column: 13, scope: !112)
!119 = !DILocation(line: 176, scope: !112)
!120 = !DILocation(line: 191, column: 13, scope: !112)
!121 = !DILocation(line: 177, column: 46, scope: !112)
!122 = !DILocation(line: 178, column: 47, scope: !112)
!123 = !DILocation(line: 179, column: 47, scope: !112)
!124 = !DILocation(line: 180, column: 47, scope: !112)
!125 = !DILocation(line: 181, column: 46, scope: !112)
!126 = !DILocation(line: 182, column: 47, scope: !112)
!127 = !DILocation(line: 183, column: 47, scope: !112)
!128 = !DILocation(line: 184, column: 47, scope: !112)
!129 = !DILocation(line: 185, column: 48, scope: !112)
!130 = !DILocation(line: 188, column: 47, scope: !112)
!131 = !DILocation(line: 189, column: 49, scope: !112)
!132 = !DILocation(line: 190, column: 49, scope: !112)
!133 = distinct !DISubprogram(name: "caps_lower_inner_t_to_llvm", linkageName: "caps_lower_inner_t_to_llvm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !134)
!134 = !{!135, !136, !137}
!135 = !DILocalVariable(name: "gname", scope: !133, file: !1, line: 204, type: !7)
!136 = !DILocalVariable(name: "targs", scope: !133, file: !1, line: 206, type: !7)
!137 = !DILocalVariable(name: "inner", scope: !133, file: !1, line: 208, type: !7)
!138 = !DILocation(line: 217, column: 16, scope: !133)
!139 = !DILocation(line: 219, column: 5, scope: !133)
!140 = !DILocation(line: 204, column: 13, scope: !133)
!141 = !DILocation(line: 204, scope: !133)
!142 = !DILocation(line: 214, column: 24, scope: !133)
!143 = !DILocation(line: 205, column: 62, scope: !133)
!144 = !DILocation(line: 206, column: 13, scope: !133)
!145 = !DILocation(line: 206, scope: !133)
!146 = !DILocation(line: 207, column: 38, scope: !133)
!147 = !DILocation(line: 208, column: 13, scope: !133)
!148 = !DILocation(line: 208, scope: !133)
!149 = !DILocation(line: 210, column: 41, scope: !133)
!150 = !DILocation(line: 212, column: 21, scope: !133)
!151 = distinct !DISubprogram(name: "caps_inner_t_name", linkageName: "caps_inner_t_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153, !154, !155}
!153 = !DILocalVariable(name: "gname", scope: !151, file: !1, line: 229, type: !7)
!154 = !DILocalVariable(name: "targs", scope: !151, file: !1, line: 231, type: !7)
!155 = !DILocalVariable(name: "inner", scope: !151, file: !1, line: 233, type: !7)
!156 = !DILocation(line: 239, column: 16, scope: !151)
!157 = !DILocation(line: 241, column: 5, scope: !151)
!158 = !DILocation(line: 229, column: 13, scope: !151)
!159 = !DILocation(line: 229, scope: !151)
!160 = !DILocation(line: 236, column: 24, scope: !151)
!161 = !DILocation(line: 230, column: 62, scope: !151)
!162 = !DILocation(line: 231, column: 13, scope: !151)
!163 = !DILocation(line: 231, scope: !151)
!164 = !DILocation(line: 232, column: 38, scope: !151)
!165 = !DILocation(line: 233, column: 13, scope: !151)
!166 = !DILocation(line: 233, scope: !151)
!167 = !DILocation(line: 235, column: 40, scope: !151)
!168 = distinct !DISubprogram(name: "__cgi_caps_inner_is_void", linkageName: "__cgi_caps_inner_is_void", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !169)
!169 = !{!170, !171}
!170 = !DILocalVariable(name: "targs", scope: !168, file: !1, line: 248, type: !7)
!171 = !DILocalVariable(name: "inner", scope: !168, file: !1, line: 250, type: !7)
!172 = !DILocation(line: 258, column: 16, scope: !168)
!173 = !DILocation(line: 260, column: 5, scope: !168)
!174 = !DILocation(line: 248, column: 13, scope: !168)
!175 = !DILocation(line: 248, scope: !168)
!176 = !DILocation(line: 255, column: 24, scope: !168)
!177 = !DILocation(line: 249, column: 38, scope: !168)
!178 = !DILocation(line: 250, column: 13, scope: !168)
!179 = !DILocation(line: 250, scope: !168)
!180 = !DILocation(line: 253, column: 21, scope: !168)
!181 = distinct !DISubprogram(name: "__cgi_caps_ensure_init", linkageName: "__cgi_caps_ensure_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!182 = !DILocation(line: 272, column: 29, scope: !181)
!183 = !DILocation(line: 273, column: 19, scope: !181)
!184 = !DILocation(line: 274, column: 26, scope: !181)
!185 = !DILocation(line: 275, column: 29, scope: !181)
!186 = distinct !DISubprogram(name: "CodegenCtx.register_capabilities_foreign_block", linkageName: "CodegenCtx.register_capabilities_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !187)
!187 = !{!188, !189, !190, !191, !192, !193, !194, !195, !196, !197}
!188 = !DILocalVariable(name: "encoded", scope: !186, file: !1, line: 288, type: !7)
!189 = !DILocalVariable(name: "funcs", scope: !186, file: !1, line: 292, type: !7)
!190 = !DILocalVariable(name: "fcount", scope: !186, file: !1, line: 293, type: !7)
!191 = !DILocalVariable(name: "fi", scope: !186, file: !1, line: 296, type: !7)
!192 = !DILocalVariable(name: "fd", scope: !186, file: !1, line: 298, type: !7)
!193 = !DILocalVariable(name: "fname", scope: !186, file: !1, line: 299, type: !7)
!194 = !DILocalVariable(name: "fret", scope: !186, file: !1, line: 305, type: !7)
!195 = !DILocalVariable(name: "targs", scope: !186, file: !1, line: 319, type: !7)
!196 = !DILocalVariable(name: "inner", scope: !186, file: !1, line: 320, type: !7)
!197 = !DILocalVariable(name: "inner_name", scope: !186, file: !1, line: 345, type: !7)
!198 = !DILocation(line: 288, column: 9, scope: !186)
!199 = !DILocation(line: 288, scope: !186)
!200 = !DILocation(line: 289, column: 45, scope: !186)
!201 = !DILocation(line: 290, column: 51, scope: !186)
!202 = !DILocation(line: 292, column: 9, scope: !186)
!203 = !DILocation(line: 292, scope: !186)
!204 = !DILocation(line: 293, column: 9, scope: !186)
!205 = !DILocation(line: 293, scope: !186)
!206 = !DILocation(line: 294, column: 26, scope: !186)
!207 = !DILocation(line: 296, column: 9, scope: !186)
!208 = !DILocation(line: 296, scope: !186)
!209 = !DILocation(line: 297, column: 9, scope: !186)
!210 = !DILocation(line: 298, column: 13, scope: !186)
!211 = !DILocation(line: 298, scope: !186)
!212 = !DILocation(line: 299, column: 13, scope: !186)
!213 = !DILocation(line: 299, scope: !186)
!214 = !DILocation(line: 351, column: 16, scope: !186)
!215 = !DILocation(line: 302, column: 20, scope: !186)
!216 = !DILocation(line: 303, column: 17, scope: !186)
!217 = !DILocation(line: 305, column: 13, scope: !186)
!218 = !DILocation(line: 305, scope: !186)
!219 = !DILocation(line: 320, column: 33, scope: !186)
!220 = !DILocation(line: 345, column: 13, scope: !186)
!221 = !DILocation(line: 345, scope: !186)
!222 = !DILocation(line: 319, column: 33, scope: !186)
!223 = !DILocation(line: 319, scope: !186)
!224 = !DILocation(line: 320, scope: !186)
!225 = !DILocation(line: 347, column: 50, scope: !186)
!226 = distinct !DISubprogram(name: "is_capabilities_trap_foreign_fn", linkageName: "is_capabilities_trap_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !227)
!227 = !{!228}
!228 = !DILocalVariable(name: "i", scope: !226, file: !1, line: 359, type: !7)
!229 = !DILocation(line: 359, column: 5, scope: !226)
!230 = !DILocation(line: 359, scope: !226)
!231 = !DILocation(line: 360, column: 5, scope: !226)
!232 = !DILocation(line: 361, column: 11, scope: !226)
!233 = !DILocation(line: 364, column: 5, scope: !226)
!234 = !DILocation(line: 362, column: 64, scope: !226)
!235 = distinct !DISubprogram(name: "caps_trap_inner_name", linkageName: "caps_trap_inner_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !236)
!236 = !{!237}
!237 = !DILocalVariable(name: "i", scope: !235, file: !1, line: 371, type: !7)
!238 = !DILocation(line: 371, column: 5, scope: !235)
!239 = !DILocation(line: 371, scope: !235)
!240 = !DILocation(line: 372, column: 5, scope: !235)
!241 = !DILocation(line: 373, column: 11, scope: !235)
!242 = !DILocation(line: 378, column: 5, scope: !235)
!243 = !DILocation(line: 375, column: 13, scope: !235)
!244 = distinct !DISubprogram(name: "reset_capabilities_registry", linkageName: "reset_capabilities_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!245 = !DILocation(line: 383, column: 26, scope: !244)
!246 = !DILocation(line: 384, column: 29, scope: !244)
!247 = !DILocation(line: 385, column: 19, scope: !244)
!248 = distinct !DISubprogram(name: "pre_register_capabilities_foreign_blocks", linkageName: "pre_register_capabilities_foreign_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !249)
!249 = !{!250, !251, !252, !253}
!250 = !DILocalVariable(name: "n", scope: !248, file: !1, line: 391, type: !7)
!251 = !DILocalVariable(name: "has_trap_block", scope: !248, file: !1, line: 392, type: !7)
!252 = !DILocalVariable(name: "decl", scope: !248, file: !1, line: 394, type: !7)
!253 = !DILocalVariable(name: "enc", scope: !248, file: !1, line: 397, type: !7)
!254 = !DILocation(line: 391, column: 5, scope: !248)
!255 = !DILocation(line: 391, scope: !248)
!256 = !DILocation(line: 392, column: 5, scope: !248)
!257 = !DILocation(line: 392, scope: !248)
!258 = !DILocation(line: 393, column: 5, scope: !248)
!259 = !DILocation(line: 394, column: 9, scope: !248)
!260 = !DILocation(line: 394, scope: !248)
!261 = !DILocation(line: 399, column: 36, scope: !248)
!262 = !DILocation(line: 397, column: 17, scope: !248)
!263 = !DILocation(line: 397, scope: !248)
!264 = distinct !DISubprogram(name: "__cgi_caps_get_check_fn", linkageName: "__cgi_caps_get_check_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !265)
!265 = !{!266, !267, !268}
!266 = !DILocalVariable(name: "name", scope: !264, file: !1, line: 422, type: !7)
!267 = !DILocalVariable(name: "fn_val", scope: !264, file: !1, line: 423, type: !7)
!268 = !DILocalVariable(name: "ty", scope: !264, file: !1, line: 425, type: !7)
!269 = !DILocation(line: 422, column: 5, scope: !264)
!270 = !DILocation(line: 422, scope: !264)
!271 = !DILocation(line: 423, column: 5, scope: !264)
!272 = !DILocation(line: 423, scope: !264)
!273 = !DILocation(line: 424, column: 22, scope: !264)
!274 = !DILocation(line: 425, column: 5, scope: !264)
!275 = !DILocation(line: 425, scope: !264)
!276 = !DILocation(line: 426, column: 5, scope: !264)
!277 = distinct !DISubprogram(name: "__cgi_caps_get_check_fn_ty", linkageName: "__cgi_caps_get_check_fn_ty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!278 = !DILocation(line: 430, column: 5, scope: !277)
!279 = distinct !DISubprogram(name: "__cgi_caps_get_sv_type", linkageName: "__cgi_caps_get_sv_type", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!280 = !DILocation(line: 439, column: 5, scope: !279)
!281 = distinct !DISubprogram(name: "codegen_capabilities_trap_call", linkageName: "codegen_capabilities_trap_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !282)
!282 = !{!283, !284, !285, !286, !287, !288, !289, !290, !291, !292, !293, !294, !295, !296, !297, !298, !299, !300, !301, !302, !303, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313, !314, !315, !316, !317}
!283 = !DILocalVariable(name: "fn_val", scope: !281, file: !1, line: 457, type: !7)
!284 = !DILocalVariable(name: "fn_ty", scope: !281, file: !1, line: 458, type: !7)
!285 = !DILocalVariable(name: "args", scope: !281, file: !1, line: 465, type: !7)
!286 = !DILocalVariable(name: "arg_count", scope: !281, file: !1, line: 466, type: !7)
!287 = !DILocalVariable(name: "arg_vals", scope: !281, file: !1, line: 467, type: !7)
!288 = !DILocalVariable(name: "ai", scope: !281, file: !1, line: 468, type: !7)
!289 = !DILocalVariable(name: "v", scope: !281, file: !1, line: 470, type: !7)
!290 = !DILocalVariable(name: "raw_ret_zext", scope: !281, file: !1, line: 477, type: !7)
!291 = !DILocalVariable(name: "inner_name", scope: !281, file: !1, line: 484, type: !7)
!292 = !DILocalVariable(name: "raw_ret", scope: !281, file: !1, line: 485, type: !7)
!293 = !DILocalVariable(name: "trunc32", scope: !281, file: !1, line: 487, type: !7)
!294 = !DILocalVariable(name: "trunc16", scope: !281, file: !1, line: 490, type: !7)
!295 = !DILocalVariable(name: "trunc8", scope: !281, file: !1, line: 493, type: !7)
!296 = !DILocalVariable(name: "trunc_i", scope: !281, file: !1, line: 501, type: !7)
!297 = !DILocalVariable(name: "check_fn", scope: !281, file: !1, line: 507, type: !7)
!298 = !DILocalVariable(name: "check_ty", scope: !281, file: !1, line: 508, type: !7)
!299 = !DILocalVariable(name: "no_args", scope: !281, file: !1, line: 509, type: !7)
!300 = !DILocalVariable(name: "syscall_nr", scope: !281, file: !1, line: 510, type: !7)
!301 = !DILocalVariable(name: "neg1", scope: !281, file: !1, line: 513, type: !7)
!302 = !DILocalVariable(name: "is_ok", scope: !281, file: !1, line: 514, type: !7)
!303 = !DILocalVariable(name: "current_fn", scope: !281, file: !1, line: 517, type: !7)
!304 = !DILocalVariable(name: "ok_bb", scope: !281, file: !1, line: 518, type: !7)
!305 = !DILocalVariable(name: "err_bb", scope: !281, file: !1, line: 519, type: !7)
!306 = !DILocalVariable(name: "done_bb", scope: !281, file: !1, line: 520, type: !7)
!307 = !DILocalVariable(name: "eight", scope: !281, file: !1, line: 526, type: !7)
!308 = !DILocalVariable(name: "ok_shifted", scope: !281, file: !1, line: 527, type: !7)
!309 = !DILocalVariable(name: "sv_ty", scope: !281, file: !1, line: 537, type: !7)
!310 = !DILocalVariable(name: "sv_ptr", scope: !281, file: !1, line: 538, type: !7)
!311 = !DILocalVariable(name: "gep0", scope: !281, file: !1, line: 540, type: !7)
!312 = !DILocalVariable(name: "gep1", scope: !281, file: !1, line: 543, type: !7)
!313 = !DILocalVariable(name: "ptr_int", scope: !281, file: !1, line: 546, type: !7)
!314 = !DILocalVariable(name: "err_shifted", scope: !281, file: !1, line: 547, type: !7)
!315 = !DILocalVariable(name: "one", scope: !281, file: !1, line: 548, type: !7)
!316 = !DILocalVariable(name: "err_val", scope: !281, file: !1, line: 549, type: !7)
!317 = !DILocalVariable(name: "phi", scope: !281, file: !1, line: 554, type: !7)
!318 = !DILocation(line: 452, column: 9, scope: !281)
!319 = !DILocation(line: 457, column: 5, scope: !281)
!320 = !DILocation(line: 457, scope: !281)
!321 = !DILocation(line: 458, column: 5, scope: !281)
!322 = !DILocation(line: 458, scope: !281)
!323 = !DILocation(line: 461, column: 9, scope: !281)
!324 = !DILocation(line: 465, column: 5, scope: !281)
!325 = !DILocation(line: 465, scope: !281)
!326 = !DILocation(line: 466, column: 5, scope: !281)
!327 = !DILocation(line: 466, scope: !281)
!328 = !DILocation(line: 467, column: 5, scope: !281)
!329 = !DILocation(line: 467, scope: !281)
!330 = !DILocation(line: 468, column: 5, scope: !281)
!331 = !DILocation(line: 468, scope: !281)
!332 = !DILocation(line: 469, column: 5, scope: !281)
!333 = !DILocation(line: 470, column: 9, scope: !281)
!334 = !DILocation(line: 470, scope: !281)
!335 = !DILocation(line: 477, column: 5, scope: !281)
!336 = !DILocation(line: 477, scope: !281)
!337 = !DILocation(line: 484, column: 5, scope: !281)
!338 = !DILocation(line: 484, scope: !281)
!339 = !DILocation(line: 485, column: 5, scope: !281)
!340 = !DILocation(line: 485, scope: !281)
!341 = !DILocation(line: 471, column: 23, scope: !281)
!342 = !DILocation(line: 473, column: 12, scope: !281)
!343 = !DILocation(line: 487, column: 9, scope: !281)
!344 = !DILocation(line: 487, scope: !281)
!345 = !DILocation(line: 488, column: 17, scope: !281)
!346 = !DILocation(line: 502, column: 21, scope: !281)
!347 = !DILocation(line: 507, column: 5, scope: !281)
!348 = !DILocation(line: 507, scope: !281)
!349 = !DILocation(line: 508, column: 5, scope: !281)
!350 = !DILocation(line: 508, scope: !281)
!351 = !DILocation(line: 509, column: 5, scope: !281)
!352 = !DILocation(line: 509, scope: !281)
!353 = !DILocation(line: 510, column: 5, scope: !281)
!354 = !DILocation(line: 510, scope: !281)
!355 = !DILocation(line: 513, column: 5, scope: !281)
!356 = !DILocation(line: 513, scope: !281)
!357 = !DILocation(line: 514, column: 5, scope: !281)
!358 = !DILocation(line: 514, scope: !281)
!359 = !DILocation(line: 517, column: 5, scope: !281)
!360 = !DILocation(line: 517, scope: !281)
!361 = !DILocation(line: 518, column: 5, scope: !281)
!362 = !DILocation(line: 518, scope: !281)
!363 = !DILocation(line: 519, column: 5, scope: !281)
!364 = !DILocation(line: 519, scope: !281)
!365 = !DILocation(line: 520, column: 5, scope: !281)
!366 = !DILocation(line: 520, scope: !281)
!367 = !DILocation(line: 526, column: 5, scope: !281)
!368 = !DILocation(line: 526, scope: !281)
!369 = !DILocation(line: 527, column: 5, scope: !281)
!370 = !DILocation(line: 527, scope: !281)
!371 = !DILocation(line: 537, column: 5, scope: !281)
!372 = !DILocation(line: 537, scope: !281)
!373 = !DILocation(line: 538, column: 5, scope: !281)
!374 = !DILocation(line: 538, scope: !281)
!375 = !DILocation(line: 540, column: 5, scope: !281)
!376 = !DILocation(line: 540, scope: !281)
!377 = !DILocation(line: 543, column: 5, scope: !281)
!378 = !DILocation(line: 543, scope: !281)
!379 = !DILocation(line: 546, column: 5, scope: !281)
!380 = !DILocation(line: 546, scope: !281)
!381 = !DILocation(line: 547, column: 5, scope: !281)
!382 = !DILocation(line: 547, scope: !281)
!383 = !DILocation(line: 548, column: 5, scope: !281)
!384 = !DILocation(line: 548, scope: !281)
!385 = !DILocation(line: 549, column: 5, scope: !281)
!386 = !DILocation(line: 549, scope: !281)
!387 = !DILocation(line: 554, column: 5, scope: !281)
!388 = !DILocation(line: 554, scope: !281)
!389 = !DILocation(line: 556, column: 5, scope: !281)
!390 = !DILocation(line: 490, column: 9, scope: !281)
!391 = !DILocation(line: 490, scope: !281)
!392 = !DILocation(line: 491, column: 17, scope: !281)
!393 = !DILocation(line: 493, column: 9, scope: !281)
!394 = !DILocation(line: 493, scope: !281)
!395 = !DILocation(line: 494, column: 17, scope: !281)
!396 = !DILocation(line: 501, column: 13, scope: !281)
!397 = !DILocation(line: 501, scope: !281)

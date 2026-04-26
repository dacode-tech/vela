; ModuleID = 'bootstrap/stage2/src/codegen/ffi_isolated.vl'
source_filename = "bootstrap/stage2/src/codegen/ffi_isolated.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%Decl = type { i8, i64 }
%TypeExpr = type { i8, i64 }

@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"isolated:\00" }>
@.vstr.1 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"transport=\00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"shmem\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"pool=\00" }>
@.vstr.4 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"restart=\00" }>
@.vstr.5 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"timeout_ms=\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"max_mem=\00" }>
@.vstr.7 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"isolated:\00" }>
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@__CGI_ISO_INITED = global i64 0
@__iso_fn_names = global i64 0
@__iso_fn_vt = global i64 0
@__iso_module_config = global i64 0
@__iso_fn_argc = global i64 0
@__iso_fn_has_ret = global i64 0
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"@isolated FFI: codegen could not decode config: \00" }>
@.vstr.11 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.13 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.14 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.15 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"usize\00" }>
@.vstr.16 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>
@.vstr.20 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"isize\00" }>
@.vstr.21 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"bool\00" }>
@.vstr.22 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"*T\00" }>
@.vstr.23 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"&T\00" }>
@.vstr.24 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"&[T]\00" }>
@.vstr.25 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"[N]T\00" }>
@.vstr.26 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.27 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"?\00" }>
@.vstr.28 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"__vela_isolated_dispatch_call\00" }>
@.vstr.29 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"__vela_iso_pack_arg\00" }>
@.vstr.30 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"__vela_isolated_register_module\00" }>
@.vstr.31 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"iso.args\00" }>
@.vstr.32 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"iso.args.addr\00" }>
@.vstr.33 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.34 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"iso.out\00" }>
@.vstr.35 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"iso.out.addr\00" }>
@.vstr.36 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"iso.rc\00" }>
@.vstr.37 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"iso.result\00" }>
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"@isolated FFI: type '\00" }>
@.vstr.41 = internal constant <{ i64, [44 x i8] }> <{ i64 43, [44 x i8] c"' not yet supported in arg/return position \00" }>
@.vstr.42 = internal constant <{ i64, [83 x i8] }> <{ i64 82, [83 x i8] c" (only scalar integers and raw pointers); use pf-5 Bytes marshaling once available\00" }>
@.vstr.43 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"@isolated FFI: type '\00" }>
@.vstr.44 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"' not yet supported in return position of \00" }>
@.vstr.45 = internal constant <{ i64, [83 x i8] }> <{ i64 82, [83 x i8] c" (only scalar integers and raw pointers); use pf-5 Bytes marshaling once available\00" }>
@.vstr.46 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMGetNamedFunction(i64, ptr)

declare i64 @LLVMAddFunction(i64, ptr, i64)

declare i64 @LLVMArrayType2(i64, i64)

declare i64 @LLVMBuildAlloca(i64, i64, ptr)

declare i64 @LLVMBuildLoad2(i64, i64, i64, ptr)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, ptr)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, ptr)

declare i64 @codegen_target_ty_size(ptr)

declare i64 @codegen_expr(ptr, ptr)

declare ptr @vela_str_concat3(ptr, ptr, ptr)

declare ptr @digit_str(i64)

declare i64 @byte_at(ptr, i64)

declare i64 @strlen(ptr)

declare ptr @__vela_string_concat(ptr, ptr)

define internal i1 @__cgi_str_eq(ptr %0, ptr %1) !dbg !2 {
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

define internal i1 @__cgi_starts_with(ptr %0, ptr %1) !dbg !18 {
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

define internal i1 @__cgi_match_lit(ptr %0, i64 %1, ptr %2) !dbg !34 {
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

define internal i64 @__cgi_find_semi(ptr %0, i64 %1) !dbg !50 {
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

define i64 @CgiU64.__field_get_ok(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !59
  %ok = load i64, ptr %f.ptr, align 8, !dbg !59
  ret i64 %ok, !dbg !59
}

define i64 @CgiU64.__field_set_ok(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0, !dbg !59
  store i64 %1, ptr %f.ptr, align 8, !dbg !59
  ret i64 0, !dbg !59
}

define i64 @CgiU64.__field_get_val(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !59
  %val = load i64, ptr %f.ptr, align 8, !dbg !59
  ret i64 %val, !dbg !59
}

define i64 @CgiU64.__field_set_val(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1, !dbg !59
  store i64 %1, ptr %f.ptr, align 8, !dbg !59
  ret i64 0, !dbg !59
}

define internal ptr @__cgi_parse_u64(ptr %0, i64 %1, i64 %2) !dbg !62 {
entry:
  %s = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %s, align 8, !dbg !59
  %start = alloca i64, align 8, !dbg !59
  store i64 %1, ptr %start, align 8, !dbg !59
  %end = alloca i64, align 8, !dbg !59
  store i64 %2, ptr %end, align 8, !dbg !59
  %end1 = load i64, ptr %end, align 8, !dbg !59
  %start2 = load i64, ptr %start, align 8, !dbg !59
  %le = icmp sle i64 %end1, %start2, !dbg !59
  %le.i64 = zext i1 %le to i64, !dbg !59
  %cond = trunc i64 %le.i64 to i1, !dbg !59
  br i1 %cond, label %then, label %else, !dbg !59

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !67
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !67
  store i64 0, ptr %field, align 8, !dbg !67
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !67
  store i64 0, ptr %field3, align 8, !dbg !67
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !67
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !67
  ret ptr %ret.ptr, !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %val = alloca i64, align 8, !dbg !68
  store i64 0, ptr %val, align 8, !dbg !68
    #dbg_declare(ptr %val, !64, !DIExpression(), !69)
  %i = alloca i64, align 8, !dbg !70
  %start4 = load i64, ptr %start, align 8, !dbg !70
  store i64 %start4, ptr %i, align 8, !dbg !70
    #dbg_declare(ptr %i, !65, !DIExpression(), !71)
  br label %while.cond, !dbg !72

while.cond:                                       ; preds = %merge15, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !72
  %end6 = load i64, ptr %end, align 8, !dbg !72
  %lt = icmp slt i64 %i5, %end6, !dbg !72
  %lt.i64 = zext i1 %lt to i64, !dbg !72
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !72
  br i1 %cond7, label %while.body, label %while.end, !dbg !72

while.body:                                       ; preds = %while.cond
  %s8 = load ptr, ptr %s, align 8, !dbg !73
  %v.i64 = ptrtoint ptr %s8 to i64, !dbg !73
  %i9 = load i64, ptr %i, align 8, !dbg !73
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !73
  %call = call i64 @byte_at(ptr %a.ptr, i64 %i9), !dbg !73
  %c = alloca i64, align 8, !dbg !73
  store i64 %call, ptr %c, align 8, !dbg !73
    #dbg_declare(ptr %c, !66, !DIExpression(), !74)
  %lt10 = icmp slt i64 %call, 48, !dbg !73
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !73
  %or.l = trunc i64 %lt.i6411 to i1, !dbg !73
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !73

while.end:                                        ; preds = %while.cond
  %struct24 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !75
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %struct24, i32 0, i32 0, !dbg !75
  store i64 1, ptr %field25, align 8, !dbg !75
  %val26 = load i64, ptr %val, align 8, !dbg !75
  %field27 = getelementptr inbounds nuw { i64, i64 }, ptr %struct24, i32 0, i32 1, !dbg !75
  store i64 %val26, ptr %field27, align 8, !dbg !75
  %struct.i6428 = ptrtoint ptr %struct24 to i64, !dbg !75
  %ret.ptr29 = inttoptr i64 %struct.i6428 to ptr, !dbg !75
  ret ptr %ret.ptr29, !dbg !75

or.rhs:                                           ; preds = %while.body
  %gt = icmp sgt i64 %call, 57, !dbg !73
  %gt.i64 = zext i1 %gt to i64, !dbg !73
  br label %or.merge, !dbg !73

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %gt.i64, %or.rhs ], !dbg !73
  %cond12 = trunc i64 %or to i1, !dbg !73
  br i1 %cond12, label %then13, label %else14, !dbg !73

then13:                                           ; preds = %or.merge
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !76
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !76
  store i64 0, ptr %field17, align 8, !dbg !76
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !76
  store i64 0, ptr %field18, align 8, !dbg !76
  %struct.i6419 = ptrtoint ptr %struct16 to i64, !dbg !76
  %ret.ptr20 = inttoptr i64 %struct.i6419 to ptr, !dbg !76
  ret ptr %ret.ptr20, !dbg !76

else14:                                           ; preds = %or.merge
  br label %merge15, !dbg !76

merge15:                                          ; preds = %else14
  %val21 = load i64, ptr %val, align 8, !dbg !77
  %mul = mul i64 %val21, 10, !dbg !77
  %sub = sub i64 %call, 48, !dbg !77
  %add = add i64 %mul, %sub, !dbg !77
  store i64 %add, ptr %val, align 8, !dbg !77
  %i22 = load i64, ptr %i, align 8, !dbg !78
  %add23 = add i64 %i22, 1, !dbg !78
  store i64 %add23, ptr %i, align 8, !dbg !78
  br label %while.cond, !dbg !78
}

declare noalias ptr @malloc(i32)

define i64 @CgiCfg.__field_get_ok(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  %ok = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %ok, !dbg !75
}

define i64 @CgiCfg.__field_set_ok(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @CgiCfg.__field_get_pool(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  %pool = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %pool, !dbg !75
}

define i64 @CgiCfg.__field_set_pool(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @CgiCfg.__field_get_restart(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  %restart = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %restart, !dbg !75
}

define i64 @CgiCfg.__field_set_restart(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @CgiCfg.__field_get_timeout_ms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  %timeout_ms = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %timeout_ms, !dbg !75
}

define i64 @CgiCfg.__field_set_timeout_ms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define i64 @CgiCfg.__field_get_max_mem(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  %max_mem = load i64, ptr %f.ptr, align 8, !dbg !75
  ret i64 %max_mem, !dbg !75
}

define i64 @CgiCfg.__field_set_max_mem(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4, !dbg !75
  store i64 %1, ptr %f.ptr, align 8, !dbg !75
  ret i64 0, !dbg !75
}

define internal ptr @__cgi_default_cfg() !dbg !79 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !80
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !80
  store i64 0, ptr %field, align 8, !dbg !80
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !80
  store i64 0, ptr %field1, align 8, !dbg !80
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !80
  store i64 0, ptr %field2, align 8, !dbg !80
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !80
  store i64 0, ptr %field3, align 8, !dbg !80
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !80
  store i64 0, ptr %field4, align 8, !dbg !80
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !80
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !80
  ret ptr %ret.ptr, !dbg !80
}

define internal ptr @__cgi_decode(ptr %0) !dbg !81 {
entry:
  %encoded = alloca ptr, align 8, !dbg !80
  store ptr %0, ptr %encoded, align 8, !dbg !80
  %encoded1 = load ptr, ptr %encoded, align 8, !dbg !80
  %v.i64 = ptrtoint ptr %encoded1 to i64, !dbg !80
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !80
  %call = call i1 @__cgi_starts_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr)), !dbg !80
  %p.nat = zext i1 %call to i64, !dbg !80
  %eq = icmp eq i64 %p.nat, 0, !dbg !80
  %eq.i64 = zext i1 %eq to i64, !dbg !80
  %cond = trunc i64 %eq.i64 to i1, !dbg !80
  br i1 %cond, label %then, label %else, !dbg !80

then:                                             ; preds = %entry
  %call2 = call ptr @__cgi_default_cfg(), !dbg !90
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !90
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !90
  ret ptr %ret.ptr, !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  %pos = alloca i64, align 8, !dbg !91
  store i64 9, ptr %pos, align 8, !dbg !91
    #dbg_declare(ptr %pos, !83, !DIExpression(), !92)
  %encoded3 = load ptr, ptr %encoded, align 8, !dbg !91
  %v.i644 = ptrtoint ptr %encoded3 to i64, !dbg !91
  %pos5 = load i64, ptr %pos, align 8, !dbg !91
  %a.ptr6 = inttoptr i64 %v.i644 to ptr, !dbg !91
  %call7 = call i1 @__cgi_match_lit(ptr %a.ptr6, i64 %pos5, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr)), !dbg !91
  %p.nat8 = zext i1 %call7 to i64, !dbg !91
  %eq9 = icmp eq i64 %p.nat8, 0, !dbg !91
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !91
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !91
  br i1 %cond11, label %then12, label %else13, !dbg !91

then12:                                           ; preds = %merge
  %call15 = call ptr @__cgi_default_cfg(), !dbg !93
  %r.nat16 = ptrtoint ptr %call15 to i64, !dbg !93
  %ret.ptr17 = inttoptr i64 %r.nat16 to ptr, !dbg !93
  ret ptr %ret.ptr17, !dbg !93

else13:                                           ; preds = %merge
  br label %merge14, !dbg !93

merge14:                                          ; preds = %else13
  %pos18 = load i64, ptr %pos, align 8, !dbg !94
  %add = add i64 %pos18, 10, !dbg !94
  store i64 %add, ptr %pos, align 8, !dbg !94
  %seg_end = alloca i64, align 8, !dbg !95
  %encoded19 = load ptr, ptr %encoded, align 8, !dbg !95
  %v.i6420 = ptrtoint ptr %encoded19 to i64, !dbg !95
  %pos21 = load i64, ptr %pos, align 8, !dbg !95
  %a.ptr22 = inttoptr i64 %v.i6420 to ptr, !dbg !95
  %call23 = call i64 @__cgi_find_semi(ptr %a.ptr22, i64 %pos21), !dbg !95
  store i64 %call23, ptr %seg_end, align 8, !dbg !95
    #dbg_declare(ptr %seg_end, !84, !DIExpression(), !96)
  %encoded24 = load ptr, ptr %encoded, align 8, !dbg !95
  %v.i6425 = ptrtoint ptr %encoded24 to i64, !dbg !95
  %pos26 = load i64, ptr %pos, align 8, !dbg !95
  %a.ptr27 = inttoptr i64 %v.i6425 to ptr, !dbg !95
  %call28 = call i1 @__cgi_match_lit(ptr %a.ptr27, i64 %pos26, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr)), !dbg !95
  %p.nat29 = zext i1 %call28 to i64, !dbg !95
  %eq30 = icmp eq i64 %p.nat29, 0, !dbg !95
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !95
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !95
  br i1 %cond32, label %then33, label %else34, !dbg !95

then33:                                           ; preds = %merge14
  %call36 = call ptr @__cgi_default_cfg(), !dbg !97
  %r.nat37 = ptrtoint ptr %call36 to i64, !dbg !97
  %ret.ptr38 = inttoptr i64 %r.nat37 to ptr, !dbg !97
  ret ptr %ret.ptr38, !dbg !97

else34:                                           ; preds = %merge14
  br label %merge35, !dbg !97

merge35:                                          ; preds = %else34
  %seg_end39 = load i64, ptr %seg_end, align 8, !dbg !97
  %pos40 = load i64, ptr %pos, align 8, !dbg !97
  %add41 = add i64 %pos40, 5, !dbg !97
  %ne = icmp ne i64 %seg_end39, %add41, !dbg !97
  %ne.i64 = zext i1 %ne to i64, !dbg !97
  %cond42 = trunc i64 %ne.i64 to i1, !dbg !97
  br i1 %cond42, label %then43, label %else44, !dbg !97

then43:                                           ; preds = %merge35
  %call46 = call ptr @__cgi_default_cfg(), !dbg !98
  %r.nat47 = ptrtoint ptr %call46 to i64, !dbg !98
  %ret.ptr48 = inttoptr i64 %r.nat47 to ptr, !dbg !98
  ret ptr %ret.ptr48, !dbg !98

else44:                                           ; preds = %merge35
  br label %merge45, !dbg !98

merge45:                                          ; preds = %else44
  %seg_end49 = load i64, ptr %seg_end, align 8, !dbg !99
  %add50 = add i64 %seg_end49, 1, !dbg !99
  store i64 %add50, ptr %pos, align 8, !dbg !99
  %encoded51 = load ptr, ptr %encoded, align 8, !dbg !99
  %v.i6452 = ptrtoint ptr %encoded51 to i64, !dbg !99
  %pos53 = load i64, ptr %pos, align 8, !dbg !99
  %a.ptr54 = inttoptr i64 %v.i6452 to ptr, !dbg !99
  %call55 = call i1 @__cgi_match_lit(ptr %a.ptr54, i64 %pos53, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr)), !dbg !99
  %p.nat56 = zext i1 %call55 to i64, !dbg !99
  %eq57 = icmp eq i64 %p.nat56, 0, !dbg !99
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !99
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !99
  br i1 %cond59, label %then60, label %else61, !dbg !99

then60:                                           ; preds = %merge45
  %call63 = call ptr @__cgi_default_cfg(), !dbg !100
  %r.nat64 = ptrtoint ptr %call63 to i64, !dbg !100
  %ret.ptr65 = inttoptr i64 %r.nat64 to ptr, !dbg !100
  ret ptr %ret.ptr65, !dbg !100

else61:                                           ; preds = %merge45
  br label %merge62, !dbg !100

merge62:                                          ; preds = %else61
  %pos66 = load i64, ptr %pos, align 8, !dbg !101
  %add67 = add i64 %pos66, 5, !dbg !101
  store i64 %add67, ptr %pos, align 8, !dbg !101
  %encoded68 = load ptr, ptr %encoded, align 8, !dbg !102
  %v.i6469 = ptrtoint ptr %encoded68 to i64, !dbg !102
  %pos70 = load i64, ptr %pos, align 8, !dbg !102
  %a.ptr71 = inttoptr i64 %v.i6469 to ptr, !dbg !102
  %call72 = call i64 @__cgi_find_semi(ptr %a.ptr71, i64 %pos70), !dbg !102
  store i64 %call72, ptr %seg_end, align 8, !dbg !102
  %encoded73 = load ptr, ptr %encoded, align 8, !dbg !103
  %v.i6474 = ptrtoint ptr %encoded73 to i64, !dbg !103
  %pos75 = load i64, ptr %pos, align 8, !dbg !103
  %seg_end76 = load i64, ptr %seg_end, align 8, !dbg !103
  %a.ptr77 = inttoptr i64 %v.i6474 to ptr, !dbg !103
  %call78 = call ptr @__cgi_parse_u64(ptr %a.ptr77, i64 %pos75, i64 %seg_end76), !dbg !103
  %r.nat79 = ptrtoint ptr %call78 to i64, !dbg !103
  %pool = alloca i64, align 8, !dbg !103
  store i64 %r.nat79, ptr %pool, align 8, !dbg !103
    #dbg_declare(ptr %pool, !85, !DIExpression(), !104)
  %s.ptr = inttoptr i64 %r.nat79 to ptr, !dbg !103
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !103
  %ok = load i64, ptr %field, align 8, !dbg !103
  %eq80 = icmp eq i64 %ok, 0, !dbg !103
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !103
  %or.l = trunc i64 %eq.i6481 to i1, !dbg !103
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !103

or.rhs:                                           ; preds = %merge62
  %s.ptr82 = inttoptr i64 %r.nat79 to ptr, !dbg !103
  %field83 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr82, i32 0, i32 1, !dbg !103
  %val = load i64, ptr %field83, align 8, !dbg !103
  %eq84 = icmp eq i64 %val, 0, !dbg !103
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !103
  br label %or.merge, !dbg !103

or.merge:                                         ; preds = %or.rhs, %merge62
  %or = phi i64 [ 1, %merge62 ], [ %eq.i6485, %or.rhs ], !dbg !103
  %cond86 = trunc i64 %or to i1, !dbg !103
  br i1 %cond86, label %then87, label %else88, !dbg !103

then87:                                           ; preds = %or.merge
  %call90 = call ptr @__cgi_default_cfg(), !dbg !105
  %r.nat91 = ptrtoint ptr %call90 to i64, !dbg !105
  %ret.ptr92 = inttoptr i64 %r.nat91 to ptr, !dbg !105
  ret ptr %ret.ptr92, !dbg !105

else88:                                           ; preds = %or.merge
  br label %merge89, !dbg !105

merge89:                                          ; preds = %else88
  %seg_end93 = load i64, ptr %seg_end, align 8, !dbg !106
  %add94 = add i64 %seg_end93, 1, !dbg !106
  store i64 %add94, ptr %pos, align 8, !dbg !106
  %encoded95 = load ptr, ptr %encoded, align 8, !dbg !106
  %v.i6496 = ptrtoint ptr %encoded95 to i64, !dbg !106
  %pos97 = load i64, ptr %pos, align 8, !dbg !106
  %a.ptr98 = inttoptr i64 %v.i6496 to ptr, !dbg !106
  %call99 = call i1 @__cgi_match_lit(ptr %a.ptr98, i64 %pos97, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr)), !dbg !106
  %p.nat100 = zext i1 %call99 to i64, !dbg !106
  %eq101 = icmp eq i64 %p.nat100, 0, !dbg !106
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !106
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !106
  br i1 %cond103, label %then104, label %else105, !dbg !106

then104:                                          ; preds = %merge89
  %call107 = call ptr @__cgi_default_cfg(), !dbg !107
  %r.nat108 = ptrtoint ptr %call107 to i64, !dbg !107
  %ret.ptr109 = inttoptr i64 %r.nat108 to ptr, !dbg !107
  ret ptr %ret.ptr109, !dbg !107

else105:                                          ; preds = %merge89
  br label %merge106, !dbg !107

merge106:                                         ; preds = %else105
  %pos110 = load i64, ptr %pos, align 8, !dbg !108
  %add111 = add i64 %pos110, 8, !dbg !108
  store i64 %add111, ptr %pos, align 8, !dbg !108
  %encoded112 = load ptr, ptr %encoded, align 8, !dbg !109
  %v.i64113 = ptrtoint ptr %encoded112 to i64, !dbg !109
  %pos114 = load i64, ptr %pos, align 8, !dbg !109
  %a.ptr115 = inttoptr i64 %v.i64113 to ptr, !dbg !109
  %call116 = call i64 @__cgi_find_semi(ptr %a.ptr115, i64 %pos114), !dbg !109
  store i64 %call116, ptr %seg_end, align 8, !dbg !109
  %seg_end117 = load i64, ptr %seg_end, align 8, !dbg !109
  %pos118 = load i64, ptr %pos, align 8, !dbg !109
  %add119 = add i64 %pos118, 1, !dbg !109
  %ne120 = icmp ne i64 %seg_end117, %add119, !dbg !109
  %ne.i64121 = zext i1 %ne120 to i64, !dbg !109
  %cond122 = trunc i64 %ne.i64121 to i1, !dbg !109
  br i1 %cond122, label %then123, label %else124, !dbg !109

then123:                                          ; preds = %merge106
  %call126 = call ptr @__cgi_default_cfg(), !dbg !110
  %r.nat127 = ptrtoint ptr %call126 to i64, !dbg !110
  %ret.ptr128 = inttoptr i64 %r.nat127 to ptr, !dbg !110
  ret ptr %ret.ptr128, !dbg !110

else124:                                          ; preds = %merge106
  br label %merge125, !dbg !110

merge125:                                         ; preds = %else124
  %encoded129 = load ptr, ptr %encoded, align 8, !dbg !111
  %v.i64130 = ptrtoint ptr %encoded129 to i64, !dbg !111
  %pos131 = load i64, ptr %pos, align 8, !dbg !111
  %a.ptr132 = inttoptr i64 %v.i64130 to ptr, !dbg !111
  %call133 = call i64 @byte_at(ptr %a.ptr132, i64 %pos131), !dbg !111
  %rb = alloca i64, align 8, !dbg !111
  store i64 %call133, ptr %rb, align 8, !dbg !111
    #dbg_declare(ptr %rb, !86, !DIExpression(), !112)
  %restart = alloca i64, align 8, !dbg !113
  store i64 0, ptr %restart, align 8, !dbg !113
    #dbg_declare(ptr %restart, !87, !DIExpression(), !114)
  %eq134 = icmp eq i64 %call133, 49, !dbg !113
  %eq.i64135 = zext i1 %eq134 to i64, !dbg !113
  %cond136 = trunc i64 %eq.i64135 to i1, !dbg !113
  br i1 %cond136, label %then137, label %else138, !dbg !113

then137:                                          ; preds = %merge125
  store i64 1, ptr %restart, align 8, !dbg !115
  br label %merge139, !dbg !115

else138:                                          ; preds = %merge125
  %eq140 = icmp eq i64 %call133, 48, !dbg !115
  %eq.i64141 = zext i1 %eq140 to i64, !dbg !115
  %cond142 = trunc i64 %eq.i64141 to i1, !dbg !115
  br i1 %cond142, label %then143, label %else144, !dbg !115

merge139:                                         ; preds = %merge145, %then137
  %ifval = phi i64 [ 1, %then137 ], [ 0, %merge145 ], !dbg !116
  %seg_end149 = load i64, ptr %seg_end, align 8, !dbg !117
  %add150 = add i64 %seg_end149, 1, !dbg !117
  store i64 %add150, ptr %pos, align 8, !dbg !117
  %encoded151 = load ptr, ptr %encoded, align 8, !dbg !117
  %v.i64152 = ptrtoint ptr %encoded151 to i64, !dbg !117
  %pos153 = load i64, ptr %pos, align 8, !dbg !117
  %a.ptr154 = inttoptr i64 %v.i64152 to ptr, !dbg !117
  %call155 = call i1 @__cgi_match_lit(ptr %a.ptr154, i64 %pos153, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr)), !dbg !117
  %p.nat156 = zext i1 %call155 to i64, !dbg !117
  %eq157 = icmp eq i64 %p.nat156, 0, !dbg !117
  %eq.i64158 = zext i1 %eq157 to i64, !dbg !117
  %cond159 = trunc i64 %eq.i64158 to i1, !dbg !117
  br i1 %cond159, label %then160, label %else161, !dbg !117

then143:                                          ; preds = %else138
  store i64 0, ptr %restart, align 8, !dbg !118
  br label %merge145, !dbg !118

else144:                                          ; preds = %else138
  %call146 = call ptr @__cgi_default_cfg(), !dbg !116
  %r.nat147 = ptrtoint ptr %call146 to i64, !dbg !116
  %ret.ptr148 = inttoptr i64 %r.nat147 to ptr, !dbg !116
  ret ptr %ret.ptr148, !dbg !116

merge145:                                         ; preds = %then143
  br label %merge139, !dbg !116

then160:                                          ; preds = %merge139
  %call163 = call ptr @__cgi_default_cfg(), !dbg !119
  %r.nat164 = ptrtoint ptr %call163 to i64, !dbg !119
  %ret.ptr165 = inttoptr i64 %r.nat164 to ptr, !dbg !119
  ret ptr %ret.ptr165, !dbg !119

else161:                                          ; preds = %merge139
  br label %merge162, !dbg !119

merge162:                                         ; preds = %else161
  %pos166 = load i64, ptr %pos, align 8, !dbg !120
  %add167 = add i64 %pos166, 11, !dbg !120
  store i64 %add167, ptr %pos, align 8, !dbg !120
  %encoded168 = load ptr, ptr %encoded, align 8, !dbg !121
  %v.i64169 = ptrtoint ptr %encoded168 to i64, !dbg !121
  %pos170 = load i64, ptr %pos, align 8, !dbg !121
  %a.ptr171 = inttoptr i64 %v.i64169 to ptr, !dbg !121
  %call172 = call i64 @__cgi_find_semi(ptr %a.ptr171, i64 %pos170), !dbg !121
  store i64 %call172, ptr %seg_end, align 8, !dbg !121
  %encoded173 = load ptr, ptr %encoded, align 8, !dbg !122
  %v.i64174 = ptrtoint ptr %encoded173 to i64, !dbg !122
  %pos175 = load i64, ptr %pos, align 8, !dbg !122
  %seg_end176 = load i64, ptr %seg_end, align 8, !dbg !122
  %a.ptr177 = inttoptr i64 %v.i64174 to ptr, !dbg !122
  %call178 = call ptr @__cgi_parse_u64(ptr %a.ptr177, i64 %pos175, i64 %seg_end176), !dbg !122
  %r.nat179 = ptrtoint ptr %call178 to i64, !dbg !122
  %timeout = alloca i64, align 8, !dbg !122
  store i64 %r.nat179, ptr %timeout, align 8, !dbg !122
    #dbg_declare(ptr %timeout, !88, !DIExpression(), !123)
  %s.ptr180 = inttoptr i64 %r.nat179 to ptr, !dbg !122
  %field181 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr180, i32 0, i32 0, !dbg !122
  %ok182 = load i64, ptr %field181, align 8, !dbg !122
  %eq183 = icmp eq i64 %ok182, 0, !dbg !122
  %eq.i64184 = zext i1 %eq183 to i64, !dbg !122
  %or.l185 = trunc i64 %eq.i64184 to i1, !dbg !122
  br i1 %or.l185, label %or.merge187, label %or.rhs186, !dbg !122

or.rhs186:                                        ; preds = %merge162
  %s.ptr188 = inttoptr i64 %r.nat179 to ptr, !dbg !122
  %field189 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr188, i32 0, i32 1, !dbg !122
  %val190 = load i64, ptr %field189, align 8, !dbg !122
  %eq191 = icmp eq i64 %val190, 0, !dbg !122
  %eq.i64192 = zext i1 %eq191 to i64, !dbg !122
  br label %or.merge187, !dbg !122

or.merge187:                                      ; preds = %or.rhs186, %merge162
  %or193 = phi i64 [ 1, %merge162 ], [ %eq.i64192, %or.rhs186 ], !dbg !122
  %cond194 = trunc i64 %or193 to i1, !dbg !122
  br i1 %cond194, label %then195, label %else196, !dbg !122

then195:                                          ; preds = %or.merge187
  %call198 = call ptr @__cgi_default_cfg(), !dbg !124
  %r.nat199 = ptrtoint ptr %call198 to i64, !dbg !124
  %ret.ptr200 = inttoptr i64 %r.nat199 to ptr, !dbg !124
  ret ptr %ret.ptr200, !dbg !124

else196:                                          ; preds = %or.merge187
  br label %merge197, !dbg !124

merge197:                                         ; preds = %else196
  %seg_end201 = load i64, ptr %seg_end, align 8, !dbg !125
  %add202 = add i64 %seg_end201, 1, !dbg !125
  store i64 %add202, ptr %pos, align 8, !dbg !125
  %encoded203 = load ptr, ptr %encoded, align 8, !dbg !125
  %v.i64204 = ptrtoint ptr %encoded203 to i64, !dbg !125
  %pos205 = load i64, ptr %pos, align 8, !dbg !125
  %a.ptr206 = inttoptr i64 %v.i64204 to ptr, !dbg !125
  %call207 = call i1 @__cgi_match_lit(ptr %a.ptr206, i64 %pos205, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !125
  %p.nat208 = zext i1 %call207 to i64, !dbg !125
  %eq209 = icmp eq i64 %p.nat208, 0, !dbg !125
  %eq.i64210 = zext i1 %eq209 to i64, !dbg !125
  %cond211 = trunc i64 %eq.i64210 to i1, !dbg !125
  br i1 %cond211, label %then212, label %else213, !dbg !125

then212:                                          ; preds = %merge197
  %call215 = call ptr @__cgi_default_cfg(), !dbg !126
  %r.nat216 = ptrtoint ptr %call215 to i64, !dbg !126
  %ret.ptr217 = inttoptr i64 %r.nat216 to ptr, !dbg !126
  ret ptr %ret.ptr217, !dbg !126

else213:                                          ; preds = %merge197
  br label %merge214, !dbg !126

merge214:                                         ; preds = %else213
  %pos218 = load i64, ptr %pos, align 8, !dbg !127
  %add219 = add i64 %pos218, 8, !dbg !127
  store i64 %add219, ptr %pos, align 8, !dbg !127
  %encoded220 = load ptr, ptr %encoded, align 8, !dbg !128
  %v.i64221 = ptrtoint ptr %encoded220 to i64, !dbg !128
  %pos222 = load i64, ptr %pos, align 8, !dbg !128
  %a.ptr223 = inttoptr i64 %v.i64221 to ptr, !dbg !128
  %call224 = call i64 @__cgi_find_semi(ptr %a.ptr223, i64 %pos222), !dbg !128
  store i64 %call224, ptr %seg_end, align 8, !dbg !128
  %seg_end225 = load i64, ptr %seg_end, align 8, !dbg !128
  %encoded226 = load ptr, ptr %encoded, align 8, !dbg !128
  %v.i64227 = ptrtoint ptr %encoded226 to i64, !dbg !128
  %a.ptr228 = inttoptr i64 %v.i64227 to ptr, !dbg !128
  %call229 = call i64 @strlen(ptr %a.ptr228), !dbg !128
  %ne230 = icmp ne i64 %seg_end225, %call229, !dbg !128
  %ne.i64231 = zext i1 %ne230 to i64, !dbg !128
  %cond232 = trunc i64 %ne.i64231 to i1, !dbg !128
  br i1 %cond232, label %then233, label %else234, !dbg !128

then233:                                          ; preds = %merge214
  %call236 = call ptr @__cgi_default_cfg(), !dbg !129
  %r.nat237 = ptrtoint ptr %call236 to i64, !dbg !129
  %ret.ptr238 = inttoptr i64 %r.nat237 to ptr, !dbg !129
  ret ptr %ret.ptr238, !dbg !129

else234:                                          ; preds = %merge214
  br label %merge235, !dbg !129

merge235:                                         ; preds = %else234
  %encoded239 = load ptr, ptr %encoded, align 8, !dbg !130
  %v.i64240 = ptrtoint ptr %encoded239 to i64, !dbg !130
  %pos241 = load i64, ptr %pos, align 8, !dbg !130
  %seg_end242 = load i64, ptr %seg_end, align 8, !dbg !130
  %a.ptr243 = inttoptr i64 %v.i64240 to ptr, !dbg !130
  %call244 = call ptr @__cgi_parse_u64(ptr %a.ptr243, i64 %pos241, i64 %seg_end242), !dbg !130
  %r.nat245 = ptrtoint ptr %call244 to i64, !dbg !130
  %max_mem = alloca i64, align 8, !dbg !130
  store i64 %r.nat245, ptr %max_mem, align 8, !dbg !130
    #dbg_declare(ptr %max_mem, !89, !DIExpression(), !131)
  %s.ptr246 = inttoptr i64 %r.nat245 to ptr, !dbg !130
  %field247 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr246, i32 0, i32 0, !dbg !130
  %ok248 = load i64, ptr %field247, align 8, !dbg !130
  %eq249 = icmp eq i64 %ok248, 0, !dbg !130
  %eq.i64250 = zext i1 %eq249 to i64, !dbg !130
  %or.l251 = trunc i64 %eq.i64250 to i1, !dbg !130
  br i1 %or.l251, label %or.merge253, label %or.rhs252, !dbg !130

or.rhs252:                                        ; preds = %merge235
  %s.ptr254 = inttoptr i64 %r.nat245 to ptr, !dbg !130
  %field255 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr254, i32 0, i32 1, !dbg !130
  %val256 = load i64, ptr %field255, align 8, !dbg !130
  %eq257 = icmp eq i64 %val256, 0, !dbg !130
  %eq.i64258 = zext i1 %eq257 to i64, !dbg !130
  br label %or.merge253, !dbg !130

or.merge253:                                      ; preds = %or.rhs252, %merge235
  %or259 = phi i64 [ 1, %merge235 ], [ %eq.i64258, %or.rhs252 ], !dbg !130
  %cond260 = trunc i64 %or259 to i1, !dbg !130
  br i1 %cond260, label %then261, label %else262, !dbg !130

then261:                                          ; preds = %or.merge253
  %call264 = call ptr @__cgi_default_cfg(), !dbg !132
  %r.nat265 = ptrtoint ptr %call264 to i64, !dbg !132
  %ret.ptr266 = inttoptr i64 %r.nat265 to ptr, !dbg !132
  ret ptr %ret.ptr266, !dbg !132

else262:                                          ; preds = %or.merge253
  br label %merge263, !dbg !132

merge263:                                         ; preds = %else262
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !133
  %field267 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !133
  store i64 1, ptr %field267, align 8, !dbg !133
  %s.ptr268 = inttoptr i64 %r.nat79 to ptr, !dbg !133
  %field269 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr268, i32 0, i32 1, !dbg !133
  %val270 = load i64, ptr %field269, align 8, !dbg !133
  %field271 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !133
  store i64 %val270, ptr %field271, align 8, !dbg !133
  %restart272 = load i64, ptr %restart, align 8, !dbg !133
  %field273 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !133
  store i64 %restart272, ptr %field273, align 8, !dbg !133
  %s.ptr274 = inttoptr i64 %r.nat179 to ptr, !dbg !133
  %field275 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr274, i32 0, i32 1, !dbg !133
  %val276 = load i64, ptr %field275, align 8, !dbg !133
  %field277 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !133
  store i64 %val276, ptr %field277, align 8, !dbg !133
  %s.ptr278 = inttoptr i64 %r.nat245 to ptr, !dbg !133
  %field279 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr278, i32 0, i32 1, !dbg !133
  %val280 = load i64, ptr %field279, align 8, !dbg !133
  %field281 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !133
  store i64 %val280, ptr %field281, align 8, !dbg !133
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !133
  %ret.ptr282 = inttoptr i64 %struct.i64 to ptr, !dbg !133
  ret ptr %ret.ptr282, !dbg !133
}

define internal ptr @__cgi_find_iso_annot(ptr %0) !dbg !134 {
entry:
  %fb = alloca ptr, align 8, !dbg !133
  store ptr %0, ptr %fb, align 8, !dbg !133
  %fb1 = load i64, ptr %fb, align 8, !dbg !140
  %call = call i64 @ForeignBlockDecl.__field_get_annotations(i64 %fb1), !dbg !140
  %annots = alloca i64, align 8, !dbg !140
  store i64 %call, ptr %annots, align 8, !dbg !140
    #dbg_declare(ptr %annots, !136, !DIExpression(), !141)
  %call2 = call i64 @List.len(i64 %call), !dbg !142
  %n = alloca i64, align 8, !dbg !142
  store i64 %call2, ptr %n, align 8, !dbg !142
    #dbg_declare(ptr %n, !137, !DIExpression(), !143)
  %i = alloca i64, align 8, !dbg !144
  store i64 0, ptr %i, align 8, !dbg !144
    #dbg_declare(ptr %i, !138, !DIExpression(), !145)
  br label %while.cond, !dbg !146

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !146
  %lt = icmp slt i64 %i3, %call2, !dbg !146
  %lt.i64 = zext i1 %lt to i64, !dbg !146
  %cond = trunc i64 %lt.i64 to i1, !dbg !146
  br i1 %cond, label %while.body, label %while.end, !dbg !146

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !147
  %idx = call i64 @List.__index(i64 %call, i64 %i4), !dbg !147
  %a = alloca i64, align 8, !dbg !147
  store i64 %idx, ptr %a, align 8, !dbg !147
    #dbg_declare(ptr %a, !139, !DIExpression(), !148)
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !147
  %call5 = call i1 @__cgi_starts_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !147
  %p.nat = zext i1 %call5 to i64, !dbg !147
  %cond6 = trunc i64 %p.nat to i1, !dbg !147
  br i1 %cond6, label %then, label %else, !dbg !147

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !149

then:                                             ; preds = %while.body
  %ret.ptr = inttoptr i64 %idx to ptr, !dbg !150
  ret ptr %ret.ptr, !dbg !150

else:                                             ; preds = %while.body
  br label %merge, !dbg !150

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !151
  %add = add i64 %i7, 1, !dbg !151
  store i64 %add, ptr %i, align 8, !dbg !151
  br label %while.cond, !dbg !151
}

declare i64 @ForeignBlockDecl.__field_get_annotations(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal void @__cgi_ensure_init() !dbg !152 {
entry:
  %__CGI_ISO_INITED = load i64, ptr @__CGI_ISO_INITED, align 8, !dbg !149
  %ne = icmp ne i64 %__CGI_ISO_INITED, 0, !dbg !149
  %ne.i64 = zext i1 %ne to i64, !dbg !149
  %cond = trunc i64 %ne.i64 to i1, !dbg !149
  br i1 %cond, label %then, label %else, !dbg !149

then:                                             ; preds = %entry
  ret void, !dbg !153

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  store i64 1, ptr @__CGI_ISO_INITED, align 8, !dbg !154
  %call = call i64 @List.new(), !dbg !155
  store i64 %call, ptr @__iso_fn_names, align 8, !dbg !155
  %call1 = call i64 @List.new(), !dbg !156
  store i64 %call1, ptr @__iso_fn_vt, align 8, !dbg !156
  %call2 = call i64 @List.new(), !dbg !157
  store i64 %call2, ptr @__iso_module_config, align 8, !dbg !157
  %call3 = call i64 @List.new(), !dbg !158
  store i64 %call3, ptr @__iso_fn_argc, align 8, !dbg !158
  %call4 = call i64 @List.new(), !dbg !159
  store i64 %call4, ptr @__iso_fn_has_ret, align 8, !dbg !159
  ret void, !dbg !159
}

declare i64 @List.new()

define void @CodegenCtx.register_isolated_foreign_block(ptr %0, ptr %1) !dbg !160 {
entry:
  %self = alloca ptr, align 8, !dbg !159
  store ptr %0, ptr %self, align 8, !dbg !159
  %fb = alloca ptr, align 8, !dbg !159
  store ptr %1, ptr %fb, align 8, !dbg !159
  call void @__cgi_ensure_init(), !dbg !159
  %fb1 = load i64, ptr %fb, align 8, !dbg !175
  %a.ptr = inttoptr i64 %fb1 to ptr, !dbg !175
  %call = call ptr @__cgi_find_iso_annot(ptr %a.ptr), !dbg !175
  %r.nat = ptrtoint ptr %call to i64, !dbg !175
  %encoded = alloca i64, align 8, !dbg !175
  store i64 %r.nat, ptr %encoded, align 8, !dbg !175
    #dbg_declare(ptr %encoded, !162, !DIExpression(), !176)
  %a.ptr2 = inttoptr i64 %r.nat to ptr, !dbg !175
  %call3 = call i1 @__cgi_str_eq(ptr %a.ptr2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !175
  %p.nat = zext i1 %call3 to i64, !dbg !175
  %cond = trunc i64 %p.nat to i1, !dbg !175
  br i1 %cond, label %then, label %else, !dbg !175

then:                                             ; preds = %entry
  ret void, !dbg !177

else:                                             ; preds = %entry
  br label %merge, !dbg !177

merge:                                            ; preds = %else
  %a.ptr4 = inttoptr i64 %r.nat to ptr, !dbg !178
  %call5 = call ptr @__cgi_decode(ptr %a.ptr4), !dbg !178
  %r.nat6 = ptrtoint ptr %call5 to i64, !dbg !178
  %cfg = alloca i64, align 8, !dbg !178
  store i64 %r.nat6, ptr %cfg, align 8, !dbg !178
    #dbg_declare(ptr %cfg, !163, !DIExpression(), !179)
  %s.ptr = inttoptr i64 %r.nat6 to ptr, !dbg !178
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !178
  %ok = load i64, ptr %field, align 8, !dbg !178
  %eq = icmp eq i64 %ok, 0, !dbg !178
  %eq.i64 = zext i1 %eq to i64, !dbg !178
  %cond7 = trunc i64 %eq.i64 to i1, !dbg !178
  br i1 %cond7, label %then8, label %else9, !dbg !178

then8:                                            ; preds = %merge
  %self11 = load i64, ptr %self, align 8, !dbg !178
  %a.ptr12 = inttoptr i64 %r.nat to ptr, !dbg !178
  %call13 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), ptr %a.ptr12), !dbg !178
  %r.nat14 = ptrtoint ptr %call13 to i64, !dbg !178
  %call15 = call i64 @CodegenCtx.error(i64 %self11, i64 %r.nat14), !dbg !178
  ret void, !dbg !180

else9:                                            ; preds = %merge
  br label %merge10, !dbg !180

merge10:                                          ; preds = %else9
  %fb16 = load i64, ptr %fb, align 8, !dbg !181
  %call17 = call i64 @ForeignBlockDecl.__field_get_funcs(i64 %fb16), !dbg !181
  %funcs = alloca i64, align 8, !dbg !181
  store i64 %call17, ptr %funcs, align 8, !dbg !181
    #dbg_declare(ptr %funcs, !164, !DIExpression(), !182)
  %call18 = call i64 @List.len(i64 %call17), !dbg !183
  %fcount = alloca i64, align 8, !dbg !183
  store i64 %call18, ptr %fcount, align 8, !dbg !183
    #dbg_declare(ptr %fcount, !165, !DIExpression(), !184)
  %eq19 = icmp eq i64 %call18, 0, !dbg !183
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !183
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !183
  br i1 %cond21, label %then22, label %else23, !dbg !183

then22:                                           ; preds = %merge10
  ret void, !dbg !185

else23:                                           ; preds = %merge10
  br label %merge24, !dbg !185

merge24:                                          ; preds = %else23
  %idx = call i64 @List.__index(i64 %call17, i64 0), !dbg !186
  %first_fn = alloca i64, align 8, !dbg !186
  store i64 %idx, ptr %first_fn, align 8, !dbg !186
    #dbg_declare(ptr %first_fn, !166, !DIExpression(), !187)
  %call25 = call i64 @ForeignFnDecl.__field_get_name(i64 %idx), !dbg !188
  %first_name = alloca i64, align 8, !dbg !188
  store i64 %call25, ptr %first_name, align 8, !dbg !188
    #dbg_declare(ptr %first_name, !167, !DIExpression(), !189)
  %self26 = load i64, ptr %self, align 8, !dbg !188
  %a.ptr27 = inttoptr i64 %self26 to ptr, !dbg !188
  %a.ptr28 = inttoptr i64 %call25 to ptr, !dbg !188
  %call29 = call i1 @CodegenCtx.is_isolated_foreign_fn(ptr %a.ptr27, ptr %a.ptr28), !dbg !188
  %p.nat30 = zext i1 %call29 to i64, !dbg !188
  %cond31 = trunc i64 %p.nat30 to i1, !dbg !188
  br i1 %cond31, label %then32, label %else33, !dbg !188

then32:                                           ; preds = %merge24
  ret void, !dbg !190

else33:                                           ; preds = %merge24
  br label %merge34, !dbg !190

merge34:                                          ; preds = %else33
  %__iso_module_config = load i64, ptr @__iso_module_config, align 8, !dbg !191
  %call35 = call i64 @List.len(i64 %__iso_module_config), !dbg !191
  %div = sdiv i64 %call35, 5, !dbg !191
  %mid = alloca i64, align 8, !dbg !191
  store i64 %div, ptr %mid, align 8, !dbg !191
    #dbg_declare(ptr %mid, !168, !DIExpression(), !192)
  %__iso_module_config36 = load i64, ptr @__iso_module_config, align 8, !dbg !191
  %s.ptr37 = inttoptr i64 %r.nat6 to ptr, !dbg !191
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !191
  %pool = load i64, ptr %field38, align 8, !dbg !191
  %call39 = call i64 @List.push(i64 %__iso_module_config36, i64 %pool), !dbg !191
  %__iso_module_config40 = load i64, ptr @__iso_module_config, align 8, !dbg !191
  %s.ptr41 = inttoptr i64 %r.nat6 to ptr, !dbg !191
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 2, !dbg !191
  %restart = load i64, ptr %field42, align 8, !dbg !191
  %call43 = call i64 @List.push(i64 %__iso_module_config40, i64 %restart), !dbg !191
  %__iso_module_config44 = load i64, ptr @__iso_module_config, align 8, !dbg !191
  %s.ptr45 = inttoptr i64 %r.nat6 to ptr, !dbg !191
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 3, !dbg !191
  %timeout_ms = load i64, ptr %field46, align 8, !dbg !191
  %call47 = call i64 @List.push(i64 %__iso_module_config44, i64 %timeout_ms), !dbg !191
  %__iso_module_config48 = load i64, ptr @__iso_module_config, align 8, !dbg !191
  %s.ptr49 = inttoptr i64 %r.nat6 to ptr, !dbg !191
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 4, !dbg !191
  %max_mem = load i64, ptr %field50, align 8, !dbg !191
  %call51 = call i64 @List.push(i64 %__iso_module_config48, i64 %max_mem), !dbg !191
  %__iso_module_config52 = load i64, ptr @__iso_module_config, align 8, !dbg !191
  %call53 = call i64 @List.push(i64 %__iso_module_config52, i64 %call18), !dbg !191
  %fi = alloca i64, align 8, !dbg !193
  store i64 0, ptr %fi, align 8, !dbg !193
    #dbg_declare(ptr %fi, !169, !DIExpression(), !194)
  br label %while.cond, !dbg !195

while.cond:                                       ; preds = %match.end, %merge34
  %fi54 = load i64, ptr %fi, align 8, !dbg !195
  %lt = icmp slt i64 %fi54, %call18, !dbg !195
  %lt.i64 = zext i1 %lt to i64, !dbg !195
  %cond55 = trunc i64 %lt.i64 to i1, !dbg !195
  br i1 %cond55, label %while.body, label %while.end, !dbg !195

while.body:                                       ; preds = %while.cond
  %fi56 = load i64, ptr %fi, align 8, !dbg !196
  %idx57 = call i64 @List.__index(i64 %call17, i64 %fi56), !dbg !196
  %fd = alloca i64, align 8, !dbg !196
  store i64 %idx57, ptr %fd, align 8, !dbg !196
    #dbg_declare(ptr %fd, !170, !DIExpression(), !197)
  %call58 = call i64 @ForeignFnDecl.__field_get_name(i64 %idx57), !dbg !198
  %fname = alloca i64, align 8, !dbg !198
  store i64 %call58, ptr %fname, align 8, !dbg !198
    #dbg_declare(ptr %fname, !171, !DIExpression(), !199)
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !198
  %call59 = call i64 @List.push(i64 %__iso_fn_names, i64 %call58), !dbg !198
  %__iso_fn_vt = load i64, ptr @__iso_fn_vt, align 8, !dbg !198
  %call60 = call i64 @List.push(i64 %__iso_fn_vt, i64 %div), !dbg !198
  %__iso_fn_vt61 = load i64, ptr @__iso_fn_vt, align 8, !dbg !198
  %fi62 = load i64, ptr %fi, align 8, !dbg !198
  %call63 = call i64 @List.push(i64 %__iso_fn_vt61, i64 %fi62), !dbg !198
  %call64 = call i64 @ForeignFnDecl.__field_get_params(i64 %idx57), !dbg !200
  %params = alloca i64, align 8, !dbg !200
  store i64 %call64, ptr %params, align 8, !dbg !200
    #dbg_declare(ptr %params, !172, !DIExpression(), !201)
  %__iso_fn_argc = load i64, ptr @__iso_fn_argc, align 8, !dbg !200
  %call65 = call i64 @List.len(i64 %call64), !dbg !200
  %call66 = call i64 @List.push(i64 %__iso_fn_argc, i64 %call65), !dbg !200
  %call67 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %idx57), !dbg !202
  %ret = alloca i64, align 8, !dbg !202
  store i64 %call67, ptr %ret, align 8, !dbg !202
    #dbg_declare(ptr %ret, !173, !DIExpression(), !203)
  %has_ret = alloca i64, align 8, !dbg !204
  store i64 0, ptr %has_ret, align 8, !dbg !204
    #dbg_declare(ptr %has_ret, !174, !DIExpression(), !205)
  %match.res = alloca i64, align 8, !dbg !204
  store i64 0, ptr %match.res, align 8, !dbg !204
  %tag = and i64 %call67, 255, !dbg !204
  %tag.val = call i64 @Option.Some(), !dbg !204
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !204
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !204

while.end:                                        ; preds = %while.cond
  ret void, !dbg !206

match.end:                                        ; preds = %match.arm68, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !207
  %__iso_fn_has_ret = load i64, ptr @__iso_fn_has_ret, align 8, !dbg !207
  %has_ret71 = load i64, ptr %has_ret, align 8, !dbg !207
  %call72 = call i64 @List.push(i64 %__iso_fn_has_ret, i64 %has_ret71), !dbg !207
  %fi73 = load i64, ptr %fi, align 8, !dbg !206
  %add = add i64 %fi73, 1, !dbg !206
  store i64 %add, ptr %fi, align 8, !dbg !206
  br label %while.cond, !dbg !206

match.arm:                                        ; preds = %while.body
  %payload = ashr i64 %call67, 8, !dbg !204
  store i64 1, ptr %has_ret, align 8, !dbg !207
  store i64 1, ptr %match.res, align 8, !dbg !207
  br label %match.end, !dbg !207

match.next:                                       ; preds = %while.body
  %tag.val69 = call i64 @Option.None(), !dbg !207
  %match.cmp70 = icmp eq i64 %tag, %tag.val69, !dbg !207
  br i1 %match.cmp70, label %match.arm68, label %match.end, !dbg !207

match.arm68:                                      ; preds = %match.next
  br label %match.end, !dbg !207
}

declare i64 @CodegenCtx.error(i64, i64)

declare i64 @ForeignBlockDecl.__field_get_funcs(i64)

declare i64 @ForeignFnDecl.__field_get_name(i64)

define i1 @CodegenCtx.is_isolated_foreign_fn(ptr %0, ptr %1) !dbg !208 {
entry:
  %self = alloca ptr, align 8, !dbg !206
  store ptr %0, ptr %self, align 8, !dbg !206
  %fname = alloca ptr, align 8, !dbg !206
  store ptr %1, ptr %fname, align 8, !dbg !206
  call void @__cgi_ensure_init(), !dbg !206
  %i = alloca i64, align 8, !dbg !211
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !211
  %call = call i64 @List.len(i64 %__iso_fn_names), !dbg !211
  store i64 %call, ptr %i, align 8, !dbg !211
    #dbg_declare(ptr %i, !210, !DIExpression(), !212)
  br label %while.cond, !dbg !213

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !213
  %gt = icmp sgt i64 %i1, 0, !dbg !213
  %gt.i64 = zext i1 %gt to i64, !dbg !213
  %cond = trunc i64 %gt.i64 to i1, !dbg !213
  br i1 %cond, label %while.body, label %while.end, !dbg !213

while.body:                                       ; preds = %while.cond
  %i2 = load i64, ptr %i, align 8, !dbg !214
  %sub = sub i64 %i2, 1, !dbg !214
  store i64 %sub, ptr %i, align 8, !dbg !214
  %__iso_fn_names3 = load i64, ptr @__iso_fn_names, align 8, !dbg !214
  %i4 = load i64, ptr %i, align 8, !dbg !214
  %idx = call i64 @List.__index(i64 %__iso_fn_names3, i64 %i4), !dbg !214
  %fname5 = load ptr, ptr %fname, align 8, !dbg !214
  %v.i64 = ptrtoint ptr %fname5 to i64, !dbg !214
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !214
  %a.ptr6 = inttoptr i64 %v.i64 to ptr, !dbg !214
  %call7 = call i1 @__cgi_str_eq(ptr %a.ptr, ptr %a.ptr6), !dbg !214
  %p.nat = zext i1 %call7 to i64, !dbg !214
  %cond8 = trunc i64 %p.nat to i1, !dbg !214
  br i1 %cond8, label %then, label %else, !dbg !214

while.end:                                        ; preds = %while.cond
  ret i1 false, !dbg !215

then:                                             ; preds = %while.body
  ret i1 true, !dbg !216

else:                                             ; preds = %while.body
  br label %merge, !dbg !216

merge:                                            ; preds = %else
  br label %while.cond, !dbg !216
}

declare i64 @List.push(i64, i64)

declare i64 @ForeignFnDecl.__field_get_params(i64)

declare i64 @ForeignFnDecl.__field_get_ret_type(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

define i64 @CodegenCtx.lookup_isolated_module_id(ptr %0, ptr %1) !dbg !217 {
entry:
  %self = alloca ptr, align 8, !dbg !215
  store ptr %0, ptr %self, align 8, !dbg !215
  %fname = alloca ptr, align 8, !dbg !215
  store ptr %1, ptr %fname, align 8, !dbg !215
  call void @__cgi_ensure_init(), !dbg !215
  %i = alloca i64, align 8, !dbg !220
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !220
  %call = call i64 @List.len(i64 %__iso_fn_names), !dbg !220
  store i64 %call, ptr %i, align 8, !dbg !220
    #dbg_declare(ptr %i, !219, !DIExpression(), !221)
  br label %while.cond, !dbg !222

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !222
  %gt = icmp sgt i64 %i1, 0, !dbg !222
  %gt.i64 = zext i1 %gt to i64, !dbg !222
  %cond = trunc i64 %gt.i64 to i1, !dbg !222
  br i1 %cond, label %while.body, label %while.end, !dbg !222

while.body:                                       ; preds = %while.cond
  %i2 = load i64, ptr %i, align 8, !dbg !223
  %sub = sub i64 %i2, 1, !dbg !223
  store i64 %sub, ptr %i, align 8, !dbg !223
  %__iso_fn_names3 = load i64, ptr @__iso_fn_names, align 8, !dbg !223
  %i4 = load i64, ptr %i, align 8, !dbg !223
  %idx = call i64 @List.__index(i64 %__iso_fn_names3, i64 %i4), !dbg !223
  %fname5 = load ptr, ptr %fname, align 8, !dbg !223
  %v.i64 = ptrtoint ptr %fname5 to i64, !dbg !223
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !223
  %a.ptr6 = inttoptr i64 %v.i64 to ptr, !dbg !223
  %call7 = call i1 @__cgi_str_eq(ptr %a.ptr, ptr %a.ptr6), !dbg !223
  %p.nat = zext i1 %call7 to i64, !dbg !223
  %cond8 = trunc i64 %p.nat to i1, !dbg !223
  br i1 %cond8, label %then, label %else, !dbg !223

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !224

then:                                             ; preds = %while.body
  %__iso_fn_vt = load i64, ptr @__iso_fn_vt, align 8, !dbg !225
  %i9 = load i64, ptr %i, align 8, !dbg !225
  %mul = mul i64 %i9, 2, !dbg !225
  %idx10 = call i64 @List.__index(i64 %__iso_fn_vt, i64 %mul), !dbg !225
  ret i64 %idx10, !dbg !225

else:                                             ; preds = %while.body
  br label %merge, !dbg !225

merge:                                            ; preds = %else
  br label %while.cond, !dbg !225
}

define i64 @CodegenCtx.lookup_isolated_fn_id(ptr %0, ptr %1) !dbg !226 {
entry:
  %self = alloca ptr, align 8, !dbg !224
  store ptr %0, ptr %self, align 8, !dbg !224
  %fname = alloca ptr, align 8, !dbg !224
  store ptr %1, ptr %fname, align 8, !dbg !224
  call void @__cgi_ensure_init(), !dbg !224
  %i = alloca i64, align 8, !dbg !229
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !229
  %call = call i64 @List.len(i64 %__iso_fn_names), !dbg !229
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
  %__iso_fn_names3 = load i64, ptr @__iso_fn_names, align 8, !dbg !232
  %i4 = load i64, ptr %i, align 8, !dbg !232
  %idx = call i64 @List.__index(i64 %__iso_fn_names3, i64 %i4), !dbg !232
  %fname5 = load ptr, ptr %fname, align 8, !dbg !232
  %v.i64 = ptrtoint ptr %fname5 to i64, !dbg !232
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !232
  %a.ptr6 = inttoptr i64 %v.i64 to ptr, !dbg !232
  %call7 = call i1 @__cgi_str_eq(ptr %a.ptr, ptr %a.ptr6), !dbg !232
  %p.nat = zext i1 %call7 to i64, !dbg !232
  %cond8 = trunc i64 %p.nat to i1, !dbg !232
  br i1 %cond8, label %then, label %else, !dbg !232

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !233

then:                                             ; preds = %while.body
  %__iso_fn_vt = load i64, ptr @__iso_fn_vt, align 8, !dbg !234
  %i9 = load i64, ptr %i, align 8, !dbg !234
  %mul = mul i64 %i9, 2, !dbg !234
  %add = add i64 %mul, 1, !dbg !234
  %idx10 = call i64 @List.__index(i64 %__iso_fn_vt, i64 %add), !dbg !234
  ret i64 %idx10, !dbg !234

else:                                             ; preds = %while.body
  br label %merge, !dbg !234

merge:                                            ; preds = %else
  br label %while.cond, !dbg !234
}

define i64 @CodegenCtx.isolated_module_count(ptr %0) !dbg !235 {
entry:
  %self = alloca ptr, align 8, !dbg !233
  store ptr %0, ptr %self, align 8, !dbg !233
  call void @__cgi_ensure_init(), !dbg !233
  %__iso_module_config = load i64, ptr @__iso_module_config, align 8, !dbg !236
  %call = call i64 @List.len(i64 %__iso_module_config), !dbg !236
  %div = sdiv i64 %call, 5, !dbg !236
  ret i64 %div, !dbg !236
}

define void @reset_isolated_registry() !dbg !237 {
entry:
  %call = call i64 @List.new(), !dbg !238
  store i64 %call, ptr @__iso_fn_names, align 8, !dbg !238
  %call1 = call i64 @List.new(), !dbg !239
  store i64 %call1, ptr @__iso_fn_vt, align 8, !dbg !239
  %call2 = call i64 @List.new(), !dbg !240
  store i64 %call2, ptr @__iso_module_config, align 8, !dbg !240
  %call3 = call i64 @List.new(), !dbg !241
  store i64 %call3, ptr @__iso_fn_argc, align 8, !dbg !241
  %call4 = call i64 @List.new(), !dbg !242
  store i64 %call4, ptr @__iso_fn_has_ret, align 8, !dbg !242
  store i64 1, ptr @__CGI_ISO_INITED, align 8, !dbg !243
  ret void, !dbg !243
}

define void @pre_register_isolated_foreign_blocks(ptr %0, ptr %1) !dbg !244 {
entry:
  %ctx = alloca ptr, align 8, !dbg !243
  store ptr %0, ptr %ctx, align 8, !dbg !243
  %decls = alloca ptr, align 8, !dbg !243
  store ptr %1, ptr %decls, align 8, !dbg !243
  %decls1 = load i64, ptr %decls, align 8, !dbg !248
  %call = call i64 @List.len(i64 %decls1), !dbg !248
  %n = alloca i64, align 8, !dbg !248
  store i64 %call, ptr %n, align 8, !dbg !248
    #dbg_declare(ptr %n, !246, !DIExpression(), !249)
  %i = alloca i64, align 8, !dbg !250
  store i64 0, ptr %i, align 8, !dbg !250
  br label %for.cond, !dbg !250

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !250
  %cmp = icmp slt i64 %i2, %call, !dbg !250
  br i1 %cmp, label %for.body, label %for.end, !dbg !250

for.body:                                         ; preds = %for.cond
  %decls3 = load i64, ptr %decls, align 8, !dbg !251
  %i4 = load i64, ptr %i, align 8, !dbg !251
  %idx = call i64 @List.__index(i64 %decls3, i64 %i4), !dbg !251
  %decl = alloca i64, align 8, !dbg !251
  store i64 %idx, ptr %decl, align 8, !dbg !251
    #dbg_declare(ptr %decl, !247, !DIExpression(), !252)
  %match.res = alloca i64, align 8, !dbg !251
  store i64 0, ptr %match.res, align 8, !dbg !251
  %is.null = icmp eq i64 %idx, 0, !dbg !251
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !251

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !251
  %i.next = add i64 %i.cur, 1, !dbg !251
  store i64 %i.next, ptr %i, align 8, !dbg !251
  br label %for.cond, !dbg !251

for.end:                                          ; preds = %for.cond
  ret void, !dbg !251

tag.gep:                                          ; preds = %for.body
  %subj.ptr = inttoptr i64 %idx to ptr, !dbg !251
  %tag.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr, i32 0, i32 0, !dbg !251
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !251
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !251
  br label %tag.done, !dbg !251

tag.null:                                         ; preds = %for.body
  %tag.mask = and i64 %idx, 255, !dbg !251
  br label %tag.done, !dbg !251

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !251
  %ctor.ptr = call ptr @Decl.ForeignBlock(), !dbg !251
  %ctag.ptr = getelementptr inbounds nuw %Decl, ptr %ctor.ptr, i32 0, i32 0, !dbg !251
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !251
  %ctag = zext i8 %ctag.i8 to i64, !dbg !251
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !251
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !251

match.end:                                        ; preds = %match.arm7, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !251
  br label %for.inc, !dbg !251

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %idx to ptr, !dbg !251
  %pay.ptr = getelementptr inbounds nuw %Decl, ptr %subj.ptr2, i32 0, i32 1, !dbg !251
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !251
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !251
  %a.ptr = inttoptr i64 %ctx5 to ptr, !dbg !251
  %a.ptr6 = inttoptr i64 %payload to ptr, !dbg !251
  call void @CodegenCtx.register_isolated_foreign_block(ptr %a.ptr, ptr %a.ptr6), !dbg !251
  store i64 0, ptr %match.res, align 8, !dbg !251
  br label %match.end, !dbg !251

match.next:                                       ; preds = %tag.done
  br label %match.arm7, !dbg !251

match.arm7:                                       ; preds = %match.next
  br label %match.end, !dbg !251
}

declare i64 @Decl.ForeignBlock()

define internal i1 @__cgi_type_supported(ptr %0) !dbg !253 {
entry:
  %te = alloca ptr, align 8, !dbg !251
  store ptr %0, ptr %te, align 8, !dbg !251
  %te1 = load ptr, ptr %te, align 8, !dbg !251
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !251
  %match.res = alloca i64, align 8, !dbg !251
  store i64 0, ptr %match.res, align 8, !dbg !251
  %is.null = icmp eq i64 %v.i64, 0, !dbg !251
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !251

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !251
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !251
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !251
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !251
  br label %tag.done, !dbg !251

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !251
  br label %tag.done, !dbg !251

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !251
  %ctor.ptr = call ptr @TypeExpr.RawPtr(), !dbg !251
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !251
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !251
  %ctag = zext i8 %ctag.i8 to i64, !dbg !251
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !251
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !251

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !256
  ret i1 false, !dbg !257

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !251
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !251
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !251
  ret i1 true, !dbg !258

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @TypeExpr.Named(), !dbg !258
  %ctag.ptr4 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !258
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !258
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !258
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !258
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !258

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !258
  %pay.ptr10 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr29, i32 0, i32 1, !dbg !258
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !258
  %xm.ptr = inttoptr i64 %payload11 to ptr, !dbg !259
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !259
  %nm = alloca i64, align 8, !dbg !259
  store i64 %fget, ptr %nm, align 8, !dbg !259
    #dbg_declare(ptr %nm, !255, !DIExpression(), !260)
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !259
  %call = call i1 @__cgi_str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !259
  %p.nat = zext i1 %call to i64, !dbg !259
  %cond = trunc i64 %p.nat to i1, !dbg !259
  br i1 %cond, label %then, label %else, !dbg !259

match.next8:                                      ; preds = %match.next
  br label %match.arm82, !dbg !261

then:                                             ; preds = %match.arm2
  ret i1 true, !dbg !262

else:                                             ; preds = %match.arm2
  br label %merge, !dbg !262

merge:                                            ; preds = %else
  %a.ptr12 = inttoptr i64 %fget to ptr, !dbg !262
  %call13 = call i1 @__cgi_str_eq(ptr %a.ptr12, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !262
  %p.nat14 = zext i1 %call13 to i64, !dbg !262
  %cond15 = trunc i64 %p.nat14 to i1, !dbg !262
  br i1 %cond15, label %then16, label %else17, !dbg !262

then16:                                           ; preds = %merge
  ret i1 true, !dbg !263

else17:                                           ; preds = %merge
  br label %merge18, !dbg !263

merge18:                                          ; preds = %else17
  %a.ptr19 = inttoptr i64 %fget to ptr, !dbg !263
  %call20 = call i1 @__cgi_str_eq(ptr %a.ptr19, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !263
  %p.nat21 = zext i1 %call20 to i64, !dbg !263
  %cond22 = trunc i64 %p.nat21 to i1, !dbg !263
  br i1 %cond22, label %then23, label %else24, !dbg !263

then23:                                           ; preds = %merge18
  ret i1 true, !dbg !264

else24:                                           ; preds = %merge18
  br label %merge25, !dbg !264

merge25:                                          ; preds = %else24
  %a.ptr26 = inttoptr i64 %fget to ptr, !dbg !264
  %call27 = call i1 @__cgi_str_eq(ptr %a.ptr26, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !264
  %p.nat28 = zext i1 %call27 to i64, !dbg !264
  %cond29 = trunc i64 %p.nat28 to i1, !dbg !264
  br i1 %cond29, label %then30, label %else31, !dbg !264

then30:                                           ; preds = %merge25
  ret i1 true, !dbg !265

else31:                                           ; preds = %merge25
  br label %merge32, !dbg !265

merge32:                                          ; preds = %else31
  %a.ptr33 = inttoptr i64 %fget to ptr, !dbg !265
  %call34 = call i1 @__cgi_str_eq(ptr %a.ptr33, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !265
  %p.nat35 = zext i1 %call34 to i64, !dbg !265
  %cond36 = trunc i64 %p.nat35 to i1, !dbg !265
  br i1 %cond36, label %then37, label %else38, !dbg !265

then37:                                           ; preds = %merge32
  ret i1 true, !dbg !266

else38:                                           ; preds = %merge32
  br label %merge39, !dbg !266

merge39:                                          ; preds = %else38
  %a.ptr40 = inttoptr i64 %fget to ptr, !dbg !266
  %call41 = call i1 @__cgi_str_eq(ptr %a.ptr40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !266
  %p.nat42 = zext i1 %call41 to i64, !dbg !266
  %cond43 = trunc i64 %p.nat42 to i1, !dbg !266
  br i1 %cond43, label %then44, label %else45, !dbg !266

then44:                                           ; preds = %merge39
  ret i1 true, !dbg !267

else45:                                           ; preds = %merge39
  br label %merge46, !dbg !267

merge46:                                          ; preds = %else45
  %a.ptr47 = inttoptr i64 %fget to ptr, !dbg !267
  %call48 = call i1 @__cgi_str_eq(ptr %a.ptr47, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !267
  %p.nat49 = zext i1 %call48 to i64, !dbg !267
  %cond50 = trunc i64 %p.nat49 to i1, !dbg !267
  br i1 %cond50, label %then51, label %else52, !dbg !267

then51:                                           ; preds = %merge46
  ret i1 true, !dbg !268

else52:                                           ; preds = %merge46
  br label %merge53, !dbg !268

merge53:                                          ; preds = %else52
  %a.ptr54 = inttoptr i64 %fget to ptr, !dbg !268
  %call55 = call i1 @__cgi_str_eq(ptr %a.ptr54, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !268
  %p.nat56 = zext i1 %call55 to i64, !dbg !268
  %cond57 = trunc i64 %p.nat56 to i1, !dbg !268
  br i1 %cond57, label %then58, label %else59, !dbg !268

then58:                                           ; preds = %merge53
  ret i1 true, !dbg !269

else59:                                           ; preds = %merge53
  br label %merge60, !dbg !269

merge60:                                          ; preds = %else59
  %a.ptr61 = inttoptr i64 %fget to ptr, !dbg !269
  %call62 = call i1 @__cgi_str_eq(ptr %a.ptr61, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !269
  %p.nat63 = zext i1 %call62 to i64, !dbg !269
  %cond64 = trunc i64 %p.nat63 to i1, !dbg !269
  br i1 %cond64, label %then65, label %else66, !dbg !269

then65:                                           ; preds = %merge60
  ret i1 true, !dbg !270

else66:                                           ; preds = %merge60
  br label %merge67, !dbg !270

merge67:                                          ; preds = %else66
  %a.ptr68 = inttoptr i64 %fget to ptr, !dbg !270
  %call69 = call i1 @__cgi_str_eq(ptr %a.ptr68, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !270
  %p.nat70 = zext i1 %call69 to i64, !dbg !270
  %cond71 = trunc i64 %p.nat70 to i1, !dbg !270
  br i1 %cond71, label %then72, label %else73, !dbg !270

then72:                                           ; preds = %merge67
  ret i1 true, !dbg !271

else73:                                           ; preds = %merge67
  br label %merge74, !dbg !271

merge74:                                          ; preds = %else73
  %a.ptr75 = inttoptr i64 %fget to ptr, !dbg !271
  %call76 = call i1 @__cgi_str_eq(ptr %a.ptr75, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !271
  %p.nat77 = zext i1 %call76 to i64, !dbg !271
  %cond78 = trunc i64 %p.nat77 to i1, !dbg !271
  br i1 %cond78, label %then79, label %else80, !dbg !271

then79:                                           ; preds = %merge74
  ret i1 true, !dbg !272

else80:                                           ; preds = %merge74
  br label %merge81, !dbg !272

merge81:                                          ; preds = %else80
  ret i1 false, !dbg !261

match.arm82:                                      ; preds = %match.next8
  ret i1 false, !dbg !256
}

declare i64 @TypeExpr.RawPtr()

declare ptr @TypeExpr.Named(i64)

declare i64 @NamedTypeExpr.__field_get_name(i64)

define internal ptr @__cgi_type_name_for_diag(ptr %0) !dbg !273 {
entry:
  %te = alloca ptr, align 8, !dbg !257
  store ptr %0, ptr %te, align 8, !dbg !257
  %te1 = load ptr, ptr %te, align 8, !dbg !257
  %v.i64 = ptrtoint ptr %te1 to i64, !dbg !257
  %match.res = alloca i64, align 8, !dbg !257
  store i64 0, ptr %match.res, align 8, !dbg !257
  %is.null = icmp eq i64 %v.i64, 0, !dbg !257
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !257

tag.gep:                                          ; preds = %entry
  %subj.ptr = inttoptr i64 %v.i64 to ptr, !dbg !257
  %tag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr, i32 0, i32 0, !dbg !257
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !257
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !257
  br label %tag.done, !dbg !257

tag.null:                                         ; preds = %entry
  %tag.mask = and i64 %v.i64, 255, !dbg !257
  br label %tag.done, !dbg !257

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !257
  %ctor.ptr = call ptr @TypeExpr.Named(), !dbg !257
  %ctag.ptr = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr, i32 0, i32 0, !dbg !257
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !257
  %ctag = zext i8 %ctag.i8 to i64, !dbg !257
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !257
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !257

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !274
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !275

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %v.i64 to ptr, !dbg !257
  %pay.ptr = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr2, i32 0, i32 1, !dbg !257
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !257
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !276
  %fget = call i64 @NamedTypeExpr.__field_get_name(ptr %xm.ptr), !dbg !276
  %ret.ptr = inttoptr i64 %fget to ptr, !dbg !276
  ret ptr %ret.ptr, !dbg !276

match.next:                                       ; preds = %tag.done
  %ctor.ptr3 = call ptr @TypeExpr.RawPtr(), !dbg !276
  %ctag.ptr4 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr3, i32 0, i32 0, !dbg !276
  %ctag.i85 = load i8, ptr %ctag.ptr4, align 1, !dbg !276
  %ctag6 = zext i8 %ctag.i85 to i64, !dbg !276
  %match.cmp7 = icmp eq i64 %tag, %ctag6, !dbg !276
  br i1 %match.cmp7, label %match.arm2, label %match.next8, !dbg !276

match.arm2:                                       ; preds = %match.next
  %subj.ptr29 = inttoptr i64 %v.i64 to ptr, !dbg !276
  %pay.ptr10 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr29, i32 0, i32 1, !dbg !276
  %payload11 = load i64, ptr %pay.ptr10, align 8, !dbg !276
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !277

match.next8:                                      ; preds = %match.next
  %ctor.ptr13 = call ptr @TypeExpr.Ref(), !dbg !277
  %ctag.ptr14 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr13, i32 0, i32 0, !dbg !277
  %ctag.i815 = load i8, ptr %ctag.ptr14, align 1, !dbg !277
  %ctag16 = zext i8 %ctag.i815 to i64, !dbg !277
  %match.cmp17 = icmp eq i64 %tag, %ctag16, !dbg !277
  br i1 %match.cmp17, label %match.arm12, label %match.next18, !dbg !277

match.arm12:                                      ; preds = %match.next8
  %subj.ptr219 = inttoptr i64 %v.i64 to ptr, !dbg !277
  %pay.ptr20 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr219, i32 0, i32 1, !dbg !277
  %payload21 = load i64, ptr %pay.ptr20, align 8, !dbg !277
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !278

match.next18:                                     ; preds = %match.next8
  %ctor.ptr23 = call ptr @TypeExpr.Slice(), !dbg !278
  %ctag.ptr24 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr23, i32 0, i32 0, !dbg !278
  %ctag.i825 = load i8, ptr %ctag.ptr24, align 1, !dbg !278
  %ctag26 = zext i8 %ctag.i825 to i64, !dbg !278
  %match.cmp27 = icmp eq i64 %tag, %ctag26, !dbg !278
  br i1 %match.cmp27, label %match.arm22, label %match.next28, !dbg !278

match.arm22:                                      ; preds = %match.next18
  %subj.ptr229 = inttoptr i64 %v.i64 to ptr, !dbg !278
  %pay.ptr30 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr229, i32 0, i32 1, !dbg !278
  %payload31 = load i64, ptr %pay.ptr30, align 8, !dbg !278
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !279

match.next28:                                     ; preds = %match.next18
  %ctor.ptr33 = call ptr @TypeExpr.Array(), !dbg !279
  %ctag.ptr34 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr33, i32 0, i32 0, !dbg !279
  %ctag.i835 = load i8, ptr %ctag.ptr34, align 1, !dbg !279
  %ctag36 = zext i8 %ctag.i835 to i64, !dbg !279
  %match.cmp37 = icmp eq i64 %tag, %ctag36, !dbg !279
  br i1 %match.cmp37, label %match.arm32, label %match.next38, !dbg !279

match.arm32:                                      ; preds = %match.next28
  %subj.ptr239 = inttoptr i64 %v.i64 to ptr, !dbg !279
  %pay.ptr40 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr239, i32 0, i32 1, !dbg !279
  %payload41 = load i64, ptr %pay.ptr40, align 8, !dbg !279
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !280

match.next38:                                     ; preds = %match.next28
  %ctor.ptr43 = call ptr @TypeExpr.Generic(), !dbg !280
  %ctag.ptr44 = getelementptr inbounds nuw %TypeExpr, ptr %ctor.ptr43, i32 0, i32 0, !dbg !280
  %ctag.i845 = load i8, ptr %ctag.ptr44, align 1, !dbg !280
  %ctag46 = zext i8 %ctag.i845 to i64, !dbg !280
  %match.cmp47 = icmp eq i64 %tag, %ctag46, !dbg !280
  br i1 %match.cmp47, label %match.arm42, label %match.next48, !dbg !280

match.arm42:                                      ; preds = %match.next38
  %subj.ptr249 = inttoptr i64 %v.i64 to ptr, !dbg !280
  %pay.ptr50 = getelementptr inbounds nuw %TypeExpr, ptr %subj.ptr249, i32 0, i32 1, !dbg !280
  %payload51 = load i64, ptr %pay.ptr50, align 8, !dbg !280
  %xm.ptr52 = inttoptr i64 %payload51 to ptr, !dbg !281
  %fget53 = call i64 @GenericTypeExpr.__field_get_name(ptr %xm.ptr52), !dbg !281
  %ret.ptr54 = inttoptr i64 %fget53 to ptr, !dbg !281
  ret ptr %ret.ptr54, !dbg !281

match.next48:                                     ; preds = %match.next38
  br label %match.arm55, !dbg !281

match.arm55:                                      ; preds = %match.next48
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !274
}

declare ptr @TypeExpr.Ref(i64)

declare ptr @TypeExpr.Slice(i64)

declare ptr @TypeExpr.Array(i64)

declare ptr @TypeExpr.Generic(i64)

declare i64 @GenericTypeExpr.__field_get_name(i64)

define internal i64 @__cgi_get_dispatch_fn(ptr %0) !dbg !282 {
entry:
  %ctx = alloca ptr, align 8, !dbg !275
  store ptr %0, ptr %ctx, align 8, !dbg !275
  %name = alloca i64, align 8, !dbg !288
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !288
    #dbg_declare(ptr %name, !284, !DIExpression(), !289)
  %fn_val = alloca i64, align 8, !dbg !290
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !290
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !290
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !290
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !290
  store i64 %call, ptr %fn_val, align 8, !dbg !290
    #dbg_declare(ptr %fn_val, !285, !DIExpression(), !291)
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !290
  %ne = icmp ne i64 %fn_val2, 0, !dbg !290
  %ne.i64 = zext i1 %ne to i64, !dbg !290
  %cond = trunc i64 %ne.i64 to i1, !dbg !290
  br i1 %cond, label %then, label %else, !dbg !290

then:                                             ; preds = %entry
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !292
  ret i64 %fn_val3, !dbg !292

else:                                             ; preds = %entry
  br label %merge, !dbg !292

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !293
  %call4 = call i64 @List.new(), !dbg !293
  store i64 %call4, ptr %params, align 8, !dbg !293
    #dbg_declare(ptr %params, !286, !DIExpression(), !294)
  %params5 = load i64, ptr %params, align 8, !dbg !293
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !293
  %xm.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !293
  %fget8 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr7), !dbg !293
  %call9 = call i64 @List.push(i64 %params5, i64 %fget8), !dbg !293
  %params10 = load i64, ptr %params, align 8, !dbg !293
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !293
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !293
  %fget13 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr12), !dbg !293
  %call14 = call i64 @List.push(i64 %params10, i64 %fget13), !dbg !293
  %params15 = load i64, ptr %params, align 8, !dbg !293
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !293
  %xm.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !293
  %fget18 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr17), !dbg !293
  %call19 = call i64 @List.push(i64 %params15, i64 %fget18), !dbg !293
  %params20 = load i64, ptr %params, align 8, !dbg !293
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !293
  %xm.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !293
  %fget23 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr22), !dbg !293
  %call24 = call i64 @List.push(i64 %params20, i64 %fget23), !dbg !293
  %params25 = load i64, ptr %params, align 8, !dbg !293
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !293
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !293
  %fget28 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr27), !dbg !293
  %call29 = call i64 @List.push(i64 %params25, i64 %fget28), !dbg !293
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !295
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !295
  %fget32 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr31), !dbg !295
  %params33 = load i64, ptr %params, align 8, !dbg !295
  %call34 = call i64 @vela_make_fn_type_typed(i64 %fget32, i64 %params33, i64 0), !dbg !295
  %ty = alloca i64, align 8, !dbg !295
  store i64 %call34, ptr %ty, align 8, !dbg !295
    #dbg_declare(ptr %ty, !287, !DIExpression(), !296)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !297
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !297
  %fget37 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr36), !dbg !297
  %call38 = call i64 @LLVMAddFunction(i64 %fget37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr), i64 %call34), !dbg !297
  ret i64 %call38, !dbg !297
}

declare i64 @CodegenCtx.__field_get_module(i64)

declare i64 @CodegenCtx.__field_get_ty_i64(i64)

define internal i64 @__cgi_get_dispatch_fn_ty(ptr %0) !dbg !298 {
entry:
  %ctx = alloca ptr, align 8, !dbg !297
  store ptr %0, ptr %ctx, align 8, !dbg !297
  %params = alloca i64, align 8, !dbg !301
  %call = call i64 @List.new(), !dbg !301
  store i64 %call, ptr %params, align 8, !dbg !301
    #dbg_declare(ptr %params, !300, !DIExpression(), !302)
  %params1 = load i64, ptr %params, align 8, !dbg !301
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !301
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !301
  %fget = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr), !dbg !301
  %call3 = call i64 @List.push(i64 %params1, i64 %fget), !dbg !301
  %params4 = load i64, ptr %params, align 8, !dbg !301
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !301
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !301
  %fget7 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr6), !dbg !301
  %call8 = call i64 @List.push(i64 %params4, i64 %fget7), !dbg !301
  %params9 = load i64, ptr %params, align 8, !dbg !301
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !301
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !301
  %fget12 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr11), !dbg !301
  %call13 = call i64 @List.push(i64 %params9, i64 %fget12), !dbg !301
  %params14 = load i64, ptr %params, align 8, !dbg !301
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !301
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !301
  %fget17 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr16), !dbg !301
  %call18 = call i64 @List.push(i64 %params14, i64 %fget17), !dbg !301
  %params19 = load i64, ptr %params, align 8, !dbg !301
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !301
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !301
  %fget22 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr21), !dbg !301
  %call23 = call i64 @List.push(i64 %params19, i64 %fget22), !dbg !301
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !303
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !303
  %fget26 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr25), !dbg !303
  %params27 = load i64, ptr %params, align 8, !dbg !303
  %call28 = call i64 @vela_make_fn_type_typed(i64 %fget26, i64 %params27, i64 0), !dbg !303
  ret i64 %call28, !dbg !303
}

define internal i64 @__cgi_get_pack_fn(ptr %0) !dbg !304 {
entry:
  %ctx = alloca ptr, align 8, !dbg !303
  store ptr %0, ptr %ctx, align 8, !dbg !303
  %name = alloca i64, align 8, !dbg !310
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !310
    #dbg_declare(ptr %name, !306, !DIExpression(), !311)
  %fn_val = alloca i64, align 8, !dbg !312
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !312
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !312
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !312
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !312
  store i64 %call, ptr %fn_val, align 8, !dbg !312
    #dbg_declare(ptr %fn_val, !307, !DIExpression(), !313)
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !312
  %ne = icmp ne i64 %fn_val2, 0, !dbg !312
  %ne.i64 = zext i1 %ne to i64, !dbg !312
  %cond = trunc i64 %ne.i64 to i1, !dbg !312
  br i1 %cond, label %then, label %else, !dbg !312

then:                                             ; preds = %entry
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !314
  ret i64 %fn_val3, !dbg !314

else:                                             ; preds = %entry
  br label %merge, !dbg !314

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !315
  %call4 = call i64 @List.new(), !dbg !315
  store i64 %call4, ptr %params, align 8, !dbg !315
    #dbg_declare(ptr %params, !308, !DIExpression(), !316)
  %params5 = load i64, ptr %params, align 8, !dbg !315
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !315
  %fget8 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr7), !dbg !315
  %call9 = call i64 @List.push(i64 %params5, i64 %fget8), !dbg !315
  %params10 = load i64, ptr %params, align 8, !dbg !315
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !315
  %fget13 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr12), !dbg !315
  %call14 = call i64 @List.push(i64 %params10, i64 %fget13), !dbg !315
  %params15 = load i64, ptr %params, align 8, !dbg !315
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !315
  %fget18 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr17), !dbg !315
  %call19 = call i64 @List.push(i64 %params15, i64 %fget18), !dbg !315
  %params20 = load i64, ptr %params, align 8, !dbg !315
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !315
  %xm.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !315
  %fget23 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr22), !dbg !315
  %call24 = call i64 @List.push(i64 %params20, i64 %fget23), !dbg !315
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !317
  %xm.ptr26 = inttoptr i64 %ctx25 to ptr, !dbg !317
  %fget27 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr26), !dbg !317
  %params28 = load i64, ptr %params, align 8, !dbg !317
  %call29 = call i64 @vela_make_fn_type_typed(i64 %fget27, i64 %params28, i64 0), !dbg !317
  %ty = alloca i64, align 8, !dbg !317
  store i64 %call29, ptr %ty, align 8, !dbg !317
    #dbg_declare(ptr %ty, !309, !DIExpression(), !318)
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !319
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !319
  %fget32 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr31), !dbg !319
  %call33 = call i64 @LLVMAddFunction(i64 %fget32, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), i64 %call29), !dbg !319
  ret i64 %call33, !dbg !319
}

declare i64 @CodegenCtx.__field_get_ty_void(i64)

define internal i64 @__cgi_get_pack_fn_ty(ptr %0) !dbg !320 {
entry:
  %ctx = alloca ptr, align 8, !dbg !319
  store ptr %0, ptr %ctx, align 8, !dbg !319
  %params = alloca i64, align 8, !dbg !323
  %call = call i64 @List.new(), !dbg !323
  store i64 %call, ptr %params, align 8, !dbg !323
    #dbg_declare(ptr %params, !322, !DIExpression(), !324)
  %params1 = load i64, ptr %params, align 8, !dbg !323
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !323
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !323
  %fget = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr), !dbg !323
  %call3 = call i64 @List.push(i64 %params1, i64 %fget), !dbg !323
  %params4 = load i64, ptr %params, align 8, !dbg !323
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !323
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !323
  %fget7 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr6), !dbg !323
  %call8 = call i64 @List.push(i64 %params4, i64 %fget7), !dbg !323
  %params9 = load i64, ptr %params, align 8, !dbg !323
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !323
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !323
  %fget12 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr11), !dbg !323
  %call13 = call i64 @List.push(i64 %params9, i64 %fget12), !dbg !323
  %params14 = load i64, ptr %params, align 8, !dbg !323
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !323
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !323
  %fget17 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr16), !dbg !323
  %call18 = call i64 @List.push(i64 %params14, i64 %fget17), !dbg !323
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !325
  %xm.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !325
  %fget21 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr20), !dbg !325
  %params22 = load i64, ptr %params, align 8, !dbg !325
  %call23 = call i64 @vela_make_fn_type_typed(i64 %fget21, i64 %params22, i64 0), !dbg !325
  ret i64 %call23, !dbg !325
}

define internal i64 @__cgi_get_register_fn(ptr %0) !dbg !326 {
entry:
  %ctx = alloca ptr, align 8, !dbg !325
  store ptr %0, ptr %ctx, align 8, !dbg !325
  %name = alloca i64, align 8, !dbg !332
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !332
    #dbg_declare(ptr %name, !328, !DIExpression(), !333)
  %fn_val = alloca i64, align 8, !dbg !334
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !334
  %xm.ptr = inttoptr i64 %ctx1 to ptr, !dbg !334
  %fget = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr), !dbg !334
  %call = call i64 @LLVMGetNamedFunction(i64 %fget, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr)), !dbg !334
  store i64 %call, ptr %fn_val, align 8, !dbg !334
    #dbg_declare(ptr %fn_val, !329, !DIExpression(), !335)
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !334
  %ne = icmp ne i64 %fn_val2, 0, !dbg !334
  %ne.i64 = zext i1 %ne to i64, !dbg !334
  %cond = trunc i64 %ne.i64 to i1, !dbg !334
  br i1 %cond, label %then, label %else, !dbg !334

then:                                             ; preds = %entry
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !336
  ret i64 %fn_val3, !dbg !336

else:                                             ; preds = %entry
  br label %merge, !dbg !336

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !337
  %call4 = call i64 @List.new(), !dbg !337
  store i64 %call4, ptr %params, align 8, !dbg !337
    #dbg_declare(ptr %params, !330, !DIExpression(), !338)
  %params5 = load i64, ptr %params, align 8, !dbg !337
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !337
  %xm.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !337
  %fget8 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr7), !dbg !337
  %call9 = call i64 @List.push(i64 %params5, i64 %fget8), !dbg !337
  %params10 = load i64, ptr %params, align 8, !dbg !337
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !337
  %xm.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !337
  %fget13 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr12), !dbg !337
  %call14 = call i64 @List.push(i64 %params10, i64 %fget13), !dbg !337
  %params15 = load i64, ptr %params, align 8, !dbg !337
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !337
  %xm.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !337
  %fget18 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr17), !dbg !337
  %call19 = call i64 @List.push(i64 %params15, i64 %fget18), !dbg !337
  %params20 = load i64, ptr %params, align 8, !dbg !337
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !337
  %xm.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !337
  %fget23 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr22), !dbg !337
  %call24 = call i64 @List.push(i64 %params20, i64 %fget23), !dbg !337
  %params25 = load i64, ptr %params, align 8, !dbg !337
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !337
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !337
  %fget28 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr27), !dbg !337
  %call29 = call i64 @List.push(i64 %params25, i64 %fget28), !dbg !337
  %ctx30 = load i64, ptr %ctx, align 8, !dbg !339
  %xm.ptr31 = inttoptr i64 %ctx30 to ptr, !dbg !339
  %fget32 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr31), !dbg !339
  %params33 = load i64, ptr %params, align 8, !dbg !339
  %call34 = call i64 @vela_make_fn_type_typed(i64 %fget32, i64 %params33, i64 0), !dbg !339
  %ty = alloca i64, align 8, !dbg !339
  store i64 %call34, ptr %ty, align 8, !dbg !339
    #dbg_declare(ptr %ty, !331, !DIExpression(), !340)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !341
  %xm.ptr36 = inttoptr i64 %ctx35 to ptr, !dbg !341
  %fget37 = call i64 @CodegenCtx.__field_get_module(ptr %xm.ptr36), !dbg !341
  %call38 = call i64 @LLVMAddFunction(i64 %fget37, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), i64 %call34), !dbg !341
  ret i64 %call38, !dbg !341
}

define internal i64 @__cgi_get_register_fn_ty(ptr %0) !dbg !342 {
entry:
  %ctx = alloca ptr, align 8, !dbg !341
  store ptr %0, ptr %ctx, align 8, !dbg !341
  %params = alloca i64, align 8, !dbg !345
  %call = call i64 @List.new(), !dbg !345
  store i64 %call, ptr %params, align 8, !dbg !345
    #dbg_declare(ptr %params, !344, !DIExpression(), !346)
  %params1 = load i64, ptr %params, align 8, !dbg !345
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !345
  %xm.ptr = inttoptr i64 %ctx2 to ptr, !dbg !345
  %fget = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr), !dbg !345
  %call3 = call i64 @List.push(i64 %params1, i64 %fget), !dbg !345
  %params4 = load i64, ptr %params, align 8, !dbg !345
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !345
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !345
  %fget7 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr6), !dbg !345
  %call8 = call i64 @List.push(i64 %params4, i64 %fget7), !dbg !345
  %params9 = load i64, ptr %params, align 8, !dbg !345
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !345
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !345
  %fget12 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr11), !dbg !345
  %call13 = call i64 @List.push(i64 %params9, i64 %fget12), !dbg !345
  %params14 = load i64, ptr %params, align 8, !dbg !345
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !345
  %xm.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !345
  %fget17 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr16), !dbg !345
  %call18 = call i64 @List.push(i64 %params14, i64 %fget17), !dbg !345
  %params19 = load i64, ptr %params, align 8, !dbg !345
  %ctx20 = load i64, ptr %ctx, align 8, !dbg !345
  %xm.ptr21 = inttoptr i64 %ctx20 to ptr, !dbg !345
  %fget22 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr21), !dbg !345
  %call23 = call i64 @List.push(i64 %params19, i64 %fget22), !dbg !345
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !347
  %xm.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !347
  %fget26 = call i64 @CodegenCtx.__field_get_ty_void(ptr %xm.ptr25), !dbg !347
  %params27 = load i64, ptr %params, align 8, !dbg !347
  %call28 = call i64 @vela_make_fn_type_typed(i64 %fget26, i64 %params27, i64 0), !dbg !347
  ret i64 %call28, !dbg !347
}

define i64 @codegen_isolated_call(ptr %0, ptr %1, ptr %2) !dbg !348 {
entry:
  %ctx = alloca ptr, align 8, !dbg !347
  store ptr %0, ptr %ctx, align 8, !dbg !347
  %fname = alloca ptr, align 8, !dbg !347
  store ptr %1, ptr %fname, align 8, !dbg !347
  %e = alloca ptr, align 8, !dbg !347
  store ptr %2, ptr %e, align 8, !dbg !347
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !373
  %fname2 = load ptr, ptr %fname, align 8, !dbg !373
  %v.i64 = ptrtoint ptr %fname2 to i64, !dbg !373
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !373
  %a.ptr3 = inttoptr i64 %v.i64 to ptr, !dbg !373
  %call = call i64 @CodegenCtx.lookup_isolated_module_id(ptr %a.ptr, ptr %a.ptr3), !dbg !373
  %mid = alloca i64, align 8, !dbg !373
  store i64 %call, ptr %mid, align 8, !dbg !373
    #dbg_declare(ptr %mid, !350, !DIExpression(), !374)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !375
  %fname5 = load ptr, ptr %fname, align 8, !dbg !375
  %v.i646 = ptrtoint ptr %fname5 to i64, !dbg !375
  %a.ptr7 = inttoptr i64 %ctx4 to ptr, !dbg !375
  %a.ptr8 = inttoptr i64 %v.i646 to ptr, !dbg !375
  %call9 = call i64 @CodegenCtx.lookup_isolated_fn_id(ptr %a.ptr7, ptr %a.ptr8), !dbg !375
  %fid = alloca i64, align 8, !dbg !375
  store i64 %call9, ptr %fid, align 8, !dbg !375
    #dbg_declare(ptr %fid, !351, !DIExpression(), !376)
  %e10 = load i64, ptr %e, align 8, !dbg !377
  %xm.ptr = inttoptr i64 %e10 to ptr, !dbg !377
  %fget = call i64 @CallExpr.__field_get_args(ptr %xm.ptr), !dbg !377
  %args = alloca i64, align 8, !dbg !377
  store i64 %fget, ptr %args, align 8, !dbg !377
    #dbg_declare(ptr %args, !352, !DIExpression(), !378)
  %call11 = call i64 @List.len(i64 %fget), !dbg !379
  %arg_count = alloca i64, align 8, !dbg !379
  store i64 %call11, ptr %arg_count, align 8, !dbg !379
    #dbg_declare(ptr %arg_count, !353, !DIExpression(), !380)
  %arg_vals = alloca i64, align 8, !dbg !381
  %call12 = call i64 @List.new(), !dbg !381
  store i64 %call12, ptr %arg_vals, align 8, !dbg !381
    #dbg_declare(ptr %arg_vals, !354, !DIExpression(), !382)
  %ai = alloca i64, align 8, !dbg !383
  store i64 0, ptr %ai, align 8, !dbg !383
    #dbg_declare(ptr %ai, !355, !DIExpression(), !384)
  br label %while.cond, !dbg !385

while.cond:                                       ; preds = %merge, %entry
  %ai13 = load i64, ptr %ai, align 8, !dbg !385
  %lt = icmp slt i64 %ai13, %call11, !dbg !385
  %lt.i64 = zext i1 %lt to i64, !dbg !385
  %cond = trunc i64 %lt.i64 to i1, !dbg !385
  br i1 %cond, label %while.body, label %while.end, !dbg !385

while.body:                                       ; preds = %while.cond
  %v = alloca i64, align 8, !dbg !386
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !386
  %ai15 = load i64, ptr %ai, align 8, !dbg !386
  %idx = call i64 @List.__index(i64 %fget, i64 %ai15), !dbg !386
  %a.ptr16 = inttoptr i64 %ctx14 to ptr, !dbg !386
  %a.ptr17 = inttoptr i64 %idx to ptr, !dbg !386
  %call18 = call i64 @codegen_expr(ptr %a.ptr16, ptr %a.ptr17), !dbg !386
  store i64 %call18, ptr %v, align 8, !dbg !386
    #dbg_declare(ptr %v, !356, !DIExpression(), !387)
  %v19 = load i64, ptr %v, align 8, !dbg !386
  %eq = icmp eq i64 %v19, 0, !dbg !386
  %eq.i64 = zext i1 %eq to i64, !dbg !386
  %cond20 = trunc i64 %eq.i64 to i1, !dbg !386
  br i1 %cond20, label %then, label %else, !dbg !386

while.end:                                        ; preds = %while.cond
  %slots = alloca i64, align 8, !dbg !388
  %mul = mul i64 %call11, 2, !dbg !388
  store i64 %mul, ptr %slots, align 8, !dbg !388
    #dbg_declare(ptr %slots, !357, !DIExpression(), !389)
  %slots29 = load i64, ptr %slots, align 8, !dbg !388
  %eq30 = icmp eq i64 %slots29, 0, !dbg !388
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !388
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !388
  br i1 %cond32, label %then33, label %else34, !dbg !388

then:                                             ; preds = %while.body
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !390
  %xm.ptr22 = inttoptr i64 %ctx21 to ptr, !dbg !390
  %fget23 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr22), !dbg !390
  %call24 = call i64 @LLVMConstInt(i64 %fget23, i64 0, i64 0), !dbg !390
  store i64 %call24, ptr %v, align 8, !dbg !390
  br label %merge, !dbg !390

else:                                             ; preds = %while.body
  br label %merge, !dbg !390

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call24, %then ], [ 0, %else ], !dbg !390
  %arg_vals25 = load i64, ptr %arg_vals, align 8, !dbg !390
  %v26 = load i64, ptr %v, align 8, !dbg !390
  %call27 = call i64 @List.push(i64 %arg_vals25, i64 %v26), !dbg !390
  %ai28 = load i64, ptr %ai, align 8, !dbg !391
  %add = add i64 %ai28, 1, !dbg !391
  store i64 %add, ptr %ai, align 8, !dbg !391
  br label %while.cond, !dbg !391

then33:                                           ; preds = %while.end
  store i64 1, ptr %slots, align 8, !dbg !392
  br label %merge35, !dbg !392

else34:                                           ; preds = %while.end
  br label %merge35, !dbg !392

merge35:                                          ; preds = %else34, %then33
  %ifval36 = phi i64 [ 1, %then33 ], [ 0, %else34 ], !dbg !392
  %ctx37 = load i64, ptr %ctx, align 8, !dbg !393
  %xm.ptr38 = inttoptr i64 %ctx37 to ptr, !dbg !393
  %fget39 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr38), !dbg !393
  %slots40 = load i64, ptr %slots, align 8, !dbg !393
  %call41 = call i64 @LLVMArrayType2(i64 %fget39, i64 %slots40), !dbg !393
  %arr_ty = alloca i64, align 8, !dbg !393
  store i64 %call41, ptr %arr_ty, align 8, !dbg !393
    #dbg_declare(ptr %arr_ty, !358, !DIExpression(), !394)
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !395
  %xm.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !395
  %fget44 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr43), !dbg !395
  %call45 = call i64 @LLVMBuildAlloca(i64 %fget44, i64 %call41, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !395
  %args_alloca = alloca i64, align 8, !dbg !395
  store i64 %call45, ptr %args_alloca, align 8, !dbg !395
    #dbg_declare(ptr %args_alloca, !359, !DIExpression(), !396)
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !397
  %xm.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !397
  %fget48 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr47), !dbg !397
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !397
  %xm.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !397
  %fget51 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr50), !dbg !397
  %call52 = call i64 @LLVMBuildPtrToInt(i64 %fget48, i64 %call45, i64 %fget51, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !397
  %args_addr = alloca i64, align 8, !dbg !397
  store i64 %call52, ptr %args_addr, align 8, !dbg !397
    #dbg_declare(ptr %args_addr, !360, !DIExpression(), !398)
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !399
  %a.ptr54 = inttoptr i64 %ctx53 to ptr, !dbg !399
  %call55 = call i64 @__cgi_get_pack_fn(ptr %a.ptr54), !dbg !399
  %pack_fn = alloca i64, align 8, !dbg !399
  store i64 %call55, ptr %pack_fn, align 8, !dbg !399
    #dbg_declare(ptr %pack_fn, !361, !DIExpression(), !400)
  %ctx56 = load i64, ptr %ctx, align 8, !dbg !401
  %a.ptr57 = inttoptr i64 %ctx56 to ptr, !dbg !401
  %call58 = call i64 @__cgi_get_pack_fn_ty(ptr %a.ptr57), !dbg !401
  %pack_ty = alloca i64, align 8, !dbg !401
  store i64 %call58, ptr %pack_ty, align 8, !dbg !401
    #dbg_declare(ptr %pack_ty, !362, !DIExpression(), !402)
  %pi = alloca i64, align 8, !dbg !403
  store i64 0, ptr %pi, align 8, !dbg !403
    #dbg_declare(ptr %pi, !363, !DIExpression(), !404)
  br label %while.cond59, !dbg !405

while.cond59:                                     ; preds = %while.body60, %merge35
  %pi62 = load i64, ptr %pi, align 8, !dbg !405
  %lt63 = icmp slt i64 %pi62, %call11, !dbg !405
  %lt.i6464 = zext i1 %lt63 to i64, !dbg !405
  %cond65 = trunc i64 %lt.i6464 to i1, !dbg !405
  br i1 %cond65, label %while.body60, label %while.end61, !dbg !405

while.body60:                                     ; preds = %while.cond59
  %ctx66 = load i64, ptr %ctx, align 8, !dbg !406
  %xm.ptr67 = inttoptr i64 %ctx66 to ptr, !dbg !406
  %fget68 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr67), !dbg !406
  %pi69 = load i64, ptr %pi, align 8, !dbg !406
  %call70 = call i64 @LLVMConstInt(i64 %fget68, i64 %pi69, i64 0), !dbg !406
  %idx_const = alloca i64, align 8, !dbg !406
  store i64 %call70, ptr %idx_const, align 8, !dbg !406
    #dbg_declare(ptr %idx_const, !364, !DIExpression(), !407)
  %ctx71 = load i64, ptr %ctx, align 8, !dbg !408
  %xm.ptr72 = inttoptr i64 %ctx71 to ptr, !dbg !408
  %fget73 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr72), !dbg !408
  %call74 = call i64 @LLVMConstInt(i64 %fget73, i64 0, i64 0), !dbg !408
  %tag_const = alloca i64, align 8, !dbg !408
  store i64 %call74, ptr %tag_const, align 8, !dbg !408
    #dbg_declare(ptr %tag_const, !365, !DIExpression(), !409)
  %pack_args = alloca i64, align 8, !dbg !410
  %call75 = call i64 @List.new(), !dbg !410
  store i64 %call75, ptr %pack_args, align 8, !dbg !410
    #dbg_declare(ptr %pack_args, !366, !DIExpression(), !411)
  %pack_args76 = load i64, ptr %pack_args, align 8, !dbg !410
  %call77 = call i64 @List.push(i64 %pack_args76, i64 %call52), !dbg !410
  %pack_args78 = load i64, ptr %pack_args, align 8, !dbg !410
  %call79 = call i64 @List.push(i64 %pack_args78, i64 %call70), !dbg !410
  %pack_args80 = load i64, ptr %pack_args, align 8, !dbg !410
  %call81 = call i64 @List.push(i64 %pack_args80, i64 %call74), !dbg !410
  %pack_args82 = load i64, ptr %pack_args, align 8, !dbg !410
  %arg_vals83 = load i64, ptr %arg_vals, align 8, !dbg !410
  %pi84 = load i64, ptr %pi, align 8, !dbg !410
  %idx85 = call i64 @List.__index(i64 %arg_vals83, i64 %pi84), !dbg !410
  %call86 = call i64 @List.push(i64 %pack_args82, i64 %idx85), !dbg !410
  %ctx87 = load i64, ptr %ctx, align 8, !dbg !410
  %xm.ptr88 = inttoptr i64 %ctx87 to ptr, !dbg !410
  %fget89 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr88), !dbg !410
  %pack_args90 = load i64, ptr %pack_args, align 8, !dbg !410
  %call91 = call i64 @vela_build_call(i64 %fget89, i64 %call58, i64 %call55, i64 %pack_args90, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !410
  %pi92 = load i64, ptr %pi, align 8, !dbg !412
  %add93 = add i64 %pi92, 1, !dbg !412
  store i64 %add93, ptr %pi, align 8, !dbg !412
  br label %while.cond59, !dbg !412

while.end61:                                      ; preds = %while.cond59
  %ctx94 = load i64, ptr %ctx, align 8, !dbg !413
  %xm.ptr95 = inttoptr i64 %ctx94 to ptr, !dbg !413
  %fget96 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr95), !dbg !413
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !413
  %xm.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !413
  %fget99 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr98), !dbg !413
  %call100 = call i64 @LLVMBuildAlloca(i64 %fget96, i64 %fget99, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !413
  %out_alloca = alloca i64, align 8, !dbg !413
  store i64 %call100, ptr %out_alloca, align 8, !dbg !413
    #dbg_declare(ptr %out_alloca, !367, !DIExpression(), !414)
  %ctx101 = load i64, ptr %ctx, align 8, !dbg !413
  %xm.ptr102 = inttoptr i64 %ctx101 to ptr, !dbg !413
  %fget103 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr102), !dbg !413
  %ctx104 = load i64, ptr %ctx, align 8, !dbg !413
  %xm.ptr105 = inttoptr i64 %ctx104 to ptr, !dbg !413
  %fget106 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr105), !dbg !413
  %call107 = call i64 @LLVMConstInt(i64 %fget106, i64 0, i64 0), !dbg !413
  %call108 = call i64 @LLVMBuildStore(i64 %fget103, i64 %call107, i64 %call100), !dbg !413
  %ctx109 = load i64, ptr %ctx, align 8, !dbg !415
  %xm.ptr110 = inttoptr i64 %ctx109 to ptr, !dbg !415
  %fget111 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr110), !dbg !415
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !415
  %xm.ptr113 = inttoptr i64 %ctx112 to ptr, !dbg !415
  %fget114 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr113), !dbg !415
  %call115 = call i64 @LLVMBuildPtrToInt(i64 %fget111, i64 %call100, i64 %fget114, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr)), !dbg !415
  %out_addr = alloca i64, align 8, !dbg !415
  store i64 %call115, ptr %out_addr, align 8, !dbg !415
    #dbg_declare(ptr %out_addr, !368, !DIExpression(), !416)
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !417
  %a.ptr117 = inttoptr i64 %ctx116 to ptr, !dbg !417
  %call118 = call i64 @__cgi_get_dispatch_fn(ptr %a.ptr117), !dbg !417
  %disp_fn = alloca i64, align 8, !dbg !417
  store i64 %call118, ptr %disp_fn, align 8, !dbg !417
    #dbg_declare(ptr %disp_fn, !369, !DIExpression(), !418)
  %ctx119 = load i64, ptr %ctx, align 8, !dbg !419
  %a.ptr120 = inttoptr i64 %ctx119 to ptr, !dbg !419
  %call121 = call i64 @__cgi_get_dispatch_fn_ty(ptr %a.ptr120), !dbg !419
  %disp_ty = alloca i64, align 8, !dbg !419
  store i64 %call121, ptr %disp_ty, align 8, !dbg !419
    #dbg_declare(ptr %disp_ty, !370, !DIExpression(), !420)
  %disp_args = alloca i64, align 8, !dbg !421
  %call122 = call i64 @List.new(), !dbg !421
  store i64 %call122, ptr %disp_args, align 8, !dbg !421
    #dbg_declare(ptr %disp_args, !371, !DIExpression(), !422)
  %disp_args123 = load i64, ptr %disp_args, align 8, !dbg !421
  %ctx124 = load i64, ptr %ctx, align 8, !dbg !421
  %xm.ptr125 = inttoptr i64 %ctx124 to ptr, !dbg !421
  %fget126 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr125), !dbg !421
  %call127 = call i64 @LLVMConstInt(i64 %fget126, i64 %call, i64 0), !dbg !421
  %call128 = call i64 @List.push(i64 %disp_args123, i64 %call127), !dbg !421
  %disp_args129 = load i64, ptr %disp_args, align 8, !dbg !421
  %ctx130 = load i64, ptr %ctx, align 8, !dbg !421
  %xm.ptr131 = inttoptr i64 %ctx130 to ptr, !dbg !421
  %fget132 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr131), !dbg !421
  %call133 = call i64 @LLVMConstInt(i64 %fget132, i64 %call9, i64 0), !dbg !421
  %call134 = call i64 @List.push(i64 %disp_args129, i64 %call133), !dbg !421
  %disp_args135 = load i64, ptr %disp_args, align 8, !dbg !421
  %ctx136 = load i64, ptr %ctx, align 8, !dbg !421
  %xm.ptr137 = inttoptr i64 %ctx136 to ptr, !dbg !421
  %fget138 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr137), !dbg !421
  %call139 = call i64 @LLVMConstInt(i64 %fget138, i64 %call11, i64 0), !dbg !421
  %call140 = call i64 @List.push(i64 %disp_args135, i64 %call139), !dbg !421
  %disp_args141 = load i64, ptr %disp_args, align 8, !dbg !421
  %call142 = call i64 @List.push(i64 %disp_args141, i64 %call52), !dbg !421
  %disp_args143 = load i64, ptr %disp_args, align 8, !dbg !421
  %call144 = call i64 @List.push(i64 %disp_args143, i64 %call115), !dbg !421
  %ctx145 = load i64, ptr %ctx, align 8, !dbg !421
  %xm.ptr146 = inttoptr i64 %ctx145 to ptr, !dbg !421
  %fget147 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr146), !dbg !421
  %disp_args148 = load i64, ptr %disp_args, align 8, !dbg !421
  %call149 = call i64 @vela_build_call(i64 %fget147, i64 %call121, i64 %call118, i64 %disp_args148, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !421
  %ctx150 = load i64, ptr %ctx, align 8, !dbg !423
  %xm.ptr151 = inttoptr i64 %ctx150 to ptr, !dbg !423
  %fget152 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr151), !dbg !423
  %ctx153 = load i64, ptr %ctx, align 8, !dbg !423
  %xm.ptr154 = inttoptr i64 %ctx153 to ptr, !dbg !423
  %fget155 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr154), !dbg !423
  %call156 = call i64 @LLVMBuildLoad2(i64 %fget152, i64 %fget155, i64 %call100, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !423
  %result = alloca i64, align 8, !dbg !423
  store i64 %call156, ptr %result, align 8, !dbg !423
    #dbg_declare(ptr %result, !372, !DIExpression(), !424)
  ret i64 %call156, !dbg !425
}

declare i64 @CallExpr.__field_get_args(i64)

declare i64 @CodegenCtx.__field_get_builder(i64)

define void @emit_isolated_module_registration(ptr %0) !dbg !426 {
entry:
  %ctx = alloca ptr, align 8, !dbg !425
  store ptr %0, ptr %ctx, align 8, !dbg !425
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !438
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !438
  %call = call i64 @CodegenCtx.isolated_module_count(ptr %a.ptr), !dbg !438
  %n = alloca i64, align 8, !dbg !438
  store i64 %call, ptr %n, align 8, !dbg !438
    #dbg_declare(ptr %n, !428, !DIExpression(), !439)
  %eq = icmp eq i64 %call, 0, !dbg !438
  %eq.i64 = zext i1 %eq to i64, !dbg !438
  %cond = trunc i64 %eq.i64 to i1, !dbg !438
  br i1 %cond, label %then, label %else, !dbg !438

then:                                             ; preds = %entry
  ret void, !dbg !440

else:                                             ; preds = %entry
  br label %merge, !dbg !440

merge:                                            ; preds = %else
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !441
  %a.ptr3 = inttoptr i64 %ctx2 to ptr, !dbg !441
  %call4 = call i64 @__cgi_get_register_fn(ptr %a.ptr3), !dbg !441
  %reg_fn = alloca i64, align 8, !dbg !441
  store i64 %call4, ptr %reg_fn, align 8, !dbg !441
    #dbg_declare(ptr %reg_fn, !429, !DIExpression(), !442)
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !443
  %a.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !443
  %call7 = call i64 @__cgi_get_register_fn_ty(ptr %a.ptr6), !dbg !443
  %reg_ty = alloca i64, align 8, !dbg !443
  store i64 %call7, ptr %reg_ty, align 8, !dbg !443
    #dbg_declare(ptr %reg_ty, !430, !DIExpression(), !444)
  %mid = alloca i64, align 8, !dbg !445
  store i64 0, ptr %mid, align 8, !dbg !445
    #dbg_declare(ptr %mid, !431, !DIExpression(), !446)
  br label %while.cond, !dbg !447

while.cond:                                       ; preds = %while.body, %merge
  %mid8 = load i64, ptr %mid, align 8, !dbg !447
  %lt = icmp slt i64 %mid8, %call, !dbg !447
  %lt.i64 = zext i1 %lt to i64, !dbg !447
  %cond9 = trunc i64 %lt.i64 to i1, !dbg !447
  br i1 %cond9, label %while.body, label %while.end, !dbg !447

while.body:                                       ; preds = %while.cond
  %mid10 = load i64, ptr %mid, align 8, !dbg !448
  %mul = mul i64 %mid10, 5, !dbg !448
  %base = alloca i64, align 8, !dbg !448
  store i64 %mul, ptr %base, align 8, !dbg !448
    #dbg_declare(ptr %base, !432, !DIExpression(), !449)
  %__iso_module_config = load i64, ptr @__iso_module_config, align 8, !dbg !450
  %idx = call i64 @List.__index(i64 %__iso_module_config, i64 %mul), !dbg !450
  %pool = alloca i64, align 8, !dbg !450
  store i64 %idx, ptr %pool, align 8, !dbg !450
    #dbg_declare(ptr %pool, !433, !DIExpression(), !451)
  %__iso_module_config11 = load i64, ptr @__iso_module_config, align 8, !dbg !452
  %add = add i64 %mul, 1, !dbg !452
  %idx12 = call i64 @List.__index(i64 %__iso_module_config11, i64 %add), !dbg !452
  %restart = alloca i64, align 8, !dbg !452
  store i64 %idx12, ptr %restart, align 8, !dbg !452
    #dbg_declare(ptr %restart, !434, !DIExpression(), !453)
  %__iso_module_config13 = load i64, ptr @__iso_module_config, align 8, !dbg !454
  %add14 = add i64 %mul, 2, !dbg !454
  %idx15 = call i64 @List.__index(i64 %__iso_module_config13, i64 %add14), !dbg !454
  %timeout_ms = alloca i64, align 8, !dbg !454
  store i64 %idx15, ptr %timeout_ms, align 8, !dbg !454
    #dbg_declare(ptr %timeout_ms, !435, !DIExpression(), !455)
  %__iso_module_config16 = load i64, ptr @__iso_module_config, align 8, !dbg !456
  %add17 = add i64 %mul, 3, !dbg !456
  %idx18 = call i64 @List.__index(i64 %__iso_module_config16, i64 %add17), !dbg !456
  %max_mem = alloca i64, align 8, !dbg !456
  store i64 %idx18, ptr %max_mem, align 8, !dbg !456
    #dbg_declare(ptr %max_mem, !436, !DIExpression(), !457)
  %rargs = alloca i64, align 8, !dbg !458
  %call19 = call i64 @List.new(), !dbg !458
  store i64 %call19, ptr %rargs, align 8, !dbg !458
    #dbg_declare(ptr %rargs, !437, !DIExpression(), !459)
  %rargs20 = load i64, ptr %rargs, align 8, !dbg !458
  %ctx21 = load i64, ptr %ctx, align 8, !dbg !458
  %xm.ptr = inttoptr i64 %ctx21 to ptr, !dbg !458
  %fget = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr), !dbg !458
  %mid22 = load i64, ptr %mid, align 8, !dbg !458
  %call23 = call i64 @LLVMConstInt(i64 %fget, i64 %mid22, i64 0), !dbg !458
  %call24 = call i64 @List.push(i64 %rargs20, i64 %call23), !dbg !458
  %rargs25 = load i64, ptr %rargs, align 8, !dbg !458
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !458
  %xm.ptr27 = inttoptr i64 %ctx26 to ptr, !dbg !458
  %fget28 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr27), !dbg !458
  %call29 = call i64 @LLVMConstInt(i64 %fget28, i64 %idx, i64 0), !dbg !458
  %call30 = call i64 @List.push(i64 %rargs25, i64 %call29), !dbg !458
  %rargs31 = load i64, ptr %rargs, align 8, !dbg !458
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !458
  %xm.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !458
  %fget34 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr33), !dbg !458
  %call35 = call i64 @LLVMConstInt(i64 %fget34, i64 %idx12, i64 0), !dbg !458
  %call36 = call i64 @List.push(i64 %rargs31, i64 %call35), !dbg !458
  %rargs37 = load i64, ptr %rargs, align 8, !dbg !458
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !458
  %xm.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !458
  %fget40 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr39), !dbg !458
  %call41 = call i64 @LLVMConstInt(i64 %fget40, i64 %idx15, i64 0), !dbg !458
  %call42 = call i64 @List.push(i64 %rargs37, i64 %call41), !dbg !458
  %rargs43 = load i64, ptr %rargs, align 8, !dbg !458
  %ctx44 = load i64, ptr %ctx, align 8, !dbg !458
  %xm.ptr45 = inttoptr i64 %ctx44 to ptr, !dbg !458
  %fget46 = call i64 @CodegenCtx.__field_get_ty_i64(ptr %xm.ptr45), !dbg !458
  %call47 = call i64 @LLVMConstInt(i64 %fget46, i64 %idx18, i64 0), !dbg !458
  %call48 = call i64 @List.push(i64 %rargs43, i64 %call47), !dbg !458
  %ctx49 = load i64, ptr %ctx, align 8, !dbg !458
  %xm.ptr50 = inttoptr i64 %ctx49 to ptr, !dbg !458
  %fget51 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr50), !dbg !458
  %rargs52 = load i64, ptr %rargs, align 8, !dbg !458
  %call53 = call i64 @vela_build_call(i64 %fget51, i64 %call7, i64 %call4, i64 %rargs52, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !458
  %mid54 = load i64, ptr %mid, align 8, !dbg !460
  %add55 = add i64 %mid54, 1, !dbg !460
  store i64 %add55, ptr %mid, align 8, !dbg !460
  br label %while.cond, !dbg !460

while.end:                                        ; preds = %while.cond
  ret void, !dbg !460
}

define i1 @validate_isolated_foreign_block(ptr %0, ptr %1) !dbg !461 {
entry:
  %ctx = alloca ptr, align 8, !dbg !460
  store ptr %0, ptr %ctx, align 8, !dbg !460
  %fb = alloca ptr, align 8, !dbg !460
  store ptr %1, ptr %fb, align 8, !dbg !460
  %fb1 = load i64, ptr %fb, align 8, !dbg !460
  %a.ptr = inttoptr i64 %fb1 to ptr, !dbg !460
  %call = call ptr @__cgi_find_iso_annot(ptr %a.ptr), !dbg !460
  %r.nat = ptrtoint ptr %call to i64, !dbg !460
  %a.ptr2 = inttoptr i64 %r.nat to ptr, !dbg !460
  %call3 = call i1 @__cgi_str_eq(ptr %a.ptr2, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr)), !dbg !460
  %p.nat = zext i1 %call3 to i64, !dbg !460
  %cond = trunc i64 %p.nat to i1, !dbg !460
  br i1 %cond, label %then, label %else, !dbg !460

then:                                             ; preds = %entry
  ret i1 true, !dbg !477

else:                                             ; preds = %entry
  br label %merge, !dbg !477

merge:                                            ; preds = %else
  %ok = alloca i64, align 8, !dbg !478
  store i64 1, ptr %ok, align 8, !dbg !478
    #dbg_declare(ptr %ok, !463, !DIExpression(), !479)
  %fb4 = load i64, ptr %fb, align 8, !dbg !480
  %call5 = call i64 @ForeignBlockDecl.__field_get_funcs(i64 %fb4), !dbg !480
  %funcs = alloca i64, align 8, !dbg !480
  store i64 %call5, ptr %funcs, align 8, !dbg !480
    #dbg_declare(ptr %funcs, !464, !DIExpression(), !481)
  %call6 = call i64 @List.len(i64 %call5), !dbg !482
  %fcount = alloca i64, align 8, !dbg !482
  store i64 %call6, ptr %fcount, align 8, !dbg !482
    #dbg_declare(ptr %fcount, !465, !DIExpression(), !483)
  %fi = alloca i64, align 8, !dbg !484
  store i64 0, ptr %fi, align 8, !dbg !484
    #dbg_declare(ptr %fi, !466, !DIExpression(), !485)
  br label %while.cond, !dbg !486

while.cond:                                       ; preds = %match.end, %merge
  %fi7 = load i64, ptr %fi, align 8, !dbg !486
  %lt = icmp slt i64 %fi7, %call6, !dbg !486
  %lt.i64 = zext i1 %lt to i64, !dbg !486
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !486
  br i1 %cond8, label %while.body, label %while.end, !dbg !486

while.body:                                       ; preds = %while.cond
  %fi9 = load i64, ptr %fi, align 8, !dbg !487
  %idx = call i64 @List.__index(i64 %call5, i64 %fi9), !dbg !487
  %fd = alloca i64, align 8, !dbg !487
  store i64 %idx, ptr %fd, align 8, !dbg !487
    #dbg_declare(ptr %fd, !467, !DIExpression(), !488)
  %call10 = call i64 @ForeignFnDecl.__field_get_name(i64 %idx), !dbg !489
  %fname = alloca i64, align 8, !dbg !489
  store i64 %call10, ptr %fname, align 8, !dbg !489
    #dbg_declare(ptr %fname, !468, !DIExpression(), !490)
  %call11 = call i64 @ForeignFnDecl.__field_get_params(i64 %idx), !dbg !491
  %params = alloca i64, align 8, !dbg !491
  store i64 %call11, ptr %params, align 8, !dbg !491
    #dbg_declare(ptr %params, !469, !DIExpression(), !492)
  %call12 = call i64 @List.len(i64 %call11), !dbg !493
  %pc = alloca i64, align 8, !dbg !493
  store i64 %call12, ptr %pc, align 8, !dbg !493
    #dbg_declare(ptr %pc, !470, !DIExpression(), !494)
  %pi = alloca i64, align 8, !dbg !495
  store i64 0, ptr %pi, align 8, !dbg !495
    #dbg_declare(ptr %pi, !471, !DIExpression(), !496)
  br label %while.cond13, !dbg !497

while.end:                                        ; preds = %while.cond
  %ok72 = load i64, ptr %ok, align 8, !dbg !498
  %r.i1 = trunc i64 %ok72 to i1, !dbg !498
  ret i1 %r.i1, !dbg !498

while.cond13:                                     ; preds = %merge29, %while.body
  %pi16 = load i64, ptr %pi, align 8, !dbg !497
  %lt17 = icmp slt i64 %pi16, %call12, !dbg !497
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !497
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !497
  br i1 %cond19, label %while.body14, label %while.end15, !dbg !497

while.body14:                                     ; preds = %while.cond13
  %pi20 = load i64, ptr %pi, align 8, !dbg !499
  %idx21 = call i64 @List.__index(i64 %call11, i64 %pi20), !dbg !499
  %p = alloca i64, align 8, !dbg !499
  store i64 %idx21, ptr %p, align 8, !dbg !499
    #dbg_declare(ptr %p, !472, !DIExpression(), !500)
  %call22 = call i64 @Param.__field_get_type_expr(i64 %idx21), !dbg !501
  %pte = alloca i64, align 8, !dbg !501
  store i64 %call22, ptr %pte, align 8, !dbg !501
    #dbg_declare(ptr %pte, !473, !DIExpression(), !502)
  %a.ptr23 = inttoptr i64 %call22 to ptr, !dbg !501
  %call24 = call i1 @__cgi_type_supported(ptr %a.ptr23), !dbg !501
  %p.nat25 = zext i1 %call24 to i64, !dbg !501
  %eq = icmp eq i64 %p.nat25, 0, !dbg !501
  %eq.i64 = zext i1 %eq to i64, !dbg !501
  %cond26 = trunc i64 %eq.i64 to i1, !dbg !501
  br i1 %cond26, label %then27, label %else28, !dbg !501

while.end15:                                      ; preds = %while.cond13
  %call43 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %idx), !dbg !503
  %ret = alloca i64, align 8, !dbg !503
  store i64 %call43, ptr %ret, align 8, !dbg !503
    #dbg_declare(ptr %ret, !475, !DIExpression(), !504)
  %match.res = alloca i64, align 8, !dbg !503
  store i64 0, ptr %match.res, align 8, !dbg !503
  %tag = and i64 %call43, 255, !dbg !503
  %tag.val = call i64 @Option.Some(), !dbg !503
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !503
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !503

then27:                                           ; preds = %while.body14
  %a.ptr30 = inttoptr i64 %call22 to ptr, !dbg !505
  %call31 = call ptr @__cgi_type_name_for_diag(ptr %a.ptr30), !dbg !505
  %r.nat32 = ptrtoint ptr %call31 to i64, !dbg !505
  %tname = alloca i64, align 8, !dbg !505
  store i64 %r.nat32, ptr %tname, align 8, !dbg !505
    #dbg_declare(ptr %tname, !474, !DIExpression(), !506)
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !505
  %a.ptr34 = inttoptr i64 %r.nat32 to ptr, !dbg !505
  %call35 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), ptr %a.ptr34, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr)), !dbg !505
  %r.nat36 = ptrtoint ptr %call35 to i64, !dbg !505
  %a.ptr37 = inttoptr i64 %r.nat36 to ptr, !dbg !505
  %a.ptr38 = inttoptr i64 %call10 to ptr, !dbg !505
  %call39 = call ptr @vela_str_concat3(ptr %a.ptr37, ptr %a.ptr38, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [83 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !505
  %r.nat40 = ptrtoint ptr %call39 to i64, !dbg !505
  %call41 = call i64 @CodegenCtx.error(i64 %ctx33, i64 %r.nat40), !dbg !505
  store i64 0, ptr %ok, align 8, !dbg !507
  br label %merge29, !dbg !507

else28:                                           ; preds = %while.body14
  br label %merge29, !dbg !507

merge29:                                          ; preds = %else28, %then27
  %ifval = phi i64 [ 0, %then27 ], [ 0, %else28 ], !dbg !507
  %pi42 = load i64, ptr %pi, align 8, !dbg !508
  %add = add i64 %pi42, 1, !dbg !508
  store i64 %add, ptr %pi, align 8, !dbg !508
  br label %while.cond13, !dbg !508

match.end:                                        ; preds = %match.arm67, %match.next, %merge52
  %match.val = load i64, ptr %match.res, align 8, !dbg !509
  %fi70 = load i64, ptr %fi, align 8, !dbg !510
  %add71 = add i64 %fi70, 1, !dbg !510
  store i64 %add71, ptr %fi, align 8, !dbg !510
  br label %while.cond, !dbg !510

match.arm:                                        ; preds = %while.end15
  %payload = ashr i64 %call43, 8, !dbg !503
  %a.ptr44 = inttoptr i64 %payload to ptr, !dbg !503
  %call45 = call i1 @__cgi_type_supported(ptr %a.ptr44), !dbg !503
  %p.nat46 = zext i1 %call45 to i64, !dbg !503
  %eq47 = icmp eq i64 %p.nat46, 0, !dbg !503
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !503
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !503
  br i1 %cond49, label %then50, label %else51, !dbg !503

match.next:                                       ; preds = %while.end15
  %tag.val68 = call i64 @Option.None(), !dbg !509
  %match.cmp69 = icmp eq i64 %tag, %tag.val68, !dbg !509
  br i1 %match.cmp69, label %match.arm67, label %match.end, !dbg !509

then50:                                           ; preds = %match.arm
  %a.ptr53 = inttoptr i64 %payload to ptr, !dbg !511
  %call54 = call ptr @__cgi_type_name_for_diag(ptr %a.ptr53), !dbg !511
  %r.nat55 = ptrtoint ptr %call54 to i64, !dbg !511
  %tname56 = alloca i64, align 8, !dbg !511
  store i64 %r.nat55, ptr %tname56, align 8, !dbg !511
    #dbg_declare(ptr %tname56, !476, !DIExpression(), !512)
  %ctx57 = load i64, ptr %ctx, align 8, !dbg !511
  %a.ptr58 = inttoptr i64 %r.nat55 to ptr, !dbg !511
  %call59 = call ptr @vela_str_concat3(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), ptr %a.ptr58, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !511
  %r.nat60 = ptrtoint ptr %call59 to i64, !dbg !511
  %a.ptr61 = inttoptr i64 %r.nat60 to ptr, !dbg !511
  %a.ptr62 = inttoptr i64 %call10 to ptr, !dbg !511
  %call63 = call ptr @vela_str_concat3(ptr %a.ptr61, ptr %a.ptr62, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [83 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !511
  %r.nat64 = ptrtoint ptr %call63 to i64, !dbg !511
  %call65 = call i64 @CodegenCtx.error(i64 %ctx57, i64 %r.nat64), !dbg !511
  store i64 0, ptr %ok, align 8, !dbg !509
  br label %merge52, !dbg !509

else51:                                           ; preds = %match.arm
  br label %merge52, !dbg !509

merge52:                                          ; preds = %else51, %then50
  %ifval66 = phi i64 [ 0, %then50 ], [ 0, %else51 ], !dbg !509
  store i64 %ifval66, ptr %match.res, align 8, !dbg !509
  br label %match.end, !dbg !509

match.arm67:                                      ; preds = %match.next
  br label %match.end, !dbg !509
}

declare i64 @Param.__field_get_type_expr(i64)

define i64 @isolated_fn_count_total() !dbg !513 {
entry:
  call void @__cgi_ensure_init(), !dbg !498
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !514
  %call = call i64 @List.len(i64 %__iso_fn_names), !dbg !514
  ret i64 %call, !dbg !514
}

define ptr @isolated_fn_name_at(i64 %0) !dbg !515 {
entry:
  %global_fn_idx = alloca i64, align 8, !dbg !514
  store i64 %0, ptr %global_fn_idx, align 8, !dbg !514
  call void @__cgi_ensure_init(), !dbg !514
  %global_fn_idx1 = load i64, ptr %global_fn_idx, align 8, !dbg !514
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !514
  %call = call i64 @List.len(i64 %__iso_fn_names), !dbg !514
  %ge = icmp sge i64 %global_fn_idx1, %call, !dbg !514
  %ge.i64 = zext i1 %ge to i64, !dbg !514
  %cond = trunc i64 %ge.i64 to i1, !dbg !514
  br i1 %cond, label %then, label %else, !dbg !514

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), !dbg !516

else:                                             ; preds = %entry
  br label %merge, !dbg !516

merge:                                            ; preds = %else
  %__iso_fn_names2 = load i64, ptr @__iso_fn_names, align 8, !dbg !517
  %global_fn_idx3 = load i64, ptr %global_fn_idx, align 8, !dbg !517
  %idx = call i64 @List.__index(i64 %__iso_fn_names2, i64 %global_fn_idx3), !dbg !517
  %ret.ptr = inttoptr i64 %idx to ptr, !dbg !517
  ret ptr %ret.ptr, !dbg !517
}

define i64 @isolated_fn_module_id_at(i64 %0) !dbg !518 {
entry:
  %global_fn_idx = alloca i64, align 8, !dbg !517
  store i64 %0, ptr %global_fn_idx, align 8, !dbg !517
  call void @__cgi_ensure_init(), !dbg !517
  %global_fn_idx1 = load i64, ptr %global_fn_idx, align 8, !dbg !517
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !517
  %call = call i64 @List.len(i64 %__iso_fn_names), !dbg !517
  %ge = icmp sge i64 %global_fn_idx1, %call, !dbg !517
  %ge.i64 = zext i1 %ge to i64, !dbg !517
  %cond = trunc i64 %ge.i64 to i1, !dbg !517
  br i1 %cond, label %then, label %else, !dbg !517

then:                                             ; preds = %entry
  ret i64 0, !dbg !519

else:                                             ; preds = %entry
  br label %merge, !dbg !519

merge:                                            ; preds = %else
  %__iso_fn_vt = load i64, ptr @__iso_fn_vt, align 8, !dbg !520
  %global_fn_idx2 = load i64, ptr %global_fn_idx, align 8, !dbg !520
  %mul = mul i64 %global_fn_idx2, 2, !dbg !520
  %idx = call i64 @List.__index(i64 %__iso_fn_vt, i64 %mul), !dbg !520
  ret i64 %idx, !dbg !520
}

define i64 @isolated_fn_id_at(i64 %0) !dbg !521 {
entry:
  %global_fn_idx = alloca i64, align 8, !dbg !520
  store i64 %0, ptr %global_fn_idx, align 8, !dbg !520
  call void @__cgi_ensure_init(), !dbg !520
  %global_fn_idx1 = load i64, ptr %global_fn_idx, align 8, !dbg !520
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !520
  %call = call i64 @List.len(i64 %__iso_fn_names), !dbg !520
  %ge = icmp sge i64 %global_fn_idx1, %call, !dbg !520
  %ge.i64 = zext i1 %ge to i64, !dbg !520
  %cond = trunc i64 %ge.i64 to i1, !dbg !520
  br i1 %cond, label %then, label %else, !dbg !520

then:                                             ; preds = %entry
  ret i64 0, !dbg !522

else:                                             ; preds = %entry
  br label %merge, !dbg !522

merge:                                            ; preds = %else
  %__iso_fn_vt = load i64, ptr @__iso_fn_vt, align 8, !dbg !523
  %global_fn_idx2 = load i64, ptr %global_fn_idx, align 8, !dbg !523
  %mul = mul i64 %global_fn_idx2, 2, !dbg !523
  %add = add i64 %mul, 1, !dbg !523
  %idx = call i64 @List.__index(i64 %__iso_fn_vt, i64 %add), !dbg !523
  ret i64 %idx, !dbg !523
}

define i64 @isolated_fn_argc_at(i64 %0) !dbg !524 {
entry:
  %global_fn_idx = alloca i64, align 8, !dbg !523
  store i64 %0, ptr %global_fn_idx, align 8, !dbg !523
  call void @__cgi_ensure_init(), !dbg !523
  %global_fn_idx1 = load i64, ptr %global_fn_idx, align 8, !dbg !523
  %__iso_fn_argc = load i64, ptr @__iso_fn_argc, align 8, !dbg !523
  %call = call i64 @List.len(i64 %__iso_fn_argc), !dbg !523
  %ge = icmp sge i64 %global_fn_idx1, %call, !dbg !523
  %ge.i64 = zext i1 %ge to i64, !dbg !523
  %cond = trunc i64 %ge.i64 to i1, !dbg !523
  br i1 %cond, label %then, label %else, !dbg !523

then:                                             ; preds = %entry
  ret i64 0, !dbg !525

else:                                             ; preds = %entry
  br label %merge, !dbg !525

merge:                                            ; preds = %else
  %__iso_fn_argc2 = load i64, ptr @__iso_fn_argc, align 8, !dbg !526
  %global_fn_idx3 = load i64, ptr %global_fn_idx, align 8, !dbg !526
  %idx = call i64 @List.__index(i64 %__iso_fn_argc2, i64 %global_fn_idx3), !dbg !526
  ret i64 %idx, !dbg !526
}

define i64 @isolated_fn_has_ret_at(i64 %0) !dbg !527 {
entry:
  %global_fn_idx = alloca i64, align 8, !dbg !526
  store i64 %0, ptr %global_fn_idx, align 8, !dbg !526
  call void @__cgi_ensure_init(), !dbg !526
  %global_fn_idx1 = load i64, ptr %global_fn_idx, align 8, !dbg !526
  %__iso_fn_has_ret = load i64, ptr @__iso_fn_has_ret, align 8, !dbg !526
  %call = call i64 @List.len(i64 %__iso_fn_has_ret), !dbg !526
  %ge = icmp sge i64 %global_fn_idx1, %call, !dbg !526
  %ge.i64 = zext i1 %ge to i64, !dbg !526
  %cond = trunc i64 %ge.i64 to i1, !dbg !526
  br i1 %cond, label %then, label %else, !dbg !526

then:                                             ; preds = %entry
  ret i64 0, !dbg !528

else:                                             ; preds = %entry
  br label %merge, !dbg !528

merge:                                            ; preds = %else
  %__iso_fn_has_ret2 = load i64, ptr @__iso_fn_has_ret, align 8, !dbg !529
  %global_fn_idx3 = load i64, ptr %global_fn_idx, align 8, !dbg !529
  %idx = call i64 @List.__index(i64 %__iso_fn_has_ret2, i64 %global_fn_idx3), !dbg !529
  ret i64 %idx, !dbg !529
}

define i64 @isolated_module_fn_count(i64 %0) !dbg !530 {
entry:
  %mid = alloca i64, align 8, !dbg !529
  store i64 %0, ptr %mid, align 8, !dbg !529
  call void @__cgi_ensure_init(), !dbg !529
  %mid1 = load i64, ptr %mid, align 8, !dbg !533
  %mul = mul i64 %mid1, 5, !dbg !533
  %base = alloca i64, align 8, !dbg !533
  store i64 %mul, ptr %base, align 8, !dbg !533
    #dbg_declare(ptr %base, !532, !DIExpression(), !534)
  %add = add i64 %mul, 4, !dbg !533
  %__iso_module_config = load i64, ptr @__iso_module_config, align 8, !dbg !533
  %call = call i64 @List.len(i64 %__iso_module_config), !dbg !533
  %ge = icmp sge i64 %add, %call, !dbg !533
  %ge.i64 = zext i1 %ge to i64, !dbg !533
  %cond = trunc i64 %ge.i64 to i1, !dbg !533
  br i1 %cond, label %then, label %else, !dbg !533

then:                                             ; preds = %entry
  ret i64 0, !dbg !535

else:                                             ; preds = %entry
  br label %merge, !dbg !535

merge:                                            ; preds = %else
  %__iso_module_config2 = load i64, ptr @__iso_module_config, align 8, !dbg !536
  %add3 = add i64 %mul, 4, !dbg !536
  %idx = call i64 @List.__index(i64 %__iso_module_config2, i64 %add3), !dbg !536
  ret i64 %idx, !dbg !536
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/ffi_isolated.vl", directory: ".")
!2 = distinct !DISubprogram(name: "__cgi_str_eq", linkageName: "__cgi_str_eq", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8}
!6 = !DILocalVariable(name: "an", scope: !2, file: !1, line: 44, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 46, type: !7)
!9 = !DILocation(line: 44, column: 5, scope: !2)
!10 = !DILocation(line: 44, scope: !2)
!11 = !DILocation(line: 45, column: 26, scope: !2)
!12 = !DILocation(line: 46, column: 5, scope: !2)
!13 = !DILocation(line: 46, scope: !2)
!14 = !DILocation(line: 47, column: 5, scope: !2)
!15 = !DILocation(line: 51, column: 5, scope: !2)
!16 = !DILocation(line: 48, column: 45, scope: !2)
!17 = !DILocation(line: 49, column: 11, scope: !2)
!18 = distinct !DISubprogram(name: "__cgi_starts_with", linkageName: "__cgi_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20, !21, !22}
!20 = !DILocalVariable(name: "sn", scope: !18, file: !1, line: 55, type: !7)
!21 = !DILocalVariable(name: "pn", scope: !18, file: !1, line: 56, type: !7)
!22 = !DILocalVariable(name: "i", scope: !18, file: !1, line: 58, type: !7)
!23 = !DILocation(line: 55, column: 5, scope: !18)
!24 = !DILocation(line: 55, scope: !18)
!25 = !DILocation(line: 56, column: 5, scope: !18)
!26 = !DILocation(line: 56, scope: !18)
!27 = !DILocation(line: 57, column: 18, scope: !18)
!28 = !DILocation(line: 58, column: 5, scope: !18)
!29 = !DILocation(line: 58, scope: !18)
!30 = !DILocation(line: 59, column: 5, scope: !18)
!31 = !DILocation(line: 63, column: 5, scope: !18)
!32 = !DILocation(line: 60, column: 50, scope: !18)
!33 = !DILocation(line: 61, column: 11, scope: !18)
!34 = distinct !DISubprogram(name: "__cgi_match_lit", linkageName: "__cgi_match_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !35)
!35 = !{!36, !37, !38}
!36 = !DILocalVariable(name: "sn", scope: !34, file: !1, line: 67, type: !7)
!37 = !DILocalVariable(name: "ln", scope: !34, file: !1, line: 68, type: !7)
!38 = !DILocalVariable(name: "i", scope: !34, file: !1, line: 70, type: !7)
!39 = !DILocation(line: 67, column: 5, scope: !34)
!40 = !DILocation(line: 67, scope: !34)
!41 = !DILocation(line: 68, column: 5, scope: !34)
!42 = !DILocation(line: 68, scope: !34)
!43 = !DILocation(line: 69, column: 26, scope: !34)
!44 = !DILocation(line: 70, column: 5, scope: !34)
!45 = !DILocation(line: 70, scope: !34)
!46 = !DILocation(line: 71, column: 5, scope: !34)
!47 = !DILocation(line: 75, column: 5, scope: !34)
!48 = !DILocation(line: 72, column: 55, scope: !34)
!49 = !DILocation(line: 73, column: 11, scope: !34)
!50 = distinct !DISubprogram(name: "__cgi_find_semi", linkageName: "__cgi_find_semi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53}
!52 = !DILocalVariable(name: "sn", scope: !50, file: !1, line: 79, type: !7)
!53 = !DILocalVariable(name: "i", scope: !50, file: !1, line: 80, type: !7)
!54 = !DILocation(line: 79, column: 5, scope: !50)
!55 = !DILocation(line: 79, scope: !50)
!56 = !DILocation(line: 80, column: 5, scope: !50)
!57 = !DILocation(line: 80, scope: !50)
!58 = !DILocation(line: 81, column: 5, scope: !50)
!59 = !DILocation(line: 85, column: 5, scope: !50)
!60 = !DILocation(line: 82, column: 34, scope: !50)
!61 = !DILocation(line: 83, column: 11, scope: !50)
!62 = distinct !DISubprogram(name: "__cgi_parse_u64", linkageName: "__cgi_parse_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !63)
!63 = !{!64, !65, !66}
!64 = !DILocalVariable(name: "val", scope: !62, file: !1, line: 95, type: !7)
!65 = !DILocalVariable(name: "i", scope: !62, file: !1, line: 96, type: !7)
!66 = !DILocalVariable(name: "c", scope: !62, file: !1, line: 98, type: !7)
!67 = !DILocation(line: 94, column: 23, scope: !62)
!68 = !DILocation(line: 95, column: 5, scope: !62)
!69 = !DILocation(line: 95, scope: !62)
!70 = !DILocation(line: 96, column: 5, scope: !62)
!71 = !DILocation(line: 96, scope: !62)
!72 = !DILocation(line: 97, column: 5, scope: !62)
!73 = !DILocation(line: 98, column: 9, scope: !62)
!74 = !DILocation(line: 98, scope: !62)
!75 = !DILocation(line: 103, column: 5, scope: !62)
!76 = !DILocation(line: 99, column: 31, scope: !62)
!77 = !DILocation(line: 100, column: 13, scope: !62)
!78 = !DILocation(line: 101, column: 11, scope: !62)
!79 = distinct !DISubprogram(name: "__cgi_default_cfg", linkageName: "__cgi_default_cfg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!80 = !DILocation(line: 116, column: 5, scope: !79)
!81 = distinct !DISubprogram(name: "__cgi_decode", linkageName: "__cgi_decode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !82)
!82 = !{!83, !84, !85, !86, !87, !88, !89}
!83 = !DILocalVariable(name: "pos", scope: !81, file: !1, line: 123, type: !7)
!84 = !DILocalVariable(name: "seg_end", scope: !81, file: !1, line: 129, type: !7)
!85 = !DILocalVariable(name: "pool", scope: !81, file: !1, line: 142, type: !7)
!86 = !DILocalVariable(name: "rb", scope: !81, file: !1, line: 152, type: !7)
!87 = !DILocalVariable(name: "restart", scope: !81, file: !1, line: 153, type: !7)
!88 = !DILocalVariable(name: "timeout", scope: !81, file: !1, line: 162, type: !7)
!89 = !DILocalVariable(name: "max_mem", scope: !81, file: !1, line: 172, type: !7)
!90 = !DILocation(line: 121, column: 9, scope: !81)
!91 = !DILocation(line: 123, column: 5, scope: !81)
!92 = !DILocation(line: 123, scope: !81)
!93 = !DILocation(line: 126, column: 9, scope: !81)
!94 = !DILocation(line: 128, column: 9, scope: !81)
!95 = !DILocation(line: 129, column: 5, scope: !81)
!96 = !DILocation(line: 129, scope: !81)
!97 = !DILocation(line: 132, column: 9, scope: !81)
!98 = !DILocation(line: 134, column: 29, scope: !81)
!99 = !DILocation(line: 135, column: 9, scope: !81)
!100 = !DILocation(line: 138, column: 9, scope: !81)
!101 = !DILocation(line: 140, column: 9, scope: !81)
!102 = !DILocation(line: 141, column: 13, scope: !81)
!103 = !DILocation(line: 142, column: 5, scope: !81)
!104 = !DILocation(line: 142, scope: !81)
!105 = !DILocation(line: 143, column: 44, scope: !81)
!106 = !DILocation(line: 144, column: 9, scope: !81)
!107 = !DILocation(line: 147, column: 9, scope: !81)
!108 = !DILocation(line: 149, column: 9, scope: !81)
!109 = !DILocation(line: 150, column: 13, scope: !81)
!110 = !DILocation(line: 151, column: 29, scope: !81)
!111 = !DILocation(line: 152, column: 5, scope: !81)
!112 = !DILocation(line: 152, scope: !81)
!113 = !DILocation(line: 153, column: 5, scope: !81)
!114 = !DILocation(line: 153, scope: !81)
!115 = !DILocation(line: 154, column: 27, scope: !81)
!116 = !DILocation(line: 154, column: 73, scope: !81)
!117 = !DILocation(line: 155, column: 9, scope: !81)
!118 = !DILocation(line: 154, column: 60, scope: !81)
!119 = !DILocation(line: 158, column: 9, scope: !81)
!120 = !DILocation(line: 160, column: 9, scope: !81)
!121 = !DILocation(line: 161, column: 13, scope: !81)
!122 = !DILocation(line: 162, column: 5, scope: !81)
!123 = !DILocation(line: 162, scope: !81)
!124 = !DILocation(line: 163, column: 50, scope: !81)
!125 = !DILocation(line: 164, column: 9, scope: !81)
!126 = !DILocation(line: 167, column: 9, scope: !81)
!127 = !DILocation(line: 169, column: 9, scope: !81)
!128 = !DILocation(line: 170, column: 13, scope: !81)
!129 = !DILocation(line: 171, column: 37, scope: !81)
!130 = !DILocation(line: 172, column: 5, scope: !81)
!131 = !DILocation(line: 172, scope: !81)
!132 = !DILocation(line: 173, column: 50, scope: !81)
!133 = !DILocation(line: 175, column: 5, scope: !81)
!134 = distinct !DISubprogram(name: "__cgi_find_iso_annot", linkageName: "__cgi_find_iso_annot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !135)
!135 = !{!136, !137, !138, !139}
!136 = !DILocalVariable(name: "annots", scope: !134, file: !1, line: 187, type: !7)
!137 = !DILocalVariable(name: "n", scope: !134, file: !1, line: 188, type: !7)
!138 = !DILocalVariable(name: "i", scope: !134, file: !1, line: 189, type: !7)
!139 = !DILocalVariable(name: "a", scope: !134, file: !1, line: 191, type: !7)
!140 = !DILocation(line: 187, column: 5, scope: !134)
!141 = !DILocation(line: 187, scope: !134)
!142 = !DILocation(line: 188, column: 5, scope: !134)
!143 = !DILocation(line: 188, scope: !134)
!144 = !DILocation(line: 189, column: 5, scope: !134)
!145 = !DILocation(line: 189, scope: !134)
!146 = !DILocation(line: 190, column: 5, scope: !134)
!147 = !DILocation(line: 191, column: 9, scope: !134)
!148 = !DILocation(line: 191, scope: !134)
!149 = !DILocation(line: 195, column: 5, scope: !134)
!150 = !DILocation(line: 192, column: 48, scope: !134)
!151 = !DILocation(line: 193, column: 11, scope: !134)
!152 = distinct !DISubprogram(name: "__cgi_ensure_init", linkageName: "__cgi_ensure_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 216, column: 32, scope: !152)
!154 = !DILocation(line: 217, column: 22, scope: !152)
!155 = !DILocation(line: 218, column: 20, scope: !152)
!156 = !DILocation(line: 219, column: 17, scope: !152)
!157 = !DILocation(line: 220, column: 25, scope: !152)
!158 = !DILocation(line: 221, column: 19, scope: !152)
!159 = !DILocation(line: 222, column: 22, scope: !152)
!160 = distinct !DISubprogram(name: "CodegenCtx.register_isolated_foreign_block", linkageName: "CodegenCtx.register_isolated_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !161)
!161 = !{!162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174}
!162 = !DILocalVariable(name: "encoded", scope: !160, file: !1, line: 233, type: !7)
!163 = !DILocalVariable(name: "cfg", scope: !160, file: !1, line: 235, type: !7)
!164 = !DILocalVariable(name: "funcs", scope: !160, file: !1, line: 241, type: !7)
!165 = !DILocalVariable(name: "fcount", scope: !160, file: !1, line: 242, type: !7)
!166 = !DILocalVariable(name: "first_fn", scope: !160, file: !1, line: 247, type: !7)
!167 = !DILocalVariable(name: "first_name", scope: !160, file: !1, line: 248, type: !7)
!168 = !DILocalVariable(name: "mid", scope: !160, file: !1, line: 254, type: !7)
!169 = !DILocalVariable(name: "fi", scope: !160, file: !1, line: 261, type: !7)
!170 = !DILocalVariable(name: "fd", scope: !160, file: !1, line: 263, type: !7)
!171 = !DILocalVariable(name: "fname", scope: !160, file: !1, line: 264, type: !7)
!172 = !DILocalVariable(name: "params", scope: !160, file: !1, line: 269, type: !7)
!173 = !DILocalVariable(name: "ret", scope: !160, file: !1, line: 271, type: !7)
!174 = !DILocalVariable(name: "has_ret", scope: !160, file: !1, line: 272, type: !7)
!175 = !DILocation(line: 233, column: 9, scope: !160)
!176 = !DILocation(line: 233, scope: !160)
!177 = !DILocation(line: 234, column: 40, scope: !160)
!178 = !DILocation(line: 235, column: 9, scope: !160)
!179 = !DILocation(line: 235, scope: !160)
!180 = !DILocation(line: 239, column: 13, scope: !160)
!181 = !DILocation(line: 241, column: 9, scope: !160)
!182 = !DILocation(line: 241, scope: !160)
!183 = !DILocation(line: 242, column: 9, scope: !160)
!184 = !DILocation(line: 242, scope: !160)
!185 = !DILocation(line: 243, column: 26, scope: !160)
!186 = !DILocation(line: 247, column: 9, scope: !160)
!187 = !DILocation(line: 247, scope: !160)
!188 = !DILocation(line: 248, column: 9, scope: !160)
!189 = !DILocation(line: 248, scope: !160)
!190 = !DILocation(line: 250, column: 13, scope: !160)
!191 = !DILocation(line: 254, column: 9, scope: !160)
!192 = !DILocation(line: 254, scope: !160)
!193 = !DILocation(line: 261, column: 9, scope: !160)
!194 = !DILocation(line: 261, scope: !160)
!195 = !DILocation(line: 262, column: 9, scope: !160)
!196 = !DILocation(line: 263, column: 13, scope: !160)
!197 = !DILocation(line: 263, scope: !160)
!198 = !DILocation(line: 264, column: 13, scope: !160)
!199 = !DILocation(line: 264, scope: !160)
!200 = !DILocation(line: 269, column: 13, scope: !160)
!201 = !DILocation(line: 269, scope: !160)
!202 = !DILocation(line: 271, column: 13, scope: !160)
!203 = !DILocation(line: 271, scope: !160)
!204 = !DILocation(line: 272, column: 13, scope: !160)
!205 = !DILocation(line: 272, scope: !160)
!206 = !DILocation(line: 278, column: 16, scope: !160)
!207 = !DILocation(line: 274, column: 45, scope: !160)
!208 = distinct !DISubprogram(name: "CodegenCtx.is_isolated_foreign_fn", linkageName: "CodegenCtx.is_isolated_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !209)
!209 = !{!210}
!210 = !DILocalVariable(name: "i", scope: !208, file: !1, line: 284, type: !7)
!211 = !DILocation(line: 284, column: 9, scope: !208)
!212 = !DILocation(line: 284, scope: !208)
!213 = !DILocation(line: 285, column: 9, scope: !208)
!214 = !DILocation(line: 286, column: 15, scope: !208)
!215 = !DILocation(line: 289, column: 9, scope: !208)
!216 = !DILocation(line: 287, column: 57, scope: !208)
!217 = distinct !DISubprogram(name: "CodegenCtx.lookup_isolated_module_id", linkageName: "CodegenCtx.lookup_isolated_module_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !218)
!218 = !{!219}
!219 = !DILocalVariable(name: "i", scope: !217, file: !1, line: 294, type: !7)
!220 = !DILocation(line: 294, column: 9, scope: !217)
!221 = !DILocation(line: 294, scope: !217)
!222 = !DILocation(line: 295, column: 9, scope: !217)
!223 = !DILocation(line: 296, column: 15, scope: !217)
!224 = !DILocation(line: 301, column: 9, scope: !217)
!225 = !DILocation(line: 298, column: 17, scope: !217)
!226 = distinct !DISubprogram(name: "CodegenCtx.lookup_isolated_fn_id", linkageName: "CodegenCtx.lookup_isolated_fn_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !227)
!227 = !{!228}
!228 = !DILocalVariable(name: "i", scope: !226, file: !1, line: 306, type: !7)
!229 = !DILocation(line: 306, column: 9, scope: !226)
!230 = !DILocation(line: 306, scope: !226)
!231 = !DILocation(line: 307, column: 9, scope: !226)
!232 = !DILocation(line: 308, column: 15, scope: !226)
!233 = !DILocation(line: 313, column: 9, scope: !226)
!234 = !DILocation(line: 310, column: 17, scope: !226)
!235 = distinct !DISubprogram(name: "CodegenCtx.isolated_module_count", linkageName: "CodegenCtx.isolated_module_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!236 = !DILocation(line: 318, column: 9, scope: !235)
!237 = distinct !DISubprogram(name: "reset_isolated_registry", linkageName: "reset_isolated_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!238 = !DILocation(line: 328, column: 20, scope: !237)
!239 = !DILocation(line: 329, column: 17, scope: !237)
!240 = !DILocation(line: 330, column: 25, scope: !237)
!241 = !DILocation(line: 331, column: 19, scope: !237)
!242 = !DILocation(line: 332, column: 22, scope: !237)
!243 = !DILocation(line: 333, column: 22, scope: !237)
!244 = distinct !DISubprogram(name: "pre_register_isolated_foreign_blocks", linkageName: "pre_register_isolated_foreign_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !245)
!245 = !{!246, !247}
!246 = !DILocalVariable(name: "n", scope: !244, file: !1, line: 346, type: !7)
!247 = !DILocalVariable(name: "decl", scope: !244, file: !1, line: 348, type: !7)
!248 = !DILocation(line: 346, column: 5, scope: !244)
!249 = !DILocation(line: 346, scope: !244)
!250 = !DILocation(line: 347, column: 5, scope: !244)
!251 = !DILocation(line: 348, column: 9, scope: !244)
!252 = !DILocation(line: 348, scope: !244)
!253 = distinct !DISubprogram(name: "__cgi_type_supported", linkageName: "__cgi_type_supported", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !254)
!254 = !{!255}
!255 = !DILocalVariable(name: "nm", scope: !253, file: !1, line: 368, type: !7)
!256 = !DILocation(line: 382, column: 16, scope: !253)
!257 = !DILocation(line: 384, column: 5, scope: !253)
!258 = !DILocation(line: 366, column: 33, scope: !253)
!259 = !DILocation(line: 368, column: 13, scope: !253)
!260 = !DILocation(line: 368, scope: !253)
!261 = !DILocation(line: 380, column: 13, scope: !253)
!262 = !DILocation(line: 369, column: 41, scope: !253)
!263 = !DILocation(line: 370, column: 42, scope: !253)
!264 = !DILocation(line: 371, column: 42, scope: !253)
!265 = !DILocation(line: 372, column: 42, scope: !253)
!266 = !DILocation(line: 373, column: 44, scope: !253)
!267 = !DILocation(line: 374, column: 41, scope: !253)
!268 = !DILocation(line: 375, column: 42, scope: !253)
!269 = !DILocation(line: 376, column: 42, scope: !253)
!270 = !DILocation(line: 377, column: 42, scope: !253)
!271 = !DILocation(line: 378, column: 44, scope: !253)
!272 = !DILocation(line: 379, column: 43, scope: !253)
!273 = distinct !DISubprogram(name: "__cgi_type_name_for_diag", linkageName: "__cgi_type_name_for_diag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!274 = !DILocation(line: 395, column: 16, scope: !273)
!275 = !DILocation(line: 397, column: 5, scope: !273)
!276 = !DILocation(line: 389, column: 32, scope: !273)
!277 = !DILocation(line: 390, column: 33, scope: !273)
!278 = !DILocation(line: 391, column: 30, scope: !273)
!279 = !DILocation(line: 392, column: 32, scope: !273)
!280 = !DILocation(line: 393, column: 32, scope: !273)
!281 = !DILocation(line: 394, column: 34, scope: !273)
!282 = distinct !DISubprogram(name: "__cgi_get_dispatch_fn", linkageName: "__cgi_get_dispatch_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !283)
!283 = !{!284, !285, !286, !287}
!284 = !DILocalVariable(name: "name", scope: !282, file: !1, line: 407, type: !7)
!285 = !DILocalVariable(name: "fn_val", scope: !282, file: !1, line: 408, type: !7)
!286 = !DILocalVariable(name: "params", scope: !282, file: !1, line: 410, type: !7)
!287 = !DILocalVariable(name: "ty", scope: !282, file: !1, line: 416, type: !7)
!288 = !DILocation(line: 407, column: 5, scope: !282)
!289 = !DILocation(line: 407, scope: !282)
!290 = !DILocation(line: 408, column: 5, scope: !282)
!291 = !DILocation(line: 408, scope: !282)
!292 = !DILocation(line: 409, column: 22, scope: !282)
!293 = !DILocation(line: 410, column: 5, scope: !282)
!294 = !DILocation(line: 410, scope: !282)
!295 = !DILocation(line: 416, column: 5, scope: !282)
!296 = !DILocation(line: 416, scope: !282)
!297 = !DILocation(line: 417, column: 5, scope: !282)
!298 = distinct !DISubprogram(name: "__cgi_get_dispatch_fn_ty", linkageName: "__cgi_get_dispatch_fn_ty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !299)
!299 = !{!300}
!300 = !DILocalVariable(name: "params", scope: !298, file: !1, line: 421, type: !7)
!301 = !DILocation(line: 421, column: 5, scope: !298)
!302 = !DILocation(line: 421, scope: !298)
!303 = !DILocation(line: 427, column: 5, scope: !298)
!304 = distinct !DISubprogram(name: "__cgi_get_pack_fn", linkageName: "__cgi_get_pack_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !305)
!305 = !{!306, !307, !308, !309}
!306 = !DILocalVariable(name: "name", scope: !304, file: !1, line: 433, type: !7)
!307 = !DILocalVariable(name: "fn_val", scope: !304, file: !1, line: 434, type: !7)
!308 = !DILocalVariable(name: "params", scope: !304, file: !1, line: 436, type: !7)
!309 = !DILocalVariable(name: "ty", scope: !304, file: !1, line: 441, type: !7)
!310 = !DILocation(line: 433, column: 5, scope: !304)
!311 = !DILocation(line: 433, scope: !304)
!312 = !DILocation(line: 434, column: 5, scope: !304)
!313 = !DILocation(line: 434, scope: !304)
!314 = !DILocation(line: 435, column: 22, scope: !304)
!315 = !DILocation(line: 436, column: 5, scope: !304)
!316 = !DILocation(line: 436, scope: !304)
!317 = !DILocation(line: 441, column: 5, scope: !304)
!318 = !DILocation(line: 441, scope: !304)
!319 = !DILocation(line: 442, column: 5, scope: !304)
!320 = distinct !DISubprogram(name: "__cgi_get_pack_fn_ty", linkageName: "__cgi_get_pack_fn_ty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !321)
!321 = !{!322}
!322 = !DILocalVariable(name: "params", scope: !320, file: !1, line: 446, type: !7)
!323 = !DILocation(line: 446, column: 5, scope: !320)
!324 = !DILocation(line: 446, scope: !320)
!325 = !DILocation(line: 451, column: 5, scope: !320)
!326 = distinct !DISubprogram(name: "__cgi_get_register_fn", linkageName: "__cgi_get_register_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !327)
!327 = !{!328, !329, !330, !331}
!328 = !DILocalVariable(name: "name", scope: !326, file: !1, line: 458, type: !7)
!329 = !DILocalVariable(name: "fn_val", scope: !326, file: !1, line: 459, type: !7)
!330 = !DILocalVariable(name: "params", scope: !326, file: !1, line: 461, type: !7)
!331 = !DILocalVariable(name: "ty", scope: !326, file: !1, line: 467, type: !7)
!332 = !DILocation(line: 458, column: 5, scope: !326)
!333 = !DILocation(line: 458, scope: !326)
!334 = !DILocation(line: 459, column: 5, scope: !326)
!335 = !DILocation(line: 459, scope: !326)
!336 = !DILocation(line: 460, column: 22, scope: !326)
!337 = !DILocation(line: 461, column: 5, scope: !326)
!338 = !DILocation(line: 461, scope: !326)
!339 = !DILocation(line: 467, column: 5, scope: !326)
!340 = !DILocation(line: 467, scope: !326)
!341 = !DILocation(line: 468, column: 5, scope: !326)
!342 = distinct !DISubprogram(name: "__cgi_get_register_fn_ty", linkageName: "__cgi_get_register_fn_ty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !343)
!343 = !{!344}
!344 = !DILocalVariable(name: "params", scope: !342, file: !1, line: 472, type: !7)
!345 = !DILocation(line: 472, column: 5, scope: !342)
!346 = !DILocation(line: 472, scope: !342)
!347 = !DILocation(line: 478, column: 5, scope: !342)
!348 = distinct !DISubprogram(name: "codegen_isolated_call", linkageName: "codegen_isolated_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !349)
!349 = !{!350, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360, !361, !362, !363, !364, !365, !366, !367, !368, !369, !370, !371, !372}
!350 = !DILocalVariable(name: "mid", scope: !348, file: !1, line: 501, type: !7)
!351 = !DILocalVariable(name: "fid", scope: !348, file: !1, line: 502, type: !7)
!352 = !DILocalVariable(name: "args", scope: !348, file: !1, line: 504, type: !7)
!353 = !DILocalVariable(name: "arg_count", scope: !348, file: !1, line: 505, type: !7)
!354 = !DILocalVariable(name: "arg_vals", scope: !348, file: !1, line: 510, type: !7)
!355 = !DILocalVariable(name: "ai", scope: !348, file: !1, line: 511, type: !7)
!356 = !DILocalVariable(name: "v", scope: !348, file: !1, line: 513, type: !7)
!357 = !DILocalVariable(name: "slots", scope: !348, file: !1, line: 522, type: !7)
!358 = !DILocalVariable(name: "arr_ty", scope: !348, file: !1, line: 524, type: !7)
!359 = !DILocalVariable(name: "args_alloca", scope: !348, file: !1, line: 525, type: !7)
!360 = !DILocalVariable(name: "args_addr", scope: !348, file: !1, line: 526, type: !7)
!361 = !DILocalVariable(name: "pack_fn", scope: !348, file: !1, line: 529, type: !7)
!362 = !DILocalVariable(name: "pack_ty", scope: !348, file: !1, line: 530, type: !7)
!363 = !DILocalVariable(name: "pi", scope: !348, file: !1, line: 531, type: !7)
!364 = !DILocalVariable(name: "idx_const", scope: !348, file: !1, line: 533, type: !7)
!365 = !DILocalVariable(name: "tag_const", scope: !348, file: !1, line: 534, type: !7)
!366 = !DILocalVariable(name: "pack_args", scope: !348, file: !1, line: 535, type: !7)
!367 = !DILocalVariable(name: "out_alloca", scope: !348, file: !1, line: 545, type: !7)
!368 = !DILocalVariable(name: "out_addr", scope: !348, file: !1, line: 547, type: !7)
!369 = !DILocalVariable(name: "disp_fn", scope: !348, file: !1, line: 550, type: !7)
!370 = !DILocalVariable(name: "disp_ty", scope: !348, file: !1, line: 551, type: !7)
!371 = !DILocalVariable(name: "disp_args", scope: !348, file: !1, line: 552, type: !7)
!372 = !DILocalVariable(name: "result", scope: !348, file: !1, line: 567, type: !7)
!373 = !DILocation(line: 501, column: 5, scope: !348)
!374 = !DILocation(line: 501, scope: !348)
!375 = !DILocation(line: 502, column: 5, scope: !348)
!376 = !DILocation(line: 502, scope: !348)
!377 = !DILocation(line: 504, column: 5, scope: !348)
!378 = !DILocation(line: 504, scope: !348)
!379 = !DILocation(line: 505, column: 5, scope: !348)
!380 = !DILocation(line: 505, scope: !348)
!381 = !DILocation(line: 510, column: 5, scope: !348)
!382 = !DILocation(line: 510, scope: !348)
!383 = !DILocation(line: 511, column: 5, scope: !348)
!384 = !DILocation(line: 511, scope: !348)
!385 = !DILocation(line: 512, column: 5, scope: !348)
!386 = !DILocation(line: 513, column: 9, scope: !348)
!387 = !DILocation(line: 513, scope: !348)
!388 = !DILocation(line: 522, column: 5, scope: !348)
!389 = !DILocation(line: 522, scope: !348)
!390 = !DILocation(line: 514, column: 23, scope: !348)
!391 = !DILocation(line: 516, column: 12, scope: !348)
!392 = !DILocation(line: 523, column: 27, scope: !348)
!393 = !DILocation(line: 524, column: 5, scope: !348)
!394 = !DILocation(line: 524, scope: !348)
!395 = !DILocation(line: 525, column: 5, scope: !348)
!396 = !DILocation(line: 525, scope: !348)
!397 = !DILocation(line: 526, column: 5, scope: !348)
!398 = !DILocation(line: 526, scope: !348)
!399 = !DILocation(line: 529, column: 5, scope: !348)
!400 = !DILocation(line: 529, scope: !348)
!401 = !DILocation(line: 530, column: 5, scope: !348)
!402 = !DILocation(line: 530, scope: !348)
!403 = !DILocation(line: 531, column: 5, scope: !348)
!404 = !DILocation(line: 531, scope: !348)
!405 = !DILocation(line: 532, column: 5, scope: !348)
!406 = !DILocation(line: 533, column: 9, scope: !348)
!407 = !DILocation(line: 533, scope: !348)
!408 = !DILocation(line: 534, column: 9, scope: !348)
!409 = !DILocation(line: 534, scope: !348)
!410 = !DILocation(line: 535, column: 9, scope: !348)
!411 = !DILocation(line: 535, scope: !348)
!412 = !DILocation(line: 541, column: 12, scope: !348)
!413 = !DILocation(line: 545, column: 5, scope: !348)
!414 = !DILocation(line: 545, scope: !348)
!415 = !DILocation(line: 547, column: 5, scope: !348)
!416 = !DILocation(line: 547, scope: !348)
!417 = !DILocation(line: 550, column: 5, scope: !348)
!418 = !DILocation(line: 550, scope: !348)
!419 = !DILocation(line: 551, column: 5, scope: !348)
!420 = !DILocation(line: 551, scope: !348)
!421 = !DILocation(line: 552, column: 5, scope: !348)
!422 = !DILocation(line: 552, scope: !348)
!423 = !DILocation(line: 567, column: 5, scope: !348)
!424 = !DILocation(line: 567, scope: !348)
!425 = !DILocation(line: 568, column: 5, scope: !348)
!426 = distinct !DISubprogram(name: "emit_isolated_module_registration", linkageName: "emit_isolated_module_registration", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !427)
!427 = !{!428, !429, !430, !431, !432, !433, !434, !435, !436, !437}
!428 = !DILocalVariable(name: "n", scope: !426, file: !1, line: 576, type: !7)
!429 = !DILocalVariable(name: "reg_fn", scope: !426, file: !1, line: 578, type: !7)
!430 = !DILocalVariable(name: "reg_ty", scope: !426, file: !1, line: 579, type: !7)
!431 = !DILocalVariable(name: "mid", scope: !426, file: !1, line: 580, type: !7)
!432 = !DILocalVariable(name: "base", scope: !426, file: !1, line: 582, type: !7)
!433 = !DILocalVariable(name: "pool", scope: !426, file: !1, line: 583, type: !7)
!434 = !DILocalVariable(name: "restart", scope: !426, file: !1, line: 584, type: !7)
!435 = !DILocalVariable(name: "timeout_ms", scope: !426, file: !1, line: 585, type: !7)
!436 = !DILocalVariable(name: "max_mem", scope: !426, file: !1, line: 586, type: !7)
!437 = !DILocalVariable(name: "rargs", scope: !426, file: !1, line: 587, type: !7)
!438 = !DILocation(line: 576, column: 5, scope: !426)
!439 = !DILocation(line: 576, scope: !426)
!440 = !DILocation(line: 577, column: 17, scope: !426)
!441 = !DILocation(line: 578, column: 5, scope: !426)
!442 = !DILocation(line: 578, scope: !426)
!443 = !DILocation(line: 579, column: 5, scope: !426)
!444 = !DILocation(line: 579, scope: !426)
!445 = !DILocation(line: 580, column: 5, scope: !426)
!446 = !DILocation(line: 580, scope: !426)
!447 = !DILocation(line: 581, column: 5, scope: !426)
!448 = !DILocation(line: 582, column: 9, scope: !426)
!449 = !DILocation(line: 582, scope: !426)
!450 = !DILocation(line: 583, column: 9, scope: !426)
!451 = !DILocation(line: 583, scope: !426)
!452 = !DILocation(line: 584, column: 9, scope: !426)
!453 = !DILocation(line: 584, scope: !426)
!454 = !DILocation(line: 585, column: 9, scope: !426)
!455 = !DILocation(line: 585, scope: !426)
!456 = !DILocation(line: 586, column: 9, scope: !426)
!457 = !DILocation(line: 586, scope: !426)
!458 = !DILocation(line: 587, column: 9, scope: !426)
!459 = !DILocation(line: 587, scope: !426)
!460 = !DILocation(line: 594, column: 13, scope: !426)
!461 = distinct !DISubprogram(name: "validate_isolated_foreign_block", linkageName: "validate_isolated_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !462)
!462 = !{!463, !464, !465, !466, !467, !468, !469, !470, !471, !472, !473, !474, !475, !476}
!463 = !DILocalVariable(name: "ok", scope: !461, file: !1, line: 609, type: !7)
!464 = !DILocalVariable(name: "funcs", scope: !461, file: !1, line: 610, type: !7)
!465 = !DILocalVariable(name: "fcount", scope: !461, file: !1, line: 611, type: !7)
!466 = !DILocalVariable(name: "fi", scope: !461, file: !1, line: 612, type: !7)
!467 = !DILocalVariable(name: "fd", scope: !461, file: !1, line: 614, type: !7)
!468 = !DILocalVariable(name: "fname", scope: !461, file: !1, line: 615, type: !7)
!469 = !DILocalVariable(name: "params", scope: !461, file: !1, line: 616, type: !7)
!470 = !DILocalVariable(name: "pc", scope: !461, file: !1, line: 617, type: !7)
!471 = !DILocalVariable(name: "pi", scope: !461, file: !1, line: 618, type: !7)
!472 = !DILocalVariable(name: "p", scope: !461, file: !1, line: 620, type: !7)
!473 = !DILocalVariable(name: "pte", scope: !461, file: !1, line: 621, type: !7)
!474 = !DILocalVariable(name: "tname", scope: !461, file: !1, line: 623, type: !7)
!475 = !DILocalVariable(name: "ret", scope: !461, file: !1, line: 633, type: !7)
!476 = !DILocalVariable(name: "tname", scope: !461, file: !1, line: 637, type: !7)
!477 = !DILocation(line: 608, column: 53, scope: !461)
!478 = !DILocation(line: 609, column: 5, scope: !461)
!479 = !DILocation(line: 609, scope: !461)
!480 = !DILocation(line: 610, column: 5, scope: !461)
!481 = !DILocation(line: 610, scope: !461)
!482 = !DILocation(line: 611, column: 5, scope: !461)
!483 = !DILocation(line: 611, scope: !461)
!484 = !DILocation(line: 612, column: 5, scope: !461)
!485 = !DILocation(line: 612, scope: !461)
!486 = !DILocation(line: 613, column: 5, scope: !461)
!487 = !DILocation(line: 614, column: 9, scope: !461)
!488 = !DILocation(line: 614, scope: !461)
!489 = !DILocation(line: 615, column: 9, scope: !461)
!490 = !DILocation(line: 615, scope: !461)
!491 = !DILocation(line: 616, column: 9, scope: !461)
!492 = !DILocation(line: 616, scope: !461)
!493 = !DILocation(line: 617, column: 9, scope: !461)
!494 = !DILocation(line: 617, scope: !461)
!495 = !DILocation(line: 618, column: 9, scope: !461)
!496 = !DILocation(line: 618, scope: !461)
!497 = !DILocation(line: 619, column: 9, scope: !461)
!498 = !DILocation(line: 650, column: 5, scope: !461)
!499 = !DILocation(line: 620, column: 13, scope: !461)
!500 = !DILocation(line: 620, scope: !461)
!501 = !DILocation(line: 621, column: 13, scope: !461)
!502 = !DILocation(line: 621, scope: !461)
!503 = !DILocation(line: 633, column: 9, scope: !461)
!504 = !DILocation(line: 633, scope: !461)
!505 = !DILocation(line: 623, column: 17, scope: !461)
!506 = !DILocation(line: 623, scope: !461)
!507 = !DILocation(line: 629, column: 20, scope: !461)
!508 = !DILocation(line: 631, column: 16, scope: !461)
!509 = !DILocation(line: 643, column: 24, scope: !461)
!510 = !DILocation(line: 648, column: 12, scope: !461)
!511 = !DILocation(line: 637, column: 21, scope: !461)
!512 = !DILocation(line: 637, scope: !461)
!513 = distinct !DISubprogram(name: "isolated_fn_count_total", linkageName: "isolated_fn_count_total", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!514 = !DILocation(line: 661, column: 5, scope: !513)
!515 = distinct !DISubprogram(name: "isolated_fn_name_at", linkageName: "isolated_fn_name_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!516 = !DILocation(line: 666, column: 48, scope: !515)
!517 = !DILocation(line: 667, column: 5, scope: !515)
!518 = distinct !DISubprogram(name: "isolated_fn_module_id_at", linkageName: "isolated_fn_module_id_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!519 = !DILocation(line: 672, column: 48, scope: !518)
!520 = !DILocation(line: 673, column: 5, scope: !518)
!521 = distinct !DISubprogram(name: "isolated_fn_id_at", linkageName: "isolated_fn_id_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!522 = !DILocation(line: 678, column: 48, scope: !521)
!523 = !DILocation(line: 679, column: 5, scope: !521)
!524 = distinct !DISubprogram(name: "isolated_fn_argc_at", linkageName: "isolated_fn_argc_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!525 = !DILocation(line: 684, column: 47, scope: !524)
!526 = !DILocation(line: 685, column: 5, scope: !524)
!527 = distinct !DISubprogram(name: "isolated_fn_has_ret_at", linkageName: "isolated_fn_has_ret_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!528 = !DILocation(line: 690, column: 50, scope: !527)
!529 = !DILocation(line: 691, column: 5, scope: !527)
!530 = distinct !DISubprogram(name: "isolated_module_fn_count", linkageName: "isolated_module_fn_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !531)
!531 = !{!532}
!532 = !DILocalVariable(name: "base", scope: !530, file: !1, line: 696, type: !7)
!533 = !DILocation(line: 696, column: 5, scope: !530)
!534 = !DILocation(line: 696, scope: !530)
!535 = !DILocation(line: 697, column: 48, scope: !530)
!536 = !DILocation(line: 698, column: 5, scope: !530)

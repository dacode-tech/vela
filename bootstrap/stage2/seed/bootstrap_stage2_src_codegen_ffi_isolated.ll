; ModuleID = 'bootstrap/stage2/src/codegen/ffi_isolated.vl'
source_filename = "bootstrap/stage2/src/codegen/ffi_isolated.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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

declare i64 @LLVMGetNamedFunction(i64, i64)

declare i64 @LLVMAddFunction(i64, i64, i64)

declare i64 @LLVMArrayType2(i64, i64)

declare i64 @LLVMBuildAlloca(i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMBuildPtrToInt(i64, i64, i64, i64)

declare i64 @vela_make_fn_type_typed(i64, i64, i64)

declare i64 @vela_build_call(i64, i64, i64, i64, i64)

declare i64 @codegen_target_ty_size(i64)

declare i64 @codegen_expr(i64, i64)

declare i64 @vela_str_concat3(i64, i64, i64)

declare i64 @digit_str(i64)

declare i64 @byte_at(i64, i64)

declare i64 @strlen(i64)

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @__cgi_str_eq(i64 %0, i64 %1) !dbg !2 {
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

define internal i64 @__cgi_starts_with(i64 %0, i64 %1) !dbg !22 {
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

define internal i64 @__cgi_match_lit(i64 %0, i64 %1, i64 %2) !dbg !38 {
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

define internal i64 @__cgi_find_semi(i64 %0, i64 %1) !dbg !54 {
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

define i64 @CgiU64.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !63
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  %ok = load i64, ptr %f.ptr, align 8, !dbg !63
  ret i64 %ok, !dbg !63
}

define i64 @CgiU64.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !63
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !63
  store i64 %1, ptr %f.ptr, align 8, !dbg !63
  ret i64 0, !dbg !63
}

define i64 @CgiU64.__field_get_val(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !63
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !63
  %val = load i64, ptr %f.ptr, align 8, !dbg !63
  ret i64 %val, !dbg !63
}

define i64 @CgiU64.__field_set_val(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !63
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !63
  store i64 %1, ptr %f.ptr, align 8, !dbg !63
  ret i64 0, !dbg !63
}

define internal i64 @__cgi_parse_u64(i64 %0, i64 %1, i64 %2) !dbg !66 {
entry:
  %s = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %s, align 8, !dbg !63
  %start = alloca i64, align 8, !dbg !63
  store i64 %1, ptr %start, align 8, !dbg !63
  %end = alloca i64, align 8, !dbg !63
  store i64 %2, ptr %end, align 8, !dbg !63
  %end1 = load i64, ptr %end, align 8, !dbg !63, !tbaa !10
  %start2 = load i64, ptr %start, align 8, !dbg !63, !tbaa !10
  %le = icmp sle i64 %end1, %start2, !dbg !63
  %le.i64 = zext i1 %le to i64, !dbg !63
  %cond = trunc i64 %le.i64 to i1, !dbg !63
  br i1 %cond, label %then, label %else, !dbg !63

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !71
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !71
  store i64 0, ptr %field, align 8, !dbg !71
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !71
  store i64 0, ptr %field3, align 8, !dbg !71
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !71
  ret i64 %struct.i64, !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  %val = alloca i64, align 8, !dbg !72
  store i64 0, ptr %val, align 8, !dbg !72, !tbaa !10
    #dbg_declare(ptr %val, !68, !DIExpression(), !73)
  %i = alloca i64, align 8, !dbg !74
  %start4 = load i64, ptr %start, align 8, !dbg !74, !tbaa !10
  store i64 %start4, ptr %i, align 8, !dbg !74, !tbaa !10
    #dbg_declare(ptr %i, !69, !DIExpression(), !75)
  br label %while.cond, !dbg !76

while.cond:                                       ; preds = %merge15, %merge
  %i5 = load i64, ptr %i, align 8, !dbg !76, !tbaa !10
  %end6 = load i64, ptr %end, align 8, !dbg !76, !tbaa !10
  %lt = icmp slt i64 %i5, %end6, !dbg !76
  %lt.i64 = zext i1 %lt to i64, !dbg !76
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !76
  br i1 %cond7, label %while.body, label %while.end, !dbg !76

while.body:                                       ; preds = %while.cond
  %s8 = load i64, ptr %s, align 8, !dbg !77, !tbaa !10
  %i9 = load i64, ptr %i, align 8, !dbg !77, !tbaa !10
  %call = call i64 @byte_at(i64 %s8, i64 %i9), !dbg !77
  %c = alloca i64, align 8, !dbg !77
  store i64 %call, ptr %c, align 8, !dbg !77
    #dbg_declare(ptr %c, !70, !DIExpression(), !78)
  %lt10 = icmp slt i64 %call, 48, !dbg !77
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !77
  %or.l = trunc i64 %lt.i6411 to i1, !dbg !77
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !77

while.end:                                        ; preds = %while.cond
  %struct23 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !79
  %field24 = getelementptr inbounds nuw { i64, i64 }, ptr %struct23, i32 0, i32 0, !dbg !79
  store i64 1, ptr %field24, align 8, !dbg !79
  %val25 = load i64, ptr %val, align 8, !dbg !79, !tbaa !10
  %field26 = getelementptr inbounds nuw { i64, i64 }, ptr %struct23, i32 0, i32 1, !dbg !79
  store i64 %val25, ptr %field26, align 8, !dbg !79
  %struct.i6427 = ptrtoint ptr %struct23 to i64, !dbg !79
  ret i64 %struct.i6427, !dbg !79

or.rhs:                                           ; preds = %while.body
  %gt = icmp sgt i64 %call, 57, !dbg !77
  %gt.i64 = zext i1 %gt to i64, !dbg !77
  br label %or.merge, !dbg !77

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %gt.i64, %or.rhs ], !dbg !77
  %cond12 = trunc i64 %or to i1, !dbg !77
  br i1 %cond12, label %then13, label %else14, !dbg !77

then13:                                           ; preds = %or.merge
  %struct16 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !80
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 0, !dbg !80
  store i64 0, ptr %field17, align 8, !dbg !80
  %field18 = getelementptr inbounds nuw { i64, i64 }, ptr %struct16, i32 0, i32 1, !dbg !80
  store i64 0, ptr %field18, align 8, !dbg !80
  %struct.i6419 = ptrtoint ptr %struct16 to i64, !dbg !80
  ret i64 %struct.i6419, !dbg !80

else14:                                           ; preds = %or.merge
  br label %merge15, !dbg !80

merge15:                                          ; preds = %else14
  %val20 = load i64, ptr %val, align 8, !dbg !81, !tbaa !10
  %mul = mul i64 %val20, 10, !dbg !81
  %sub = sub i64 %call, 48, !dbg !81
  %add = add i64 %mul, %sub, !dbg !81
  store i64 %add, ptr %val, align 8, !dbg !81, !tbaa !10
  %i21 = load i64, ptr %i, align 8, !dbg !82, !tbaa !10
  %add22 = add i64 %i21, 1, !dbg !82
  store i64 %add22, ptr %i, align 8, !dbg !82, !tbaa !10
  br label %while.cond, !dbg !82
}

declare noalias ptr @malloc(i32)

define i64 @CgiCfg.__field_get_ok(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %ok = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %ok, !dbg !79
}

define i64 @CgiCfg.__field_set_ok(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @CgiCfg.__field_get_pool(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  %pool = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %pool, !dbg !79
}

define i64 @CgiCfg.__field_set_pool(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @CgiCfg.__field_get_restart(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  %restart = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %restart, !dbg !79
}

define i64 @CgiCfg.__field_set_restart(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @CgiCfg.__field_get_timeout_ms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  %timeout_ms = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %timeout_ms, !dbg !79
}

define i64 @CgiCfg.__field_set_timeout_ms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define i64 @CgiCfg.__field_get_max_mem(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  %max_mem = load i64, ptr %f.ptr, align 8, !dbg !79
  ret i64 %max_mem, !dbg !79
}

define i64 @CgiCfg.__field_set_max_mem(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !79
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !79
  store i64 %1, ptr %f.ptr, align 8, !dbg !79
  ret i64 0, !dbg !79
}

define internal i64 @__cgi_default_cfg() !dbg !83 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !84
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !84
  store i64 0, ptr %field, align 8, !dbg !84
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !84
  store i64 0, ptr %field1, align 8, !dbg !84
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !84
  store i64 0, ptr %field2, align 8, !dbg !84
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !84
  store i64 0, ptr %field3, align 8, !dbg !84
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !84
  store i64 0, ptr %field4, align 8, !dbg !84
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !84
  ret i64 %struct.i64, !dbg !84
}

define internal i64 @__cgi_decode(i64 %0) !dbg !85 {
entry:
  %encoded = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %encoded, align 8, !dbg !84
  %encoded1 = load i64, ptr %encoded, align 8, !dbg !84, !tbaa !10
  %call = call i64 @__cgi_starts_with(i64 %encoded1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64)), !dbg !84
  %eq = icmp eq i64 %call, 0, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %cond = trunc i64 %eq.i64 to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  %call2 = call i64 @__cgi_default_cfg(), !dbg !94
  ret i64 %call2, !dbg !94

else:                                             ; preds = %entry
  br label %merge, !dbg !94

merge:                                            ; preds = %else
  %pos = alloca i64, align 8, !dbg !95
  store i64 9, ptr %pos, align 8, !dbg !95, !tbaa !10
    #dbg_declare(ptr %pos, !87, !DIExpression(), !96)
  %encoded3 = load i64, ptr %encoded, align 8, !dbg !95, !tbaa !10
  %pos4 = load i64, ptr %pos, align 8, !dbg !95, !tbaa !10
  %call5 = call i64 @__cgi_match_lit(i64 %encoded3, i64 %pos4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !95
  %eq6 = icmp eq i64 %call5, 0, !dbg !95
  %eq.i647 = zext i1 %eq6 to i64, !dbg !95
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !95
  br i1 %cond8, label %then9, label %else10, !dbg !95

then9:                                            ; preds = %merge
  %call12 = call i64 @__cgi_default_cfg(), !dbg !97
  ret i64 %call12, !dbg !97

else10:                                           ; preds = %merge
  br label %merge11, !dbg !97

merge11:                                          ; preds = %else10
  %pos13 = load i64, ptr %pos, align 8, !dbg !98, !tbaa !10
  %add = add i64 %pos13, 10, !dbg !98
  store i64 %add, ptr %pos, align 8, !dbg !98, !tbaa !10
  %seg_end = alloca i64, align 8, !dbg !99
  %encoded14 = load i64, ptr %encoded, align 8, !dbg !99, !tbaa !10
  %pos15 = load i64, ptr %pos, align 8, !dbg !99, !tbaa !10
  %call16 = call i64 @__cgi_find_semi(i64 %encoded14, i64 %pos15), !dbg !99
  store i64 %call16, ptr %seg_end, align 8, !dbg !99, !tbaa !10
    #dbg_declare(ptr %seg_end, !88, !DIExpression(), !100)
  %encoded17 = load i64, ptr %encoded, align 8, !dbg !99, !tbaa !10
  %pos18 = load i64, ptr %pos, align 8, !dbg !99, !tbaa !10
  %call19 = call i64 @__cgi_match_lit(i64 %encoded17, i64 %pos18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !99
  %eq20 = icmp eq i64 %call19, 0, !dbg !99
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !99
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !99
  br i1 %cond22, label %then23, label %else24, !dbg !99

then23:                                           ; preds = %merge11
  %call26 = call i64 @__cgi_default_cfg(), !dbg !101
  ret i64 %call26, !dbg !101

else24:                                           ; preds = %merge11
  br label %merge25, !dbg !101

merge25:                                          ; preds = %else24
  %seg_end27 = load i64, ptr %seg_end, align 8, !dbg !101, !tbaa !10
  %pos28 = load i64, ptr %pos, align 8, !dbg !101, !tbaa !10
  %add29 = add i64 %pos28, 5, !dbg !101
  %ne = icmp ne i64 %seg_end27, %add29, !dbg !101
  %ne.i64 = zext i1 %ne to i64, !dbg !101
  %cond30 = trunc i64 %ne.i64 to i1, !dbg !101
  br i1 %cond30, label %then31, label %else32, !dbg !101

then31:                                           ; preds = %merge25
  %call34 = call i64 @__cgi_default_cfg(), !dbg !102
  ret i64 %call34, !dbg !102

else32:                                           ; preds = %merge25
  br label %merge33, !dbg !102

merge33:                                          ; preds = %else32
  %seg_end35 = load i64, ptr %seg_end, align 8, !dbg !103, !tbaa !10
  %add36 = add i64 %seg_end35, 1, !dbg !103
  store i64 %add36, ptr %pos, align 8, !dbg !103, !tbaa !10
  %encoded37 = load i64, ptr %encoded, align 8, !dbg !103, !tbaa !10
  %pos38 = load i64, ptr %pos, align 8, !dbg !103, !tbaa !10
  %call39 = call i64 @__cgi_match_lit(i64 %encoded37, i64 %pos38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !103
  %eq40 = icmp eq i64 %call39, 0, !dbg !103
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !103
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !103
  br i1 %cond42, label %then43, label %else44, !dbg !103

then43:                                           ; preds = %merge33
  %call46 = call i64 @__cgi_default_cfg(), !dbg !104
  ret i64 %call46, !dbg !104

else44:                                           ; preds = %merge33
  br label %merge45, !dbg !104

merge45:                                          ; preds = %else44
  %pos47 = load i64, ptr %pos, align 8, !dbg !105, !tbaa !10
  %add48 = add i64 %pos47, 5, !dbg !105
  store i64 %add48, ptr %pos, align 8, !dbg !105, !tbaa !10
  %encoded49 = load i64, ptr %encoded, align 8, !dbg !106, !tbaa !10
  %pos50 = load i64, ptr %pos, align 8, !dbg !106, !tbaa !10
  %call51 = call i64 @__cgi_find_semi(i64 %encoded49, i64 %pos50), !dbg !106
  store i64 %call51, ptr %seg_end, align 8, !dbg !106, !tbaa !10
  %encoded52 = load i64, ptr %encoded, align 8, !dbg !107, !tbaa !10
  %pos53 = load i64, ptr %pos, align 8, !dbg !107, !tbaa !10
  %seg_end54 = load i64, ptr %seg_end, align 8, !dbg !107, !tbaa !10
  %call55 = call i64 @__cgi_parse_u64(i64 %encoded52, i64 %pos53, i64 %seg_end54), !dbg !107
  %pool = alloca i64, align 8, !dbg !107
  store i64 %call55, ptr %pool, align 8, !dbg !107
    #dbg_declare(ptr %pool, !89, !DIExpression(), !108)
  %s.ptr = inttoptr i64 %call55 to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !107
  %ok = load i64, ptr %field, align 8, !dbg !107
  %eq56 = icmp eq i64 %ok, 0, !dbg !107
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !107
  %or.l = trunc i64 %eq.i6457 to i1, !dbg !107
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !107

or.rhs:                                           ; preds = %merge45
  %s.ptr58 = inttoptr i64 %call55 to ptr, !dbg !107
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !107
  %val = load i64, ptr %field59, align 8, !dbg !107
  %eq60 = icmp eq i64 %val, 0, !dbg !107
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !107
  br label %or.merge, !dbg !107

or.merge:                                         ; preds = %or.rhs, %merge45
  %or = phi i64 [ 1, %merge45 ], [ %eq.i6461, %or.rhs ], !dbg !107
  %cond62 = trunc i64 %or to i1, !dbg !107
  br i1 %cond62, label %then63, label %else64, !dbg !107

then63:                                           ; preds = %or.merge
  %call66 = call i64 @__cgi_default_cfg(), !dbg !109
  ret i64 %call66, !dbg !109

else64:                                           ; preds = %or.merge
  br label %merge65, !dbg !109

merge65:                                          ; preds = %else64
  %seg_end67 = load i64, ptr %seg_end, align 8, !dbg !110, !tbaa !10
  %add68 = add i64 %seg_end67, 1, !dbg !110
  store i64 %add68, ptr %pos, align 8, !dbg !110, !tbaa !10
  %encoded69 = load i64, ptr %encoded, align 8, !dbg !110, !tbaa !10
  %pos70 = load i64, ptr %pos, align 8, !dbg !110, !tbaa !10
  %call71 = call i64 @__cgi_match_lit(i64 %encoded69, i64 %pos70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !110
  %eq72 = icmp eq i64 %call71, 0, !dbg !110
  %eq.i6473 = zext i1 %eq72 to i64, !dbg !110
  %cond74 = trunc i64 %eq.i6473 to i1, !dbg !110
  br i1 %cond74, label %then75, label %else76, !dbg !110

then75:                                           ; preds = %merge65
  %call78 = call i64 @__cgi_default_cfg(), !dbg !111
  ret i64 %call78, !dbg !111

else76:                                           ; preds = %merge65
  br label %merge77, !dbg !111

merge77:                                          ; preds = %else76
  %pos79 = load i64, ptr %pos, align 8, !dbg !112, !tbaa !10
  %add80 = add i64 %pos79, 8, !dbg !112
  store i64 %add80, ptr %pos, align 8, !dbg !112, !tbaa !10
  %encoded81 = load i64, ptr %encoded, align 8, !dbg !113, !tbaa !10
  %pos82 = load i64, ptr %pos, align 8, !dbg !113, !tbaa !10
  %call83 = call i64 @__cgi_find_semi(i64 %encoded81, i64 %pos82), !dbg !113
  store i64 %call83, ptr %seg_end, align 8, !dbg !113, !tbaa !10
  %seg_end84 = load i64, ptr %seg_end, align 8, !dbg !113, !tbaa !10
  %pos85 = load i64, ptr %pos, align 8, !dbg !113, !tbaa !10
  %add86 = add i64 %pos85, 1, !dbg !113
  %ne87 = icmp ne i64 %seg_end84, %add86, !dbg !113
  %ne.i6488 = zext i1 %ne87 to i64, !dbg !113
  %cond89 = trunc i64 %ne.i6488 to i1, !dbg !113
  br i1 %cond89, label %then90, label %else91, !dbg !113

then90:                                           ; preds = %merge77
  %call93 = call i64 @__cgi_default_cfg(), !dbg !114
  ret i64 %call93, !dbg !114

else91:                                           ; preds = %merge77
  br label %merge92, !dbg !114

merge92:                                          ; preds = %else91
  %encoded94 = load i64, ptr %encoded, align 8, !dbg !115, !tbaa !10
  %pos95 = load i64, ptr %pos, align 8, !dbg !115, !tbaa !10
  %call96 = call i64 @byte_at(i64 %encoded94, i64 %pos95), !dbg !115
  %rb = alloca i64, align 8, !dbg !115
  store i64 %call96, ptr %rb, align 8, !dbg !115
    #dbg_declare(ptr %rb, !90, !DIExpression(), !116)
  %restart = alloca i64, align 8, !dbg !117
  store i64 0, ptr %restart, align 8, !dbg !117, !tbaa !10
    #dbg_declare(ptr %restart, !91, !DIExpression(), !118)
  %eq97 = icmp eq i64 %call96, 49, !dbg !117
  %eq.i6498 = zext i1 %eq97 to i64, !dbg !117
  %cond99 = trunc i64 %eq.i6498 to i1, !dbg !117
  br i1 %cond99, label %then100, label %else101, !dbg !117

then100:                                          ; preds = %merge92
  store i64 1, ptr %restart, align 8, !dbg !119, !tbaa !10
  br label %merge102, !dbg !119

else101:                                          ; preds = %merge92
  %eq103 = icmp eq i64 %call96, 48, !dbg !119
  %eq.i64104 = zext i1 %eq103 to i64, !dbg !119
  %cond105 = trunc i64 %eq.i64104 to i1, !dbg !119
  br i1 %cond105, label %then106, label %else107, !dbg !119

merge102:                                         ; preds = %merge108, %then100
  %ifval = phi i64 [ 1, %then100 ], [ 0, %merge108 ], !dbg !120
  %seg_end110 = load i64, ptr %seg_end, align 8, !dbg !121, !tbaa !10
  %add111 = add i64 %seg_end110, 1, !dbg !121
  store i64 %add111, ptr %pos, align 8, !dbg !121, !tbaa !10
  %encoded112 = load i64, ptr %encoded, align 8, !dbg !121, !tbaa !10
  %pos113 = load i64, ptr %pos, align 8, !dbg !121, !tbaa !10
  %call114 = call i64 @__cgi_match_lit(i64 %encoded112, i64 %pos113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !121
  %eq115 = icmp eq i64 %call114, 0, !dbg !121
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !121
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !121
  br i1 %cond117, label %then118, label %else119, !dbg !121

then106:                                          ; preds = %else101
  store i64 0, ptr %restart, align 8, !dbg !122, !tbaa !10
  br label %merge108, !dbg !122

else107:                                          ; preds = %else101
  %call109 = call i64 @__cgi_default_cfg(), !dbg !120
  ret i64 %call109, !dbg !120

merge108:                                         ; preds = %then106
  br label %merge102, !dbg !120

then118:                                          ; preds = %merge102
  %call121 = call i64 @__cgi_default_cfg(), !dbg !123
  ret i64 %call121, !dbg !123

else119:                                          ; preds = %merge102
  br label %merge120, !dbg !123

merge120:                                         ; preds = %else119
  %pos122 = load i64, ptr %pos, align 8, !dbg !124, !tbaa !10
  %add123 = add i64 %pos122, 11, !dbg !124
  store i64 %add123, ptr %pos, align 8, !dbg !124, !tbaa !10
  %encoded124 = load i64, ptr %encoded, align 8, !dbg !125, !tbaa !10
  %pos125 = load i64, ptr %pos, align 8, !dbg !125, !tbaa !10
  %call126 = call i64 @__cgi_find_semi(i64 %encoded124, i64 %pos125), !dbg !125
  store i64 %call126, ptr %seg_end, align 8, !dbg !125, !tbaa !10
  %encoded127 = load i64, ptr %encoded, align 8, !dbg !126, !tbaa !10
  %pos128 = load i64, ptr %pos, align 8, !dbg !126, !tbaa !10
  %seg_end129 = load i64, ptr %seg_end, align 8, !dbg !126, !tbaa !10
  %call130 = call i64 @__cgi_parse_u64(i64 %encoded127, i64 %pos128, i64 %seg_end129), !dbg !126
  %timeout = alloca i64, align 8, !dbg !126
  store i64 %call130, ptr %timeout, align 8, !dbg !126
    #dbg_declare(ptr %timeout, !92, !DIExpression(), !127)
  %s.ptr131 = inttoptr i64 %call130 to ptr, !dbg !126
  %field132 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr131, i32 0, i32 0, !dbg !126
  %ok133 = load i64, ptr %field132, align 8, !dbg !126
  %eq134 = icmp eq i64 %ok133, 0, !dbg !126
  %eq.i64135 = zext i1 %eq134 to i64, !dbg !126
  %or.l136 = trunc i64 %eq.i64135 to i1, !dbg !126
  br i1 %or.l136, label %or.merge138, label %or.rhs137, !dbg !126

or.rhs137:                                        ; preds = %merge120
  %s.ptr139 = inttoptr i64 %call130 to ptr, !dbg !126
  %field140 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr139, i32 0, i32 1, !dbg !126
  %val141 = load i64, ptr %field140, align 8, !dbg !126
  %eq142 = icmp eq i64 %val141, 0, !dbg !126
  %eq.i64143 = zext i1 %eq142 to i64, !dbg !126
  br label %or.merge138, !dbg !126

or.merge138:                                      ; preds = %or.rhs137, %merge120
  %or144 = phi i64 [ 1, %merge120 ], [ %eq.i64143, %or.rhs137 ], !dbg !126
  %cond145 = trunc i64 %or144 to i1, !dbg !126
  br i1 %cond145, label %then146, label %else147, !dbg !126

then146:                                          ; preds = %or.merge138
  %call149 = call i64 @__cgi_default_cfg(), !dbg !128
  ret i64 %call149, !dbg !128

else147:                                          ; preds = %or.merge138
  br label %merge148, !dbg !128

merge148:                                         ; preds = %else147
  %seg_end150 = load i64, ptr %seg_end, align 8, !dbg !129, !tbaa !10
  %add151 = add i64 %seg_end150, 1, !dbg !129
  store i64 %add151, ptr %pos, align 8, !dbg !129, !tbaa !10
  %encoded152 = load i64, ptr %encoded, align 8, !dbg !129, !tbaa !10
  %pos153 = load i64, ptr %pos, align 8, !dbg !129, !tbaa !10
  %call154 = call i64 @__cgi_match_lit(i64 %encoded152, i64 %pos153, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !129
  %eq155 = icmp eq i64 %call154, 0, !dbg !129
  %eq.i64156 = zext i1 %eq155 to i64, !dbg !129
  %cond157 = trunc i64 %eq.i64156 to i1, !dbg !129
  br i1 %cond157, label %then158, label %else159, !dbg !129

then158:                                          ; preds = %merge148
  %call161 = call i64 @__cgi_default_cfg(), !dbg !130
  ret i64 %call161, !dbg !130

else159:                                          ; preds = %merge148
  br label %merge160, !dbg !130

merge160:                                         ; preds = %else159
  %pos162 = load i64, ptr %pos, align 8, !dbg !131, !tbaa !10
  %add163 = add i64 %pos162, 8, !dbg !131
  store i64 %add163, ptr %pos, align 8, !dbg !131, !tbaa !10
  %encoded164 = load i64, ptr %encoded, align 8, !dbg !132, !tbaa !10
  %pos165 = load i64, ptr %pos, align 8, !dbg !132, !tbaa !10
  %call166 = call i64 @__cgi_find_semi(i64 %encoded164, i64 %pos165), !dbg !132
  store i64 %call166, ptr %seg_end, align 8, !dbg !132, !tbaa !10
  %seg_end167 = load i64, ptr %seg_end, align 8, !dbg !132, !tbaa !10
  %encoded168 = load i64, ptr %encoded, align 8, !dbg !132, !tbaa !10
  %call169 = call i64 @strlen(i64 %encoded168), !dbg !132
  %ne170 = icmp ne i64 %seg_end167, %call169, !dbg !132
  %ne.i64171 = zext i1 %ne170 to i64, !dbg !132
  %cond172 = trunc i64 %ne.i64171 to i1, !dbg !132
  br i1 %cond172, label %then173, label %else174, !dbg !132

then173:                                          ; preds = %merge160
  %call176 = call i64 @__cgi_default_cfg(), !dbg !133
  ret i64 %call176, !dbg !133

else174:                                          ; preds = %merge160
  br label %merge175, !dbg !133

merge175:                                         ; preds = %else174
  %encoded177 = load i64, ptr %encoded, align 8, !dbg !134, !tbaa !10
  %pos178 = load i64, ptr %pos, align 8, !dbg !134, !tbaa !10
  %seg_end179 = load i64, ptr %seg_end, align 8, !dbg !134, !tbaa !10
  %call180 = call i64 @__cgi_parse_u64(i64 %encoded177, i64 %pos178, i64 %seg_end179), !dbg !134
  %max_mem = alloca i64, align 8, !dbg !134
  store i64 %call180, ptr %max_mem, align 8, !dbg !134
    #dbg_declare(ptr %max_mem, !93, !DIExpression(), !135)
  %s.ptr181 = inttoptr i64 %call180 to ptr, !dbg !134
  %field182 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr181, i32 0, i32 0, !dbg !134
  %ok183 = load i64, ptr %field182, align 8, !dbg !134
  %eq184 = icmp eq i64 %ok183, 0, !dbg !134
  %eq.i64185 = zext i1 %eq184 to i64, !dbg !134
  %or.l186 = trunc i64 %eq.i64185 to i1, !dbg !134
  br i1 %or.l186, label %or.merge188, label %or.rhs187, !dbg !134

or.rhs187:                                        ; preds = %merge175
  %s.ptr189 = inttoptr i64 %call180 to ptr, !dbg !134
  %field190 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr189, i32 0, i32 1, !dbg !134
  %val191 = load i64, ptr %field190, align 8, !dbg !134
  %eq192 = icmp eq i64 %val191, 0, !dbg !134
  %eq.i64193 = zext i1 %eq192 to i64, !dbg !134
  br label %or.merge188, !dbg !134

or.merge188:                                      ; preds = %or.rhs187, %merge175
  %or194 = phi i64 [ 1, %merge175 ], [ %eq.i64193, %or.rhs187 ], !dbg !134
  %cond195 = trunc i64 %or194 to i1, !dbg !134
  br i1 %cond195, label %then196, label %else197, !dbg !134

then196:                                          ; preds = %or.merge188
  %call199 = call i64 @__cgi_default_cfg(), !dbg !136
  ret i64 %call199, !dbg !136

else197:                                          ; preds = %or.merge188
  br label %merge198, !dbg !136

merge198:                                         ; preds = %else197
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !137
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !137
  store i64 1, ptr %field200, align 8, !dbg !137
  %s.ptr201 = inttoptr i64 %call55 to ptr, !dbg !137
  %field202 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr201, i32 0, i32 1, !dbg !137
  %val203 = load i64, ptr %field202, align 8, !dbg !137
  %field204 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !137
  store i64 %val203, ptr %field204, align 8, !dbg !137
  %restart205 = load i64, ptr %restart, align 8, !dbg !137, !tbaa !10
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !137
  store i64 %restart205, ptr %field206, align 8, !dbg !137
  %s.ptr207 = inttoptr i64 %call130 to ptr, !dbg !137
  %field208 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr207, i32 0, i32 1, !dbg !137
  %val209 = load i64, ptr %field208, align 8, !dbg !137
  %field210 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !137
  store i64 %val209, ptr %field210, align 8, !dbg !137
  %s.ptr211 = inttoptr i64 %call180 to ptr, !dbg !137
  %field212 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr211, i32 0, i32 1, !dbg !137
  %val213 = load i64, ptr %field212, align 8, !dbg !137
  %field214 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !137
  store i64 %val213, ptr %field214, align 8, !dbg !137
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !137
  ret i64 %struct.i64, !dbg !137
}

define internal i64 @__cgi_find_iso_annot(i64 %0) !dbg !138 {
entry:
  %fb = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %fb, align 8, !dbg !137
  %fb1 = load i64, ptr %fb, align 8, !dbg !144, !tbaa !10
  %call = call i64 @ForeignBlockDecl.__field_get_annotations(i64 %fb1), !dbg !144
  %annots = alloca i64, align 8, !dbg !144
  store i64 %call, ptr %annots, align 8, !dbg !144
    #dbg_declare(ptr %annots, !140, !DIExpression(), !145)
  %call2 = call i64 @List.len(i64 %call), !dbg !146
  %n = alloca i64, align 8, !dbg !146
  store i64 %call2, ptr %n, align 8, !dbg !146
    #dbg_declare(ptr %n, !141, !DIExpression(), !147)
  %i = alloca i64, align 8, !dbg !148
  store i64 0, ptr %i, align 8, !dbg !148, !tbaa !10
    #dbg_declare(ptr %i, !142, !DIExpression(), !149)
  br label %while.cond, !dbg !150

while.cond:                                       ; preds = %merge, %entry
  %i3 = load i64, ptr %i, align 8, !dbg !150, !tbaa !10
  %lt = icmp slt i64 %i3, %call2, !dbg !150
  %lt.i64 = zext i1 %lt to i64, !dbg !150
  %cond = trunc i64 %lt.i64 to i1, !dbg !150
  br i1 %cond, label %while.body, label %while.end, !dbg !150

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !151, !tbaa !10
  %idx = call i64 @List.__index(i64 %call, i64 %i4), !dbg !151
  %a = alloca i64, align 8, !dbg !151
  store i64 %idx, ptr %a, align 8, !dbg !151
    #dbg_declare(ptr %a, !143, !DIExpression(), !152)
  %call5 = call i64 @__cgi_starts_with(i64 %idx, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !151
  %cond6 = trunc i64 %call5 to i1, !dbg !151
  br i1 %cond6, label %then, label %else, !dbg !151

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !153

then:                                             ; preds = %while.body
  ret i64 %idx, !dbg !154

else:                                             ; preds = %while.body
  br label %merge, !dbg !154

merge:                                            ; preds = %else
  %i7 = load i64, ptr %i, align 8, !dbg !155, !tbaa !10
  %add = add i64 %i7, 1, !dbg !155
  store i64 %add, ptr %i, align 8, !dbg !155, !tbaa !10
  br label %while.cond, !dbg !155
}

declare i64 @ForeignBlockDecl.__field_get_annotations(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define internal i64 @__cgi_ensure_init() !dbg !156 {
entry:
  %__CGI_ISO_INITED = load i64, ptr @__CGI_ISO_INITED, align 8, !dbg !153, !tbaa !10
  %ne = icmp ne i64 %__CGI_ISO_INITED, 0, !dbg !153
  %ne.i64 = zext i1 %ne to i64, !dbg !153
  %cond = trunc i64 %ne.i64 to i1, !dbg !153
  br i1 %cond, label %then, label %else, !dbg !153

then:                                             ; preds = %entry
  ret i64 0, !dbg !157

else:                                             ; preds = %entry
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  store i64 1, ptr @__CGI_ISO_INITED, align 8, !dbg !158, !tbaa !10
  %call = call i64 @List.new(), !dbg !159
  store i64 %call, ptr @__iso_fn_names, align 8, !dbg !159, !tbaa !10
  %call1 = call i64 @List.new(), !dbg !160
  store i64 %call1, ptr @__iso_fn_vt, align 8, !dbg !160, !tbaa !10
  %call2 = call i64 @List.new(), !dbg !161
  store i64 %call2, ptr @__iso_module_config, align 8, !dbg !161, !tbaa !10
  %call3 = call i64 @List.new(), !dbg !162
  store i64 %call3, ptr @__iso_fn_argc, align 8, !dbg !162, !tbaa !10
  %call4 = call i64 @List.new(), !dbg !163
  store i64 %call4, ptr @__iso_fn_has_ret, align 8, !dbg !163, !tbaa !10
  ret i64 %call4, !dbg !163
}

declare i64 @List.new()

define i64 @CodegenCtx.register_isolated_foreign_block(i64 %0, i64 %1) !dbg !164 {
entry:
  %self = alloca i64, align 8, !dbg !163
  store i64 %0, ptr %self, align 8, !dbg !163
  %fb = alloca i64, align 8, !dbg !163
  store i64 %1, ptr %fb, align 8, !dbg !163
  %call = call i64 @__cgi_ensure_init(), !dbg !163
  %fb1 = load i64, ptr %fb, align 8, !dbg !179, !tbaa !10
  %call2 = call i64 @__cgi_find_iso_annot(i64 %fb1), !dbg !179
  %encoded = alloca i64, align 8, !dbg !179
  store i64 %call2, ptr %encoded, align 8, !dbg !179
    #dbg_declare(ptr %encoded, !166, !DIExpression(), !180)
  %call3 = call i64 @__cgi_str_eq(i64 %call2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !179
  %cond = trunc i64 %call3 to i1, !dbg !179
  br i1 %cond, label %then, label %else, !dbg !179

then:                                             ; preds = %entry
  ret i64 0, !dbg !181

else:                                             ; preds = %entry
  br label %merge, !dbg !181

merge:                                            ; preds = %else
  %call4 = call i64 @__cgi_decode(i64 %call2), !dbg !182
  %cfg = alloca i64, align 8, !dbg !182
  store i64 %call4, ptr %cfg, align 8, !dbg !182
    #dbg_declare(ptr %cfg, !167, !DIExpression(), !183)
  %s.ptr = inttoptr i64 %call4 to ptr, !dbg !182
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !182
  %ok = load i64, ptr %field, align 8, !dbg !182
  %eq = icmp eq i64 %ok, 0, !dbg !182
  %eq.i64 = zext i1 %eq to i64, !dbg !182
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !182
  br i1 %cond5, label %then6, label %else7, !dbg !182

then6:                                            ; preds = %merge
  %self9 = load i64, ptr %self, align 8, !dbg !182, !tbaa !10
  %call10 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call2), !dbg !182
  %call11 = call i64 @CodegenCtx.error(i64 %self9, i64 %call10), !dbg !182
  ret i64 0, !dbg !184

else7:                                            ; preds = %merge
  br label %merge8, !dbg !184

merge8:                                           ; preds = %else7
  %fb12 = load i64, ptr %fb, align 8, !dbg !185, !tbaa !10
  %call13 = call i64 @ForeignBlockDecl.__field_get_funcs(i64 %fb12), !dbg !185
  %funcs = alloca i64, align 8, !dbg !185
  store i64 %call13, ptr %funcs, align 8, !dbg !185
    #dbg_declare(ptr %funcs, !168, !DIExpression(), !186)
  %call14 = call i64 @List.len(i64 %call13), !dbg !187
  %fcount = alloca i64, align 8, !dbg !187
  store i64 %call14, ptr %fcount, align 8, !dbg !187
    #dbg_declare(ptr %fcount, !169, !DIExpression(), !188)
  %eq15 = icmp eq i64 %call14, 0, !dbg !187
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !187
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !187
  br i1 %cond17, label %then18, label %else19, !dbg !187

then18:                                           ; preds = %merge8
  ret i64 0, !dbg !189

else19:                                           ; preds = %merge8
  br label %merge20, !dbg !189

merge20:                                          ; preds = %else19
  %idx = call i64 @List.__index(i64 %call13, i64 0), !dbg !190
  %first_fn = alloca i64, align 8, !dbg !190
  store i64 %idx, ptr %first_fn, align 8, !dbg !190
    #dbg_declare(ptr %first_fn, !170, !DIExpression(), !191)
  %call21 = call i64 @ForeignFnDecl.__field_get_name(i64 %idx), !dbg !192
  %first_name = alloca i64, align 8, !dbg !192
  store i64 %call21, ptr %first_name, align 8, !dbg !192
    #dbg_declare(ptr %first_name, !171, !DIExpression(), !193)
  %self22 = load i64, ptr %self, align 8, !dbg !192, !tbaa !10
  %call23 = call i64 @CodegenCtx.is_isolated_foreign_fn(i64 %self22, i64 %call21), !dbg !192
  %cond24 = trunc i64 %call23 to i1, !dbg !192
  br i1 %cond24, label %then25, label %else26, !dbg !192

then25:                                           ; preds = %merge20
  ret i64 0, !dbg !194

else26:                                           ; preds = %merge20
  br label %merge27, !dbg !194

merge27:                                          ; preds = %else26
  %__iso_module_config = load i64, ptr @__iso_module_config, align 8, !dbg !195, !tbaa !10
  %call28 = call i64 @List.len(i64 %__iso_module_config), !dbg !195
  %div = sdiv i64 %call28, 5, !dbg !195
  %mid = alloca i64, align 8, !dbg !195
  store i64 %div, ptr %mid, align 8, !dbg !195
    #dbg_declare(ptr %mid, !172, !DIExpression(), !196)
  %__iso_module_config29 = load i64, ptr @__iso_module_config, align 8, !dbg !195, !tbaa !10
  %s.ptr30 = inttoptr i64 %call4 to ptr, !dbg !195
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !195
  %pool = load i64, ptr %field31, align 8, !dbg !195
  %call32 = call i64 @List.push(i64 %__iso_module_config29, i64 %pool), !dbg !195
  %__iso_module_config33 = load i64, ptr @__iso_module_config, align 8, !dbg !195, !tbaa !10
  %s.ptr34 = inttoptr i64 %call4 to ptr, !dbg !195
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 2, !dbg !195
  %restart = load i64, ptr %field35, align 8, !dbg !195
  %call36 = call i64 @List.push(i64 %__iso_module_config33, i64 %restart), !dbg !195
  %__iso_module_config37 = load i64, ptr @__iso_module_config, align 8, !dbg !195, !tbaa !10
  %s.ptr38 = inttoptr i64 %call4 to ptr, !dbg !195
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !195
  %timeout_ms = load i64, ptr %field39, align 8, !dbg !195
  %call40 = call i64 @List.push(i64 %__iso_module_config37, i64 %timeout_ms), !dbg !195
  %__iso_module_config41 = load i64, ptr @__iso_module_config, align 8, !dbg !195, !tbaa !10
  %s.ptr42 = inttoptr i64 %call4 to ptr, !dbg !195
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 4, !dbg !195
  %max_mem = load i64, ptr %field43, align 8, !dbg !195
  %call44 = call i64 @List.push(i64 %__iso_module_config41, i64 %max_mem), !dbg !195
  %__iso_module_config45 = load i64, ptr @__iso_module_config, align 8, !dbg !195, !tbaa !10
  %call46 = call i64 @List.push(i64 %__iso_module_config45, i64 %call14), !dbg !195
  %fi = alloca i64, align 8, !dbg !197
  store i64 0, ptr %fi, align 8, !dbg !197, !tbaa !10
    #dbg_declare(ptr %fi, !173, !DIExpression(), !198)
  br label %while.cond, !dbg !199

while.cond:                                       ; preds = %match.end, %merge27
  %fi47 = load i64, ptr %fi, align 8, !dbg !199, !tbaa !10
  %lt = icmp slt i64 %fi47, %call14, !dbg !199
  %lt.i64 = zext i1 %lt to i64, !dbg !199
  %cond48 = trunc i64 %lt.i64 to i1, !dbg !199
  br i1 %cond48, label %while.body, label %while.end, !dbg !199

while.body:                                       ; preds = %while.cond
  %fi49 = load i64, ptr %fi, align 8, !dbg !200, !tbaa !10
  %idx50 = call i64 @List.__index(i64 %call13, i64 %fi49), !dbg !200
  %fd = alloca i64, align 8, !dbg !200
  store i64 %idx50, ptr %fd, align 8, !dbg !200
    #dbg_declare(ptr %fd, !174, !DIExpression(), !201)
  %call51 = call i64 @ForeignFnDecl.__field_get_name(i64 %idx50), !dbg !202
  %fname = alloca i64, align 8, !dbg !202
  store i64 %call51, ptr %fname, align 8, !dbg !202
    #dbg_declare(ptr %fname, !175, !DIExpression(), !203)
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !202, !tbaa !10
  %call52 = call i64 @List.push(i64 %__iso_fn_names, i64 %call51), !dbg !202
  %__iso_fn_vt = load i64, ptr @__iso_fn_vt, align 8, !dbg !202, !tbaa !10
  %call53 = call i64 @List.push(i64 %__iso_fn_vt, i64 %div), !dbg !202
  %__iso_fn_vt54 = load i64, ptr @__iso_fn_vt, align 8, !dbg !202, !tbaa !10
  %fi55 = load i64, ptr %fi, align 8, !dbg !202, !tbaa !10
  %call56 = call i64 @List.push(i64 %__iso_fn_vt54, i64 %fi55), !dbg !202
  %call57 = call i64 @ForeignFnDecl.__field_get_params(i64 %idx50), !dbg !204
  %params = alloca i64, align 8, !dbg !204
  store i64 %call57, ptr %params, align 8, !dbg !204
    #dbg_declare(ptr %params, !176, !DIExpression(), !205)
  %__iso_fn_argc = load i64, ptr @__iso_fn_argc, align 8, !dbg !204, !tbaa !10
  %call58 = call i64 @List.len(i64 %call57), !dbg !204
  %call59 = call i64 @List.push(i64 %__iso_fn_argc, i64 %call58), !dbg !204
  %call60 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %idx50), !dbg !206
  %ret = alloca i64, align 8, !dbg !206
  store i64 %call60, ptr %ret, align 8, !dbg !206
    #dbg_declare(ptr %ret, !177, !DIExpression(), !207)
  %has_ret = alloca i64, align 8, !dbg !208
  store i64 0, ptr %has_ret, align 8, !dbg !208, !tbaa !10
    #dbg_declare(ptr %has_ret, !178, !DIExpression(), !209)
  %match.res = alloca i64, align 8, !dbg !208
  store i64 0, ptr %match.res, align 8, !dbg !208
  %tag = and i64 %call60, 255, !dbg !208
  %tag.val = call i64 @Option.Some(), !dbg !208
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !208
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !208

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !210

match.end:                                        ; preds = %match.arm61, %match.next, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !211
  %__iso_fn_has_ret = load i64, ptr @__iso_fn_has_ret, align 8, !dbg !211, !tbaa !10
  %has_ret64 = load i64, ptr %has_ret, align 8, !dbg !211, !tbaa !10
  %call65 = call i64 @List.push(i64 %__iso_fn_has_ret, i64 %has_ret64), !dbg !211
  %fi66 = load i64, ptr %fi, align 8, !dbg !210, !tbaa !10
  %add = add i64 %fi66, 1, !dbg !210
  store i64 %add, ptr %fi, align 8, !dbg !210, !tbaa !10
  br label %while.cond, !dbg !210

match.arm:                                        ; preds = %while.body
  %payload = ashr i64 %call60, 8, !dbg !208
  store i64 1, ptr %has_ret, align 8, !dbg !211, !tbaa !10
  store i64 1, ptr %match.res, align 8, !dbg !211
  br label %match.end, !dbg !211

match.next:                                       ; preds = %while.body
  %tag.val62 = call i64 @Option.None(), !dbg !211
  %match.cmp63 = icmp eq i64 %tag, %tag.val62, !dbg !211
  br i1 %match.cmp63, label %match.arm61, label %match.end, !dbg !211

match.arm61:                                      ; preds = %match.next
  br label %match.end, !dbg !211
}

declare i64 @CodegenCtx.error(i64, i64)

declare i64 @ForeignBlockDecl.__field_get_funcs(i64)

declare i64 @ForeignFnDecl.__field_get_name(i64)

define i64 @CodegenCtx.is_isolated_foreign_fn(i64 %0, i64 %1) !dbg !212 {
entry:
  %self = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %self, align 8, !dbg !210
  %fname = alloca i64, align 8, !dbg !210
  store i64 %1, ptr %fname, align 8, !dbg !210
  %call = call i64 @__cgi_ensure_init(), !dbg !210
  %i = alloca i64, align 8, !dbg !215
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !215, !tbaa !10
  %call1 = call i64 @List.len(i64 %__iso_fn_names), !dbg !215
  store i64 %call1, ptr %i, align 8, !dbg !215, !tbaa !10
    #dbg_declare(ptr %i, !214, !DIExpression(), !216)
  br label %while.cond, !dbg !217

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !217, !tbaa !10
  %gt = icmp sgt i64 %i2, 0, !dbg !217
  %gt.i64 = zext i1 %gt to i64, !dbg !217
  %cond = trunc i64 %gt.i64 to i1, !dbg !217
  br i1 %cond, label %while.body, label %while.end, !dbg !217

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !218, !tbaa !10
  %sub = sub i64 %i3, 1, !dbg !218
  store i64 %sub, ptr %i, align 8, !dbg !218, !tbaa !10
  %__iso_fn_names4 = load i64, ptr @__iso_fn_names, align 8, !dbg !218, !tbaa !10
  %i5 = load i64, ptr %i, align 8, !dbg !218, !tbaa !10
  %idx = call i64 @List.__index(i64 %__iso_fn_names4, i64 %i5), !dbg !218
  %fname6 = load i64, ptr %fname, align 8, !dbg !218, !tbaa !10
  %call7 = call i64 @__cgi_str_eq(i64 %idx, i64 %fname6), !dbg !218
  %cond8 = trunc i64 %call7 to i1, !dbg !218
  br i1 %cond8, label %then, label %else, !dbg !218

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !219

then:                                             ; preds = %while.body
  ret i64 1, !dbg !220

else:                                             ; preds = %while.body
  br label %merge, !dbg !220

merge:                                            ; preds = %else
  br label %while.cond, !dbg !220
}

declare i64 @List.push(i64, i64)

declare i64 @ForeignFnDecl.__field_get_params(i64)

declare i64 @ForeignFnDecl.__field_get_ret_type(i64)

declare i64 @Option.Some()

declare i64 @Option.None()

define i64 @CodegenCtx.lookup_isolated_module_id(i64 %0, i64 %1) !dbg !221 {
entry:
  %self = alloca i64, align 8, !dbg !219
  store i64 %0, ptr %self, align 8, !dbg !219
  %fname = alloca i64, align 8, !dbg !219
  store i64 %1, ptr %fname, align 8, !dbg !219
  %call = call i64 @__cgi_ensure_init(), !dbg !219
  %i = alloca i64, align 8, !dbg !224
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !224, !tbaa !10
  %call1 = call i64 @List.len(i64 %__iso_fn_names), !dbg !224
  store i64 %call1, ptr %i, align 8, !dbg !224, !tbaa !10
    #dbg_declare(ptr %i, !223, !DIExpression(), !225)
  br label %while.cond, !dbg !226

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !226, !tbaa !10
  %gt = icmp sgt i64 %i2, 0, !dbg !226
  %gt.i64 = zext i1 %gt to i64, !dbg !226
  %cond = trunc i64 %gt.i64 to i1, !dbg !226
  br i1 %cond, label %while.body, label %while.end, !dbg !226

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !227, !tbaa !10
  %sub = sub i64 %i3, 1, !dbg !227
  store i64 %sub, ptr %i, align 8, !dbg !227, !tbaa !10
  %__iso_fn_names4 = load i64, ptr @__iso_fn_names, align 8, !dbg !227, !tbaa !10
  %i5 = load i64, ptr %i, align 8, !dbg !227, !tbaa !10
  %idx = call i64 @List.__index(i64 %__iso_fn_names4, i64 %i5), !dbg !227
  %fname6 = load i64, ptr %fname, align 8, !dbg !227, !tbaa !10
  %call7 = call i64 @__cgi_str_eq(i64 %idx, i64 %fname6), !dbg !227
  %cond8 = trunc i64 %call7 to i1, !dbg !227
  br i1 %cond8, label %then, label %else, !dbg !227

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !228

then:                                             ; preds = %while.body
  %__iso_fn_vt = load i64, ptr @__iso_fn_vt, align 8, !dbg !229, !tbaa !10
  %i9 = load i64, ptr %i, align 8, !dbg !229, !tbaa !10
  %mul = mul i64 %i9, 2, !dbg !229
  %idx10 = call i64 @List.__index(i64 %__iso_fn_vt, i64 %mul), !dbg !229
  ret i64 %idx10, !dbg !229

else:                                             ; preds = %while.body
  br label %merge, !dbg !229

merge:                                            ; preds = %else
  br label %while.cond, !dbg !229
}

define i64 @CodegenCtx.lookup_isolated_fn_id(i64 %0, i64 %1) !dbg !230 {
entry:
  %self = alloca i64, align 8, !dbg !228
  store i64 %0, ptr %self, align 8, !dbg !228
  %fname = alloca i64, align 8, !dbg !228
  store i64 %1, ptr %fname, align 8, !dbg !228
  %call = call i64 @__cgi_ensure_init(), !dbg !228
  %i = alloca i64, align 8, !dbg !233
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !233, !tbaa !10
  %call1 = call i64 @List.len(i64 %__iso_fn_names), !dbg !233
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
  %__iso_fn_names4 = load i64, ptr @__iso_fn_names, align 8, !dbg !236, !tbaa !10
  %i5 = load i64, ptr %i, align 8, !dbg !236, !tbaa !10
  %idx = call i64 @List.__index(i64 %__iso_fn_names4, i64 %i5), !dbg !236
  %fname6 = load i64, ptr %fname, align 8, !dbg !236, !tbaa !10
  %call7 = call i64 @__cgi_str_eq(i64 %idx, i64 %fname6), !dbg !236
  %cond8 = trunc i64 %call7 to i1, !dbg !236
  br i1 %cond8, label %then, label %else, !dbg !236

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !237

then:                                             ; preds = %while.body
  %__iso_fn_vt = load i64, ptr @__iso_fn_vt, align 8, !dbg !238, !tbaa !10
  %i9 = load i64, ptr %i, align 8, !dbg !238, !tbaa !10
  %mul = mul i64 %i9, 2, !dbg !238
  %add = add i64 %mul, 1, !dbg !238
  %idx10 = call i64 @List.__index(i64 %__iso_fn_vt, i64 %add), !dbg !238
  ret i64 %idx10, !dbg !238

else:                                             ; preds = %while.body
  br label %merge, !dbg !238

merge:                                            ; preds = %else
  br label %while.cond, !dbg !238
}

define i64 @CodegenCtx.isolated_module_count(i64 %0) !dbg !239 {
entry:
  %self = alloca i64, align 8, !dbg !237
  store i64 %0, ptr %self, align 8, !dbg !237
  %call = call i64 @__cgi_ensure_init(), !dbg !237
  %__iso_module_config = load i64, ptr @__iso_module_config, align 8, !dbg !240, !tbaa !10
  %call1 = call i64 @List.len(i64 %__iso_module_config), !dbg !240
  %div = sdiv i64 %call1, 5, !dbg !240
  ret i64 %div, !dbg !240
}

define i64 @reset_isolated_registry() !dbg !241 {
entry:
  %call = call i64 @List.new(), !dbg !242
  store i64 %call, ptr @__iso_fn_names, align 8, !dbg !242, !tbaa !10
  %call1 = call i64 @List.new(), !dbg !243
  store i64 %call1, ptr @__iso_fn_vt, align 8, !dbg !243, !tbaa !10
  %call2 = call i64 @List.new(), !dbg !244
  store i64 %call2, ptr @__iso_module_config, align 8, !dbg !244, !tbaa !10
  %call3 = call i64 @List.new(), !dbg !245
  store i64 %call3, ptr @__iso_fn_argc, align 8, !dbg !245, !tbaa !10
  %call4 = call i64 @List.new(), !dbg !246
  store i64 %call4, ptr @__iso_fn_has_ret, align 8, !dbg !246, !tbaa !10
  store i64 1, ptr @__CGI_ISO_INITED, align 8, !dbg !247, !tbaa !10
  ret i64 1, !dbg !247
}

define i64 @pre_register_isolated_foreign_blocks(i64 %0, i64 %1) !dbg !248 {
entry:
  %ctx = alloca i64, align 8, !dbg !247
  store i64 %0, ptr %ctx, align 8, !dbg !247
  %decls = alloca i64, align 8, !dbg !247
  store i64 %1, ptr %decls, align 8, !dbg !247
  %decls1 = load i64, ptr %decls, align 8, !dbg !252, !tbaa !10
  %tlen = call i64 @__typed_list_len(i64 %decls1), !dbg !252
  %n = alloca i64, align 8, !dbg !252
  store i64 %tlen, ptr %n, align 8, !dbg !252
    #dbg_declare(ptr %n, !250, !DIExpression(), !253)
  %i = alloca i64, align 8, !dbg !254
  store i64 0, ptr %i, align 8, !dbg !254
  br label %for.cond, !dbg !254

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !254
  %cmp = icmp slt i64 %i2, %tlen, !dbg !254
  br i1 %cmp, label %for.body, label %for.end, !dbg !254

for.body:                                         ; preds = %for.cond
  %decls3 = load i64, ptr %decls, align 8, !dbg !255, !tbaa !10
  %i4 = load i64, ptr %i, align 8, !dbg !255, !tbaa !10
  %tget = call i64 @__typed_list_get_8(i64 %decls3, i64 %i4), !dbg !255
  %decl = alloca i64, align 8, !dbg !255
  store i64 %tget, ptr %decl, align 8, !dbg !255
    #dbg_declare(ptr %decl, !251, !DIExpression(), !256)
  %match.res = alloca i64, align 8, !dbg !255
  store i64 0, ptr %match.res, align 8, !dbg !255
  %tag = and i64 %tget, 255, !dbg !255
  %match.cmp = icmp eq i64 %tag, 14, !dbg !255
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !255

for.inc:                                          ; preds = %match.end
  %i.cur = load i64, ptr %i, align 8, !dbg !255
  %i.next = add i64 %i.cur, 1, !dbg !255
  store i64 %i.next, ptr %i, align 8, !dbg !255
  br label %for.cond, !dbg !255

for.end:                                          ; preds = %for.cond
  ret i64 0, !dbg !255

match.end:                                        ; preds = %match.arm6, %match.arm
  %match.val = load i64, ptr %match.res, align 8, !dbg !255
  br label %for.inc, !dbg !255

match.arm:                                        ; preds = %for.body
  %payload = ashr i64 %tget, 8, !dbg !255
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !255, !tbaa !10
  %call = call i64 @CodegenCtx.register_isolated_foreign_block(i64 %ctx5, i64 %payload), !dbg !255
  store i64 %call, ptr %match.res, align 8, !dbg !255
  br label %match.end, !dbg !255

match.next:                                       ; preds = %for.body
  br label %match.arm6, !dbg !255

match.arm6:                                       ; preds = %match.next
  br label %match.end, !dbg !255
}

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define internal i64 @__cgi_type_supported(i64 %0) !dbg !257 {
entry:
  %te = alloca i64, align 8, !dbg !255
  store i64 %0, ptr %te, align 8, !dbg !255
  %te1 = load i64, ptr %te, align 8, !dbg !255, !tbaa !10
  %match.res = alloca i64, align 8, !dbg !255
  store i64 0, ptr %match.res, align 8, !dbg !255
  %tag = and i64 %te1, 255, !dbg !255
  %match.cmp = icmp eq i64 %tag, 3, !dbg !255
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !255

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !260
  ret i64 0, !dbg !261

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !255
  ret i64 1, !dbg !262

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 0, !dbg !262
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !262

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %te1, 8, !dbg !262
  %s.ptr = inttoptr i64 %payload5 to ptr, !dbg !263
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !263
  %name = load i64, ptr %field, align 8, !dbg !263
  %nm = alloca i64, align 8, !dbg !263
  store i64 %name, ptr %nm, align 8, !dbg !263
    #dbg_declare(ptr %nm, !259, !DIExpression(), !264)
  %call = call i64 @__cgi_str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !263
  %cond = trunc i64 %call to i1, !dbg !263
  br i1 %cond, label %then, label %else, !dbg !263

match.next4:                                      ; preds = %match.next
  br label %match.arm56, !dbg !265

then:                                             ; preds = %match.arm2
  ret i64 1, !dbg !266

else:                                             ; preds = %match.arm2
  br label %merge, !dbg !266

merge:                                            ; preds = %else
  %call6 = call i64 @__cgi_str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !266
  %cond7 = trunc i64 %call6 to i1, !dbg !266
  br i1 %cond7, label %then8, label %else9, !dbg !266

then8:                                            ; preds = %merge
  ret i64 1, !dbg !267

else9:                                            ; preds = %merge
  br label %merge10, !dbg !267

merge10:                                          ; preds = %else9
  %call11 = call i64 @__cgi_str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !267
  %cond12 = trunc i64 %call11 to i1, !dbg !267
  br i1 %cond12, label %then13, label %else14, !dbg !267

then13:                                           ; preds = %merge10
  ret i64 1, !dbg !268

else14:                                           ; preds = %merge10
  br label %merge15, !dbg !268

merge15:                                          ; preds = %else14
  %call16 = call i64 @__cgi_str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !268
  %cond17 = trunc i64 %call16 to i1, !dbg !268
  br i1 %cond17, label %then18, label %else19, !dbg !268

then18:                                           ; preds = %merge15
  ret i64 1, !dbg !269

else19:                                           ; preds = %merge15
  br label %merge20, !dbg !269

merge20:                                          ; preds = %else19
  %call21 = call i64 @__cgi_str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !269
  %cond22 = trunc i64 %call21 to i1, !dbg !269
  br i1 %cond22, label %then23, label %else24, !dbg !269

then23:                                           ; preds = %merge20
  ret i64 1, !dbg !270

else24:                                           ; preds = %merge20
  br label %merge25, !dbg !270

merge25:                                          ; preds = %else24
  %call26 = call i64 @__cgi_str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !270
  %cond27 = trunc i64 %call26 to i1, !dbg !270
  br i1 %cond27, label %then28, label %else29, !dbg !270

then28:                                           ; preds = %merge25
  ret i64 1, !dbg !271

else29:                                           ; preds = %merge25
  br label %merge30, !dbg !271

merge30:                                          ; preds = %else29
  %call31 = call i64 @__cgi_str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !271
  %cond32 = trunc i64 %call31 to i1, !dbg !271
  br i1 %cond32, label %then33, label %else34, !dbg !271

then33:                                           ; preds = %merge30
  ret i64 1, !dbg !272

else34:                                           ; preds = %merge30
  br label %merge35, !dbg !272

merge35:                                          ; preds = %else34
  %call36 = call i64 @__cgi_str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !272
  %cond37 = trunc i64 %call36 to i1, !dbg !272
  br i1 %cond37, label %then38, label %else39, !dbg !272

then38:                                           ; preds = %merge35
  ret i64 1, !dbg !273

else39:                                           ; preds = %merge35
  br label %merge40, !dbg !273

merge40:                                          ; preds = %else39
  %call41 = call i64 @__cgi_str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !273
  %cond42 = trunc i64 %call41 to i1, !dbg !273
  br i1 %cond42, label %then43, label %else44, !dbg !273

then43:                                           ; preds = %merge40
  ret i64 1, !dbg !274

else44:                                           ; preds = %merge40
  br label %merge45, !dbg !274

merge45:                                          ; preds = %else44
  %call46 = call i64 @__cgi_str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !274
  %cond47 = trunc i64 %call46 to i1, !dbg !274
  br i1 %cond47, label %then48, label %else49, !dbg !274

then48:                                           ; preds = %merge45
  ret i64 1, !dbg !275

else49:                                           ; preds = %merge45
  br label %merge50, !dbg !275

merge50:                                          ; preds = %else49
  %call51 = call i64 @__cgi_str_eq(i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !275
  %cond52 = trunc i64 %call51 to i1, !dbg !275
  br i1 %cond52, label %then53, label %else54, !dbg !275

then53:                                           ; preds = %merge50
  ret i64 1, !dbg !276

else54:                                           ; preds = %merge50
  br label %merge55, !dbg !276

merge55:                                          ; preds = %else54
  ret i64 0, !dbg !265

match.arm56:                                      ; preds = %match.next4
  ret i64 0, !dbg !260
}

define internal i64 @__cgi_type_name_for_diag(i64 %0) !dbg !277 {
entry:
  %te = alloca i64, align 8, !dbg !261
  store i64 %0, ptr %te, align 8, !dbg !261
  %te1 = load i64, ptr %te, align 8, !dbg !261, !tbaa !10
  %match.res = alloca i64, align 8, !dbg !261
  store i64 0, ptr %match.res, align 8, !dbg !261
  %tag = and i64 %te1, 255, !dbg !261
  %match.cmp = icmp eq i64 %tag, 0, !dbg !261
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !261

match.end:                                        ; No predecessors!
  %match.val = load i64, ptr %match.res, align 8, !dbg !278
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !279

match.arm:                                        ; preds = %entry
  %payload = ashr i64 %te1, 8, !dbg !261
  %s.ptr = inttoptr i64 %payload to ptr, !dbg !280
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !280
  %name = load i64, ptr %field, align 8, !dbg !280
  ret i64 %name, !dbg !280

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 3, !dbg !280
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !280

match.arm2:                                       ; preds = %match.next
  %payload5 = ashr i64 %te1, 8, !dbg !280
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !281

match.next4:                                      ; preds = %match.next
  %match.cmp7 = icmp eq i64 %tag, 2, !dbg !281
  br i1 %match.cmp7, label %match.arm6, label %match.next8, !dbg !281

match.arm6:                                       ; preds = %match.next4
  %payload9 = ashr i64 %te1, 8, !dbg !281
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !282

match.next8:                                      ; preds = %match.next4
  %match.cmp11 = icmp eq i64 %tag, 4, !dbg !282
  br i1 %match.cmp11, label %match.arm10, label %match.next12, !dbg !282

match.arm10:                                      ; preds = %match.next8
  %payload13 = ashr i64 %te1, 8, !dbg !282
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !283

match.next12:                                     ; preds = %match.next8
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !283
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !283

match.arm14:                                      ; preds = %match.next12
  %payload17 = ashr i64 %te1, 8, !dbg !283
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !284

match.next16:                                     ; preds = %match.next12
  %match.cmp19 = icmp eq i64 %tag, 1, !dbg !284
  br i1 %match.cmp19, label %match.arm18, label %match.next20, !dbg !284

match.arm18:                                      ; preds = %match.next16
  %payload21 = ashr i64 %te1, 8, !dbg !284
  %s.ptr22 = inttoptr i64 %payload21 to ptr, !dbg !285
  %field23 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 0, !dbg !285
  %name24 = load i64, ptr %field23, align 8, !dbg !285
  ret i64 %name24, !dbg !285

match.next20:                                     ; preds = %match.next16
  br label %match.arm25, !dbg !285

match.arm25:                                      ; preds = %match.next20
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !278
}

define internal i64 @__cgi_get_dispatch_fn(i64 %0) !dbg !286 {
entry:
  %ctx = alloca i64, align 8, !dbg !279
  store i64 %0, ptr %ctx, align 8, !dbg !279
  %name = alloca i64, align 8, !dbg !292
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !292
    #dbg_declare(ptr %name, !288, !DIExpression(), !293)
  %fn_val = alloca i64, align 8, !dbg !294
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !294, !tbaa !10
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !294
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !294
  %module = load i64, ptr %field, align 8, !dbg !294
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !294
  store i64 %call, ptr %fn_val, align 8, !dbg !294, !tbaa !10
    #dbg_declare(ptr %fn_val, !289, !DIExpression(), !295)
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !294, !tbaa !10
  %ne = icmp ne i64 %fn_val2, 0, !dbg !294
  %ne.i64 = zext i1 %ne to i64, !dbg !294
  %cond = trunc i64 %ne.i64 to i1, !dbg !294
  br i1 %cond, label %then, label %else, !dbg !294

then:                                             ; preds = %entry
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !296, !tbaa !10
  ret i64 %fn_val3, !dbg !296

else:                                             ; preds = %entry
  br label %merge, !dbg !296

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !297
  %call4 = call i64 @List.new(), !dbg !297
  store i64 %call4, ptr %params, align 8, !dbg !297, !tbaa !10
    #dbg_declare(ptr %params, !290, !DIExpression(), !298)
  %params5 = load i64, ptr %params, align 8, !dbg !297, !tbaa !10
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !297, !tbaa !10
  %s.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !297
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 10, !dbg !297
  %ty_i64 = load i64, ptr %field8, align 8, !dbg !297
  %call9 = call i64 @List.push(i64 %params5, i64 %ty_i64), !dbg !297
  %params10 = load i64, ptr %params, align 8, !dbg !297, !tbaa !10
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !297, !tbaa !10
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !297
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 10, !dbg !297
  %ty_i6414 = load i64, ptr %field13, align 8, !dbg !297
  %call15 = call i64 @List.push(i64 %params10, i64 %ty_i6414), !dbg !297
  %params16 = load i64, ptr %params, align 8, !dbg !297, !tbaa !10
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !297, !tbaa !10
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !297
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 10, !dbg !297
  %ty_i6420 = load i64, ptr %field19, align 8, !dbg !297
  %call21 = call i64 @List.push(i64 %params16, i64 %ty_i6420), !dbg !297
  %params22 = load i64, ptr %params, align 8, !dbg !297, !tbaa !10
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !297, !tbaa !10
  %s.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !297
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 10, !dbg !297
  %ty_i6426 = load i64, ptr %field25, align 8, !dbg !297
  %call27 = call i64 @List.push(i64 %params22, i64 %ty_i6426), !dbg !297
  %params28 = load i64, ptr %params, align 8, !dbg !297, !tbaa !10
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !297, !tbaa !10
  %s.ptr30 = inttoptr i64 %ctx29 to ptr, !dbg !297
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 10, !dbg !297
  %ty_i6432 = load i64, ptr %field31, align 8, !dbg !297
  %call33 = call i64 @List.push(i64 %params28, i64 %ty_i6432), !dbg !297
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !299, !tbaa !10
  %s.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !299
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 10, !dbg !299
  %ty_i6437 = load i64, ptr %field36, align 8, !dbg !299
  %params38 = load i64, ptr %params, align 8, !dbg !299, !tbaa !10
  %call39 = call i64 @vela_make_fn_type_typed(i64 %ty_i6437, i64 %params38, i64 0), !dbg !299
  %ty = alloca i64, align 8, !dbg !299
  store i64 %call39, ptr %ty, align 8, !dbg !299
    #dbg_declare(ptr %ty, !291, !DIExpression(), !300)
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !301, !tbaa !10
  %s.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !301
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 1, !dbg !301
  %module43 = load i64, ptr %field42, align 8, !dbg !301
  %call44 = call i64 @LLVMAddFunction(i64 %module43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %call39), !dbg !301
  ret i64 %call44, !dbg !301
}

define internal i64 @__cgi_get_dispatch_fn_ty(i64 %0) !dbg !302 {
entry:
  %ctx = alloca i64, align 8, !dbg !301
  store i64 %0, ptr %ctx, align 8, !dbg !301
  %params = alloca i64, align 8, !dbg !305
  %call = call i64 @List.new(), !dbg !305
  store i64 %call, ptr %params, align 8, !dbg !305, !tbaa !10
    #dbg_declare(ptr %params, !304, !DIExpression(), !306)
  %params1 = load i64, ptr %params, align 8, !dbg !305, !tbaa !10
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !305, !tbaa !10
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !305
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !305
  %ty_i64 = load i64, ptr %field, align 8, !dbg !305
  %call3 = call i64 @List.push(i64 %params1, i64 %ty_i64), !dbg !305
  %params4 = load i64, ptr %params, align 8, !dbg !305, !tbaa !10
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !305, !tbaa !10
  %s.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !305
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 10, !dbg !305
  %ty_i648 = load i64, ptr %field7, align 8, !dbg !305
  %call9 = call i64 @List.push(i64 %params4, i64 %ty_i648), !dbg !305
  %params10 = load i64, ptr %params, align 8, !dbg !305, !tbaa !10
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !305, !tbaa !10
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !305
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 10, !dbg !305
  %ty_i6414 = load i64, ptr %field13, align 8, !dbg !305
  %call15 = call i64 @List.push(i64 %params10, i64 %ty_i6414), !dbg !305
  %params16 = load i64, ptr %params, align 8, !dbg !305, !tbaa !10
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !305, !tbaa !10
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !305
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 10, !dbg !305
  %ty_i6420 = load i64, ptr %field19, align 8, !dbg !305
  %call21 = call i64 @List.push(i64 %params16, i64 %ty_i6420), !dbg !305
  %params22 = load i64, ptr %params, align 8, !dbg !305, !tbaa !10
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !305, !tbaa !10
  %s.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !305
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 10, !dbg !305
  %ty_i6426 = load i64, ptr %field25, align 8, !dbg !305
  %call27 = call i64 @List.push(i64 %params22, i64 %ty_i6426), !dbg !305
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !307, !tbaa !10
  %s.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !307
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 10, !dbg !307
  %ty_i6431 = load i64, ptr %field30, align 8, !dbg !307
  %params32 = load i64, ptr %params, align 8, !dbg !307, !tbaa !10
  %call33 = call i64 @vela_make_fn_type_typed(i64 %ty_i6431, i64 %params32, i64 0), !dbg !307
  ret i64 %call33, !dbg !307
}

define internal i64 @__cgi_get_pack_fn(i64 %0) !dbg !308 {
entry:
  %ctx = alloca i64, align 8, !dbg !307
  store i64 %0, ptr %ctx, align 8, !dbg !307
  %name = alloca i64, align 8, !dbg !314
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !314
    #dbg_declare(ptr %name, !310, !DIExpression(), !315)
  %fn_val = alloca i64, align 8, !dbg !316
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !316, !tbaa !10
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !316
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !316
  %module = load i64, ptr %field, align 8, !dbg !316
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !316
  store i64 %call, ptr %fn_val, align 8, !dbg !316, !tbaa !10
    #dbg_declare(ptr %fn_val, !311, !DIExpression(), !317)
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !316, !tbaa !10
  %ne = icmp ne i64 %fn_val2, 0, !dbg !316
  %ne.i64 = zext i1 %ne to i64, !dbg !316
  %cond = trunc i64 %ne.i64 to i1, !dbg !316
  br i1 %cond, label %then, label %else, !dbg !316

then:                                             ; preds = %entry
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !318, !tbaa !10
  ret i64 %fn_val3, !dbg !318

else:                                             ; preds = %entry
  br label %merge, !dbg !318

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !319
  %call4 = call i64 @List.new(), !dbg !319
  store i64 %call4, ptr %params, align 8, !dbg !319, !tbaa !10
    #dbg_declare(ptr %params, !312, !DIExpression(), !320)
  %params5 = load i64, ptr %params, align 8, !dbg !319, !tbaa !10
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !319, !tbaa !10
  %s.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !319
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 10, !dbg !319
  %ty_i64 = load i64, ptr %field8, align 8, !dbg !319
  %call9 = call i64 @List.push(i64 %params5, i64 %ty_i64), !dbg !319
  %params10 = load i64, ptr %params, align 8, !dbg !319, !tbaa !10
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !319, !tbaa !10
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !319
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 10, !dbg !319
  %ty_i6414 = load i64, ptr %field13, align 8, !dbg !319
  %call15 = call i64 @List.push(i64 %params10, i64 %ty_i6414), !dbg !319
  %params16 = load i64, ptr %params, align 8, !dbg !319, !tbaa !10
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !319, !tbaa !10
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !319
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 10, !dbg !319
  %ty_i6420 = load i64, ptr %field19, align 8, !dbg !319
  %call21 = call i64 @List.push(i64 %params16, i64 %ty_i6420), !dbg !319
  %params22 = load i64, ptr %params, align 8, !dbg !319, !tbaa !10
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !319, !tbaa !10
  %s.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !319
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 10, !dbg !319
  %ty_i6426 = load i64, ptr %field25, align 8, !dbg !319
  %call27 = call i64 @List.push(i64 %params22, i64 %ty_i6426), !dbg !319
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !321, !tbaa !10
  %s.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !321
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 5, !dbg !321
  %ty_void = load i64, ptr %field30, align 8, !dbg !321
  %params31 = load i64, ptr %params, align 8, !dbg !321, !tbaa !10
  %call32 = call i64 @vela_make_fn_type_typed(i64 %ty_void, i64 %params31, i64 0), !dbg !321
  %ty = alloca i64, align 8, !dbg !321
  store i64 %call32, ptr %ty, align 8, !dbg !321
    #dbg_declare(ptr %ty, !313, !DIExpression(), !322)
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !323, !tbaa !10
  %s.ptr34 = inttoptr i64 %ctx33 to ptr, !dbg !323
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr34, i32 0, i32 1, !dbg !323
  %module36 = load i64, ptr %field35, align 8, !dbg !323
  %call37 = call i64 @LLVMAddFunction(i64 %module36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %call32), !dbg !323
  ret i64 %call37, !dbg !323
}

define internal i64 @__cgi_get_pack_fn_ty(i64 %0) !dbg !324 {
entry:
  %ctx = alloca i64, align 8, !dbg !323
  store i64 %0, ptr %ctx, align 8, !dbg !323
  %params = alloca i64, align 8, !dbg !327
  %call = call i64 @List.new(), !dbg !327
  store i64 %call, ptr %params, align 8, !dbg !327, !tbaa !10
    #dbg_declare(ptr %params, !326, !DIExpression(), !328)
  %params1 = load i64, ptr %params, align 8, !dbg !327, !tbaa !10
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !327, !tbaa !10
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !327
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !327
  %ty_i64 = load i64, ptr %field, align 8, !dbg !327
  %call3 = call i64 @List.push(i64 %params1, i64 %ty_i64), !dbg !327
  %params4 = load i64, ptr %params, align 8, !dbg !327, !tbaa !10
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !327, !tbaa !10
  %s.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !327
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 10, !dbg !327
  %ty_i648 = load i64, ptr %field7, align 8, !dbg !327
  %call9 = call i64 @List.push(i64 %params4, i64 %ty_i648), !dbg !327
  %params10 = load i64, ptr %params, align 8, !dbg !327, !tbaa !10
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !327, !tbaa !10
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !327
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 10, !dbg !327
  %ty_i6414 = load i64, ptr %field13, align 8, !dbg !327
  %call15 = call i64 @List.push(i64 %params10, i64 %ty_i6414), !dbg !327
  %params16 = load i64, ptr %params, align 8, !dbg !327, !tbaa !10
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !327, !tbaa !10
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !327
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 10, !dbg !327
  %ty_i6420 = load i64, ptr %field19, align 8, !dbg !327
  %call21 = call i64 @List.push(i64 %params16, i64 %ty_i6420), !dbg !327
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !329, !tbaa !10
  %s.ptr23 = inttoptr i64 %ctx22 to ptr, !dbg !329
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 5, !dbg !329
  %ty_void = load i64, ptr %field24, align 8, !dbg !329
  %params25 = load i64, ptr %params, align 8, !dbg !329, !tbaa !10
  %call26 = call i64 @vela_make_fn_type_typed(i64 %ty_void, i64 %params25, i64 0), !dbg !329
  ret i64 %call26, !dbg !329
}

define internal i64 @__cgi_get_register_fn(i64 %0) !dbg !330 {
entry:
  %ctx = alloca i64, align 8, !dbg !329
  store i64 %0, ptr %ctx, align 8, !dbg !329
  %name = alloca i64, align 8, !dbg !336
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !336
    #dbg_declare(ptr %name, !332, !DIExpression(), !337)
  %fn_val = alloca i64, align 8, !dbg !338
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !338, !tbaa !10
  %s.ptr = inttoptr i64 %ctx1 to ptr, !dbg !338
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !338
  %module = load i64, ptr %field, align 8, !dbg !338
  %call = call i64 @LLVMGetNamedFunction(i64 %module, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !338
  store i64 %call, ptr %fn_val, align 8, !dbg !338, !tbaa !10
    #dbg_declare(ptr %fn_val, !333, !DIExpression(), !339)
  %fn_val2 = load i64, ptr %fn_val, align 8, !dbg !338, !tbaa !10
  %ne = icmp ne i64 %fn_val2, 0, !dbg !338
  %ne.i64 = zext i1 %ne to i64, !dbg !338
  %cond = trunc i64 %ne.i64 to i1, !dbg !338
  br i1 %cond, label %then, label %else, !dbg !338

then:                                             ; preds = %entry
  %fn_val3 = load i64, ptr %fn_val, align 8, !dbg !340, !tbaa !10
  ret i64 %fn_val3, !dbg !340

else:                                             ; preds = %entry
  br label %merge, !dbg !340

merge:                                            ; preds = %else
  %params = alloca i64, align 8, !dbg !341
  %call4 = call i64 @List.new(), !dbg !341
  store i64 %call4, ptr %params, align 8, !dbg !341, !tbaa !10
    #dbg_declare(ptr %params, !334, !DIExpression(), !342)
  %params5 = load i64, ptr %params, align 8, !dbg !341, !tbaa !10
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !341, !tbaa !10
  %s.ptr7 = inttoptr i64 %ctx6 to ptr, !dbg !341
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 10, !dbg !341
  %ty_i64 = load i64, ptr %field8, align 8, !dbg !341
  %call9 = call i64 @List.push(i64 %params5, i64 %ty_i64), !dbg !341
  %params10 = load i64, ptr %params, align 8, !dbg !341, !tbaa !10
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !341, !tbaa !10
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !341
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 10, !dbg !341
  %ty_i6414 = load i64, ptr %field13, align 8, !dbg !341
  %call15 = call i64 @List.push(i64 %params10, i64 %ty_i6414), !dbg !341
  %params16 = load i64, ptr %params, align 8, !dbg !341, !tbaa !10
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !341, !tbaa !10
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !341
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 10, !dbg !341
  %ty_i6420 = load i64, ptr %field19, align 8, !dbg !341
  %call21 = call i64 @List.push(i64 %params16, i64 %ty_i6420), !dbg !341
  %params22 = load i64, ptr %params, align 8, !dbg !341, !tbaa !10
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !341, !tbaa !10
  %s.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !341
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 10, !dbg !341
  %ty_i6426 = load i64, ptr %field25, align 8, !dbg !341
  %call27 = call i64 @List.push(i64 %params22, i64 %ty_i6426), !dbg !341
  %params28 = load i64, ptr %params, align 8, !dbg !341, !tbaa !10
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !341, !tbaa !10
  %s.ptr30 = inttoptr i64 %ctx29 to ptr, !dbg !341
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 10, !dbg !341
  %ty_i6432 = load i64, ptr %field31, align 8, !dbg !341
  %call33 = call i64 @List.push(i64 %params28, i64 %ty_i6432), !dbg !341
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !343, !tbaa !10
  %s.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !343
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 5, !dbg !343
  %ty_void = load i64, ptr %field36, align 8, !dbg !343
  %params37 = load i64, ptr %params, align 8, !dbg !343, !tbaa !10
  %call38 = call i64 @vela_make_fn_type_typed(i64 %ty_void, i64 %params37, i64 0), !dbg !343
  %ty = alloca i64, align 8, !dbg !343
  store i64 %call38, ptr %ty, align 8, !dbg !343
    #dbg_declare(ptr %ty, !335, !DIExpression(), !344)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !345, !tbaa !10
  %s.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !345
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 1, !dbg !345
  %module42 = load i64, ptr %field41, align 8, !dbg !345
  %call43 = call i64 @LLVMAddFunction(i64 %module42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %call38), !dbg !345
  ret i64 %call43, !dbg !345
}

define internal i64 @__cgi_get_register_fn_ty(i64 %0) !dbg !346 {
entry:
  %ctx = alloca i64, align 8, !dbg !345
  store i64 %0, ptr %ctx, align 8, !dbg !345
  %params = alloca i64, align 8, !dbg !349
  %call = call i64 @List.new(), !dbg !349
  store i64 %call, ptr %params, align 8, !dbg !349, !tbaa !10
    #dbg_declare(ptr %params, !348, !DIExpression(), !350)
  %params1 = load i64, ptr %params, align 8, !dbg !349, !tbaa !10
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !349, !tbaa !10
  %s.ptr = inttoptr i64 %ctx2 to ptr, !dbg !349
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !349
  %ty_i64 = load i64, ptr %field, align 8, !dbg !349
  %call3 = call i64 @List.push(i64 %params1, i64 %ty_i64), !dbg !349
  %params4 = load i64, ptr %params, align 8, !dbg !349, !tbaa !10
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !349, !tbaa !10
  %s.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !349
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 10, !dbg !349
  %ty_i648 = load i64, ptr %field7, align 8, !dbg !349
  %call9 = call i64 @List.push(i64 %params4, i64 %ty_i648), !dbg !349
  %params10 = load i64, ptr %params, align 8, !dbg !349, !tbaa !10
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !349, !tbaa !10
  %s.ptr12 = inttoptr i64 %ctx11 to ptr, !dbg !349
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 10, !dbg !349
  %ty_i6414 = load i64, ptr %field13, align 8, !dbg !349
  %call15 = call i64 @List.push(i64 %params10, i64 %ty_i6414), !dbg !349
  %params16 = load i64, ptr %params, align 8, !dbg !349, !tbaa !10
  %ctx17 = load i64, ptr %ctx, align 8, !dbg !349, !tbaa !10
  %s.ptr18 = inttoptr i64 %ctx17 to ptr, !dbg !349
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 10, !dbg !349
  %ty_i6420 = load i64, ptr %field19, align 8, !dbg !349
  %call21 = call i64 @List.push(i64 %params16, i64 %ty_i6420), !dbg !349
  %params22 = load i64, ptr %params, align 8, !dbg !349, !tbaa !10
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !349, !tbaa !10
  %s.ptr24 = inttoptr i64 %ctx23 to ptr, !dbg !349
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 10, !dbg !349
  %ty_i6426 = load i64, ptr %field25, align 8, !dbg !349
  %call27 = call i64 @List.push(i64 %params22, i64 %ty_i6426), !dbg !349
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !351, !tbaa !10
  %s.ptr29 = inttoptr i64 %ctx28 to ptr, !dbg !351
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 5, !dbg !351
  %ty_void = load i64, ptr %field30, align 8, !dbg !351
  %params31 = load i64, ptr %params, align 8, !dbg !351, !tbaa !10
  %call32 = call i64 @vela_make_fn_type_typed(i64 %ty_void, i64 %params31, i64 0), !dbg !351
  ret i64 %call32, !dbg !351
}

define i64 @codegen_isolated_call(i64 %0, i64 %1, i64 %2) !dbg !352 {
entry:
  %ctx = alloca i64, align 8, !dbg !351
  store i64 %0, ptr %ctx, align 8, !dbg !351
  %fname = alloca i64, align 8, !dbg !351
  store i64 %1, ptr %fname, align 8, !dbg !351
  %e = alloca i64, align 8, !dbg !351
  store i64 %2, ptr %e, align 8, !dbg !351
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !377, !tbaa !10
  %fname2 = load i64, ptr %fname, align 8, !dbg !377, !tbaa !10
  %call = call i64 @CodegenCtx.lookup_isolated_module_id(i64 %ctx1, i64 %fname2), !dbg !377
  %mid = alloca i64, align 8, !dbg !377
  store i64 %call, ptr %mid, align 8, !dbg !377
    #dbg_declare(ptr %mid, !354, !DIExpression(), !378)
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !379, !tbaa !10
  %fname4 = load i64, ptr %fname, align 8, !dbg !379, !tbaa !10
  %call5 = call i64 @CodegenCtx.lookup_isolated_fn_id(i64 %ctx3, i64 %fname4), !dbg !379
  %fid = alloca i64, align 8, !dbg !379
  store i64 %call5, ptr %fid, align 8, !dbg !379
    #dbg_declare(ptr %fid, !355, !DIExpression(), !380)
  %e6 = load i64, ptr %e, align 8, !dbg !381, !tbaa !10
  %s.ptr = inttoptr i64 %e6 to ptr, !dbg !381
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !381
  %args = load i64, ptr %field, align 8, !dbg !381
  %args7 = alloca i64, align 8, !dbg !381
  store i64 %args, ptr %args7, align 8, !dbg !381
    #dbg_declare(ptr %args7, !356, !DIExpression(), !382)
  %call8 = call i64 @List.len(i64 %args), !dbg !383
  %arg_count = alloca i64, align 8, !dbg !383
  store i64 %call8, ptr %arg_count, align 8, !dbg !383
    #dbg_declare(ptr %arg_count, !357, !DIExpression(), !384)
  %arg_vals = alloca i64, align 8, !dbg !385
  %call9 = call i64 @List.new(), !dbg !385
  store i64 %call9, ptr %arg_vals, align 8, !dbg !385, !tbaa !10
    #dbg_declare(ptr %arg_vals, !358, !DIExpression(), !386)
  %ai = alloca i64, align 8, !dbg !387
  store i64 0, ptr %ai, align 8, !dbg !387, !tbaa !10
    #dbg_declare(ptr %ai, !359, !DIExpression(), !388)
  br label %while.cond, !dbg !389

while.cond:                                       ; preds = %merge, %entry
  %ai10 = load i64, ptr %ai, align 8, !dbg !389, !tbaa !10
  %lt = icmp slt i64 %ai10, %call8, !dbg !389
  %lt.i64 = zext i1 %lt to i64, !dbg !389
  %cond = trunc i64 %lt.i64 to i1, !dbg !389
  br i1 %cond, label %while.body, label %while.end, !dbg !389

while.body:                                       ; preds = %while.cond
  %v = alloca i64, align 8, !dbg !390
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !390, !tbaa !10
  %ai12 = load i64, ptr %ai, align 8, !dbg !390, !tbaa !10
  %idx = call i64 @List.__index(i64 %args, i64 %ai12), !dbg !390
  %call13 = call i64 @codegen_expr(i64 %ctx11, i64 %idx), !dbg !390
  store i64 %call13, ptr %v, align 8, !dbg !390, !tbaa !10
    #dbg_declare(ptr %v, !360, !DIExpression(), !391)
  %v14 = load i64, ptr %v, align 8, !dbg !390, !tbaa !10
  %eq = icmp eq i64 %v14, 0, !dbg !390
  %eq.i64 = zext i1 %eq to i64, !dbg !390
  %cond15 = trunc i64 %eq.i64 to i1, !dbg !390
  br i1 %cond15, label %then, label %else, !dbg !390

while.end:                                        ; preds = %while.cond
  %slots = alloca i64, align 8, !dbg !392
  %mul = mul i64 %call8, 2, !dbg !392
  store i64 %mul, ptr %slots, align 8, !dbg !392, !tbaa !10
    #dbg_declare(ptr %slots, !361, !DIExpression(), !393)
  %slots24 = load i64, ptr %slots, align 8, !dbg !392, !tbaa !10
  %eq25 = icmp eq i64 %slots24, 0, !dbg !392
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !392
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !392
  br i1 %cond27, label %then28, label %else29, !dbg !392

then:                                             ; preds = %while.body
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !394, !tbaa !10
  %s.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !394
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 10, !dbg !394
  %ty_i64 = load i64, ptr %field18, align 8, !dbg !394
  %call19 = call i64 @LLVMConstInt(i64 %ty_i64, i64 0, i64 0), !dbg !394
  store i64 %call19, ptr %v, align 8, !dbg !394, !tbaa !10
  br label %merge, !dbg !394

else:                                             ; preds = %while.body
  br label %merge, !dbg !394

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call19, %then ], [ 0, %else ], !dbg !394
  %arg_vals20 = load i64, ptr %arg_vals, align 8, !dbg !394, !tbaa !10
  %v21 = load i64, ptr %v, align 8, !dbg !394, !tbaa !10
  %call22 = call i64 @List.push(i64 %arg_vals20, i64 %v21), !dbg !394
  %ai23 = load i64, ptr %ai, align 8, !dbg !395, !tbaa !10
  %add = add i64 %ai23, 1, !dbg !395
  store i64 %add, ptr %ai, align 8, !dbg !395, !tbaa !10
  br label %while.cond, !dbg !395

then28:                                           ; preds = %while.end
  store i64 1, ptr %slots, align 8, !dbg !396, !tbaa !10
  br label %merge30, !dbg !396

else29:                                           ; preds = %while.end
  br label %merge30, !dbg !396

merge30:                                          ; preds = %else29, %then28
  %ifval31 = phi i64 [ 1, %then28 ], [ 0, %else29 ], !dbg !396
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !397, !tbaa !10
  %s.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !397
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 10, !dbg !397
  %ty_i6435 = load i64, ptr %field34, align 8, !dbg !397
  %slots36 = load i64, ptr %slots, align 8, !dbg !397, !tbaa !10
  %call37 = call i64 @LLVMArrayType2(i64 %ty_i6435, i64 %slots36), !dbg !397
  %arr_ty = alloca i64, align 8, !dbg !397
  store i64 %call37, ptr %arr_ty, align 8, !dbg !397
    #dbg_declare(ptr %arr_ty, !362, !DIExpression(), !398)
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !399, !tbaa !10
  %s.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !399
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !399
  %builder = load i64, ptr %field40, align 8, !dbg !399
  %call41 = call i64 @LLVMBuildAlloca(i64 %builder, i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !399
  %args_alloca = alloca i64, align 8, !dbg !399
  store i64 %call41, ptr %args_alloca, align 8, !dbg !399
    #dbg_declare(ptr %args_alloca, !363, !DIExpression(), !400)
  %ctx42 = load i64, ptr %ctx, align 8, !dbg !401, !tbaa !10
  %s.ptr43 = inttoptr i64 %ctx42 to ptr, !dbg !401
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 2, !dbg !401
  %builder45 = load i64, ptr %field44, align 8, !dbg !401
  %ctx46 = load i64, ptr %ctx, align 8, !dbg !401, !tbaa !10
  %s.ptr47 = inttoptr i64 %ctx46 to ptr, !dbg !401
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 10, !dbg !401
  %ty_i6449 = load i64, ptr %field48, align 8, !dbg !401
  %call50 = call i64 @LLVMBuildPtrToInt(i64 %builder45, i64 %call41, i64 %ty_i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !401
  %args_addr = alloca i64, align 8, !dbg !401
  store i64 %call50, ptr %args_addr, align 8, !dbg !401
    #dbg_declare(ptr %args_addr, !364, !DIExpression(), !402)
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !403, !tbaa !10
  %call52 = call i64 @__cgi_get_pack_fn(i64 %ctx51), !dbg !403
  %pack_fn = alloca i64, align 8, !dbg !403
  store i64 %call52, ptr %pack_fn, align 8, !dbg !403
    #dbg_declare(ptr %pack_fn, !365, !DIExpression(), !404)
  %ctx53 = load i64, ptr %ctx, align 8, !dbg !405, !tbaa !10
  %call54 = call i64 @__cgi_get_pack_fn_ty(i64 %ctx53), !dbg !405
  %pack_ty = alloca i64, align 8, !dbg !405
  store i64 %call54, ptr %pack_ty, align 8, !dbg !405
    #dbg_declare(ptr %pack_ty, !366, !DIExpression(), !406)
  %pi = alloca i64, align 8, !dbg !407
  store i64 0, ptr %pi, align 8, !dbg !407, !tbaa !10
    #dbg_declare(ptr %pi, !367, !DIExpression(), !408)
  br label %while.cond55, !dbg !409

while.cond55:                                     ; preds = %while.body56, %merge30
  %pi58 = load i64, ptr %pi, align 8, !dbg !409, !tbaa !10
  %lt59 = icmp slt i64 %pi58, %call8, !dbg !409
  %lt.i6460 = zext i1 %lt59 to i64, !dbg !409
  %cond61 = trunc i64 %lt.i6460 to i1, !dbg !409
  br i1 %cond61, label %while.body56, label %while.end57, !dbg !409

while.body56:                                     ; preds = %while.cond55
  %ctx62 = load i64, ptr %ctx, align 8, !dbg !410, !tbaa !10
  %s.ptr63 = inttoptr i64 %ctx62 to ptr, !dbg !410
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 10, !dbg !410
  %ty_i6465 = load i64, ptr %field64, align 8, !dbg !410
  %pi66 = load i64, ptr %pi, align 8, !dbg !410, !tbaa !10
  %call67 = call i64 @LLVMConstInt(i64 %ty_i6465, i64 %pi66, i64 0), !dbg !410
  %idx_const = alloca i64, align 8, !dbg !410
  store i64 %call67, ptr %idx_const, align 8, !dbg !410
    #dbg_declare(ptr %idx_const, !368, !DIExpression(), !411)
  %ctx68 = load i64, ptr %ctx, align 8, !dbg !412, !tbaa !10
  %s.ptr69 = inttoptr i64 %ctx68 to ptr, !dbg !412
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 10, !dbg !412
  %ty_i6471 = load i64, ptr %field70, align 8, !dbg !412
  %call72 = call i64 @LLVMConstInt(i64 %ty_i6471, i64 0, i64 0), !dbg !412
  %tag_const = alloca i64, align 8, !dbg !412
  store i64 %call72, ptr %tag_const, align 8, !dbg !412
    #dbg_declare(ptr %tag_const, !369, !DIExpression(), !413)
  %pack_args = alloca i64, align 8, !dbg !414
  %call73 = call i64 @List.new(), !dbg !414
  store i64 %call73, ptr %pack_args, align 8, !dbg !414, !tbaa !10
    #dbg_declare(ptr %pack_args, !370, !DIExpression(), !415)
  %pack_args74 = load i64, ptr %pack_args, align 8, !dbg !414, !tbaa !10
  %call75 = call i64 @List.push(i64 %pack_args74, i64 %call50), !dbg !414
  %pack_args76 = load i64, ptr %pack_args, align 8, !dbg !414, !tbaa !10
  %call77 = call i64 @List.push(i64 %pack_args76, i64 %call67), !dbg !414
  %pack_args78 = load i64, ptr %pack_args, align 8, !dbg !414, !tbaa !10
  %call79 = call i64 @List.push(i64 %pack_args78, i64 %call72), !dbg !414
  %pack_args80 = load i64, ptr %pack_args, align 8, !dbg !414, !tbaa !10
  %arg_vals81 = load i64, ptr %arg_vals, align 8, !dbg !414, !tbaa !10
  %pi82 = load i64, ptr %pi, align 8, !dbg !414, !tbaa !10
  %idx83 = call i64 @List.__index(i64 %arg_vals81, i64 %pi82), !dbg !414
  %call84 = call i64 @List.push(i64 %pack_args80, i64 %idx83), !dbg !414
  %ctx85 = load i64, ptr %ctx, align 8, !dbg !414, !tbaa !10
  %s.ptr86 = inttoptr i64 %ctx85 to ptr, !dbg !414
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 2, !dbg !414
  %builder88 = load i64, ptr %field87, align 8, !dbg !414
  %pack_args89 = load i64, ptr %pack_args, align 8, !dbg !414, !tbaa !10
  %call90 = call i64 @vela_build_call(i64 %builder88, i64 %call54, i64 %call52, i64 %pack_args89, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !414
  %pi91 = load i64, ptr %pi, align 8, !dbg !416, !tbaa !10
  %add92 = add i64 %pi91, 1, !dbg !416
  store i64 %add92, ptr %pi, align 8, !dbg !416, !tbaa !10
  br label %while.cond55, !dbg !416

while.end57:                                      ; preds = %while.cond55
  %ctx93 = load i64, ptr %ctx, align 8, !dbg !417, !tbaa !10
  %s.ptr94 = inttoptr i64 %ctx93 to ptr, !dbg !417
  %field95 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr94, i32 0, i32 2, !dbg !417
  %builder96 = load i64, ptr %field95, align 8, !dbg !417
  %ctx97 = load i64, ptr %ctx, align 8, !dbg !417, !tbaa !10
  %s.ptr98 = inttoptr i64 %ctx97 to ptr, !dbg !417
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 10, !dbg !417
  %ty_i64100 = load i64, ptr %field99, align 8, !dbg !417
  %call101 = call i64 @LLVMBuildAlloca(i64 %builder96, i64 %ty_i64100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !417
  %out_alloca = alloca i64, align 8, !dbg !417
  store i64 %call101, ptr %out_alloca, align 8, !dbg !417
    #dbg_declare(ptr %out_alloca, !371, !DIExpression(), !418)
  %ctx102 = load i64, ptr %ctx, align 8, !dbg !417, !tbaa !10
  %s.ptr103 = inttoptr i64 %ctx102 to ptr, !dbg !417
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 2, !dbg !417
  %builder105 = load i64, ptr %field104, align 8, !dbg !417
  %ctx106 = load i64, ptr %ctx, align 8, !dbg !417, !tbaa !10
  %s.ptr107 = inttoptr i64 %ctx106 to ptr, !dbg !417
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 10, !dbg !417
  %ty_i64109 = load i64, ptr %field108, align 8, !dbg !417
  %call110 = call i64 @LLVMConstInt(i64 %ty_i64109, i64 0, i64 0), !dbg !417
  %call111 = call i64 @LLVMBuildStore(i64 %builder105, i64 %call110, i64 %call101), !dbg !417
  %ctx112 = load i64, ptr %ctx, align 8, !dbg !419, !tbaa !10
  %s.ptr113 = inttoptr i64 %ctx112 to ptr, !dbg !419
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 2, !dbg !419
  %builder115 = load i64, ptr %field114, align 8, !dbg !419
  %ctx116 = load i64, ptr %ctx, align 8, !dbg !419, !tbaa !10
  %s.ptr117 = inttoptr i64 %ctx116 to ptr, !dbg !419
  %field118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr117, i32 0, i32 10, !dbg !419
  %ty_i64119 = load i64, ptr %field118, align 8, !dbg !419
  %call120 = call i64 @LLVMBuildPtrToInt(i64 %builder115, i64 %call101, i64 %ty_i64119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !419
  %out_addr = alloca i64, align 8, !dbg !419
  store i64 %call120, ptr %out_addr, align 8, !dbg !419
    #dbg_declare(ptr %out_addr, !372, !DIExpression(), !420)
  %ctx121 = load i64, ptr %ctx, align 8, !dbg !421, !tbaa !10
  %call122 = call i64 @__cgi_get_dispatch_fn(i64 %ctx121), !dbg !421
  %disp_fn = alloca i64, align 8, !dbg !421
  store i64 %call122, ptr %disp_fn, align 8, !dbg !421
    #dbg_declare(ptr %disp_fn, !373, !DIExpression(), !422)
  %ctx123 = load i64, ptr %ctx, align 8, !dbg !423, !tbaa !10
  %call124 = call i64 @__cgi_get_dispatch_fn_ty(i64 %ctx123), !dbg !423
  %disp_ty = alloca i64, align 8, !dbg !423
  store i64 %call124, ptr %disp_ty, align 8, !dbg !423
    #dbg_declare(ptr %disp_ty, !374, !DIExpression(), !424)
  %disp_args = alloca i64, align 8, !dbg !425
  %call125 = call i64 @List.new(), !dbg !425
  store i64 %call125, ptr %disp_args, align 8, !dbg !425, !tbaa !10
    #dbg_declare(ptr %disp_args, !375, !DIExpression(), !426)
  %disp_args126 = load i64, ptr %disp_args, align 8, !dbg !425, !tbaa !10
  %ctx127 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !10
  %s.ptr128 = inttoptr i64 %ctx127 to ptr, !dbg !425
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 10, !dbg !425
  %ty_i64130 = load i64, ptr %field129, align 8, !dbg !425
  %call131 = call i64 @LLVMConstInt(i64 %ty_i64130, i64 %call, i64 0), !dbg !425
  %call132 = call i64 @List.push(i64 %disp_args126, i64 %call131), !dbg !425
  %disp_args133 = load i64, ptr %disp_args, align 8, !dbg !425, !tbaa !10
  %ctx134 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !10
  %s.ptr135 = inttoptr i64 %ctx134 to ptr, !dbg !425
  %field136 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr135, i32 0, i32 10, !dbg !425
  %ty_i64137 = load i64, ptr %field136, align 8, !dbg !425
  %call138 = call i64 @LLVMConstInt(i64 %ty_i64137, i64 %call5, i64 0), !dbg !425
  %call139 = call i64 @List.push(i64 %disp_args133, i64 %call138), !dbg !425
  %disp_args140 = load i64, ptr %disp_args, align 8, !dbg !425, !tbaa !10
  %ctx141 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !10
  %s.ptr142 = inttoptr i64 %ctx141 to ptr, !dbg !425
  %field143 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr142, i32 0, i32 10, !dbg !425
  %ty_i64144 = load i64, ptr %field143, align 8, !dbg !425
  %call145 = call i64 @LLVMConstInt(i64 %ty_i64144, i64 %call8, i64 0), !dbg !425
  %call146 = call i64 @List.push(i64 %disp_args140, i64 %call145), !dbg !425
  %disp_args147 = load i64, ptr %disp_args, align 8, !dbg !425, !tbaa !10
  %call148 = call i64 @List.push(i64 %disp_args147, i64 %call50), !dbg !425
  %disp_args149 = load i64, ptr %disp_args, align 8, !dbg !425, !tbaa !10
  %call150 = call i64 @List.push(i64 %disp_args149, i64 %call120), !dbg !425
  %ctx151 = load i64, ptr %ctx, align 8, !dbg !425, !tbaa !10
  %s.ptr152 = inttoptr i64 %ctx151 to ptr, !dbg !425
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 2, !dbg !425
  %builder154 = load i64, ptr %field153, align 8, !dbg !425
  %disp_args155 = load i64, ptr %disp_args, align 8, !dbg !425, !tbaa !10
  %call156 = call i64 @vela_build_call(i64 %builder154, i64 %call124, i64 %call122, i64 %disp_args155, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !425
  %ctx157 = load i64, ptr %ctx, align 8, !dbg !427, !tbaa !10
  %s.ptr158 = inttoptr i64 %ctx157 to ptr, !dbg !427
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr158, i32 0, i32 2, !dbg !427
  %builder160 = load i64, ptr %field159, align 8, !dbg !427
  %ctx161 = load i64, ptr %ctx, align 8, !dbg !427, !tbaa !10
  %s.ptr162 = inttoptr i64 %ctx161 to ptr, !dbg !427
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr162, i32 0, i32 10, !dbg !427
  %ty_i64164 = load i64, ptr %field163, align 8, !dbg !427
  %call165 = call i64 @LLVMBuildLoad2(i64 %builder160, i64 %ty_i64164, i64 %call101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !427
  %result = alloca i64, align 8, !dbg !427
  store i64 %call165, ptr %result, align 8, !dbg !427
    #dbg_declare(ptr %result, !376, !DIExpression(), !428)
  ret i64 %call165, !dbg !429
}

define i64 @emit_isolated_module_registration(i64 %0) !dbg !430 {
entry:
  %ctx = alloca i64, align 8, !dbg !429
  store i64 %0, ptr %ctx, align 8, !dbg !429
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !442, !tbaa !10
  %call = call i64 @CodegenCtx.isolated_module_count(i64 %ctx1), !dbg !442
  %n = alloca i64, align 8, !dbg !442
  store i64 %call, ptr %n, align 8, !dbg !442
    #dbg_declare(ptr %n, !432, !DIExpression(), !443)
  %eq = icmp eq i64 %call, 0, !dbg !442
  %eq.i64 = zext i1 %eq to i64, !dbg !442
  %cond = trunc i64 %eq.i64 to i1, !dbg !442
  br i1 %cond, label %then, label %else, !dbg !442

then:                                             ; preds = %entry
  ret i64 0, !dbg !444

else:                                             ; preds = %entry
  br label %merge, !dbg !444

merge:                                            ; preds = %else
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !445, !tbaa !10
  %call3 = call i64 @__cgi_get_register_fn(i64 %ctx2), !dbg !445
  %reg_fn = alloca i64, align 8, !dbg !445
  store i64 %call3, ptr %reg_fn, align 8, !dbg !445
    #dbg_declare(ptr %reg_fn, !433, !DIExpression(), !446)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !447, !tbaa !10
  %call5 = call i64 @__cgi_get_register_fn_ty(i64 %ctx4), !dbg !447
  %reg_ty = alloca i64, align 8, !dbg !447
  store i64 %call5, ptr %reg_ty, align 8, !dbg !447
    #dbg_declare(ptr %reg_ty, !434, !DIExpression(), !448)
  %mid = alloca i64, align 8, !dbg !449
  store i64 0, ptr %mid, align 8, !dbg !449, !tbaa !10
    #dbg_declare(ptr %mid, !435, !DIExpression(), !450)
  br label %while.cond, !dbg !451

while.cond:                                       ; preds = %while.body, %merge
  %mid6 = load i64, ptr %mid, align 8, !dbg !451, !tbaa !10
  %lt = icmp slt i64 %mid6, %call, !dbg !451
  %lt.i64 = zext i1 %lt to i64, !dbg !451
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !451
  br i1 %cond7, label %while.body, label %while.end, !dbg !451

while.body:                                       ; preds = %while.cond
  %mid8 = load i64, ptr %mid, align 8, !dbg !452, !tbaa !10
  %mul = mul i64 %mid8, 5, !dbg !452
  %base = alloca i64, align 8, !dbg !452
  store i64 %mul, ptr %base, align 8, !dbg !452
    #dbg_declare(ptr %base, !436, !DIExpression(), !453)
  %__iso_module_config = load i64, ptr @__iso_module_config, align 8, !dbg !454, !tbaa !10
  %idx = call i64 @List.__index(i64 %__iso_module_config, i64 %mul), !dbg !454
  %pool = alloca i64, align 8, !dbg !454
  store i64 %idx, ptr %pool, align 8, !dbg !454
    #dbg_declare(ptr %pool, !437, !DIExpression(), !455)
  %__iso_module_config9 = load i64, ptr @__iso_module_config, align 8, !dbg !456, !tbaa !10
  %add = add i64 %mul, 1, !dbg !456
  %idx10 = call i64 @List.__index(i64 %__iso_module_config9, i64 %add), !dbg !456
  %restart = alloca i64, align 8, !dbg !456
  store i64 %idx10, ptr %restart, align 8, !dbg !456
    #dbg_declare(ptr %restart, !438, !DIExpression(), !457)
  %__iso_module_config11 = load i64, ptr @__iso_module_config, align 8, !dbg !458, !tbaa !10
  %add12 = add i64 %mul, 2, !dbg !458
  %idx13 = call i64 @List.__index(i64 %__iso_module_config11, i64 %add12), !dbg !458
  %timeout_ms = alloca i64, align 8, !dbg !458
  store i64 %idx13, ptr %timeout_ms, align 8, !dbg !458
    #dbg_declare(ptr %timeout_ms, !439, !DIExpression(), !459)
  %__iso_module_config14 = load i64, ptr @__iso_module_config, align 8, !dbg !460, !tbaa !10
  %add15 = add i64 %mul, 3, !dbg !460
  %idx16 = call i64 @List.__index(i64 %__iso_module_config14, i64 %add15), !dbg !460
  %max_mem = alloca i64, align 8, !dbg !460
  store i64 %idx16, ptr %max_mem, align 8, !dbg !460
    #dbg_declare(ptr %max_mem, !440, !DIExpression(), !461)
  %rargs = alloca i64, align 8, !dbg !462
  %call17 = call i64 @List.new(), !dbg !462
  store i64 %call17, ptr %rargs, align 8, !dbg !462, !tbaa !10
    #dbg_declare(ptr %rargs, !441, !DIExpression(), !463)
  %rargs18 = load i64, ptr %rargs, align 8, !dbg !462, !tbaa !10
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !462, !tbaa !10
  %s.ptr = inttoptr i64 %ctx19 to ptr, !dbg !462
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10, !dbg !462
  %ty_i64 = load i64, ptr %field, align 8, !dbg !462
  %mid20 = load i64, ptr %mid, align 8, !dbg !462, !tbaa !10
  %call21 = call i64 @LLVMConstInt(i64 %ty_i64, i64 %mid20, i64 0), !dbg !462
  %call22 = call i64 @List.push(i64 %rargs18, i64 %call21), !dbg !462
  %rargs23 = load i64, ptr %rargs, align 8, !dbg !462, !tbaa !10
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !462, !tbaa !10
  %s.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !462
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 10, !dbg !462
  %ty_i6427 = load i64, ptr %field26, align 8, !dbg !462
  %call28 = call i64 @LLVMConstInt(i64 %ty_i6427, i64 %idx, i64 0), !dbg !462
  %call29 = call i64 @List.push(i64 %rargs23, i64 %call28), !dbg !462
  %rargs30 = load i64, ptr %rargs, align 8, !dbg !462, !tbaa !10
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !462, !tbaa !10
  %s.ptr32 = inttoptr i64 %ctx31 to ptr, !dbg !462
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 10, !dbg !462
  %ty_i6434 = load i64, ptr %field33, align 8, !dbg !462
  %call35 = call i64 @LLVMConstInt(i64 %ty_i6434, i64 %idx10, i64 0), !dbg !462
  %call36 = call i64 @List.push(i64 %rargs30, i64 %call35), !dbg !462
  %rargs37 = load i64, ptr %rargs, align 8, !dbg !462, !tbaa !10
  %ctx38 = load i64, ptr %ctx, align 8, !dbg !462, !tbaa !10
  %s.ptr39 = inttoptr i64 %ctx38 to ptr, !dbg !462
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 10, !dbg !462
  %ty_i6441 = load i64, ptr %field40, align 8, !dbg !462
  %call42 = call i64 @LLVMConstInt(i64 %ty_i6441, i64 %idx13, i64 0), !dbg !462
  %call43 = call i64 @List.push(i64 %rargs37, i64 %call42), !dbg !462
  %rargs44 = load i64, ptr %rargs, align 8, !dbg !462, !tbaa !10
  %ctx45 = load i64, ptr %ctx, align 8, !dbg !462, !tbaa !10
  %s.ptr46 = inttoptr i64 %ctx45 to ptr, !dbg !462
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 10, !dbg !462
  %ty_i6448 = load i64, ptr %field47, align 8, !dbg !462
  %call49 = call i64 @LLVMConstInt(i64 %ty_i6448, i64 %idx16, i64 0), !dbg !462
  %call50 = call i64 @List.push(i64 %rargs44, i64 %call49), !dbg !462
  %ctx51 = load i64, ptr %ctx, align 8, !dbg !462, !tbaa !10
  %s.ptr52 = inttoptr i64 %ctx51 to ptr, !dbg !462
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 2, !dbg !462
  %builder = load i64, ptr %field53, align 8, !dbg !462
  %rargs54 = load i64, ptr %rargs, align 8, !dbg !462, !tbaa !10
  %call55 = call i64 @vela_build_call(i64 %builder, i64 %call5, i64 %call3, i64 %rargs54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !462
  %mid56 = load i64, ptr %mid, align 8, !dbg !464, !tbaa !10
  %add57 = add i64 %mid56, 1, !dbg !464
  store i64 %add57, ptr %mid, align 8, !dbg !464, !tbaa !10
  br label %while.cond, !dbg !464

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !464
}

define i64 @validate_isolated_foreign_block(i64 %0, i64 %1) !dbg !465 {
entry:
  %ctx = alloca i64, align 8, !dbg !464
  store i64 %0, ptr %ctx, align 8, !dbg !464
  %fb = alloca i64, align 8, !dbg !464
  store i64 %1, ptr %fb, align 8, !dbg !464
  %fb1 = load i64, ptr %fb, align 8, !dbg !464, !tbaa !10
  %call = call i64 @__cgi_find_iso_annot(i64 %fb1), !dbg !464
  %call2 = call i64 @__cgi_str_eq(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !464
  %cond = trunc i64 %call2 to i1, !dbg !464
  br i1 %cond, label %then, label %else, !dbg !464

then:                                             ; preds = %entry
  ret i64 1, !dbg !481

else:                                             ; preds = %entry
  br label %merge, !dbg !481

merge:                                            ; preds = %else
  %ok = alloca i64, align 8, !dbg !482
  store i64 1, ptr %ok, align 8, !dbg !482, !tbaa !10
    #dbg_declare(ptr %ok, !467, !DIExpression(), !483)
  %fb3 = load i64, ptr %fb, align 8, !dbg !484, !tbaa !10
  %call4 = call i64 @ForeignBlockDecl.__field_get_funcs(i64 %fb3), !dbg !484
  %funcs = alloca i64, align 8, !dbg !484
  store i64 %call4, ptr %funcs, align 8, !dbg !484
    #dbg_declare(ptr %funcs, !468, !DIExpression(), !485)
  %call5 = call i64 @List.len(i64 %call4), !dbg !486
  %fcount = alloca i64, align 8, !dbg !486
  store i64 %call5, ptr %fcount, align 8, !dbg !486
    #dbg_declare(ptr %fcount, !469, !DIExpression(), !487)
  %fi = alloca i64, align 8, !dbg !488
  store i64 0, ptr %fi, align 8, !dbg !488, !tbaa !10
    #dbg_declare(ptr %fi, !470, !DIExpression(), !489)
  br label %while.cond, !dbg !490

while.cond:                                       ; preds = %match.end, %merge
  %fi6 = load i64, ptr %fi, align 8, !dbg !490, !tbaa !10
  %lt = icmp slt i64 %fi6, %call5, !dbg !490
  %lt.i64 = zext i1 %lt to i64, !dbg !490
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !490
  br i1 %cond7, label %while.body, label %while.end, !dbg !490

while.body:                                       ; preds = %while.cond
  %fi8 = load i64, ptr %fi, align 8, !dbg !491, !tbaa !10
  %idx = call i64 @List.__index(i64 %call4, i64 %fi8), !dbg !491
  %fd = alloca i64, align 8, !dbg !491
  store i64 %idx, ptr %fd, align 8, !dbg !491
    #dbg_declare(ptr %fd, !471, !DIExpression(), !492)
  %call9 = call i64 @ForeignFnDecl.__field_get_name(i64 %idx), !dbg !493
  %fname = alloca i64, align 8, !dbg !493
  store i64 %call9, ptr %fname, align 8, !dbg !493
    #dbg_declare(ptr %fname, !472, !DIExpression(), !494)
  %call10 = call i64 @ForeignFnDecl.__field_get_params(i64 %idx), !dbg !495
  %params = alloca i64, align 8, !dbg !495
  store i64 %call10, ptr %params, align 8, !dbg !495
    #dbg_declare(ptr %params, !473, !DIExpression(), !496)
  %call11 = call i64 @List.len(i64 %call10), !dbg !497
  %pc = alloca i64, align 8, !dbg !497
  store i64 %call11, ptr %pc, align 8, !dbg !497
    #dbg_declare(ptr %pc, !474, !DIExpression(), !498)
  %pi = alloca i64, align 8, !dbg !499
  store i64 0, ptr %pi, align 8, !dbg !499, !tbaa !10
    #dbg_declare(ptr %pi, !475, !DIExpression(), !500)
  br label %while.cond12, !dbg !501

while.end:                                        ; preds = %while.cond
  %ok53 = load i64, ptr %ok, align 8, !dbg !502, !tbaa !10
  ret i64 %ok53, !dbg !502

while.cond12:                                     ; preds = %merge26, %while.body
  %pi15 = load i64, ptr %pi, align 8, !dbg !501, !tbaa !10
  %lt16 = icmp slt i64 %pi15, %call11, !dbg !501
  %lt.i6417 = zext i1 %lt16 to i64, !dbg !501
  %cond18 = trunc i64 %lt.i6417 to i1, !dbg !501
  br i1 %cond18, label %while.body13, label %while.end14, !dbg !501

while.body13:                                     ; preds = %while.cond12
  %pi19 = load i64, ptr %pi, align 8, !dbg !503, !tbaa !10
  %idx20 = call i64 @List.__index(i64 %call10, i64 %pi19), !dbg !503
  %p = alloca i64, align 8, !dbg !503
  store i64 %idx20, ptr %p, align 8, !dbg !503
    #dbg_declare(ptr %p, !476, !DIExpression(), !504)
  %call21 = call i64 @Param.__field_get_type_expr(i64 %idx20), !dbg !505
  %pte = alloca i64, align 8, !dbg !505
  store i64 %call21, ptr %pte, align 8, !dbg !505
    #dbg_declare(ptr %pte, !477, !DIExpression(), !506)
  %call22 = call i64 @__cgi_type_supported(i64 %call21), !dbg !505
  %eq = icmp eq i64 %call22, 0, !dbg !505
  %eq.i64 = zext i1 %eq to i64, !dbg !505
  %cond23 = trunc i64 %eq.i64 to i1, !dbg !505
  br i1 %cond23, label %then24, label %else25, !dbg !505

while.end14:                                      ; preds = %while.cond12
  %call33 = call i64 @ForeignFnDecl.__field_get_ret_type(i64 %idx), !dbg !507
  %ret = alloca i64, align 8, !dbg !507
  store i64 %call33, ptr %ret, align 8, !dbg !507
    #dbg_declare(ptr %ret, !479, !DIExpression(), !508)
  %match.res = alloca i64, align 8, !dbg !507
  store i64 0, ptr %match.res, align 8, !dbg !507
  %tag = and i64 %call33, 255, !dbg !507
  %tag.val = call i64 @Option.Some(), !dbg !507
  %match.cmp = icmp eq i64 %tag, %tag.val, !dbg !507
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !507

then24:                                           ; preds = %while.body13
  %call27 = call i64 @__cgi_type_name_for_diag(i64 %call21), !dbg !509
  %tname = alloca i64, align 8, !dbg !509
  store i64 %call27, ptr %tname, align 8, !dbg !509
    #dbg_declare(ptr %tname, !478, !DIExpression(), !510)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !509, !tbaa !10
  %call29 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 %call27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [44 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !509
  %call30 = call i64 @vela_str_concat3(i64 %call29, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [83 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !509
  %call31 = call i64 @CodegenCtx.error(i64 %ctx28, i64 %call30), !dbg !509
  store i64 0, ptr %ok, align 8, !dbg !511, !tbaa !10
  br label %merge26, !dbg !511

else25:                                           ; preds = %while.body13
  br label %merge26, !dbg !511

merge26:                                          ; preds = %else25, %then24
  %ifval = phi i64 [ 0, %then24 ], [ 0, %else25 ], !dbg !511
  %pi32 = load i64, ptr %pi, align 8, !dbg !512, !tbaa !10
  %add = add i64 %pi32, 1, !dbg !512
  store i64 %add, ptr %pi, align 8, !dbg !512, !tbaa !10
  br label %while.cond12, !dbg !512

match.end:                                        ; preds = %match.arm48, %match.next, %merge40
  %match.val = load i64, ptr %match.res, align 8, !dbg !513
  %fi51 = load i64, ptr %fi, align 8, !dbg !514, !tbaa !10
  %add52 = add i64 %fi51, 1, !dbg !514
  store i64 %add52, ptr %fi, align 8, !dbg !514, !tbaa !10
  br label %while.cond, !dbg !514

match.arm:                                        ; preds = %while.end14
  %payload = ashr i64 %call33, 8, !dbg !507
  %call34 = call i64 @__cgi_type_supported(i64 %payload), !dbg !507
  %eq35 = icmp eq i64 %call34, 0, !dbg !507
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !507
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !507
  br i1 %cond37, label %then38, label %else39, !dbg !507

match.next:                                       ; preds = %while.end14
  %tag.val49 = call i64 @Option.None(), !dbg !513
  %match.cmp50 = icmp eq i64 %tag, %tag.val49, !dbg !513
  br i1 %match.cmp50, label %match.arm48, label %match.end, !dbg !513

then38:                                           ; preds = %match.arm
  %call41 = call i64 @__cgi_type_name_for_diag(i64 %payload), !dbg !515
  %tname42 = alloca i64, align 8, !dbg !515
  store i64 %call41, ptr %tname42, align 8, !dbg !515
    #dbg_declare(ptr %tname42, !480, !DIExpression(), !516)
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !515, !tbaa !10
  %call44 = call i64 @vela_str_concat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 %call41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !515
  %call45 = call i64 @vela_str_concat3(i64 %call44, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [83 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !515
  %call46 = call i64 @CodegenCtx.error(i64 %ctx43, i64 %call45), !dbg !515
  store i64 0, ptr %ok, align 8, !dbg !513, !tbaa !10
  br label %merge40, !dbg !513

else39:                                           ; preds = %match.arm
  br label %merge40, !dbg !513

merge40:                                          ; preds = %else39, %then38
  %ifval47 = phi i64 [ 0, %then38 ], [ 0, %else39 ], !dbg !513
  store i64 %ifval47, ptr %match.res, align 8, !dbg !513
  br label %match.end, !dbg !513

match.arm48:                                      ; preds = %match.next
  br label %match.end, !dbg !513
}

declare i64 @Param.__field_get_type_expr(i64)

define i64 @isolated_fn_count_total() !dbg !517 {
entry:
  %call = call i64 @__cgi_ensure_init(), !dbg !502
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !518, !tbaa !10
  %call1 = call i64 @List.len(i64 %__iso_fn_names), !dbg !518
  ret i64 %call1, !dbg !518
}

define i64 @isolated_fn_name_at(i64 %0) !dbg !519 {
entry:
  %global_fn_idx = alloca i64, align 8, !dbg !518
  store i64 %0, ptr %global_fn_idx, align 8, !dbg !518
  %call = call i64 @__cgi_ensure_init(), !dbg !518
  %global_fn_idx1 = load i64, ptr %global_fn_idx, align 8, !dbg !518, !tbaa !10
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !518, !tbaa !10
  %call2 = call i64 @List.len(i64 %__iso_fn_names), !dbg !518
  %ge = icmp sge i64 %global_fn_idx1, %call2, !dbg !518
  %ge.i64 = zext i1 %ge to i64, !dbg !518
  %cond = trunc i64 %ge.i64 to i1, !dbg !518
  br i1 %cond, label %then, label %else, !dbg !518

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !520

else:                                             ; preds = %entry
  br label %merge, !dbg !520

merge:                                            ; preds = %else
  %__iso_fn_names3 = load i64, ptr @__iso_fn_names, align 8, !dbg !521, !tbaa !10
  %global_fn_idx4 = load i64, ptr %global_fn_idx, align 8, !dbg !521, !tbaa !10
  %idx = call i64 @List.__index(i64 %__iso_fn_names3, i64 %global_fn_idx4), !dbg !521
  ret i64 %idx, !dbg !521
}

define i64 @isolated_fn_module_id_at(i64 %0) !dbg !522 {
entry:
  %global_fn_idx = alloca i64, align 8, !dbg !521
  store i64 %0, ptr %global_fn_idx, align 8, !dbg !521
  %call = call i64 @__cgi_ensure_init(), !dbg !521
  %global_fn_idx1 = load i64, ptr %global_fn_idx, align 8, !dbg !521, !tbaa !10
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !521, !tbaa !10
  %call2 = call i64 @List.len(i64 %__iso_fn_names), !dbg !521
  %ge = icmp sge i64 %global_fn_idx1, %call2, !dbg !521
  %ge.i64 = zext i1 %ge to i64, !dbg !521
  %cond = trunc i64 %ge.i64 to i1, !dbg !521
  br i1 %cond, label %then, label %else, !dbg !521

then:                                             ; preds = %entry
  ret i64 0, !dbg !523

else:                                             ; preds = %entry
  br label %merge, !dbg !523

merge:                                            ; preds = %else
  %__iso_fn_vt = load i64, ptr @__iso_fn_vt, align 8, !dbg !524, !tbaa !10
  %global_fn_idx3 = load i64, ptr %global_fn_idx, align 8, !dbg !524, !tbaa !10
  %mul = mul i64 %global_fn_idx3, 2, !dbg !524
  %idx = call i64 @List.__index(i64 %__iso_fn_vt, i64 %mul), !dbg !524
  ret i64 %idx, !dbg !524
}

define i64 @isolated_fn_id_at(i64 %0) !dbg !525 {
entry:
  %global_fn_idx = alloca i64, align 8, !dbg !524
  store i64 %0, ptr %global_fn_idx, align 8, !dbg !524
  %call = call i64 @__cgi_ensure_init(), !dbg !524
  %global_fn_idx1 = load i64, ptr %global_fn_idx, align 8, !dbg !524, !tbaa !10
  %__iso_fn_names = load i64, ptr @__iso_fn_names, align 8, !dbg !524, !tbaa !10
  %call2 = call i64 @List.len(i64 %__iso_fn_names), !dbg !524
  %ge = icmp sge i64 %global_fn_idx1, %call2, !dbg !524
  %ge.i64 = zext i1 %ge to i64, !dbg !524
  %cond = trunc i64 %ge.i64 to i1, !dbg !524
  br i1 %cond, label %then, label %else, !dbg !524

then:                                             ; preds = %entry
  ret i64 0, !dbg !526

else:                                             ; preds = %entry
  br label %merge, !dbg !526

merge:                                            ; preds = %else
  %__iso_fn_vt = load i64, ptr @__iso_fn_vt, align 8, !dbg !527, !tbaa !10
  %global_fn_idx3 = load i64, ptr %global_fn_idx, align 8, !dbg !527, !tbaa !10
  %mul = mul i64 %global_fn_idx3, 2, !dbg !527
  %add = add i64 %mul, 1, !dbg !527
  %idx = call i64 @List.__index(i64 %__iso_fn_vt, i64 %add), !dbg !527
  ret i64 %idx, !dbg !527
}

define i64 @isolated_fn_argc_at(i64 %0) !dbg !528 {
entry:
  %global_fn_idx = alloca i64, align 8, !dbg !527
  store i64 %0, ptr %global_fn_idx, align 8, !dbg !527
  %call = call i64 @__cgi_ensure_init(), !dbg !527
  %global_fn_idx1 = load i64, ptr %global_fn_idx, align 8, !dbg !527, !tbaa !10
  %__iso_fn_argc = load i64, ptr @__iso_fn_argc, align 8, !dbg !527, !tbaa !10
  %call2 = call i64 @List.len(i64 %__iso_fn_argc), !dbg !527
  %ge = icmp sge i64 %global_fn_idx1, %call2, !dbg !527
  %ge.i64 = zext i1 %ge to i64, !dbg !527
  %cond = trunc i64 %ge.i64 to i1, !dbg !527
  br i1 %cond, label %then, label %else, !dbg !527

then:                                             ; preds = %entry
  ret i64 0, !dbg !529

else:                                             ; preds = %entry
  br label %merge, !dbg !529

merge:                                            ; preds = %else
  %__iso_fn_argc3 = load i64, ptr @__iso_fn_argc, align 8, !dbg !530, !tbaa !10
  %global_fn_idx4 = load i64, ptr %global_fn_idx, align 8, !dbg !530, !tbaa !10
  %idx = call i64 @List.__index(i64 %__iso_fn_argc3, i64 %global_fn_idx4), !dbg !530
  ret i64 %idx, !dbg !530
}

define i64 @isolated_fn_has_ret_at(i64 %0) !dbg !531 {
entry:
  %global_fn_idx = alloca i64, align 8, !dbg !530
  store i64 %0, ptr %global_fn_idx, align 8, !dbg !530
  %call = call i64 @__cgi_ensure_init(), !dbg !530
  %global_fn_idx1 = load i64, ptr %global_fn_idx, align 8, !dbg !530, !tbaa !10
  %__iso_fn_has_ret = load i64, ptr @__iso_fn_has_ret, align 8, !dbg !530, !tbaa !10
  %call2 = call i64 @List.len(i64 %__iso_fn_has_ret), !dbg !530
  %ge = icmp sge i64 %global_fn_idx1, %call2, !dbg !530
  %ge.i64 = zext i1 %ge to i64, !dbg !530
  %cond = trunc i64 %ge.i64 to i1, !dbg !530
  br i1 %cond, label %then, label %else, !dbg !530

then:                                             ; preds = %entry
  ret i64 0, !dbg !532

else:                                             ; preds = %entry
  br label %merge, !dbg !532

merge:                                            ; preds = %else
  %__iso_fn_has_ret3 = load i64, ptr @__iso_fn_has_ret, align 8, !dbg !533, !tbaa !10
  %global_fn_idx4 = load i64, ptr %global_fn_idx, align 8, !dbg !533, !tbaa !10
  %idx = call i64 @List.__index(i64 %__iso_fn_has_ret3, i64 %global_fn_idx4), !dbg !533
  ret i64 %idx, !dbg !533
}

define i64 @isolated_module_fn_count(i64 %0) !dbg !534 {
entry:
  %mid = alloca i64, align 8, !dbg !533
  store i64 %0, ptr %mid, align 8, !dbg !533
  %call = call i64 @__cgi_ensure_init(), !dbg !533
  %mid1 = load i64, ptr %mid, align 8, !dbg !537, !tbaa !10
  %mul = mul i64 %mid1, 5, !dbg !537
  %base = alloca i64, align 8, !dbg !537
  store i64 %mul, ptr %base, align 8, !dbg !537
    #dbg_declare(ptr %base, !536, !DIExpression(), !538)
  %add = add i64 %mul, 4, !dbg !537
  %__iso_module_config = load i64, ptr @__iso_module_config, align 8, !dbg !537, !tbaa !10
  %call2 = call i64 @List.len(i64 %__iso_module_config), !dbg !537
  %ge = icmp sge i64 %add, %call2, !dbg !537
  %ge.i64 = zext i1 %ge to i64, !dbg !537
  %cond = trunc i64 %ge.i64 to i1, !dbg !537
  br i1 %cond, label %then, label %else, !dbg !537

then:                                             ; preds = %entry
  ret i64 0, !dbg !539

else:                                             ; preds = %entry
  br label %merge, !dbg !539

merge:                                            ; preds = %else
  %__iso_module_config3 = load i64, ptr @__iso_module_config, align 8, !dbg !540, !tbaa !10
  %add4 = add i64 %mul, 4, !dbg !540
  %idx = call i64 @List.__index(i64 %__iso_module_config3, i64 %add4), !dbg !540
  ret i64 %idx, !dbg !540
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
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = !DILocation(line: 44, scope: !2)
!15 = !DILocation(line: 45, column: 26, scope: !2)
!16 = !DILocation(line: 46, column: 5, scope: !2)
!17 = !DILocation(line: 46, scope: !2)
!18 = !DILocation(line: 47, column: 5, scope: !2)
!19 = !DILocation(line: 51, column: 5, scope: !2)
!20 = !DILocation(line: 48, column: 45, scope: !2)
!21 = !DILocation(line: 49, column: 11, scope: !2)
!22 = distinct !DISubprogram(name: "__cgi_starts_with", linkageName: "__cgi_starts_with", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !23)
!23 = !{!24, !25, !26}
!24 = !DILocalVariable(name: "sn", scope: !22, file: !1, line: 55, type: !7)
!25 = !DILocalVariable(name: "pn", scope: !22, file: !1, line: 56, type: !7)
!26 = !DILocalVariable(name: "i", scope: !22, file: !1, line: 58, type: !7)
!27 = !DILocation(line: 55, column: 5, scope: !22)
!28 = !DILocation(line: 55, scope: !22)
!29 = !DILocation(line: 56, column: 5, scope: !22)
!30 = !DILocation(line: 56, scope: !22)
!31 = !DILocation(line: 57, column: 18, scope: !22)
!32 = !DILocation(line: 58, column: 5, scope: !22)
!33 = !DILocation(line: 58, scope: !22)
!34 = !DILocation(line: 59, column: 5, scope: !22)
!35 = !DILocation(line: 63, column: 5, scope: !22)
!36 = !DILocation(line: 60, column: 50, scope: !22)
!37 = !DILocation(line: 61, column: 11, scope: !22)
!38 = distinct !DISubprogram(name: "__cgi_match_lit", linkageName: "__cgi_match_lit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !39)
!39 = !{!40, !41, !42}
!40 = !DILocalVariable(name: "sn", scope: !38, file: !1, line: 67, type: !7)
!41 = !DILocalVariable(name: "ln", scope: !38, file: !1, line: 68, type: !7)
!42 = !DILocalVariable(name: "i", scope: !38, file: !1, line: 70, type: !7)
!43 = !DILocation(line: 67, column: 5, scope: !38)
!44 = !DILocation(line: 67, scope: !38)
!45 = !DILocation(line: 68, column: 5, scope: !38)
!46 = !DILocation(line: 68, scope: !38)
!47 = !DILocation(line: 69, column: 26, scope: !38)
!48 = !DILocation(line: 70, column: 5, scope: !38)
!49 = !DILocation(line: 70, scope: !38)
!50 = !DILocation(line: 71, column: 5, scope: !38)
!51 = !DILocation(line: 75, column: 5, scope: !38)
!52 = !DILocation(line: 72, column: 55, scope: !38)
!53 = !DILocation(line: 73, column: 11, scope: !38)
!54 = distinct !DISubprogram(name: "__cgi_find_semi", linkageName: "__cgi_find_semi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56, !57}
!56 = !DILocalVariable(name: "sn", scope: !54, file: !1, line: 79, type: !7)
!57 = !DILocalVariable(name: "i", scope: !54, file: !1, line: 80, type: !7)
!58 = !DILocation(line: 79, column: 5, scope: !54)
!59 = !DILocation(line: 79, scope: !54)
!60 = !DILocation(line: 80, column: 5, scope: !54)
!61 = !DILocation(line: 80, scope: !54)
!62 = !DILocation(line: 81, column: 5, scope: !54)
!63 = !DILocation(line: 85, column: 5, scope: !54)
!64 = !DILocation(line: 82, column: 34, scope: !54)
!65 = !DILocation(line: 83, column: 11, scope: !54)
!66 = distinct !DISubprogram(name: "__cgi_parse_u64", linkageName: "__cgi_parse_u64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !69, !70}
!68 = !DILocalVariable(name: "val", scope: !66, file: !1, line: 95, type: !7)
!69 = !DILocalVariable(name: "i", scope: !66, file: !1, line: 96, type: !7)
!70 = !DILocalVariable(name: "c", scope: !66, file: !1, line: 98, type: !7)
!71 = !DILocation(line: 94, column: 23, scope: !66)
!72 = !DILocation(line: 95, column: 5, scope: !66)
!73 = !DILocation(line: 95, scope: !66)
!74 = !DILocation(line: 96, column: 5, scope: !66)
!75 = !DILocation(line: 96, scope: !66)
!76 = !DILocation(line: 97, column: 5, scope: !66)
!77 = !DILocation(line: 98, column: 9, scope: !66)
!78 = !DILocation(line: 98, scope: !66)
!79 = !DILocation(line: 103, column: 5, scope: !66)
!80 = !DILocation(line: 99, column: 31, scope: !66)
!81 = !DILocation(line: 100, column: 13, scope: !66)
!82 = !DILocation(line: 101, column: 11, scope: !66)
!83 = distinct !DISubprogram(name: "__cgi_default_cfg", linkageName: "__cgi_default_cfg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!84 = !DILocation(line: 116, column: 5, scope: !83)
!85 = distinct !DISubprogram(name: "__cgi_decode", linkageName: "__cgi_decode", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !86)
!86 = !{!87, !88, !89, !90, !91, !92, !93}
!87 = !DILocalVariable(name: "pos", scope: !85, file: !1, line: 123, type: !7)
!88 = !DILocalVariable(name: "seg_end", scope: !85, file: !1, line: 129, type: !7)
!89 = !DILocalVariable(name: "pool", scope: !85, file: !1, line: 142, type: !7)
!90 = !DILocalVariable(name: "rb", scope: !85, file: !1, line: 152, type: !7)
!91 = !DILocalVariable(name: "restart", scope: !85, file: !1, line: 153, type: !7)
!92 = !DILocalVariable(name: "timeout", scope: !85, file: !1, line: 162, type: !7)
!93 = !DILocalVariable(name: "max_mem", scope: !85, file: !1, line: 172, type: !7)
!94 = !DILocation(line: 121, column: 9, scope: !85)
!95 = !DILocation(line: 123, column: 5, scope: !85)
!96 = !DILocation(line: 123, scope: !85)
!97 = !DILocation(line: 126, column: 9, scope: !85)
!98 = !DILocation(line: 128, column: 9, scope: !85)
!99 = !DILocation(line: 129, column: 5, scope: !85)
!100 = !DILocation(line: 129, scope: !85)
!101 = !DILocation(line: 132, column: 9, scope: !85)
!102 = !DILocation(line: 134, column: 29, scope: !85)
!103 = !DILocation(line: 135, column: 9, scope: !85)
!104 = !DILocation(line: 138, column: 9, scope: !85)
!105 = !DILocation(line: 140, column: 9, scope: !85)
!106 = !DILocation(line: 141, column: 13, scope: !85)
!107 = !DILocation(line: 142, column: 5, scope: !85)
!108 = !DILocation(line: 142, scope: !85)
!109 = !DILocation(line: 143, column: 44, scope: !85)
!110 = !DILocation(line: 144, column: 9, scope: !85)
!111 = !DILocation(line: 147, column: 9, scope: !85)
!112 = !DILocation(line: 149, column: 9, scope: !85)
!113 = !DILocation(line: 150, column: 13, scope: !85)
!114 = !DILocation(line: 151, column: 29, scope: !85)
!115 = !DILocation(line: 152, column: 5, scope: !85)
!116 = !DILocation(line: 152, scope: !85)
!117 = !DILocation(line: 153, column: 5, scope: !85)
!118 = !DILocation(line: 153, scope: !85)
!119 = !DILocation(line: 154, column: 27, scope: !85)
!120 = !DILocation(line: 154, column: 73, scope: !85)
!121 = !DILocation(line: 155, column: 9, scope: !85)
!122 = !DILocation(line: 154, column: 60, scope: !85)
!123 = !DILocation(line: 158, column: 9, scope: !85)
!124 = !DILocation(line: 160, column: 9, scope: !85)
!125 = !DILocation(line: 161, column: 13, scope: !85)
!126 = !DILocation(line: 162, column: 5, scope: !85)
!127 = !DILocation(line: 162, scope: !85)
!128 = !DILocation(line: 163, column: 50, scope: !85)
!129 = !DILocation(line: 164, column: 9, scope: !85)
!130 = !DILocation(line: 167, column: 9, scope: !85)
!131 = !DILocation(line: 169, column: 9, scope: !85)
!132 = !DILocation(line: 170, column: 13, scope: !85)
!133 = !DILocation(line: 171, column: 37, scope: !85)
!134 = !DILocation(line: 172, column: 5, scope: !85)
!135 = !DILocation(line: 172, scope: !85)
!136 = !DILocation(line: 173, column: 50, scope: !85)
!137 = !DILocation(line: 175, column: 5, scope: !85)
!138 = distinct !DISubprogram(name: "__cgi_find_iso_annot", linkageName: "__cgi_find_iso_annot", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !139)
!139 = !{!140, !141, !142, !143}
!140 = !DILocalVariable(name: "annots", scope: !138, file: !1, line: 187, type: !7)
!141 = !DILocalVariable(name: "n", scope: !138, file: !1, line: 188, type: !7)
!142 = !DILocalVariable(name: "i", scope: !138, file: !1, line: 189, type: !7)
!143 = !DILocalVariable(name: "a", scope: !138, file: !1, line: 191, type: !7)
!144 = !DILocation(line: 187, column: 5, scope: !138)
!145 = !DILocation(line: 187, scope: !138)
!146 = !DILocation(line: 188, column: 5, scope: !138)
!147 = !DILocation(line: 188, scope: !138)
!148 = !DILocation(line: 189, column: 5, scope: !138)
!149 = !DILocation(line: 189, scope: !138)
!150 = !DILocation(line: 190, column: 5, scope: !138)
!151 = !DILocation(line: 191, column: 9, scope: !138)
!152 = !DILocation(line: 191, scope: !138)
!153 = !DILocation(line: 195, column: 5, scope: !138)
!154 = !DILocation(line: 192, column: 48, scope: !138)
!155 = !DILocation(line: 193, column: 11, scope: !138)
!156 = distinct !DISubprogram(name: "__cgi_ensure_init", linkageName: "__cgi_ensure_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!157 = !DILocation(line: 216, column: 32, scope: !156)
!158 = !DILocation(line: 217, column: 22, scope: !156)
!159 = !DILocation(line: 218, column: 20, scope: !156)
!160 = !DILocation(line: 219, column: 17, scope: !156)
!161 = !DILocation(line: 220, column: 25, scope: !156)
!162 = !DILocation(line: 221, column: 19, scope: !156)
!163 = !DILocation(line: 222, column: 22, scope: !156)
!164 = distinct !DISubprogram(name: "CodegenCtx.register_isolated_foreign_block", linkageName: "CodegenCtx.register_isolated_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178}
!166 = !DILocalVariable(name: "encoded", scope: !164, file: !1, line: 233, type: !7)
!167 = !DILocalVariable(name: "cfg", scope: !164, file: !1, line: 235, type: !7)
!168 = !DILocalVariable(name: "funcs", scope: !164, file: !1, line: 241, type: !7)
!169 = !DILocalVariable(name: "fcount", scope: !164, file: !1, line: 242, type: !7)
!170 = !DILocalVariable(name: "first_fn", scope: !164, file: !1, line: 247, type: !7)
!171 = !DILocalVariable(name: "first_name", scope: !164, file: !1, line: 248, type: !7)
!172 = !DILocalVariable(name: "mid", scope: !164, file: !1, line: 254, type: !7)
!173 = !DILocalVariable(name: "fi", scope: !164, file: !1, line: 261, type: !7)
!174 = !DILocalVariable(name: "fd", scope: !164, file: !1, line: 263, type: !7)
!175 = !DILocalVariable(name: "fname", scope: !164, file: !1, line: 264, type: !7)
!176 = !DILocalVariable(name: "params", scope: !164, file: !1, line: 269, type: !7)
!177 = !DILocalVariable(name: "ret", scope: !164, file: !1, line: 271, type: !7)
!178 = !DILocalVariable(name: "has_ret", scope: !164, file: !1, line: 272, type: !7)
!179 = !DILocation(line: 233, column: 9, scope: !164)
!180 = !DILocation(line: 233, scope: !164)
!181 = !DILocation(line: 234, column: 40, scope: !164)
!182 = !DILocation(line: 235, column: 9, scope: !164)
!183 = !DILocation(line: 235, scope: !164)
!184 = !DILocation(line: 239, column: 13, scope: !164)
!185 = !DILocation(line: 241, column: 9, scope: !164)
!186 = !DILocation(line: 241, scope: !164)
!187 = !DILocation(line: 242, column: 9, scope: !164)
!188 = !DILocation(line: 242, scope: !164)
!189 = !DILocation(line: 243, column: 26, scope: !164)
!190 = !DILocation(line: 247, column: 9, scope: !164)
!191 = !DILocation(line: 247, scope: !164)
!192 = !DILocation(line: 248, column: 9, scope: !164)
!193 = !DILocation(line: 248, scope: !164)
!194 = !DILocation(line: 250, column: 13, scope: !164)
!195 = !DILocation(line: 254, column: 9, scope: !164)
!196 = !DILocation(line: 254, scope: !164)
!197 = !DILocation(line: 261, column: 9, scope: !164)
!198 = !DILocation(line: 261, scope: !164)
!199 = !DILocation(line: 262, column: 9, scope: !164)
!200 = !DILocation(line: 263, column: 13, scope: !164)
!201 = !DILocation(line: 263, scope: !164)
!202 = !DILocation(line: 264, column: 13, scope: !164)
!203 = !DILocation(line: 264, scope: !164)
!204 = !DILocation(line: 269, column: 13, scope: !164)
!205 = !DILocation(line: 269, scope: !164)
!206 = !DILocation(line: 271, column: 13, scope: !164)
!207 = !DILocation(line: 271, scope: !164)
!208 = !DILocation(line: 272, column: 13, scope: !164)
!209 = !DILocation(line: 272, scope: !164)
!210 = !DILocation(line: 278, column: 16, scope: !164)
!211 = !DILocation(line: 274, column: 45, scope: !164)
!212 = distinct !DISubprogram(name: "CodegenCtx.is_isolated_foreign_fn", linkageName: "CodegenCtx.is_isolated_foreign_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !213)
!213 = !{!214}
!214 = !DILocalVariable(name: "i", scope: !212, file: !1, line: 284, type: !7)
!215 = !DILocation(line: 284, column: 9, scope: !212)
!216 = !DILocation(line: 284, scope: !212)
!217 = !DILocation(line: 285, column: 9, scope: !212)
!218 = !DILocation(line: 286, column: 15, scope: !212)
!219 = !DILocation(line: 289, column: 9, scope: !212)
!220 = !DILocation(line: 287, column: 57, scope: !212)
!221 = distinct !DISubprogram(name: "CodegenCtx.lookup_isolated_module_id", linkageName: "CodegenCtx.lookup_isolated_module_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !222)
!222 = !{!223}
!223 = !DILocalVariable(name: "i", scope: !221, file: !1, line: 294, type: !7)
!224 = !DILocation(line: 294, column: 9, scope: !221)
!225 = !DILocation(line: 294, scope: !221)
!226 = !DILocation(line: 295, column: 9, scope: !221)
!227 = !DILocation(line: 296, column: 15, scope: !221)
!228 = !DILocation(line: 301, column: 9, scope: !221)
!229 = !DILocation(line: 298, column: 17, scope: !221)
!230 = distinct !DISubprogram(name: "CodegenCtx.lookup_isolated_fn_id", linkageName: "CodegenCtx.lookup_isolated_fn_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !231)
!231 = !{!232}
!232 = !DILocalVariable(name: "i", scope: !230, file: !1, line: 306, type: !7)
!233 = !DILocation(line: 306, column: 9, scope: !230)
!234 = !DILocation(line: 306, scope: !230)
!235 = !DILocation(line: 307, column: 9, scope: !230)
!236 = !DILocation(line: 308, column: 15, scope: !230)
!237 = !DILocation(line: 313, column: 9, scope: !230)
!238 = !DILocation(line: 310, column: 17, scope: !230)
!239 = distinct !DISubprogram(name: "CodegenCtx.isolated_module_count", linkageName: "CodegenCtx.isolated_module_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!240 = !DILocation(line: 318, column: 9, scope: !239)
!241 = distinct !DISubprogram(name: "reset_isolated_registry", linkageName: "reset_isolated_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!242 = !DILocation(line: 328, column: 20, scope: !241)
!243 = !DILocation(line: 329, column: 17, scope: !241)
!244 = !DILocation(line: 330, column: 25, scope: !241)
!245 = !DILocation(line: 331, column: 19, scope: !241)
!246 = !DILocation(line: 332, column: 22, scope: !241)
!247 = !DILocation(line: 333, column: 22, scope: !241)
!248 = distinct !DISubprogram(name: "pre_register_isolated_foreign_blocks", linkageName: "pre_register_isolated_foreign_blocks", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !249)
!249 = !{!250, !251}
!250 = !DILocalVariable(name: "n", scope: !248, file: !1, line: 346, type: !7)
!251 = !DILocalVariable(name: "decl", scope: !248, file: !1, line: 348, type: !7)
!252 = !DILocation(line: 346, column: 5, scope: !248)
!253 = !DILocation(line: 346, scope: !248)
!254 = !DILocation(line: 347, column: 5, scope: !248)
!255 = !DILocation(line: 348, column: 9, scope: !248)
!256 = !DILocation(line: 348, scope: !248)
!257 = distinct !DISubprogram(name: "__cgi_type_supported", linkageName: "__cgi_type_supported", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !258)
!258 = !{!259}
!259 = !DILocalVariable(name: "nm", scope: !257, file: !1, line: 368, type: !7)
!260 = !DILocation(line: 382, column: 16, scope: !257)
!261 = !DILocation(line: 384, column: 5, scope: !257)
!262 = !DILocation(line: 366, column: 33, scope: !257)
!263 = !DILocation(line: 368, column: 13, scope: !257)
!264 = !DILocation(line: 368, scope: !257)
!265 = !DILocation(line: 380, column: 13, scope: !257)
!266 = !DILocation(line: 369, column: 41, scope: !257)
!267 = !DILocation(line: 370, column: 42, scope: !257)
!268 = !DILocation(line: 371, column: 42, scope: !257)
!269 = !DILocation(line: 372, column: 42, scope: !257)
!270 = !DILocation(line: 373, column: 44, scope: !257)
!271 = !DILocation(line: 374, column: 41, scope: !257)
!272 = !DILocation(line: 375, column: 42, scope: !257)
!273 = !DILocation(line: 376, column: 42, scope: !257)
!274 = !DILocation(line: 377, column: 42, scope: !257)
!275 = !DILocation(line: 378, column: 44, scope: !257)
!276 = !DILocation(line: 379, column: 43, scope: !257)
!277 = distinct !DISubprogram(name: "__cgi_type_name_for_diag", linkageName: "__cgi_type_name_for_diag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!278 = !DILocation(line: 395, column: 16, scope: !277)
!279 = !DILocation(line: 397, column: 5, scope: !277)
!280 = !DILocation(line: 389, column: 32, scope: !277)
!281 = !DILocation(line: 390, column: 33, scope: !277)
!282 = !DILocation(line: 391, column: 30, scope: !277)
!283 = !DILocation(line: 392, column: 32, scope: !277)
!284 = !DILocation(line: 393, column: 32, scope: !277)
!285 = !DILocation(line: 394, column: 34, scope: !277)
!286 = distinct !DISubprogram(name: "__cgi_get_dispatch_fn", linkageName: "__cgi_get_dispatch_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !287)
!287 = !{!288, !289, !290, !291}
!288 = !DILocalVariable(name: "name", scope: !286, file: !1, line: 407, type: !7)
!289 = !DILocalVariable(name: "fn_val", scope: !286, file: !1, line: 408, type: !7)
!290 = !DILocalVariable(name: "params", scope: !286, file: !1, line: 410, type: !7)
!291 = !DILocalVariable(name: "ty", scope: !286, file: !1, line: 416, type: !7)
!292 = !DILocation(line: 407, column: 5, scope: !286)
!293 = !DILocation(line: 407, scope: !286)
!294 = !DILocation(line: 408, column: 5, scope: !286)
!295 = !DILocation(line: 408, scope: !286)
!296 = !DILocation(line: 409, column: 22, scope: !286)
!297 = !DILocation(line: 410, column: 5, scope: !286)
!298 = !DILocation(line: 410, scope: !286)
!299 = !DILocation(line: 416, column: 5, scope: !286)
!300 = !DILocation(line: 416, scope: !286)
!301 = !DILocation(line: 417, column: 5, scope: !286)
!302 = distinct !DISubprogram(name: "__cgi_get_dispatch_fn_ty", linkageName: "__cgi_get_dispatch_fn_ty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !303)
!303 = !{!304}
!304 = !DILocalVariable(name: "params", scope: !302, file: !1, line: 421, type: !7)
!305 = !DILocation(line: 421, column: 5, scope: !302)
!306 = !DILocation(line: 421, scope: !302)
!307 = !DILocation(line: 427, column: 5, scope: !302)
!308 = distinct !DISubprogram(name: "__cgi_get_pack_fn", linkageName: "__cgi_get_pack_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !309)
!309 = !{!310, !311, !312, !313}
!310 = !DILocalVariable(name: "name", scope: !308, file: !1, line: 433, type: !7)
!311 = !DILocalVariable(name: "fn_val", scope: !308, file: !1, line: 434, type: !7)
!312 = !DILocalVariable(name: "params", scope: !308, file: !1, line: 436, type: !7)
!313 = !DILocalVariable(name: "ty", scope: !308, file: !1, line: 441, type: !7)
!314 = !DILocation(line: 433, column: 5, scope: !308)
!315 = !DILocation(line: 433, scope: !308)
!316 = !DILocation(line: 434, column: 5, scope: !308)
!317 = !DILocation(line: 434, scope: !308)
!318 = !DILocation(line: 435, column: 22, scope: !308)
!319 = !DILocation(line: 436, column: 5, scope: !308)
!320 = !DILocation(line: 436, scope: !308)
!321 = !DILocation(line: 441, column: 5, scope: !308)
!322 = !DILocation(line: 441, scope: !308)
!323 = !DILocation(line: 442, column: 5, scope: !308)
!324 = distinct !DISubprogram(name: "__cgi_get_pack_fn_ty", linkageName: "__cgi_get_pack_fn_ty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !325)
!325 = !{!326}
!326 = !DILocalVariable(name: "params", scope: !324, file: !1, line: 446, type: !7)
!327 = !DILocation(line: 446, column: 5, scope: !324)
!328 = !DILocation(line: 446, scope: !324)
!329 = !DILocation(line: 451, column: 5, scope: !324)
!330 = distinct !DISubprogram(name: "__cgi_get_register_fn", linkageName: "__cgi_get_register_fn", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !331)
!331 = !{!332, !333, !334, !335}
!332 = !DILocalVariable(name: "name", scope: !330, file: !1, line: 458, type: !7)
!333 = !DILocalVariable(name: "fn_val", scope: !330, file: !1, line: 459, type: !7)
!334 = !DILocalVariable(name: "params", scope: !330, file: !1, line: 461, type: !7)
!335 = !DILocalVariable(name: "ty", scope: !330, file: !1, line: 467, type: !7)
!336 = !DILocation(line: 458, column: 5, scope: !330)
!337 = !DILocation(line: 458, scope: !330)
!338 = !DILocation(line: 459, column: 5, scope: !330)
!339 = !DILocation(line: 459, scope: !330)
!340 = !DILocation(line: 460, column: 22, scope: !330)
!341 = !DILocation(line: 461, column: 5, scope: !330)
!342 = !DILocation(line: 461, scope: !330)
!343 = !DILocation(line: 467, column: 5, scope: !330)
!344 = !DILocation(line: 467, scope: !330)
!345 = !DILocation(line: 468, column: 5, scope: !330)
!346 = distinct !DISubprogram(name: "__cgi_get_register_fn_ty", linkageName: "__cgi_get_register_fn_ty", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !347)
!347 = !{!348}
!348 = !DILocalVariable(name: "params", scope: !346, file: !1, line: 472, type: !7)
!349 = !DILocation(line: 472, column: 5, scope: !346)
!350 = !DILocation(line: 472, scope: !346)
!351 = !DILocation(line: 478, column: 5, scope: !346)
!352 = distinct !DISubprogram(name: "codegen_isolated_call", linkageName: "codegen_isolated_call", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !353)
!353 = !{!354, !355, !356, !357, !358, !359, !360, !361, !362, !363, !364, !365, !366, !367, !368, !369, !370, !371, !372, !373, !374, !375, !376}
!354 = !DILocalVariable(name: "mid", scope: !352, file: !1, line: 501, type: !7)
!355 = !DILocalVariable(name: "fid", scope: !352, file: !1, line: 502, type: !7)
!356 = !DILocalVariable(name: "args", scope: !352, file: !1, line: 504, type: !7)
!357 = !DILocalVariable(name: "arg_count", scope: !352, file: !1, line: 505, type: !7)
!358 = !DILocalVariable(name: "arg_vals", scope: !352, file: !1, line: 510, type: !7)
!359 = !DILocalVariable(name: "ai", scope: !352, file: !1, line: 511, type: !7)
!360 = !DILocalVariable(name: "v", scope: !352, file: !1, line: 513, type: !7)
!361 = !DILocalVariable(name: "slots", scope: !352, file: !1, line: 522, type: !7)
!362 = !DILocalVariable(name: "arr_ty", scope: !352, file: !1, line: 524, type: !7)
!363 = !DILocalVariable(name: "args_alloca", scope: !352, file: !1, line: 525, type: !7)
!364 = !DILocalVariable(name: "args_addr", scope: !352, file: !1, line: 526, type: !7)
!365 = !DILocalVariable(name: "pack_fn", scope: !352, file: !1, line: 529, type: !7)
!366 = !DILocalVariable(name: "pack_ty", scope: !352, file: !1, line: 530, type: !7)
!367 = !DILocalVariable(name: "pi", scope: !352, file: !1, line: 531, type: !7)
!368 = !DILocalVariable(name: "idx_const", scope: !352, file: !1, line: 533, type: !7)
!369 = !DILocalVariable(name: "tag_const", scope: !352, file: !1, line: 534, type: !7)
!370 = !DILocalVariable(name: "pack_args", scope: !352, file: !1, line: 535, type: !7)
!371 = !DILocalVariable(name: "out_alloca", scope: !352, file: !1, line: 545, type: !7)
!372 = !DILocalVariable(name: "out_addr", scope: !352, file: !1, line: 547, type: !7)
!373 = !DILocalVariable(name: "disp_fn", scope: !352, file: !1, line: 550, type: !7)
!374 = !DILocalVariable(name: "disp_ty", scope: !352, file: !1, line: 551, type: !7)
!375 = !DILocalVariable(name: "disp_args", scope: !352, file: !1, line: 552, type: !7)
!376 = !DILocalVariable(name: "result", scope: !352, file: !1, line: 567, type: !7)
!377 = !DILocation(line: 501, column: 5, scope: !352)
!378 = !DILocation(line: 501, scope: !352)
!379 = !DILocation(line: 502, column: 5, scope: !352)
!380 = !DILocation(line: 502, scope: !352)
!381 = !DILocation(line: 504, column: 5, scope: !352)
!382 = !DILocation(line: 504, scope: !352)
!383 = !DILocation(line: 505, column: 5, scope: !352)
!384 = !DILocation(line: 505, scope: !352)
!385 = !DILocation(line: 510, column: 5, scope: !352)
!386 = !DILocation(line: 510, scope: !352)
!387 = !DILocation(line: 511, column: 5, scope: !352)
!388 = !DILocation(line: 511, scope: !352)
!389 = !DILocation(line: 512, column: 5, scope: !352)
!390 = !DILocation(line: 513, column: 9, scope: !352)
!391 = !DILocation(line: 513, scope: !352)
!392 = !DILocation(line: 522, column: 5, scope: !352)
!393 = !DILocation(line: 522, scope: !352)
!394 = !DILocation(line: 514, column: 23, scope: !352)
!395 = !DILocation(line: 516, column: 12, scope: !352)
!396 = !DILocation(line: 523, column: 27, scope: !352)
!397 = !DILocation(line: 524, column: 5, scope: !352)
!398 = !DILocation(line: 524, scope: !352)
!399 = !DILocation(line: 525, column: 5, scope: !352)
!400 = !DILocation(line: 525, scope: !352)
!401 = !DILocation(line: 526, column: 5, scope: !352)
!402 = !DILocation(line: 526, scope: !352)
!403 = !DILocation(line: 529, column: 5, scope: !352)
!404 = !DILocation(line: 529, scope: !352)
!405 = !DILocation(line: 530, column: 5, scope: !352)
!406 = !DILocation(line: 530, scope: !352)
!407 = !DILocation(line: 531, column: 5, scope: !352)
!408 = !DILocation(line: 531, scope: !352)
!409 = !DILocation(line: 532, column: 5, scope: !352)
!410 = !DILocation(line: 533, column: 9, scope: !352)
!411 = !DILocation(line: 533, scope: !352)
!412 = !DILocation(line: 534, column: 9, scope: !352)
!413 = !DILocation(line: 534, scope: !352)
!414 = !DILocation(line: 535, column: 9, scope: !352)
!415 = !DILocation(line: 535, scope: !352)
!416 = !DILocation(line: 541, column: 12, scope: !352)
!417 = !DILocation(line: 545, column: 5, scope: !352)
!418 = !DILocation(line: 545, scope: !352)
!419 = !DILocation(line: 547, column: 5, scope: !352)
!420 = !DILocation(line: 547, scope: !352)
!421 = !DILocation(line: 550, column: 5, scope: !352)
!422 = !DILocation(line: 550, scope: !352)
!423 = !DILocation(line: 551, column: 5, scope: !352)
!424 = !DILocation(line: 551, scope: !352)
!425 = !DILocation(line: 552, column: 5, scope: !352)
!426 = !DILocation(line: 552, scope: !352)
!427 = !DILocation(line: 567, column: 5, scope: !352)
!428 = !DILocation(line: 567, scope: !352)
!429 = !DILocation(line: 568, column: 5, scope: !352)
!430 = distinct !DISubprogram(name: "emit_isolated_module_registration", linkageName: "emit_isolated_module_registration", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !431)
!431 = !{!432, !433, !434, !435, !436, !437, !438, !439, !440, !441}
!432 = !DILocalVariable(name: "n", scope: !430, file: !1, line: 576, type: !7)
!433 = !DILocalVariable(name: "reg_fn", scope: !430, file: !1, line: 578, type: !7)
!434 = !DILocalVariable(name: "reg_ty", scope: !430, file: !1, line: 579, type: !7)
!435 = !DILocalVariable(name: "mid", scope: !430, file: !1, line: 580, type: !7)
!436 = !DILocalVariable(name: "base", scope: !430, file: !1, line: 582, type: !7)
!437 = !DILocalVariable(name: "pool", scope: !430, file: !1, line: 583, type: !7)
!438 = !DILocalVariable(name: "restart", scope: !430, file: !1, line: 584, type: !7)
!439 = !DILocalVariable(name: "timeout_ms", scope: !430, file: !1, line: 585, type: !7)
!440 = !DILocalVariable(name: "max_mem", scope: !430, file: !1, line: 586, type: !7)
!441 = !DILocalVariable(name: "rargs", scope: !430, file: !1, line: 587, type: !7)
!442 = !DILocation(line: 576, column: 5, scope: !430)
!443 = !DILocation(line: 576, scope: !430)
!444 = !DILocation(line: 577, column: 17, scope: !430)
!445 = !DILocation(line: 578, column: 5, scope: !430)
!446 = !DILocation(line: 578, scope: !430)
!447 = !DILocation(line: 579, column: 5, scope: !430)
!448 = !DILocation(line: 579, scope: !430)
!449 = !DILocation(line: 580, column: 5, scope: !430)
!450 = !DILocation(line: 580, scope: !430)
!451 = !DILocation(line: 581, column: 5, scope: !430)
!452 = !DILocation(line: 582, column: 9, scope: !430)
!453 = !DILocation(line: 582, scope: !430)
!454 = !DILocation(line: 583, column: 9, scope: !430)
!455 = !DILocation(line: 583, scope: !430)
!456 = !DILocation(line: 584, column: 9, scope: !430)
!457 = !DILocation(line: 584, scope: !430)
!458 = !DILocation(line: 585, column: 9, scope: !430)
!459 = !DILocation(line: 585, scope: !430)
!460 = !DILocation(line: 586, column: 9, scope: !430)
!461 = !DILocation(line: 586, scope: !430)
!462 = !DILocation(line: 587, column: 9, scope: !430)
!463 = !DILocation(line: 587, scope: !430)
!464 = !DILocation(line: 594, column: 13, scope: !430)
!465 = distinct !DISubprogram(name: "validate_isolated_foreign_block", linkageName: "validate_isolated_foreign_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !466)
!466 = !{!467, !468, !469, !470, !471, !472, !473, !474, !475, !476, !477, !478, !479, !480}
!467 = !DILocalVariable(name: "ok", scope: !465, file: !1, line: 609, type: !7)
!468 = !DILocalVariable(name: "funcs", scope: !465, file: !1, line: 610, type: !7)
!469 = !DILocalVariable(name: "fcount", scope: !465, file: !1, line: 611, type: !7)
!470 = !DILocalVariable(name: "fi", scope: !465, file: !1, line: 612, type: !7)
!471 = !DILocalVariable(name: "fd", scope: !465, file: !1, line: 614, type: !7)
!472 = !DILocalVariable(name: "fname", scope: !465, file: !1, line: 615, type: !7)
!473 = !DILocalVariable(name: "params", scope: !465, file: !1, line: 616, type: !7)
!474 = !DILocalVariable(name: "pc", scope: !465, file: !1, line: 617, type: !7)
!475 = !DILocalVariable(name: "pi", scope: !465, file: !1, line: 618, type: !7)
!476 = !DILocalVariable(name: "p", scope: !465, file: !1, line: 620, type: !7)
!477 = !DILocalVariable(name: "pte", scope: !465, file: !1, line: 621, type: !7)
!478 = !DILocalVariable(name: "tname", scope: !465, file: !1, line: 623, type: !7)
!479 = !DILocalVariable(name: "ret", scope: !465, file: !1, line: 633, type: !7)
!480 = !DILocalVariable(name: "tname", scope: !465, file: !1, line: 637, type: !7)
!481 = !DILocation(line: 608, column: 53, scope: !465)
!482 = !DILocation(line: 609, column: 5, scope: !465)
!483 = !DILocation(line: 609, scope: !465)
!484 = !DILocation(line: 610, column: 5, scope: !465)
!485 = !DILocation(line: 610, scope: !465)
!486 = !DILocation(line: 611, column: 5, scope: !465)
!487 = !DILocation(line: 611, scope: !465)
!488 = !DILocation(line: 612, column: 5, scope: !465)
!489 = !DILocation(line: 612, scope: !465)
!490 = !DILocation(line: 613, column: 5, scope: !465)
!491 = !DILocation(line: 614, column: 9, scope: !465)
!492 = !DILocation(line: 614, scope: !465)
!493 = !DILocation(line: 615, column: 9, scope: !465)
!494 = !DILocation(line: 615, scope: !465)
!495 = !DILocation(line: 616, column: 9, scope: !465)
!496 = !DILocation(line: 616, scope: !465)
!497 = !DILocation(line: 617, column: 9, scope: !465)
!498 = !DILocation(line: 617, scope: !465)
!499 = !DILocation(line: 618, column: 9, scope: !465)
!500 = !DILocation(line: 618, scope: !465)
!501 = !DILocation(line: 619, column: 9, scope: !465)
!502 = !DILocation(line: 650, column: 5, scope: !465)
!503 = !DILocation(line: 620, column: 13, scope: !465)
!504 = !DILocation(line: 620, scope: !465)
!505 = !DILocation(line: 621, column: 13, scope: !465)
!506 = !DILocation(line: 621, scope: !465)
!507 = !DILocation(line: 633, column: 9, scope: !465)
!508 = !DILocation(line: 633, scope: !465)
!509 = !DILocation(line: 623, column: 17, scope: !465)
!510 = !DILocation(line: 623, scope: !465)
!511 = !DILocation(line: 629, column: 20, scope: !465)
!512 = !DILocation(line: 631, column: 16, scope: !465)
!513 = !DILocation(line: 643, column: 24, scope: !465)
!514 = !DILocation(line: 648, column: 12, scope: !465)
!515 = !DILocation(line: 637, column: 21, scope: !465)
!516 = !DILocation(line: 637, scope: !465)
!517 = distinct !DISubprogram(name: "isolated_fn_count_total", linkageName: "isolated_fn_count_total", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!518 = !DILocation(line: 661, column: 5, scope: !517)
!519 = distinct !DISubprogram(name: "isolated_fn_name_at", linkageName: "isolated_fn_name_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!520 = !DILocation(line: 666, column: 48, scope: !519)
!521 = !DILocation(line: 667, column: 5, scope: !519)
!522 = distinct !DISubprogram(name: "isolated_fn_module_id_at", linkageName: "isolated_fn_module_id_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!523 = !DILocation(line: 672, column: 48, scope: !522)
!524 = !DILocation(line: 673, column: 5, scope: !522)
!525 = distinct !DISubprogram(name: "isolated_fn_id_at", linkageName: "isolated_fn_id_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!526 = !DILocation(line: 678, column: 48, scope: !525)
!527 = !DILocation(line: 679, column: 5, scope: !525)
!528 = distinct !DISubprogram(name: "isolated_fn_argc_at", linkageName: "isolated_fn_argc_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!529 = !DILocation(line: 684, column: 47, scope: !528)
!530 = !DILocation(line: 685, column: 5, scope: !528)
!531 = distinct !DISubprogram(name: "isolated_fn_has_ret_at", linkageName: "isolated_fn_has_ret_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!532 = !DILocation(line: 690, column: 50, scope: !531)
!533 = !DILocation(line: 691, column: 5, scope: !531)
!534 = distinct !DISubprogram(name: "isolated_module_fn_count", linkageName: "isolated_module_fn_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !535)
!535 = !{!536}
!536 = !DILocalVariable(name: "base", scope: !534, file: !1, line: 696, type: !7)
!537 = !DILocation(line: 696, column: 5, scope: !534)
!538 = !DILocation(line: 696, scope: !534)
!539 = !DILocation(line: 697, column: 48, scope: !534)
!540 = !DILocation(line: 698, column: 5, scope: !534)

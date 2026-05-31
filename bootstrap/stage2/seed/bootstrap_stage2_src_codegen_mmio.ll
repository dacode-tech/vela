; ModuleID = 'bootstrap/stage2/src/codegen/mmio.vl'
source_filename = "bootstrap/stage2/src/codegen/mmio.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@g_mmio_inited = global i64 0
@g_bff_bf = global i64 0
@g_bff_names = global i64 0
@g_bff_hi = global i64 0
@g_bff_lo = global i64 0
@g_bf_names = global i64 0
@g_bf_widths = global i64 0
@g_reg_names = global i64 0
@g_reg_addrs = global i64 0
@g_reg_bf_types = global i64 0
@g_reg_count = global i64 0
@g_periph_names = global i64 0
@g_periph_bases = global i64 0
@g_periph_strides = global i64 0
@g_pe_periph = global i64 0
@g_pe_names = global i64 0
@g_pe_offsets = global i64 0
@g_pe_bf_types = global i64 0
@g_periph_count = global i64 0
@.vstr = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"unknown bitfield field: \00" }>
@.vstr.1 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"unknown bitfield field: \00" }>
@.vstr.2 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"unknown periph entry: \00" }>
@.vstr.3 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"unknown bitfield field: \00" }>
@.vstr.4 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"unknown periph entry: \00" }>
@.vstr.5 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"unknown bitfield field: \00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mmio.ptr\00" }>
@.vstr.7 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"mmio.load\00" }>
@.vstr.8 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mmio.ptr\00" }>
@.vstr.9 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mmio.shr\00" }>
@.vstr.10 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"mmio.extract\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mmio.inv\00" }>
@.vstr.12 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"mmio.clear\00" }>
@.vstr.13 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"mmio.vmask\00" }>
@.vstr.14 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"mmio.shl\00" }>
@.vstr.15 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"mmio.insert\00" }>
@.vstr.16 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.18 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.20 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"i8\00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i16\00" }>
@.vstr.22 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i32\00" }>
@.vstr.23 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"i64\00" }>

declare i64 @__vela_string_concat(i64, i64)

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @str_eq(i64, i64)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, i64)

declare i64 @LLVMBuildLoad2(i64, i64, i64, i64)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare i64 @LLVMSetVolatile(i64, i64)

declare i64 @LLVMBuildAnd(i64, i64, i64, i64)

declare i64 @LLVMBuildOr(i64, i64, i64, i64)

declare i64 @LLVMBuildShl(i64, i64, i64, i64)

declare i64 @LLVMBuildLShr(i64, i64, i64, i64)

declare i64 @LLVMBuildNot(i64, i64, i64)

declare i64 @codegen_target_ty_size(i64)

define internal i64 @mmio_ensure_init() !dbg !2 {
entry:
  %g_mmio_inited = load i64, ptr @g_mmio_inited, align 8, !tbaa !5
  %ne = icmp ne i64 %g_mmio_inited, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  store i64 1, ptr @g_mmio_inited, align 8, !dbg !10, !tbaa !5
  %call = call i64 @List.new(), !dbg !11
  store i64 %call, ptr @g_bff_bf, align 8, !dbg !11, !tbaa !5
  %call1 = call i64 @List.new(), !dbg !12
  store i64 %call1, ptr @g_bff_names, align 8, !dbg !12, !tbaa !5
  %call2 = call i64 @List.new(), !dbg !13
  store i64 %call2, ptr @g_bff_hi, align 8, !dbg !13, !tbaa !5
  %call3 = call i64 @List.new(), !dbg !14
  store i64 %call3, ptr @g_bff_lo, align 8, !dbg !14, !tbaa !5
  %call4 = call i64 @List.new(), !dbg !15
  store i64 %call4, ptr @g_bf_names, align 8, !dbg !15, !tbaa !5
  %call5 = call i64 @List.new(), !dbg !16
  store i64 %call5, ptr @g_bf_widths, align 8, !dbg !16, !tbaa !5
  %call6 = call i64 @List.new(), !dbg !17
  store i64 %call6, ptr @g_reg_names, align 8, !dbg !17, !tbaa !5
  %call7 = call i64 @List.new(), !dbg !18
  store i64 %call7, ptr @g_reg_addrs, align 8, !dbg !18, !tbaa !5
  %call8 = call i64 @List.new(), !dbg !19
  store i64 %call8, ptr @g_reg_bf_types, align 8, !dbg !19, !tbaa !5
  %call9 = call i64 @List.new(), !dbg !20
  store i64 %call9, ptr @g_periph_names, align 8, !dbg !20, !tbaa !5
  %call10 = call i64 @List.new(), !dbg !21
  store i64 %call10, ptr @g_periph_bases, align 8, !dbg !21, !tbaa !5
  %call11 = call i64 @List.new(), !dbg !22
  store i64 %call11, ptr @g_periph_strides, align 8, !dbg !22, !tbaa !5
  %call12 = call i64 @List.new(), !dbg !23
  store i64 %call12, ptr @g_pe_periph, align 8, !dbg !23, !tbaa !5
  %call13 = call i64 @List.new(), !dbg !24
  store i64 %call13, ptr @g_pe_names, align 8, !dbg !24, !tbaa !5
  %call14 = call i64 @List.new(), !dbg !25
  store i64 %call14, ptr @g_pe_offsets, align 8, !dbg !25, !tbaa !5
  %call15 = call i64 @List.new(), !dbg !26
  store i64 %call15, ptr @g_pe_bf_types, align 8, !dbg !26, !tbaa !5
  ret i64 %call15, !dbg !26
}

declare i64 @List.new()

define i64 @mmio_register_bitfield(i64 %0) !dbg !27 {
entry:
  %d = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %d, align 8, !dbg !26
  %call = call i64 @mmio_ensure_init(), !dbg !26
  %d1 = load i64, ptr %d, align 8, !dbg !37, !tbaa !5
  %call2 = call i64 @BitfieldDecl.__field_get_name(i64 %d1), !dbg !37
  %name = alloca i64, align 8, !dbg !37
  store i64 %call2, ptr %name, align 8, !dbg !37
    #dbg_declare(ptr %name, !29, !DIExpression(), !38)
  %d3 = load i64, ptr %d, align 8, !dbg !39, !tbaa !5
  %call4 = call i64 @BitfieldDecl.__field_get_backing_type(i64 %d3), !dbg !39
  %btype = alloca i64, align 8, !dbg !39
  store i64 %call4, ptr %btype, align 8, !dbg !39
    #dbg_declare(ptr %btype, !31, !DIExpression(), !40)
  %call5 = call i64 @mmio_backing_width(i64 %call4), !dbg !41
  %width = alloca i64, align 8, !dbg !41
  store i64 %call5, ptr %width, align 8, !dbg !41
    #dbg_declare(ptr %width, !32, !DIExpression(), !42)
  %eq = icmp eq i64 %call5, 0, !dbg !41
  %eq.i64 = zext i1 %eq to i64, !dbg !41
  %cond = trunc i64 %eq.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret i64 0, !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %g_bf_names = load i64, ptr @g_bf_names, align 8, !dbg !43, !tbaa !5
  %call6 = call i64 @List.push(i64 %g_bf_names, i64 %call2), !dbg !43
  %g_bf_widths = load i64, ptr @g_bf_widths, align 8, !dbg !43, !tbaa !5
  %call7 = call i64 @List.push(i64 %g_bf_widths, i64 %call5), !dbg !43
  %d8 = load i64, ptr %d, align 8, !dbg !44, !tbaa !5
  %call9 = call i64 @BitfieldDecl.__field_get_fields(i64 %d8), !dbg !44
  %fields = alloca i64, align 8, !dbg !44
  store i64 %call9, ptr %fields, align 8, !dbg !44
    #dbg_declare(ptr %fields, !33, !DIExpression(), !45)
  %call10 = call i64 @List.len(i64 %call9), !dbg !46
  %fcount = alloca i64, align 8, !dbg !46
  store i64 %call10, ptr %fcount, align 8, !dbg !46
    #dbg_declare(ptr %fcount, !34, !DIExpression(), !47)
  %fi = alloca i64, align 8, !dbg !48
  store i64 0, ptr %fi, align 8, !dbg !48, !tbaa !5
    #dbg_declare(ptr %fi, !35, !DIExpression(), !49)
  br label %while.cond, !dbg !50

while.cond:                                       ; preds = %while.body, %merge
  %fi11 = load i64, ptr %fi, align 8, !dbg !50, !tbaa !5
  %lt = icmp slt i64 %fi11, %call10, !dbg !50
  %lt.i64 = zext i1 %lt to i64, !dbg !50
  %cond12 = trunc i64 %lt.i64 to i1, !dbg !50
  br i1 %cond12, label %while.body, label %while.end, !dbg !50

while.body:                                       ; preds = %while.cond
  %fi13 = load i64, ptr %fi, align 8, !dbg !51, !tbaa !5
  %idx = call i64 @List.__index(i64 %call9, i64 %fi13), !dbg !51
  %f = alloca i64, align 8, !dbg !51
  store i64 %idx, ptr %f, align 8, !dbg !51
    #dbg_declare(ptr %f, !36, !DIExpression(), !52)
  %g_bff_bf = load i64, ptr @g_bff_bf, align 8, !dbg !51, !tbaa !5
  %call14 = call i64 @List.push(i64 %g_bff_bf, i64 %call2), !dbg !51
  %g_bff_names = load i64, ptr @g_bff_names, align 8, !dbg !51, !tbaa !5
  %call15 = call i64 @BitfieldFieldDecl.__field_get_name(i64 %idx), !dbg !51
  %call16 = call i64 @List.push(i64 %g_bff_names, i64 %call15), !dbg !51
  %g_bff_hi = load i64, ptr @g_bff_hi, align 8, !dbg !51, !tbaa !5
  %call17 = call i64 @BitfieldFieldDecl.__field_get_hi(i64 %idx), !dbg !51
  %call18 = call i64 @List.push(i64 %g_bff_hi, i64 %call17), !dbg !51
  %g_bff_lo = load i64, ptr @g_bff_lo, align 8, !dbg !51, !tbaa !5
  %call19 = call i64 @BitfieldFieldDecl.__field_get_lo(i64 %idx), !dbg !51
  %call20 = call i64 @List.push(i64 %g_bff_lo, i64 %call19), !dbg !51
  %fi21 = load i64, ptr %fi, align 8, !dbg !53, !tbaa !5
  %add = add i64 %fi21, 1, !dbg !53
  store i64 %add, ptr %fi, align 8, !dbg !53, !tbaa !5
  br label %while.cond, !dbg !53

while.end:                                        ; preds = %while.cond
  ret i64 0, !dbg !53
}

declare i64 @BitfieldDecl.__field_get_name(i64)

declare i64 @BitfieldDecl.__field_get_backing_type(i64)

define internal i64 @mmio_backing_width(i64 %0) !dbg !54 {
entry:
  %name = alloca i64, align 8, !dbg !55
  store i64 %0, ptr %name, align 8, !dbg !55
  %name1 = load i64, ptr %name, align 8, !dbg !55, !tbaa !5
  %call = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !55
  %cond = trunc i64 %call to i1, !dbg !55
  br i1 %cond, label %then, label %else, !dbg !55

then:                                             ; preds = %entry
  ret i64 8, !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !68, !tbaa !5
  %call3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !68
  %cond4 = trunc i64 %call3 to i1, !dbg !68
  br i1 %cond4, label %then5, label %else6, !dbg !68

then5:                                            ; preds = %merge
  ret i64 16, !dbg !69

else6:                                            ; preds = %merge
  br label %merge7, !dbg !69

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !69, !tbaa !5
  %call9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !69
  %cond10 = trunc i64 %call9 to i1, !dbg !69
  br i1 %cond10, label %then11, label %else12, !dbg !69

then11:                                           ; preds = %merge7
  ret i64 32, !dbg !70

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !70

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !70, !tbaa !5
  %call15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !70
  %cond16 = trunc i64 %call15 to i1, !dbg !70
  br i1 %cond16, label %then17, label %else18, !dbg !70

then17:                                           ; preds = %merge13
  ret i64 64, !dbg !71

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !71

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !71, !tbaa !5
  %call21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !71
  %cond22 = trunc i64 %call21 to i1, !dbg !71
  br i1 %cond22, label %then23, label %else24, !dbg !71

then23:                                           ; preds = %merge19
  ret i64 8, !dbg !72

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !72

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !72, !tbaa !5
  %call27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !72
  %cond28 = trunc i64 %call27 to i1, !dbg !72
  br i1 %cond28, label %then29, label %else30, !dbg !72

then29:                                           ; preds = %merge25
  ret i64 16, !dbg !73

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !73

merge31:                                          ; preds = %else30
  %name32 = load i64, ptr %name, align 8, !dbg !73, !tbaa !5
  %call33 = call i64 @str_eq(i64 %name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !73
  %cond34 = trunc i64 %call33 to i1, !dbg !73
  br i1 %cond34, label %then35, label %else36, !dbg !73

then35:                                           ; preds = %merge31
  ret i64 32, !dbg !74

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !74

merge37:                                          ; preds = %else36
  %name38 = load i64, ptr %name, align 8, !dbg !74, !tbaa !5
  %call39 = call i64 @str_eq(i64 %name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !74
  %cond40 = trunc i64 %call39 to i1, !dbg !74
  br i1 %cond40, label %then41, label %else42, !dbg !74

then41:                                           ; preds = %merge37
  ret i64 64, !dbg !75

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !75

merge43:                                          ; preds = %else42
  ret i64 0, !dbg !76
}

declare i64 @List.push(i64, i64)

declare i64 @BitfieldDecl.__field_get_fields(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @BitfieldFieldDecl.__field_get_name(i64)

declare i64 @BitfieldFieldDecl.__field_get_hi(i64)

declare i64 @BitfieldFieldDecl.__field_get_lo(i64)

define i64 @mmio_register_register(i64 %0) !dbg !77 {
entry:
  %d = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %d, align 8, !dbg !53
  %call = call i64 @mmio_ensure_init(), !dbg !53
  %g_reg_names = load i64, ptr @g_reg_names, align 8, !dbg !53, !tbaa !5
  %d1 = load i64, ptr %d, align 8, !dbg !53, !tbaa !5
  %call2 = call i64 @RegisterDecl.__field_get_name(i64 %d1), !dbg !53
  %call3 = call i64 @List.push(i64 %g_reg_names, i64 %call2), !dbg !53
  %g_reg_addrs = load i64, ptr @g_reg_addrs, align 8, !dbg !53, !tbaa !5
  %d4 = load i64, ptr %d, align 8, !dbg !53, !tbaa !5
  %call5 = call i64 @RegisterDecl.__field_get_address(i64 %d4), !dbg !53
  %call6 = call i64 @List.push(i64 %g_reg_addrs, i64 %call5), !dbg !53
  %g_reg_bf_types = load i64, ptr @g_reg_bf_types, align 8, !dbg !53, !tbaa !5
  %d7 = load i64, ptr %d, align 8, !dbg !53, !tbaa !5
  %call8 = call i64 @RegisterDecl.__field_get_bitfield_type(i64 %d7), !dbg !53
  %call9 = call i64 @List.push(i64 %g_reg_bf_types, i64 %call8), !dbg !53
  %g_reg_count = load i64, ptr @g_reg_count, align 8, !dbg !78, !tbaa !5
  %add = add i64 %g_reg_count, 1, !dbg !78
  store i64 %add, ptr @g_reg_count, align 8, !dbg !78, !tbaa !5
  ret i64 %add, !dbg !78
}

declare i64 @RegisterDecl.__field_get_name(i64)

declare i64 @RegisterDecl.__field_get_address(i64)

declare i64 @RegisterDecl.__field_get_bitfield_type(i64)

define i64 @mmio_register_periph(i64 %0) !dbg !79 {
entry:
  %d = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %d, align 8, !dbg !78
  %call = call i64 @mmio_ensure_init(), !dbg !78
  %d1 = load i64, ptr %d, align 8, !dbg !86, !tbaa !5
  %call2 = call i64 @PeriphDecl.__field_get_name(i64 %d1), !dbg !86
  %pname = alloca i64, align 8, !dbg !86
  store i64 %call2, ptr %pname, align 8, !dbg !86
    #dbg_declare(ptr %pname, !81, !DIExpression(), !87)
  %g_periph_names = load i64, ptr @g_periph_names, align 8, !dbg !86, !tbaa !5
  %call3 = call i64 @List.push(i64 %g_periph_names, i64 %call2), !dbg !86
  %g_periph_bases = load i64, ptr @g_periph_bases, align 8, !dbg !86, !tbaa !5
  %d4 = load i64, ptr %d, align 8, !dbg !86, !tbaa !5
  %call5 = call i64 @PeriphDecl.__field_get_base_address(i64 %d4), !dbg !86
  %call6 = call i64 @List.push(i64 %g_periph_bases, i64 %call5), !dbg !86
  %g_periph_strides = load i64, ptr @g_periph_strides, align 8, !dbg !86, !tbaa !5
  %d7 = load i64, ptr %d, align 8, !dbg !86, !tbaa !5
  %call8 = call i64 @PeriphDecl.__field_get_stride(i64 %d7), !dbg !86
  %call9 = call i64 @List.push(i64 %g_periph_strides, i64 %call8), !dbg !86
  %d10 = load i64, ptr %d, align 8, !dbg !88, !tbaa !5
  %call11 = call i64 @PeriphDecl.__field_get_entries(i64 %d10), !dbg !88
  %entries = alloca i64, align 8, !dbg !88
  store i64 %call11, ptr %entries, align 8, !dbg !88
    #dbg_declare(ptr %entries, !82, !DIExpression(), !89)
  %call12 = call i64 @List.len(i64 %call11), !dbg !90
  %ecount = alloca i64, align 8, !dbg !90
  store i64 %call12, ptr %ecount, align 8, !dbg !90
    #dbg_declare(ptr %ecount, !83, !DIExpression(), !91)
  %ei = alloca i64, align 8, !dbg !92
  store i64 0, ptr %ei, align 8, !dbg !92, !tbaa !5
    #dbg_declare(ptr %ei, !84, !DIExpression(), !93)
  br label %while.cond, !dbg !94

while.cond:                                       ; preds = %while.body, %entry
  %ei13 = load i64, ptr %ei, align 8, !dbg !94, !tbaa !5
  %lt = icmp slt i64 %ei13, %call12, !dbg !94
  %lt.i64 = zext i1 %lt to i64, !dbg !94
  %cond = trunc i64 %lt.i64 to i1, !dbg !94
  br i1 %cond, label %while.body, label %while.end, !dbg !94

while.body:                                       ; preds = %while.cond
  %ei14 = load i64, ptr %ei, align 8, !dbg !95, !tbaa !5
  %idx = call i64 @List.__index(i64 %call11, i64 %ei14), !dbg !95
  %e = alloca i64, align 8, !dbg !95
  store i64 %idx, ptr %e, align 8, !dbg !95
    #dbg_declare(ptr %e, !85, !DIExpression(), !96)
  %g_pe_periph = load i64, ptr @g_pe_periph, align 8, !dbg !95, !tbaa !5
  %call15 = call i64 @List.push(i64 %g_pe_periph, i64 %call2), !dbg !95
  %g_pe_names = load i64, ptr @g_pe_names, align 8, !dbg !95, !tbaa !5
  %call16 = call i64 @PeriphRegEntry.__field_get_name(i64 %idx), !dbg !95
  %call17 = call i64 @List.push(i64 %g_pe_names, i64 %call16), !dbg !95
  %g_pe_offsets = load i64, ptr @g_pe_offsets, align 8, !dbg !95, !tbaa !5
  %call18 = call i64 @PeriphRegEntry.__field_get_offset(i64 %idx), !dbg !95
  %call19 = call i64 @List.push(i64 %g_pe_offsets, i64 %call18), !dbg !95
  %g_pe_bf_types = load i64, ptr @g_pe_bf_types, align 8, !dbg !95, !tbaa !5
  %call20 = call i64 @PeriphRegEntry.__field_get_bitfield_type(i64 %idx), !dbg !95
  %call21 = call i64 @List.push(i64 %g_pe_bf_types, i64 %call20), !dbg !95
  %ei22 = load i64, ptr %ei, align 8, !dbg !97, !tbaa !5
  %add = add i64 %ei22, 1, !dbg !97
  store i64 %add, ptr %ei, align 8, !dbg !97, !tbaa !5
  br label %while.cond, !dbg !97

while.end:                                        ; preds = %while.cond
  %g_periph_count = load i64, ptr @g_periph_count, align 8, !dbg !98, !tbaa !5
  %add23 = add i64 %g_periph_count, 1, !dbg !98
  store i64 %add23, ptr @g_periph_count, align 8, !dbg !98, !tbaa !5
  ret i64 %add23, !dbg !98
}

declare i64 @PeriphDecl.__field_get_name(i64)

declare i64 @PeriphDecl.__field_get_base_address(i64)

declare i64 @PeriphDecl.__field_get_stride(i64)

declare i64 @PeriphDecl.__field_get_entries(i64)

declare i64 @PeriphRegEntry.__field_get_name(i64)

declare i64 @PeriphRegEntry.__field_get_offset(i64)

declare i64 @PeriphRegEntry.__field_get_bitfield_type(i64)

define i64 @mmio_lookup_register(i64 %0) !dbg !99 {
entry:
  %name = alloca i64, align 8, !dbg !98
  store i64 %0, ptr %name, align 8, !dbg !98
  %g_reg_count = load i64, ptr @g_reg_count, align 8, !dbg !98, !tbaa !5
  %eq = icmp eq i64 %g_reg_count, 0, !dbg !98
  %eq.i64 = zext i1 %eq to i64, !dbg !98
  %cond = trunc i64 %eq.i64 to i1, !dbg !98
  br i1 %cond, label %then, label %else, !dbg !98

then:                                             ; preds = %entry
  ret i64 -1, !dbg !102

else:                                             ; preds = %entry
  br label %merge, !dbg !102

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !103
  %g_reg_count1 = load i64, ptr @g_reg_count, align 8, !dbg !103, !tbaa !5
  store i64 %g_reg_count1, ptr %i, align 8, !dbg !103, !tbaa !5
    #dbg_declare(ptr %i, !101, !DIExpression(), !104)
  br label %while.cond, !dbg !105

while.cond:                                       ; preds = %merge10, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !105, !tbaa !5
  %gt = icmp sgt i64 %i2, 0, !dbg !105
  %gt.i64 = zext i1 %gt to i64, !dbg !105
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !105
  br i1 %cond3, label %while.body, label %while.end, !dbg !105

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !106, !tbaa !5
  %sub = sub i64 %i4, 1, !dbg !106
  store i64 %sub, ptr %i, align 8, !dbg !106, !tbaa !5
  %g_reg_names = load i64, ptr @g_reg_names, align 8, !dbg !106, !tbaa !5
  %i5 = load i64, ptr %i, align 8, !dbg !106, !tbaa !5
  %idx = call i64 @List.__index(i64 %g_reg_names, i64 %i5), !dbg !106
  %name6 = load i64, ptr %name, align 8, !dbg !106, !tbaa !5
  %call = call i64 @str_eq(i64 %idx, i64 %name6), !dbg !106
  %cond7 = trunc i64 %call to i1, !dbg !106
  br i1 %cond7, label %then8, label %else9, !dbg !106

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !107

then8:                                            ; preds = %while.body
  %i11 = load i64, ptr %i, align 8, !dbg !108, !tbaa !5
  ret i64 %i11, !dbg !108

else9:                                            ; preds = %while.body
  br label %merge10, !dbg !108

merge10:                                          ; preds = %else9
  br label %while.cond, !dbg !108
}

define i64 @mmio_lookup_periph(i64 %0) !dbg !109 {
entry:
  %name = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %name, align 8, !dbg !107
  %g_periph_count = load i64, ptr @g_periph_count, align 8, !dbg !107, !tbaa !5
  %eq = icmp eq i64 %g_periph_count, 0, !dbg !107
  %eq.i64 = zext i1 %eq to i64, !dbg !107
  %cond = trunc i64 %eq.i64 to i1, !dbg !107
  br i1 %cond, label %then, label %else, !dbg !107

then:                                             ; preds = %entry
  ret i64 -1, !dbg !112

else:                                             ; preds = %entry
  br label %merge, !dbg !112

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !113
  %g_periph_count1 = load i64, ptr @g_periph_count, align 8, !dbg !113, !tbaa !5
  store i64 %g_periph_count1, ptr %i, align 8, !dbg !113, !tbaa !5
    #dbg_declare(ptr %i, !111, !DIExpression(), !114)
  br label %while.cond, !dbg !115

while.cond:                                       ; preds = %merge10, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !115, !tbaa !5
  %gt = icmp sgt i64 %i2, 0, !dbg !115
  %gt.i64 = zext i1 %gt to i64, !dbg !115
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !115
  br i1 %cond3, label %while.body, label %while.end, !dbg !115

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !116, !tbaa !5
  %sub = sub i64 %i4, 1, !dbg !116
  store i64 %sub, ptr %i, align 8, !dbg !116, !tbaa !5
  %g_periph_names = load i64, ptr @g_periph_names, align 8, !dbg !116, !tbaa !5
  %i5 = load i64, ptr %i, align 8, !dbg !116, !tbaa !5
  %idx = call i64 @List.__index(i64 %g_periph_names, i64 %i5), !dbg !116
  %name6 = load i64, ptr %name, align 8, !dbg !116, !tbaa !5
  %call = call i64 @str_eq(i64 %idx, i64 %name6), !dbg !116
  %cond7 = trunc i64 %call to i1, !dbg !116
  br i1 %cond7, label %then8, label %else9, !dbg !116

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !117

then8:                                            ; preds = %while.body
  %i11 = load i64, ptr %i, align 8, !dbg !118, !tbaa !5
  ret i64 %i11, !dbg !118

else9:                                            ; preds = %while.body
  br label %merge10, !dbg !118

merge10:                                          ; preds = %else9
  br label %while.cond, !dbg !118
}

define internal i64 @mmio_lookup_periph_entry(i64 %0, i64 %1) !dbg !119 {
entry:
  %periph_name = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %periph_name, align 8, !dbg !117
  %entry_name = alloca i64, align 8, !dbg !117
  store i64 %1, ptr %entry_name, align 8, !dbg !117
  %g_periph_count = load i64, ptr @g_periph_count, align 8, !dbg !117, !tbaa !5
  %eq = icmp eq i64 %g_periph_count, 0, !dbg !117
  %eq.i64 = zext i1 %eq to i64, !dbg !117
  %cond = trunc i64 %eq.i64 to i1, !dbg !117
  br i1 %cond, label %then, label %else, !dbg !117

then:                                             ; preds = %entry
  ret i64 -1, !dbg !122

else:                                             ; preds = %entry
  br label %merge, !dbg !122

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !123
  %g_pe_names = load i64, ptr @g_pe_names, align 8, !dbg !123, !tbaa !5
  %call = call i64 @List.len(i64 %g_pe_names), !dbg !123
  store i64 %call, ptr %i, align 8, !dbg !123, !tbaa !5
    #dbg_declare(ptr %i, !121, !DIExpression(), !124)
  br label %while.cond, !dbg !125

while.cond:                                       ; preds = %merge15, %merge
  %i1 = load i64, ptr %i, align 8, !dbg !125, !tbaa !5
  %gt = icmp sgt i64 %i1, 0, !dbg !125
  %gt.i64 = zext i1 %gt to i64, !dbg !125
  %cond2 = trunc i64 %gt.i64 to i1, !dbg !125
  br i1 %cond2, label %while.body, label %while.end, !dbg !125

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !126, !tbaa !5
  %sub = sub i64 %i3, 1, !dbg !126
  store i64 %sub, ptr %i, align 8, !dbg !126, !tbaa !5
  %g_pe_periph = load i64, ptr @g_pe_periph, align 8, !dbg !126, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !126, !tbaa !5
  %idx = call i64 @List.__index(i64 %g_pe_periph, i64 %i4), !dbg !126
  %periph_name5 = load i64, ptr %periph_name, align 8, !dbg !126, !tbaa !5
  %call6 = call i64 @str_eq(i64 %idx, i64 %periph_name5), !dbg !126
  %and.l = trunc i64 %call6 to i1, !dbg !126
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !126

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !127

and.rhs:                                          ; preds = %while.body
  %g_pe_names7 = load i64, ptr @g_pe_names, align 8, !dbg !126, !tbaa !5
  %i8 = load i64, ptr %i, align 8, !dbg !126, !tbaa !5
  %idx9 = call i64 @List.__index(i64 %g_pe_names7, i64 %i8), !dbg !126
  %entry_name10 = load i64, ptr %entry_name, align 8, !dbg !126, !tbaa !5
  %call11 = call i64 @str_eq(i64 %idx9, i64 %entry_name10), !dbg !126
  %and.r = trunc i64 %call11 to i1, !dbg !126
  br label %and.merge, !dbg !126

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %call11, %and.rhs ], !dbg !126
  %cond12 = trunc i64 %and to i1, !dbg !126
  br i1 %cond12, label %then13, label %else14, !dbg !126

then13:                                           ; preds = %and.merge
  %i16 = load i64, ptr %i, align 8, !dbg !128, !tbaa !5
  ret i64 %i16, !dbg !128

else14:                                           ; preds = %and.merge
  br label %merge15, !dbg !128

merge15:                                          ; preds = %else14
  br label %while.cond, !dbg !128
}

define internal i64 @mmio_lookup_bf_field(i64 %0, i64 %1) !dbg !129 {
entry:
  %bf_type = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %bf_type, align 8, !dbg !127
  %field_name = alloca i64, align 8, !dbg !127
  store i64 %1, ptr %field_name, align 8, !dbg !127
  %g_mmio_inited = load i64, ptr @g_mmio_inited, align 8, !dbg !127, !tbaa !5
  %eq = icmp eq i64 %g_mmio_inited, 0, !dbg !127
  %eq.i64 = zext i1 %eq to i64, !dbg !127
  %cond = trunc i64 %eq.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  ret i64 -1, !dbg !132

else:                                             ; preds = %entry
  br label %merge, !dbg !132

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !133
  %g_bff_names = load i64, ptr @g_bff_names, align 8, !dbg !133, !tbaa !5
  %call = call i64 @List.len(i64 %g_bff_names), !dbg !133
  store i64 %call, ptr %i, align 8, !dbg !133, !tbaa !5
    #dbg_declare(ptr %i, !131, !DIExpression(), !134)
  br label %while.cond, !dbg !135

while.cond:                                       ; preds = %merge15, %merge
  %i1 = load i64, ptr %i, align 8, !dbg !135, !tbaa !5
  %gt = icmp sgt i64 %i1, 0, !dbg !135
  %gt.i64 = zext i1 %gt to i64, !dbg !135
  %cond2 = trunc i64 %gt.i64 to i1, !dbg !135
  br i1 %cond2, label %while.body, label %while.end, !dbg !135

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !136, !tbaa !5
  %sub = sub i64 %i3, 1, !dbg !136
  store i64 %sub, ptr %i, align 8, !dbg !136, !tbaa !5
  %g_bff_bf = load i64, ptr @g_bff_bf, align 8, !dbg !136, !tbaa !5
  %i4 = load i64, ptr %i, align 8, !dbg !136, !tbaa !5
  %idx = call i64 @List.__index(i64 %g_bff_bf, i64 %i4), !dbg !136
  %bf_type5 = load i64, ptr %bf_type, align 8, !dbg !136, !tbaa !5
  %call6 = call i64 @str_eq(i64 %idx, i64 %bf_type5), !dbg !136
  %and.l = trunc i64 %call6 to i1, !dbg !136
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !136

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !137

and.rhs:                                          ; preds = %while.body
  %g_bff_names7 = load i64, ptr @g_bff_names, align 8, !dbg !136, !tbaa !5
  %i8 = load i64, ptr %i, align 8, !dbg !136, !tbaa !5
  %idx9 = call i64 @List.__index(i64 %g_bff_names7, i64 %i8), !dbg !136
  %field_name10 = load i64, ptr %field_name, align 8, !dbg !136, !tbaa !5
  %call11 = call i64 @str_eq(i64 %idx9, i64 %field_name10), !dbg !136
  %and.r = trunc i64 %call11 to i1, !dbg !136
  br label %and.merge, !dbg !136

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %call11, %and.rhs ], !dbg !136
  %cond12 = trunc i64 %and to i1, !dbg !136
  br i1 %cond12, label %then13, label %else14, !dbg !136

then13:                                           ; preds = %and.merge
  %g_bff_hi = load i64, ptr @g_bff_hi, align 8, !dbg !138, !tbaa !5
  %i16 = load i64, ptr %i, align 8, !dbg !138, !tbaa !5
  %idx17 = call i64 @List.__index(i64 %g_bff_hi, i64 %i16), !dbg !138
  %mul = mul i64 %idx17, 256, !dbg !138
  %g_bff_lo = load i64, ptr @g_bff_lo, align 8, !dbg !138, !tbaa !5
  %i18 = load i64, ptr %i, align 8, !dbg !138, !tbaa !5
  %idx19 = call i64 @List.__index(i64 %g_bff_lo, i64 %i18), !dbg !138
  %add = add i64 %mul, %idx19, !dbg !138
  ret i64 %add, !dbg !138

else14:                                           ; preds = %and.merge
  br label %merge15, !dbg !138

merge15:                                          ; preds = %else14
  br label %while.cond, !dbg !138
}

define i64 @mmio_codegen_reg_read(i64 %0, i64 %1, i64 %2) !dbg !139 {
entry:
  %ctx = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %ctx, align 8, !dbg !137
  %reg_idx = alloca i64, align 8, !dbg !137
  store i64 %1, ptr %reg_idx, align 8, !dbg !137
  %field_name = alloca i64, align 8, !dbg !137
  store i64 %2, ptr %field_name, align 8, !dbg !137
  %g_reg_addrs = load i64, ptr @g_reg_addrs, align 8, !dbg !147, !tbaa !5
  %reg_idx1 = load i64, ptr %reg_idx, align 8, !dbg !147, !tbaa !5
  %idx = call i64 @List.__index(i64 %g_reg_addrs, i64 %reg_idx1), !dbg !147
  %addr = alloca i64, align 8, !dbg !147
  store i64 %idx, ptr %addr, align 8, !dbg !147
    #dbg_declare(ptr %addr, !141, !DIExpression(), !148)
  %g_reg_bf_types = load i64, ptr @g_reg_bf_types, align 8, !dbg !149, !tbaa !5
  %reg_idx2 = load i64, ptr %reg_idx, align 8, !dbg !149, !tbaa !5
  %idx3 = call i64 @List.__index(i64 %g_reg_bf_types, i64 %reg_idx2), !dbg !149
  %bf_type = alloca i64, align 8, !dbg !149
  store i64 %idx3, ptr %bf_type, align 8, !dbg !149
    #dbg_declare(ptr %bf_type, !142, !DIExpression(), !150)
  %field_name4 = load i64, ptr %field_name, align 8, !dbg !151, !tbaa !5
  %call = call i64 @mmio_lookup_bf_field(i64 %idx3, i64 %field_name4), !dbg !151
  %packed = alloca i64, align 8, !dbg !151
  store i64 %call, ptr %packed, align 8, !dbg !151
    #dbg_declare(ptr %packed, !143, !DIExpression(), !152)
  %eq = icmp eq i64 %call, -1, !dbg !151
  %eq.i64 = zext i1 %eq to i64, !dbg !151
  %cond = trunc i64 %eq.i64 to i1, !dbg !151
  br i1 %cond, label %then, label %else, !dbg !151

then:                                             ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !151, !tbaa !5
  %field_name6 = load i64, ptr %field_name, align 8, !dbg !151, !tbaa !5
  %call7 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %field_name6), !dbg !151
  %call8 = call i64 @CodegenCtx.error(i64 %ctx5, i64 %call7), !dbg !151
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !153, !tbaa !5
  %call10 = call i64 @codegen_target_ty_size(i64 %ctx9), !dbg !153
  %call11 = call i64 @LLVMConstInt(i64 %call10, i64 0, i64 0), !dbg !153
  ret i64 %call11, !dbg !153

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  %div = sdiv i64 %call, 256, !dbg !154
  %hi = alloca i64, align 8, !dbg !154
  store i64 %div, ptr %hi, align 8, !dbg !154
    #dbg_declare(ptr %hi, !144, !DIExpression(), !155)
  %rem = srem i64 %call, 256, !dbg !156
  %lo = alloca i64, align 8, !dbg !156
  store i64 %rem, ptr %lo, align 8, !dbg !156
    #dbg_declare(ptr %lo, !145, !DIExpression(), !157)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !158, !tbaa !5
  %call13 = call i64 @mmio_emit_volatile_load(i64 %ctx12, i64 %idx), !dbg !158
  %raw = alloca i64, align 8, !dbg !158
  store i64 %call13, ptr %raw, align 8, !dbg !158
    #dbg_declare(ptr %raw, !146, !DIExpression(), !159)
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !160, !tbaa !5
  %call15 = call i64 @mmio_emit_extract_bits(i64 %ctx14, i64 %call13, i64 %div, i64 %rem), !dbg !160
  ret i64 %call15, !dbg !160
}

declare i64 @CodegenCtx.error(i64, i64)

define internal i64 @mmio_emit_volatile_load(i64 %0, i64 %1) !dbg !161 {
entry:
  %ctx = alloca i64, align 8, !dbg !166
  store i64 %0, ptr %ctx, align 8, !dbg !166
  %addr = alloca i64, align 8, !dbg !166
  store i64 %1, ptr %addr, align 8, !dbg !166
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !178, !tbaa !5
  %call = call i64 @codegen_target_ty_size(i64 %ctx1), !dbg !178
  %addr2 = load i64, ptr %addr, align 8, !dbg !178, !tbaa !5
  %call3 = call i64 @LLVMConstInt(i64 %call, i64 %addr2, i64 0), !dbg !178
  %addr_val = alloca i64, align 8, !dbg !178
  store i64 %call3, ptr %addr_val, align 8, !dbg !178
    #dbg_declare(ptr %addr_val, !163, !DIExpression(), !179)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !180, !tbaa !5
  %s.ptr = inttoptr i64 %ctx4 to ptr, !dbg !180
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !180
  %builder = load i64, ptr %field, align 8, !dbg !180
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !180, !tbaa !5
  %s.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !180
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 13, !dbg !180
  %ty_ptr = load i64, ptr %field7, align 8, !dbg !180
  %call8 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %call3, i64 %ty_ptr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !180
  %ptr = alloca i64, align 8, !dbg !180
  store i64 %call8, ptr %ptr, align 8, !dbg !180
    #dbg_declare(ptr %ptr, !164, !DIExpression(), !181)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !182, !tbaa !5
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !182
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !182
  %builder12 = load i64, ptr %field11, align 8, !dbg !182
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !182, !tbaa !5
  %call14 = call i64 @codegen_target_ty_size(i64 %ctx13), !dbg !182
  %call15 = call i64 @LLVMBuildLoad2(i64 %builder12, i64 %call14, i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !182
  %load = alloca i64, align 8, !dbg !182
  store i64 %call15, ptr %load, align 8, !dbg !182
    #dbg_declare(ptr %load, !165, !DIExpression(), !183)
  %call16 = call i64 @LLVMSetVolatile(i64 %call15, i64 1), !dbg !182
  ret i64 %call15, !dbg !184
}

define internal i64 @mmio_emit_extract_bits(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !185 {
entry:
  %ctx = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %ctx, align 8, !dbg !192
  %raw = alloca i64, align 8, !dbg !192
  store i64 %1, ptr %raw, align 8, !dbg !192
  %hi = alloca i64, align 8, !dbg !192
  store i64 %2, ptr %hi, align 8, !dbg !192
  %lo = alloca i64, align 8, !dbg !192
  store i64 %3, ptr %lo, align 8, !dbg !192
  %hi1 = load i64, ptr %hi, align 8, !dbg !198, !tbaa !5
  %lo2 = load i64, ptr %lo, align 8, !dbg !198, !tbaa !5
  %sub = sub i64 %hi1, %lo2, !dbg !198
  %add = add i64 %sub, 1, !dbg !198
  %width = alloca i64, align 8, !dbg !198
  store i64 %add, ptr %width, align 8, !dbg !198
    #dbg_declare(ptr %width, !187, !DIExpression(), !199)
  %shl = shl i64 1, %add, !dbg !200
  %sub3 = sub i64 %shl, 1, !dbg !200
  %mask_val = alloca i64, align 8, !dbg !200
  store i64 %sub3, ptr %mask_val, align 8, !dbg !200
    #dbg_declare(ptr %mask_val, !188, !DIExpression(), !201)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !202, !tbaa !5
  %call = call i64 @codegen_target_ty_size(i64 %ctx4), !dbg !202
  %lo5 = load i64, ptr %lo, align 8, !dbg !202, !tbaa !5
  %call6 = call i64 @LLVMConstInt(i64 %call, i64 %lo5, i64 0), !dbg !202
  %lo_const = alloca i64, align 8, !dbg !202
  store i64 %call6, ptr %lo_const, align 8, !dbg !202
    #dbg_declare(ptr %lo_const, !189, !DIExpression(), !203)
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !204, !tbaa !5
  %s.ptr = inttoptr i64 %ctx7 to ptr, !dbg !204
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !204
  %builder = load i64, ptr %field, align 8, !dbg !204
  %raw8 = load i64, ptr %raw, align 8, !dbg !204, !tbaa !5
  %call9 = call i64 @LLVMBuildLShr(i64 %builder, i64 %raw8, i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !204
  %shifted = alloca i64, align 8, !dbg !204
  store i64 %call9, ptr %shifted, align 8, !dbg !204
    #dbg_declare(ptr %shifted, !190, !DIExpression(), !205)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !206, !tbaa !5
  %call11 = call i64 @codegen_target_ty_size(i64 %ctx10), !dbg !206
  %call12 = call i64 @LLVMConstInt(i64 %call11, i64 %sub3, i64 0), !dbg !206
  %mask_const = alloca i64, align 8, !dbg !206
  store i64 %call12, ptr %mask_const, align 8, !dbg !206
    #dbg_declare(ptr %mask_const, !191, !DIExpression(), !207)
  %ctx13 = load i64, ptr %ctx, align 8, !dbg !208, !tbaa !5
  %s.ptr14 = inttoptr i64 %ctx13 to ptr, !dbg !208
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !208
  %builder16 = load i64, ptr %field15, align 8, !dbg !208
  %call17 = call i64 @LLVMBuildAnd(i64 %builder16, i64 %call9, i64 %call12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !208
  ret i64 %call17, !dbg !208
}

define i64 @mmio_codegen_reg_write(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !209 {
entry:
  %ctx = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %ctx, align 8, !dbg !160
  %reg_idx = alloca i64, align 8, !dbg !160
  store i64 %1, ptr %reg_idx, align 8, !dbg !160
  %field_name = alloca i64, align 8, !dbg !160
  store i64 %2, ptr %field_name, align 8, !dbg !160
  %val = alloca i64, align 8, !dbg !160
  store i64 %3, ptr %val, align 8, !dbg !160
  %g_reg_addrs = load i64, ptr @g_reg_addrs, align 8, !dbg !218, !tbaa !5
  %reg_idx1 = load i64, ptr %reg_idx, align 8, !dbg !218, !tbaa !5
  %idx = call i64 @List.__index(i64 %g_reg_addrs, i64 %reg_idx1), !dbg !218
  %addr = alloca i64, align 8, !dbg !218
  store i64 %idx, ptr %addr, align 8, !dbg !218
    #dbg_declare(ptr %addr, !211, !DIExpression(), !219)
  %g_reg_bf_types = load i64, ptr @g_reg_bf_types, align 8, !dbg !220, !tbaa !5
  %reg_idx2 = load i64, ptr %reg_idx, align 8, !dbg !220, !tbaa !5
  %idx3 = call i64 @List.__index(i64 %g_reg_bf_types, i64 %reg_idx2), !dbg !220
  %bf_type = alloca i64, align 8, !dbg !220
  store i64 %idx3, ptr %bf_type, align 8, !dbg !220
    #dbg_declare(ptr %bf_type, !212, !DIExpression(), !221)
  %field_name4 = load i64, ptr %field_name, align 8, !dbg !222, !tbaa !5
  %call = call i64 @mmio_lookup_bf_field(i64 %idx3, i64 %field_name4), !dbg !222
  %packed = alloca i64, align 8, !dbg !222
  store i64 %call, ptr %packed, align 8, !dbg !222
    #dbg_declare(ptr %packed, !213, !DIExpression(), !223)
  %eq = icmp eq i64 %call, -1, !dbg !222
  %eq.i64 = zext i1 %eq to i64, !dbg !222
  %cond = trunc i64 %eq.i64 to i1, !dbg !222
  br i1 %cond, label %then, label %else, !dbg !222

then:                                             ; preds = %entry
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !222, !tbaa !5
  %field_name6 = load i64, ptr %field_name, align 8, !dbg !222, !tbaa !5
  %call7 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %field_name6), !dbg !222
  %call8 = call i64 @CodegenCtx.error(i64 %ctx5, i64 %call7), !dbg !222
  ret i64 0, !dbg !224

else:                                             ; preds = %entry
  br label %merge, !dbg !224

merge:                                            ; preds = %else
  %div = sdiv i64 %call, 256, !dbg !225
  %hi = alloca i64, align 8, !dbg !225
  store i64 %div, ptr %hi, align 8, !dbg !225
    #dbg_declare(ptr %hi, !214, !DIExpression(), !226)
  %rem = srem i64 %call, 256, !dbg !227
  %lo = alloca i64, align 8, !dbg !227
  store i64 %rem, ptr %lo, align 8, !dbg !227
    #dbg_declare(ptr %lo, !215, !DIExpression(), !228)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !229, !tbaa !5
  %call10 = call i64 @mmio_emit_volatile_load(i64 %ctx9, i64 %idx), !dbg !229
  %raw = alloca i64, align 8, !dbg !229
  store i64 %call10, ptr %raw, align 8, !dbg !229
    #dbg_declare(ptr %raw, !216, !DIExpression(), !230)
  %ctx11 = load i64, ptr %ctx, align 8, !dbg !231, !tbaa !5
  %val12 = load i64, ptr %val, align 8, !dbg !231, !tbaa !5
  %call13 = call i64 @mmio_emit_insert_bits(i64 %ctx11, i64 %call10, i64 %val12, i64 %div, i64 %rem), !dbg !231
  %updated = alloca i64, align 8, !dbg !231
  store i64 %call13, ptr %updated, align 8, !dbg !231
    #dbg_declare(ptr %updated, !217, !DIExpression(), !232)
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !231, !tbaa !5
  %call15 = call i64 @mmio_emit_volatile_store(i64 %ctx14, i64 %idx, i64 %call13), !dbg !231
  ret i64 %call15, !dbg !231
}

define internal i64 @mmio_emit_insert_bits(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !56 {
entry:
  %ctx = alloca i64, align 8, !dbg !208
  store i64 %0, ptr %ctx, align 8, !dbg !208
  %raw = alloca i64, align 8, !dbg !208
  store i64 %1, ptr %raw, align 8, !dbg !208
  %val = alloca i64, align 8, !dbg !208
  store i64 %2, ptr %val, align 8, !dbg !208
  %hi = alloca i64, align 8, !dbg !208
  store i64 %3, ptr %hi, align 8, !dbg !208
  %lo = alloca i64, align 8, !dbg !208
  store i64 %4, ptr %lo, align 8, !dbg !208
  %hi1 = load i64, ptr %hi, align 8, !dbg !233, !tbaa !5
  %lo2 = load i64, ptr %lo, align 8, !dbg !233, !tbaa !5
  %sub = sub i64 %hi1, %lo2, !dbg !233
  %add = add i64 %sub, 1, !dbg !233
  %width = alloca i64, align 8, !dbg !233
  store i64 %add, ptr %width, align 8, !dbg !233
    #dbg_declare(ptr %width, !58, !DIExpression(), !234)
  %shl = shl i64 1, %add, !dbg !235
  %sub3 = sub i64 %shl, 1, !dbg !235
  %mask_val = alloca i64, align 8, !dbg !235
  store i64 %sub3, ptr %mask_val, align 8, !dbg !235
    #dbg_declare(ptr %mask_val, !59, !DIExpression(), !236)
  %lo4 = load i64, ptr %lo, align 8, !dbg !237, !tbaa !5
  %shl5 = shl i64 %sub3, %lo4, !dbg !237
  %shifted_mask = alloca i64, align 8, !dbg !237
  store i64 %shl5, ptr %shifted_mask, align 8, !dbg !237
    #dbg_declare(ptr %shifted_mask, !60, !DIExpression(), !238)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !239, !tbaa !5
  %call = call i64 @codegen_target_ty_size(i64 %ctx6), !dbg !239
  %call7 = call i64 @LLVMConstInt(i64 %call, i64 %shl5, i64 0), !dbg !239
  %clear_mask = alloca i64, align 8, !dbg !239
  store i64 %call7, ptr %clear_mask, align 8, !dbg !239
    #dbg_declare(ptr %clear_mask, !61, !DIExpression(), !240)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !241, !tbaa !5
  %s.ptr = inttoptr i64 %ctx8 to ptr, !dbg !241
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !241
  %builder = load i64, ptr %field, align 8, !dbg !241
  %call9 = call i64 @LLVMBuildNot(i64 %builder, i64 %call7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !241
  %inv_mask = alloca i64, align 8, !dbg !241
  store i64 %call9, ptr %inv_mask, align 8, !dbg !241
    #dbg_declare(ptr %inv_mask, !62, !DIExpression(), !242)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !243, !tbaa !5
  %s.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !243
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !243
  %builder13 = load i64, ptr %field12, align 8, !dbg !243
  %raw14 = load i64, ptr %raw, align 8, !dbg !243, !tbaa !5
  %call15 = call i64 @LLVMBuildAnd(i64 %builder13, i64 %raw14, i64 %call9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !243
  %cleared = alloca i64, align 8, !dbg !243
  store i64 %call15, ptr %cleared, align 8, !dbg !243
    #dbg_declare(ptr %cleared, !63, !DIExpression(), !244)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !245, !tbaa !5
  %call17 = call i64 @codegen_target_ty_size(i64 %ctx16), !dbg !245
  %call18 = call i64 @LLVMConstInt(i64 %call17, i64 %sub3, i64 0), !dbg !245
  %val_mask = alloca i64, align 8, !dbg !245
  store i64 %call18, ptr %val_mask, align 8, !dbg !245
    #dbg_declare(ptr %val_mask, !64, !DIExpression(), !246)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !247, !tbaa !5
  %s.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !247
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !247
  %builder22 = load i64, ptr %field21, align 8, !dbg !247
  %val23 = load i64, ptr %val, align 8, !dbg !247, !tbaa !5
  %call24 = call i64 @LLVMBuildAnd(i64 %builder22, i64 %val23, i64 %call18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !247
  %masked_val = alloca i64, align 8, !dbg !247
  store i64 %call24, ptr %masked_val, align 8, !dbg !247
    #dbg_declare(ptr %masked_val, !65, !DIExpression(), !248)
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !249, !tbaa !5
  %call26 = call i64 @codegen_target_ty_size(i64 %ctx25), !dbg !249
  %lo27 = load i64, ptr %lo, align 8, !dbg !249, !tbaa !5
  %call28 = call i64 @LLVMConstInt(i64 %call26, i64 %lo27, i64 0), !dbg !249
  %lo_const = alloca i64, align 8, !dbg !249
  store i64 %call28, ptr %lo_const, align 8, !dbg !249
    #dbg_declare(ptr %lo_const, !66, !DIExpression(), !250)
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !251, !tbaa !5
  %s.ptr30 = inttoptr i64 %ctx29 to ptr, !dbg !251
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !251
  %builder32 = load i64, ptr %field31, align 8, !dbg !251
  %call33 = call i64 @LLVMBuildShl(i64 %builder32, i64 %call24, i64 %call28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !251
  %shifted_val = alloca i64, align 8, !dbg !251
  store i64 %call33, ptr %shifted_val, align 8, !dbg !251
    #dbg_declare(ptr %shifted_val, !67, !DIExpression(), !252)
  %ctx34 = load i64, ptr %ctx, align 8, !dbg !55, !tbaa !5
  %s.ptr35 = inttoptr i64 %ctx34 to ptr, !dbg !55
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 2, !dbg !55
  %builder37 = load i64, ptr %field36, align 8, !dbg !55
  %call38 = call i64 @LLVMBuildOr(i64 %builder37, i64 %call15, i64 %call33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !55
  ret i64 %call38, !dbg !55
}

define internal i64 @mmio_emit_volatile_store(i64 %0, i64 %1, i64 %2) !dbg !193 {
entry:
  %ctx = alloca i64, align 8, !dbg !184
  store i64 %0, ptr %ctx, align 8, !dbg !184
  %addr = alloca i64, align 8, !dbg !184
  store i64 %1, ptr %addr, align 8, !dbg !184
  %val = alloca i64, align 8, !dbg !184
  store i64 %2, ptr %val, align 8, !dbg !184
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !253, !tbaa !5
  %call = call i64 @codegen_target_ty_size(i64 %ctx1), !dbg !253
  %addr2 = load i64, ptr %addr, align 8, !dbg !253, !tbaa !5
  %call3 = call i64 @LLVMConstInt(i64 %call, i64 %addr2, i64 0), !dbg !253
  %addr_val = alloca i64, align 8, !dbg !253
  store i64 %call3, ptr %addr_val, align 8, !dbg !253
    #dbg_declare(ptr %addr_val, !195, !DIExpression(), !254)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !255, !tbaa !5
  %s.ptr = inttoptr i64 %ctx4 to ptr, !dbg !255
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !255
  %builder = load i64, ptr %field, align 8, !dbg !255
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !255, !tbaa !5
  %s.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !255
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 13, !dbg !255
  %ty_ptr = load i64, ptr %field7, align 8, !dbg !255
  %call8 = call i64 @LLVMBuildIntToPtr(i64 %builder, i64 %call3, i64 %ty_ptr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !255
  %ptr = alloca i64, align 8, !dbg !255
  store i64 %call8, ptr %ptr, align 8, !dbg !255
    #dbg_declare(ptr %ptr, !196, !DIExpression(), !256)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !192, !tbaa !5
  %s.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !192
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !192
  %builder12 = load i64, ptr %field11, align 8, !dbg !192
  %val13 = load i64, ptr %val, align 8, !dbg !192, !tbaa !5
  %call14 = call i64 @LLVMBuildStore(i64 %builder12, i64 %val13, i64 %call8), !dbg !192
  %store = alloca i64, align 8, !dbg !192
  store i64 %call14, ptr %store, align 8, !dbg !192
    #dbg_declare(ptr %store, !197, !DIExpression(), !257)
  %call15 = call i64 @LLVMSetVolatile(i64 %call14, i64 1), !dbg !192
  ret i64 %call15, !dbg !192
}

define i64 @mmio_codegen_reg_write_full(i64 %0, i64 %1, i64 %2) !dbg !258 {
entry:
  %ctx = alloca i64, align 8, !dbg !231
  store i64 %0, ptr %ctx, align 8, !dbg !231
  %reg_idx = alloca i64, align 8, !dbg !231
  store i64 %1, ptr %reg_idx, align 8, !dbg !231
  %val = alloca i64, align 8, !dbg !231
  store i64 %2, ptr %val, align 8, !dbg !231
  %g_reg_addrs = load i64, ptr @g_reg_addrs, align 8, !dbg !261, !tbaa !5
  %reg_idx1 = load i64, ptr %reg_idx, align 8, !dbg !261, !tbaa !5
  %idx = call i64 @List.__index(i64 %g_reg_addrs, i64 %reg_idx1), !dbg !261
  %addr = alloca i64, align 8, !dbg !261
  store i64 %idx, ptr %addr, align 8, !dbg !261
    #dbg_declare(ptr %addr, !260, !DIExpression(), !262)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !261, !tbaa !5
  %val3 = load i64, ptr %val, align 8, !dbg !261, !tbaa !5
  %call = call i64 @mmio_emit_volatile_store(i64 %ctx2, i64 %idx, i64 %val3), !dbg !261
  ret i64 %call, !dbg !261
}

define i64 @mmio_codegen_periph_read(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !263 {
entry:
  %ctx = alloca i64, align 8, !dbg !261
  store i64 %0, ptr %ctx, align 8, !dbg !261
  %periph_idx = alloca i64, align 8, !dbg !261
  store i64 %1, ptr %periph_idx, align 8, !dbg !261
  %entry_name = alloca i64, align 8, !dbg !261
  store i64 %2, ptr %entry_name, align 8, !dbg !261
  %field_name = alloca i64, align 8, !dbg !261
  store i64 %3, ptr %field_name, align 8, !dbg !261
  %g_periph_names = load i64, ptr @g_periph_names, align 8, !dbg !273, !tbaa !5
  %periph_idx1 = load i64, ptr %periph_idx, align 8, !dbg !273, !tbaa !5
  %idx = call i64 @List.__index(i64 %g_periph_names, i64 %periph_idx1), !dbg !273
  %pname = alloca i64, align 8, !dbg !273
  store i64 %idx, ptr %pname, align 8, !dbg !273
    #dbg_declare(ptr %pname, !265, !DIExpression(), !274)
  %entry_name2 = load i64, ptr %entry_name, align 8, !dbg !275, !tbaa !5
  %call = call i64 @mmio_lookup_periph_entry(i64 %idx, i64 %entry_name2), !dbg !275
  %ei = alloca i64, align 8, !dbg !275
  store i64 %call, ptr %ei, align 8, !dbg !275
    #dbg_declare(ptr %ei, !266, !DIExpression(), !276)
  %eq = icmp eq i64 %call, -1, !dbg !275
  %eq.i64 = zext i1 %eq to i64, !dbg !275
  %cond = trunc i64 %eq.i64 to i1, !dbg !275
  br i1 %cond, label %then, label %else, !dbg !275

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !275, !tbaa !5
  %entry_name4 = load i64, ptr %entry_name, align 8, !dbg !275, !tbaa !5
  %call5 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %entry_name4), !dbg !275
  %call6 = call i64 @CodegenCtx.error(i64 %ctx3, i64 %call5), !dbg !275
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !277, !tbaa !5
  %call8 = call i64 @codegen_target_ty_size(i64 %ctx7), !dbg !277
  %call9 = call i64 @LLVMConstInt(i64 %call8, i64 0, i64 0), !dbg !277
  ret i64 %call9, !dbg !277

else:                                             ; preds = %entry
  br label %merge, !dbg !277

merge:                                            ; preds = %else
  %g_periph_bases = load i64, ptr @g_periph_bases, align 8, !dbg !278, !tbaa !5
  %periph_idx10 = load i64, ptr %periph_idx, align 8, !dbg !278, !tbaa !5
  %idx11 = call i64 @List.__index(i64 %g_periph_bases, i64 %periph_idx10), !dbg !278
  %g_pe_offsets = load i64, ptr @g_pe_offsets, align 8, !dbg !278, !tbaa !5
  %idx12 = call i64 @List.__index(i64 %g_pe_offsets, i64 %call), !dbg !278
  %add = add i64 %idx11, %idx12, !dbg !278
  %addr = alloca i64, align 8, !dbg !278
  store i64 %add, ptr %addr, align 8, !dbg !278
    #dbg_declare(ptr %addr, !267, !DIExpression(), !279)
  %g_pe_bf_types = load i64, ptr @g_pe_bf_types, align 8, !dbg !280, !tbaa !5
  %idx13 = call i64 @List.__index(i64 %g_pe_bf_types, i64 %call), !dbg !280
  %bf_type = alloca i64, align 8, !dbg !280
  store i64 %idx13, ptr %bf_type, align 8, !dbg !280
    #dbg_declare(ptr %bf_type, !268, !DIExpression(), !281)
  %field_name14 = load i64, ptr %field_name, align 8, !dbg !282, !tbaa !5
  %call15 = call i64 @mmio_lookup_bf_field(i64 %idx13, i64 %field_name14), !dbg !282
  %packed = alloca i64, align 8, !dbg !282
  store i64 %call15, ptr %packed, align 8, !dbg !282
    #dbg_declare(ptr %packed, !269, !DIExpression(), !283)
  %eq16 = icmp eq i64 %call15, -1, !dbg !282
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !282
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !282
  br i1 %cond18, label %then19, label %else20, !dbg !282

then19:                                           ; preds = %merge
  %ctx22 = load i64, ptr %ctx, align 8, !dbg !282, !tbaa !5
  %field_name23 = load i64, ptr %field_name, align 8, !dbg !282, !tbaa !5
  %call24 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), i64 %field_name23), !dbg !282
  %call25 = call i64 @CodegenCtx.error(i64 %ctx22, i64 %call24), !dbg !282
  %ctx26 = load i64, ptr %ctx, align 8, !dbg !284, !tbaa !5
  %call27 = call i64 @codegen_target_ty_size(i64 %ctx26), !dbg !284
  %call28 = call i64 @LLVMConstInt(i64 %call27, i64 0, i64 0), !dbg !284
  ret i64 %call28, !dbg !284

else20:                                           ; preds = %merge
  br label %merge21, !dbg !284

merge21:                                          ; preds = %else20
  %div = sdiv i64 %call15, 256, !dbg !285
  %hi = alloca i64, align 8, !dbg !285
  store i64 %div, ptr %hi, align 8, !dbg !285
    #dbg_declare(ptr %hi, !270, !DIExpression(), !286)
  %rem = srem i64 %call15, 256, !dbg !287
  %lo = alloca i64, align 8, !dbg !287
  store i64 %rem, ptr %lo, align 8, !dbg !287
    #dbg_declare(ptr %lo, !271, !DIExpression(), !288)
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !289, !tbaa !5
  %call30 = call i64 @mmio_emit_volatile_load(i64 %ctx29, i64 %add), !dbg !289
  %raw = alloca i64, align 8, !dbg !289
  store i64 %call30, ptr %raw, align 8, !dbg !289
    #dbg_declare(ptr %raw, !272, !DIExpression(), !290)
  %ctx31 = load i64, ptr %ctx, align 8, !dbg !291, !tbaa !5
  %call32 = call i64 @mmio_emit_extract_bits(i64 %ctx31, i64 %call30, i64 %div, i64 %rem), !dbg !291
  ret i64 %call32, !dbg !291
}

define i64 @mmio_codegen_periph_write(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !167 {
entry:
  %ctx = alloca i64, align 8, !dbg !291
  store i64 %0, ptr %ctx, align 8, !dbg !291
  %periph_idx = alloca i64, align 8, !dbg !291
  store i64 %1, ptr %periph_idx, align 8, !dbg !291
  %entry_name = alloca i64, align 8, !dbg !291
  store i64 %2, ptr %entry_name, align 8, !dbg !291
  %field_name = alloca i64, align 8, !dbg !291
  store i64 %3, ptr %field_name, align 8, !dbg !291
  %val = alloca i64, align 8, !dbg !291
  store i64 %4, ptr %val, align 8, !dbg !291
  %g_periph_names = load i64, ptr @g_periph_names, align 8, !dbg !292, !tbaa !5
  %periph_idx1 = load i64, ptr %periph_idx, align 8, !dbg !292, !tbaa !5
  %idx = call i64 @List.__index(i64 %g_periph_names, i64 %periph_idx1), !dbg !292
  %pname = alloca i64, align 8, !dbg !292
  store i64 %idx, ptr %pname, align 8, !dbg !292
    #dbg_declare(ptr %pname, !169, !DIExpression(), !293)
  %entry_name2 = load i64, ptr %entry_name, align 8, !dbg !294, !tbaa !5
  %call = call i64 @mmio_lookup_periph_entry(i64 %idx, i64 %entry_name2), !dbg !294
  %ei = alloca i64, align 8, !dbg !294
  store i64 %call, ptr %ei, align 8, !dbg !294
    #dbg_declare(ptr %ei, !170, !DIExpression(), !295)
  %eq = icmp eq i64 %call, -1, !dbg !294
  %eq.i64 = zext i1 %eq to i64, !dbg !294
  %cond = trunc i64 %eq.i64 to i1, !dbg !294
  br i1 %cond, label %then, label %else, !dbg !294

then:                                             ; preds = %entry
  %ctx3 = load i64, ptr %ctx, align 8, !dbg !294, !tbaa !5
  %entry_name4 = load i64, ptr %entry_name, align 8, !dbg !294, !tbaa !5
  %call5 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %entry_name4), !dbg !294
  %call6 = call i64 @CodegenCtx.error(i64 %ctx3, i64 %call5), !dbg !294
  ret i64 0, !dbg !296

else:                                             ; preds = %entry
  br label %merge, !dbg !296

merge:                                            ; preds = %else
  %g_periph_bases = load i64, ptr @g_periph_bases, align 8, !dbg !297, !tbaa !5
  %periph_idx7 = load i64, ptr %periph_idx, align 8, !dbg !297, !tbaa !5
  %idx8 = call i64 @List.__index(i64 %g_periph_bases, i64 %periph_idx7), !dbg !297
  %g_pe_offsets = load i64, ptr @g_pe_offsets, align 8, !dbg !297, !tbaa !5
  %idx9 = call i64 @List.__index(i64 %g_pe_offsets, i64 %call), !dbg !297
  %add = add i64 %idx8, %idx9, !dbg !297
  %addr = alloca i64, align 8, !dbg !297
  store i64 %add, ptr %addr, align 8, !dbg !297
    #dbg_declare(ptr %addr, !171, !DIExpression(), !298)
  %g_pe_bf_types = load i64, ptr @g_pe_bf_types, align 8, !dbg !299, !tbaa !5
  %idx10 = call i64 @List.__index(i64 %g_pe_bf_types, i64 %call), !dbg !299
  %bf_type = alloca i64, align 8, !dbg !299
  store i64 %idx10, ptr %bf_type, align 8, !dbg !299
    #dbg_declare(ptr %bf_type, !172, !DIExpression(), !300)
  %field_name11 = load i64, ptr %field_name, align 8, !dbg !301, !tbaa !5
  %call12 = call i64 @mmio_lookup_bf_field(i64 %idx10, i64 %field_name11), !dbg !301
  %packed = alloca i64, align 8, !dbg !301
  store i64 %call12, ptr %packed, align 8, !dbg !301
    #dbg_declare(ptr %packed, !173, !DIExpression(), !302)
  %eq13 = icmp eq i64 %call12, -1, !dbg !301
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !301
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !301
  br i1 %cond15, label %then16, label %else17, !dbg !301

then16:                                           ; preds = %merge
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !301, !tbaa !5
  %field_name20 = load i64, ptr %field_name, align 8, !dbg !301, !tbaa !5
  %call21 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %field_name20), !dbg !301
  %call22 = call i64 @CodegenCtx.error(i64 %ctx19, i64 %call21), !dbg !301
  ret i64 0, !dbg !303

else17:                                           ; preds = %merge
  br label %merge18, !dbg !303

merge18:                                          ; preds = %else17
  %div = sdiv i64 %call12, 256, !dbg !304
  %hi = alloca i64, align 8, !dbg !304
  store i64 %div, ptr %hi, align 8, !dbg !304
    #dbg_declare(ptr %hi, !174, !DIExpression(), !305)
  %rem = srem i64 %call12, 256, !dbg !306
  %lo = alloca i64, align 8, !dbg !306
  store i64 %rem, ptr %lo, align 8, !dbg !306
    #dbg_declare(ptr %lo, !175, !DIExpression(), !307)
  %ctx23 = load i64, ptr %ctx, align 8, !dbg !308, !tbaa !5
  %call24 = call i64 @mmio_emit_volatile_load(i64 %ctx23, i64 %add), !dbg !308
  %raw = alloca i64, align 8, !dbg !308
  store i64 %call24, ptr %raw, align 8, !dbg !308
    #dbg_declare(ptr %raw, !176, !DIExpression(), !309)
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !166, !tbaa !5
  %val26 = load i64, ptr %val, align 8, !dbg !166, !tbaa !5
  %call27 = call i64 @mmio_emit_insert_bits(i64 %ctx25, i64 %call24, i64 %val26, i64 %div, i64 %rem), !dbg !166
  %updated = alloca i64, align 8, !dbg !166
  store i64 %call27, ptr %updated, align 8, !dbg !166
    #dbg_declare(ptr %updated, !177, !DIExpression(), !310)
  %ctx28 = load i64, ptr %ctx, align 8, !dbg !166, !tbaa !5
  %call29 = call i64 @mmio_emit_volatile_store(i64 %ctx28, i64 %add, i64 %call27), !dbg !166
  ret i64 %call29, !dbg !166
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/mmio.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mmio_ensure_init", linkageName: "mmio_ensure_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 72, column: 29, scope: !2)
!10 = !DILocation(line: 73, column: 19, scope: !2)
!11 = !DILocation(line: 74, column: 14, scope: !2)
!12 = !DILocation(line: 75, column: 17, scope: !2)
!13 = !DILocation(line: 76, column: 14, scope: !2)
!14 = !DILocation(line: 77, column: 14, scope: !2)
!15 = !DILocation(line: 78, column: 16, scope: !2)
!16 = !DILocation(line: 79, column: 17, scope: !2)
!17 = !DILocation(line: 80, column: 17, scope: !2)
!18 = !DILocation(line: 81, column: 17, scope: !2)
!19 = !DILocation(line: 82, column: 20, scope: !2)
!20 = !DILocation(line: 83, column: 20, scope: !2)
!21 = !DILocation(line: 84, column: 20, scope: !2)
!22 = !DILocation(line: 85, column: 22, scope: !2)
!23 = !DILocation(line: 86, column: 17, scope: !2)
!24 = !DILocation(line: 87, column: 16, scope: !2)
!25 = !DILocation(line: 88, column: 18, scope: !2)
!26 = !DILocation(line: 89, column: 19, scope: !2)
!27 = distinct !DISubprogram(name: "mmio_register_bitfield", linkageName: "mmio_register_bitfield", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29, !31, !32, !33, !34, !35, !36}
!29 = !DILocalVariable(name: "name", scope: !27, file: !1, line: 98, type: !30)
!30 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!31 = !DILocalVariable(name: "btype", scope: !27, file: !1, line: 99, type: !30)
!32 = !DILocalVariable(name: "width", scope: !27, file: !1, line: 100, type: !30)
!33 = !DILocalVariable(name: "fields", scope: !27, file: !1, line: 106, type: !30)
!34 = !DILocalVariable(name: "fcount", scope: !27, file: !1, line: 107, type: !30)
!35 = !DILocalVariable(name: "fi", scope: !27, file: !1, line: 108, type: !30)
!36 = !DILocalVariable(name: "f", scope: !27, file: !1, line: 110, type: !30)
!37 = !DILocation(line: 98, column: 5, scope: !27)
!38 = !DILocation(line: 98, scope: !27)
!39 = !DILocation(line: 99, column: 5, scope: !27)
!40 = !DILocation(line: 99, scope: !27)
!41 = !DILocation(line: 100, column: 5, scope: !27)
!42 = !DILocation(line: 100, scope: !27)
!43 = !DILocation(line: 101, column: 21, scope: !27)
!44 = !DILocation(line: 106, column: 5, scope: !27)
!45 = !DILocation(line: 106, scope: !27)
!46 = !DILocation(line: 107, column: 5, scope: !27)
!47 = !DILocation(line: 107, scope: !27)
!48 = !DILocation(line: 108, column: 5, scope: !27)
!49 = !DILocation(line: 108, scope: !27)
!50 = !DILocation(line: 109, column: 5, scope: !27)
!51 = !DILocation(line: 110, column: 9, scope: !27)
!52 = !DILocation(line: 110, scope: !27)
!53 = !DILocation(line: 115, column: 12, scope: !27)
!54 = distinct !DISubprogram(name: "mmio_backing_width", linkageName: "mmio_backing_width", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!55 = !DILocation(line: 326, column: 5, scope: !56)
!56 = distinct !DISubprogram(name: "mmio_emit_insert_bits", linkageName: "mmio_emit_insert_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !57)
!57 = !{!58, !59, !60, !61, !62, !63, !64, !65, !66, !67}
!58 = !DILocalVariable(name: "width", scope: !56, file: !1, line: 316, type: !30)
!59 = !DILocalVariable(name: "mask_val", scope: !56, file: !1, line: 317, type: !30)
!60 = !DILocalVariable(name: "shifted_mask", scope: !56, file: !1, line: 318, type: !30)
!61 = !DILocalVariable(name: "clear_mask", scope: !56, file: !1, line: 319, type: !30)
!62 = !DILocalVariable(name: "inv_mask", scope: !56, file: !1, line: 320, type: !30)
!63 = !DILocalVariable(name: "cleared", scope: !56, file: !1, line: 321, type: !30)
!64 = !DILocalVariable(name: "val_mask", scope: !56, file: !1, line: 322, type: !30)
!65 = !DILocalVariable(name: "masked_val", scope: !56, file: !1, line: 323, type: !30)
!66 = !DILocalVariable(name: "lo_const", scope: !56, file: !1, line: 324, type: !30)
!67 = !DILocalVariable(name: "shifted_val", scope: !56, file: !1, line: 325, type: !30)
!68 = !DILocation(line: 330, column: 29, scope: !54)
!69 = !DILocation(line: 331, column: 30, scope: !54)
!70 = !DILocation(line: 332, column: 30, scope: !54)
!71 = !DILocation(line: 333, column: 30, scope: !54)
!72 = !DILocation(line: 334, column: 29, scope: !54)
!73 = !DILocation(line: 335, column: 30, scope: !54)
!74 = !DILocation(line: 336, column: 30, scope: !54)
!75 = !DILocation(line: 337, column: 30, scope: !54)
!76 = !DILocation(line: 338, column: 5, scope: !54)
!77 = distinct !DISubprogram(name: "mmio_register_register", linkageName: "mmio_register_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 124, column: 17, scope: !77)
!79 = distinct !DISubprogram(name: "mmio_register_periph", linkageName: "mmio_register_periph", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !80)
!80 = !{!81, !82, !83, !84, !85}
!81 = !DILocalVariable(name: "pname", scope: !79, file: !1, line: 129, type: !30)
!82 = !DILocalVariable(name: "entries", scope: !79, file: !1, line: 134, type: !30)
!83 = !DILocalVariable(name: "ecount", scope: !79, file: !1, line: 135, type: !30)
!84 = !DILocalVariable(name: "ei", scope: !79, file: !1, line: 136, type: !30)
!85 = !DILocalVariable(name: "e", scope: !79, file: !1, line: 138, type: !30)
!86 = !DILocation(line: 129, column: 5, scope: !79)
!87 = !DILocation(line: 129, scope: !79)
!88 = !DILocation(line: 134, column: 5, scope: !79)
!89 = !DILocation(line: 134, scope: !79)
!90 = !DILocation(line: 135, column: 5, scope: !79)
!91 = !DILocation(line: 135, scope: !79)
!92 = !DILocation(line: 136, column: 5, scope: !79)
!93 = !DILocation(line: 136, scope: !79)
!94 = !DILocation(line: 137, column: 5, scope: !79)
!95 = !DILocation(line: 138, column: 9, scope: !79)
!96 = !DILocation(line: 138, scope: !79)
!97 = !DILocation(line: 143, column: 12, scope: !79)
!98 = !DILocation(line: 145, column: 20, scope: !79)
!99 = distinct !DISubprogram(name: "mmio_lookup_register", linkageName: "mmio_lookup_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !100)
!100 = !{!101}
!101 = !DILocalVariable(name: "i", scope: !99, file: !1, line: 154, type: !30)
!102 = !DILocation(line: 153, column: 27, scope: !99)
!103 = !DILocation(line: 154, column: 5, scope: !99)
!104 = !DILocation(line: 154, scope: !99)
!105 = !DILocation(line: 155, column: 5, scope: !99)
!106 = !DILocation(line: 156, column: 11, scope: !99)
!107 = !DILocation(line: 159, column: 5, scope: !99)
!108 = !DILocation(line: 157, column: 43, scope: !99)
!109 = distinct !DISubprogram(name: "mmio_lookup_periph", linkageName: "mmio_lookup_periph", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !110)
!110 = !{!111}
!111 = !DILocalVariable(name: "i", scope: !109, file: !1, line: 164, type: !30)
!112 = !DILocation(line: 163, column: 30, scope: !109)
!113 = !DILocation(line: 164, column: 5, scope: !109)
!114 = !DILocation(line: 164, scope: !109)
!115 = !DILocation(line: 165, column: 5, scope: !109)
!116 = !DILocation(line: 166, column: 11, scope: !109)
!117 = !DILocation(line: 169, column: 5, scope: !109)
!118 = !DILocation(line: 167, column: 46, scope: !109)
!119 = distinct !DISubprogram(name: "mmio_lookup_periph_entry", linkageName: "mmio_lookup_periph_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121}
!121 = !DILocalVariable(name: "i", scope: !119, file: !1, line: 174, type: !30)
!122 = !DILocation(line: 173, column: 30, scope: !119)
!123 = !DILocation(line: 174, column: 5, scope: !119)
!124 = !DILocation(line: 174, scope: !119)
!125 = !DILocation(line: 175, column: 5, scope: !119)
!126 = !DILocation(line: 176, column: 11, scope: !119)
!127 = !DILocation(line: 181, column: 5, scope: !119)
!128 = !DILocation(line: 178, column: 13, scope: !119)
!129 = distinct !DISubprogram(name: "mmio_lookup_bf_field", linkageName: "mmio_lookup_bf_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !130)
!130 = !{!131}
!131 = !DILocalVariable(name: "i", scope: !129, file: !1, line: 187, type: !30)
!132 = !DILocation(line: 186, column: 29, scope: !129)
!133 = !DILocation(line: 187, column: 5, scope: !129)
!134 = !DILocation(line: 187, scope: !129)
!135 = !DILocation(line: 188, column: 5, scope: !129)
!136 = !DILocation(line: 189, column: 11, scope: !129)
!137 = !DILocation(line: 194, column: 5, scope: !129)
!138 = !DILocation(line: 191, column: 13, scope: !129)
!139 = distinct !DISubprogram(name: "mmio_codegen_reg_read", linkageName: "mmio_codegen_reg_read", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !140)
!140 = !{!141, !142, !143, !144, !145, !146}
!141 = !DILocalVariable(name: "addr", scope: !139, file: !1, line: 202, type: !30)
!142 = !DILocalVariable(name: "bf_type", scope: !139, file: !1, line: 203, type: !30)
!143 = !DILocalVariable(name: "packed", scope: !139, file: !1, line: 204, type: !30)
!144 = !DILocalVariable(name: "hi", scope: !139, file: !1, line: 209, type: !30)
!145 = !DILocalVariable(name: "lo", scope: !139, file: !1, line: 210, type: !30)
!146 = !DILocalVariable(name: "raw", scope: !139, file: !1, line: 211, type: !30)
!147 = !DILocation(line: 202, column: 5, scope: !139)
!148 = !DILocation(line: 202, scope: !139)
!149 = !DILocation(line: 203, column: 5, scope: !139)
!150 = !DILocation(line: 203, scope: !139)
!151 = !DILocation(line: 204, column: 5, scope: !139)
!152 = !DILocation(line: 204, scope: !139)
!153 = !DILocation(line: 207, column: 9, scope: !139)
!154 = !DILocation(line: 209, column: 5, scope: !139)
!155 = !DILocation(line: 209, scope: !139)
!156 = !DILocation(line: 210, column: 5, scope: !139)
!157 = !DILocation(line: 210, scope: !139)
!158 = !DILocation(line: 211, column: 5, scope: !139)
!159 = !DILocation(line: 211, scope: !139)
!160 = !DILocation(line: 212, column: 5, scope: !139)
!161 = distinct !DISubprogram(name: "mmio_emit_volatile_load", linkageName: "mmio_emit_volatile_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !162)
!162 = !{!163, !164, !165}
!163 = !DILocalVariable(name: "addr_val", scope: !161, file: !1, line: 290, type: !30)
!164 = !DILocalVariable(name: "ptr", scope: !161, file: !1, line: 291, type: !30)
!165 = !DILocalVariable(name: "load", scope: !161, file: !1, line: 292, type: !30)
!166 = !DILocation(line: 281, column: 5, scope: !167)
!167 = distinct !DISubprogram(name: "mmio_codegen_periph_write", linkageName: "mmio_codegen_periph_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !168)
!168 = !{!169, !170, !171, !172, !173, !174, !175, !176, !177}
!169 = !DILocalVariable(name: "pname", scope: !167, file: !1, line: 265, type: !30)
!170 = !DILocalVariable(name: "ei", scope: !167, file: !1, line: 266, type: !30)
!171 = !DILocalVariable(name: "addr", scope: !167, file: !1, line: 271, type: !30)
!172 = !DILocalVariable(name: "bf_type", scope: !167, file: !1, line: 272, type: !30)
!173 = !DILocalVariable(name: "packed", scope: !167, file: !1, line: 273, type: !30)
!174 = !DILocalVariable(name: "hi", scope: !167, file: !1, line: 278, type: !30)
!175 = !DILocalVariable(name: "lo", scope: !167, file: !1, line: 279, type: !30)
!176 = !DILocalVariable(name: "raw", scope: !167, file: !1, line: 280, type: !30)
!177 = !DILocalVariable(name: "updated", scope: !167, file: !1, line: 281, type: !30)
!178 = !DILocation(line: 290, column: 5, scope: !161)
!179 = !DILocation(line: 290, scope: !161)
!180 = !DILocation(line: 291, column: 5, scope: !161)
!181 = !DILocation(line: 291, scope: !161)
!182 = !DILocation(line: 292, column: 5, scope: !161)
!183 = !DILocation(line: 292, scope: !161)
!184 = !DILocation(line: 294, column: 5, scope: !161)
!185 = distinct !DISubprogram(name: "mmio_emit_extract_bits", linkageName: "mmio_emit_extract_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !186)
!186 = !{!187, !188, !189, !190, !191}
!187 = !DILocalVariable(name: "width", scope: !185, file: !1, line: 305, type: !30)
!188 = !DILocalVariable(name: "mask_val", scope: !185, file: !1, line: 308, type: !30)
!189 = !DILocalVariable(name: "lo_const", scope: !185, file: !1, line: 309, type: !30)
!190 = !DILocalVariable(name: "shifted", scope: !185, file: !1, line: 310, type: !30)
!191 = !DILocalVariable(name: "mask_const", scope: !185, file: !1, line: 311, type: !30)
!192 = !DILocation(line: 300, column: 5, scope: !193)
!193 = distinct !DISubprogram(name: "mmio_emit_volatile_store", linkageName: "mmio_emit_volatile_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195, !196, !197}
!195 = !DILocalVariable(name: "addr_val", scope: !193, file: !1, line: 298, type: !30)
!196 = !DILocalVariable(name: "ptr", scope: !193, file: !1, line: 299, type: !30)
!197 = !DILocalVariable(name: "store", scope: !193, file: !1, line: 300, type: !30)
!198 = !DILocation(line: 305, column: 5, scope: !185)
!199 = !DILocation(line: 305, scope: !185)
!200 = !DILocation(line: 308, column: 5, scope: !185)
!201 = !DILocation(line: 308, scope: !185)
!202 = !DILocation(line: 309, column: 5, scope: !185)
!203 = !DILocation(line: 309, scope: !185)
!204 = !DILocation(line: 310, column: 5, scope: !185)
!205 = !DILocation(line: 310, scope: !185)
!206 = !DILocation(line: 311, column: 5, scope: !185)
!207 = !DILocation(line: 311, scope: !185)
!208 = !DILocation(line: 312, column: 5, scope: !185)
!209 = distinct !DISubprogram(name: "mmio_codegen_reg_write", linkageName: "mmio_codegen_reg_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !210)
!210 = !{!211, !212, !213, !214, !215, !216, !217}
!211 = !DILocalVariable(name: "addr", scope: !209, file: !1, line: 220, type: !30)
!212 = !DILocalVariable(name: "bf_type", scope: !209, file: !1, line: 221, type: !30)
!213 = !DILocalVariable(name: "packed", scope: !209, file: !1, line: 222, type: !30)
!214 = !DILocalVariable(name: "hi", scope: !209, file: !1, line: 227, type: !30)
!215 = !DILocalVariable(name: "lo", scope: !209, file: !1, line: 228, type: !30)
!216 = !DILocalVariable(name: "raw", scope: !209, file: !1, line: 229, type: !30)
!217 = !DILocalVariable(name: "updated", scope: !209, file: !1, line: 230, type: !30)
!218 = !DILocation(line: 220, column: 5, scope: !209)
!219 = !DILocation(line: 220, scope: !209)
!220 = !DILocation(line: 221, column: 5, scope: !209)
!221 = !DILocation(line: 221, scope: !209)
!222 = !DILocation(line: 222, column: 5, scope: !209)
!223 = !DILocation(line: 222, scope: !209)
!224 = !DILocation(line: 225, column: 9, scope: !209)
!225 = !DILocation(line: 227, column: 5, scope: !209)
!226 = !DILocation(line: 227, scope: !209)
!227 = !DILocation(line: 228, column: 5, scope: !209)
!228 = !DILocation(line: 228, scope: !209)
!229 = !DILocation(line: 229, column: 5, scope: !209)
!230 = !DILocation(line: 229, scope: !209)
!231 = !DILocation(line: 230, column: 5, scope: !209)
!232 = !DILocation(line: 230, scope: !209)
!233 = !DILocation(line: 316, column: 5, scope: !56)
!234 = !DILocation(line: 316, scope: !56)
!235 = !DILocation(line: 317, column: 5, scope: !56)
!236 = !DILocation(line: 317, scope: !56)
!237 = !DILocation(line: 318, column: 5, scope: !56)
!238 = !DILocation(line: 318, scope: !56)
!239 = !DILocation(line: 319, column: 5, scope: !56)
!240 = !DILocation(line: 319, scope: !56)
!241 = !DILocation(line: 320, column: 5, scope: !56)
!242 = !DILocation(line: 320, scope: !56)
!243 = !DILocation(line: 321, column: 5, scope: !56)
!244 = !DILocation(line: 321, scope: !56)
!245 = !DILocation(line: 322, column: 5, scope: !56)
!246 = !DILocation(line: 322, scope: !56)
!247 = !DILocation(line: 323, column: 5, scope: !56)
!248 = !DILocation(line: 323, scope: !56)
!249 = !DILocation(line: 324, column: 5, scope: !56)
!250 = !DILocation(line: 324, scope: !56)
!251 = !DILocation(line: 325, column: 5, scope: !56)
!252 = !DILocation(line: 325, scope: !56)
!253 = !DILocation(line: 298, column: 5, scope: !193)
!254 = !DILocation(line: 298, scope: !193)
!255 = !DILocation(line: 299, column: 5, scope: !193)
!256 = !DILocation(line: 299, scope: !193)
!257 = !DILocation(line: 300, scope: !193)
!258 = distinct !DISubprogram(name: "mmio_codegen_reg_write_full", linkageName: "mmio_codegen_reg_write_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !259)
!259 = !{!260}
!260 = !DILocalVariable(name: "addr", scope: !258, file: !1, line: 236, type: !30)
!261 = !DILocation(line: 236, column: 5, scope: !258)
!262 = !DILocation(line: 236, scope: !258)
!263 = distinct !DISubprogram(name: "mmio_codegen_periph_read", linkageName: "mmio_codegen_periph_read", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !264)
!264 = !{!265, !266, !267, !268, !269, !270, !271, !272}
!265 = !DILocalVariable(name: "pname", scope: !263, file: !1, line: 245, type: !30)
!266 = !DILocalVariable(name: "ei", scope: !263, file: !1, line: 246, type: !30)
!267 = !DILocalVariable(name: "addr", scope: !263, file: !1, line: 251, type: !30)
!268 = !DILocalVariable(name: "bf_type", scope: !263, file: !1, line: 252, type: !30)
!269 = !DILocalVariable(name: "packed", scope: !263, file: !1, line: 253, type: !30)
!270 = !DILocalVariable(name: "hi", scope: !263, file: !1, line: 258, type: !30)
!271 = !DILocalVariable(name: "lo", scope: !263, file: !1, line: 259, type: !30)
!272 = !DILocalVariable(name: "raw", scope: !263, file: !1, line: 260, type: !30)
!273 = !DILocation(line: 245, column: 5, scope: !263)
!274 = !DILocation(line: 245, scope: !263)
!275 = !DILocation(line: 246, column: 5, scope: !263)
!276 = !DILocation(line: 246, scope: !263)
!277 = !DILocation(line: 249, column: 9, scope: !263)
!278 = !DILocation(line: 251, column: 5, scope: !263)
!279 = !DILocation(line: 251, scope: !263)
!280 = !DILocation(line: 252, column: 5, scope: !263)
!281 = !DILocation(line: 252, scope: !263)
!282 = !DILocation(line: 253, column: 5, scope: !263)
!283 = !DILocation(line: 253, scope: !263)
!284 = !DILocation(line: 256, column: 9, scope: !263)
!285 = !DILocation(line: 258, column: 5, scope: !263)
!286 = !DILocation(line: 258, scope: !263)
!287 = !DILocation(line: 259, column: 5, scope: !263)
!288 = !DILocation(line: 259, scope: !263)
!289 = !DILocation(line: 260, column: 5, scope: !263)
!290 = !DILocation(line: 260, scope: !263)
!291 = !DILocation(line: 261, column: 5, scope: !263)
!292 = !DILocation(line: 265, column: 5, scope: !167)
!293 = !DILocation(line: 265, scope: !167)
!294 = !DILocation(line: 266, column: 5, scope: !167)
!295 = !DILocation(line: 266, scope: !167)
!296 = !DILocation(line: 269, column: 9, scope: !167)
!297 = !DILocation(line: 271, column: 5, scope: !167)
!298 = !DILocation(line: 271, scope: !167)
!299 = !DILocation(line: 272, column: 5, scope: !167)
!300 = !DILocation(line: 272, scope: !167)
!301 = !DILocation(line: 273, column: 5, scope: !167)
!302 = !DILocation(line: 273, scope: !167)
!303 = !DILocation(line: 276, column: 9, scope: !167)
!304 = !DILocation(line: 278, column: 5, scope: !167)
!305 = !DILocation(line: 278, scope: !167)
!306 = !DILocation(line: 279, column: 5, scope: !167)
!307 = !DILocation(line: 279, scope: !167)
!308 = !DILocation(line: 280, column: 5, scope: !167)
!309 = !DILocation(line: 280, scope: !167)
!310 = !DILocation(line: 281, scope: !167)

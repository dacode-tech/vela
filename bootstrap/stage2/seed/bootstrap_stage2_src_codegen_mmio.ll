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

declare ptr @__vela_string_concat(ptr, ptr)

declare void @println(ptr)

declare void @eprintln(ptr)

declare i1 @str_eq(ptr, ptr)

declare i64 @LLVMConstInt(i64, i64, i64)

declare i64 @LLVMBuildIntToPtr(i64, i64, i64, ptr)

declare i64 @LLVMBuildLoad2(i64, i64, i64, ptr)

declare i64 @LLVMBuildStore(i64, i64, i64)

declare void @LLVMSetVolatile(i64, i64)

declare i64 @LLVMBuildAnd(i64, i64, i64, ptr)

declare i64 @LLVMBuildOr(i64, i64, i64, ptr)

declare i64 @LLVMBuildShl(i64, i64, i64, ptr)

declare i64 @LLVMBuildLShr(i64, i64, i64, ptr)

declare i64 @LLVMBuildNot(i64, i64, ptr)

declare i64 @codegen_target_ty_size(ptr)

define internal void @mmio_ensure_init() !dbg !2 {
entry:
  %g_mmio_inited = load i64, ptr @g_mmio_inited, align 8
  %ne = icmp ne i64 %g_mmio_inited, 0
  %ne.i64 = zext i1 %ne to i64
  %cond = trunc i64 %ne.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret void, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  store i64 1, ptr @g_mmio_inited, align 8, !dbg !6
  %call = call i64 @List.new(), !dbg !7
  store i64 %call, ptr @g_bff_bf, align 8, !dbg !7
  %call1 = call i64 @List.new(), !dbg !8
  store i64 %call1, ptr @g_bff_names, align 8, !dbg !8
  %call2 = call i64 @List.new(), !dbg !9
  store i64 %call2, ptr @g_bff_hi, align 8, !dbg !9
  %call3 = call i64 @List.new(), !dbg !10
  store i64 %call3, ptr @g_bff_lo, align 8, !dbg !10
  %call4 = call i64 @List.new(), !dbg !11
  store i64 %call4, ptr @g_bf_names, align 8, !dbg !11
  %call5 = call i64 @List.new(), !dbg !12
  store i64 %call5, ptr @g_bf_widths, align 8, !dbg !12
  %call6 = call i64 @List.new(), !dbg !13
  store i64 %call6, ptr @g_reg_names, align 8, !dbg !13
  %call7 = call i64 @List.new(), !dbg !14
  store i64 %call7, ptr @g_reg_addrs, align 8, !dbg !14
  %call8 = call i64 @List.new(), !dbg !15
  store i64 %call8, ptr @g_reg_bf_types, align 8, !dbg !15
  %call9 = call i64 @List.new(), !dbg !16
  store i64 %call9, ptr @g_periph_names, align 8, !dbg !16
  %call10 = call i64 @List.new(), !dbg !17
  store i64 %call10, ptr @g_periph_bases, align 8, !dbg !17
  %call11 = call i64 @List.new(), !dbg !18
  store i64 %call11, ptr @g_periph_strides, align 8, !dbg !18
  %call12 = call i64 @List.new(), !dbg !19
  store i64 %call12, ptr @g_pe_periph, align 8, !dbg !19
  %call13 = call i64 @List.new(), !dbg !20
  store i64 %call13, ptr @g_pe_names, align 8, !dbg !20
  %call14 = call i64 @List.new(), !dbg !21
  store i64 %call14, ptr @g_pe_offsets, align 8, !dbg !21
  %call15 = call i64 @List.new(), !dbg !22
  store i64 %call15, ptr @g_pe_bf_types, align 8, !dbg !22
  ret void, !dbg !22
}

declare i64 @List.new()

define void @mmio_register_bitfield(ptr %0) !dbg !23 {
entry:
  %d = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %d, align 8, !dbg !22
  call void @mmio_ensure_init(), !dbg !22
  %d1 = load i64, ptr %d, align 8, !dbg !33
  %call = call i64 @BitfieldDecl.__field_get_name(i64 %d1), !dbg !33
  %name = alloca i64, align 8, !dbg !33
  store i64 %call, ptr %name, align 8, !dbg !33
    #dbg_declare(ptr %name, !25, !DIExpression(), !34)
  %d2 = load i64, ptr %d, align 8, !dbg !35
  %call3 = call i64 @BitfieldDecl.__field_get_backing_type(i64 %d2), !dbg !35
  %btype = alloca i64, align 8, !dbg !35
  store i64 %call3, ptr %btype, align 8, !dbg !35
    #dbg_declare(ptr %btype, !27, !DIExpression(), !36)
  %a.ptr = inttoptr i64 %call3 to ptr, !dbg !37
  %call4 = call i64 @mmio_backing_width(ptr %a.ptr), !dbg !37
  %width = alloca i64, align 8, !dbg !37
  store i64 %call4, ptr %width, align 8, !dbg !37
    #dbg_declare(ptr %width, !28, !DIExpression(), !38)
  %eq = icmp eq i64 %call4, 0, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %cond = trunc i64 %eq.i64 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  ret void, !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  %g_bf_names = load i64, ptr @g_bf_names, align 8, !dbg !39
  %call5 = call i64 @List.push(i64 %g_bf_names, i64 %call), !dbg !39
  %g_bf_widths = load i64, ptr @g_bf_widths, align 8, !dbg !39
  %call6 = call i64 @List.push(i64 %g_bf_widths, i64 %call4), !dbg !39
  %d7 = load i64, ptr %d, align 8, !dbg !40
  %call8 = call i64 @BitfieldDecl.__field_get_fields(i64 %d7), !dbg !40
  %fields = alloca i64, align 8, !dbg !40
  store i64 %call8, ptr %fields, align 8, !dbg !40
    #dbg_declare(ptr %fields, !29, !DIExpression(), !41)
  %call9 = call i64 @List.len(i64 %call8), !dbg !42
  %fcount = alloca i64, align 8, !dbg !42
  store i64 %call9, ptr %fcount, align 8, !dbg !42
    #dbg_declare(ptr %fcount, !30, !DIExpression(), !43)
  %fi = alloca i64, align 8, !dbg !44
  store i64 0, ptr %fi, align 8, !dbg !44
    #dbg_declare(ptr %fi, !31, !DIExpression(), !45)
  br label %while.cond, !dbg !46

while.cond:                                       ; preds = %while.body, %merge
  %fi10 = load i64, ptr %fi, align 8, !dbg !46
  %lt = icmp slt i64 %fi10, %call9, !dbg !46
  %lt.i64 = zext i1 %lt to i64, !dbg !46
  %cond11 = trunc i64 %lt.i64 to i1, !dbg !46
  br i1 %cond11, label %while.body, label %while.end, !dbg !46

while.body:                                       ; preds = %while.cond
  %fi12 = load i64, ptr %fi, align 8, !dbg !47
  %idx = call i64 @List.__index(i64 %call8, i64 %fi12), !dbg !47
  %f = alloca i64, align 8, !dbg !47
  store i64 %idx, ptr %f, align 8, !dbg !47
    #dbg_declare(ptr %f, !32, !DIExpression(), !48)
  %g_bff_bf = load i64, ptr @g_bff_bf, align 8, !dbg !47
  %call13 = call i64 @List.push(i64 %g_bff_bf, i64 %call), !dbg !47
  %g_bff_names = load i64, ptr @g_bff_names, align 8, !dbg !47
  %call14 = call i64 @BitfieldFieldDecl.__field_get_name(i64 %idx), !dbg !47
  %call15 = call i64 @List.push(i64 %g_bff_names, i64 %call14), !dbg !47
  %g_bff_hi = load i64, ptr @g_bff_hi, align 8, !dbg !47
  %call16 = call i64 @BitfieldFieldDecl.__field_get_hi(i64 %idx), !dbg !47
  %call17 = call i64 @List.push(i64 %g_bff_hi, i64 %call16), !dbg !47
  %g_bff_lo = load i64, ptr @g_bff_lo, align 8, !dbg !47
  %call18 = call i64 @BitfieldFieldDecl.__field_get_lo(i64 %idx), !dbg !47
  %call19 = call i64 @List.push(i64 %g_bff_lo, i64 %call18), !dbg !47
  %fi20 = load i64, ptr %fi, align 8, !dbg !49
  %add = add i64 %fi20, 1, !dbg !49
  store i64 %add, ptr %fi, align 8, !dbg !49
  br label %while.cond, !dbg !49

while.end:                                        ; preds = %while.cond
  ret void, !dbg !49
}

declare i64 @BitfieldDecl.__field_get_name(i64)

declare i64 @BitfieldDecl.__field_get_backing_type(i64)

define internal i64 @mmio_backing_width(ptr %0) !dbg !50 {
entry:
  %name = alloca ptr, align 8, !dbg !51
  store ptr %0, ptr %name, align 8, !dbg !51
  %name1 = load ptr, ptr %name, align 8, !dbg !51
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !51
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !51
  %call = call i1 @str_eq(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !51
  %p.nat = zext i1 %call to i64, !dbg !51
  %cond = trunc i64 %p.nat to i1, !dbg !51
  br i1 %cond, label %then, label %else, !dbg !51

then:                                             ; preds = %entry
  ret i64 8, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !64
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !64
  %a.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !64
  %call5 = call i1 @str_eq(ptr %a.ptr4, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr)), !dbg !64
  %p.nat6 = zext i1 %call5 to i64, !dbg !64
  %cond7 = trunc i64 %p.nat6 to i1, !dbg !64
  br i1 %cond7, label %then8, label %else9, !dbg !64

then8:                                            ; preds = %merge
  ret i64 16, !dbg !65

else9:                                            ; preds = %merge
  br label %merge10, !dbg !65

merge10:                                          ; preds = %else9
  %name11 = load ptr, ptr %name, align 8, !dbg !65
  %v.i6412 = ptrtoint ptr %name11 to i64, !dbg !65
  %a.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !65
  %call14 = call i1 @str_eq(ptr %a.ptr13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !65
  %p.nat15 = zext i1 %call14 to i64, !dbg !65
  %cond16 = trunc i64 %p.nat15 to i1, !dbg !65
  br i1 %cond16, label %then17, label %else18, !dbg !65

then17:                                           ; preds = %merge10
  ret i64 32, !dbg !66

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !66

merge19:                                          ; preds = %else18
  %name20 = load ptr, ptr %name, align 8, !dbg !66
  %v.i6421 = ptrtoint ptr %name20 to i64, !dbg !66
  %a.ptr22 = inttoptr i64 %v.i6421 to ptr, !dbg !66
  %call23 = call i1 @str_eq(ptr %a.ptr22, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr)), !dbg !66
  %p.nat24 = zext i1 %call23 to i64, !dbg !66
  %cond25 = trunc i64 %p.nat24 to i1, !dbg !66
  br i1 %cond25, label %then26, label %else27, !dbg !66

then26:                                           ; preds = %merge19
  ret i64 64, !dbg !67

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !67

merge28:                                          ; preds = %else27
  %name29 = load ptr, ptr %name, align 8, !dbg !67
  %v.i6430 = ptrtoint ptr %name29 to i64, !dbg !67
  %a.ptr31 = inttoptr i64 %v.i6430 to ptr, !dbg !67
  %call32 = call i1 @str_eq(ptr %a.ptr31, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !67
  %p.nat33 = zext i1 %call32 to i64, !dbg !67
  %cond34 = trunc i64 %p.nat33 to i1, !dbg !67
  br i1 %cond34, label %then35, label %else36, !dbg !67

then35:                                           ; preds = %merge28
  ret i64 8, !dbg !68

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !68

merge37:                                          ; preds = %else36
  %name38 = load ptr, ptr %name, align 8, !dbg !68
  %v.i6439 = ptrtoint ptr %name38 to i64, !dbg !68
  %a.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !68
  %call41 = call i1 @str_eq(ptr %a.ptr40, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr)), !dbg !68
  %p.nat42 = zext i1 %call41 to i64, !dbg !68
  %cond43 = trunc i64 %p.nat42 to i1, !dbg !68
  br i1 %cond43, label %then44, label %else45, !dbg !68

then44:                                           ; preds = %merge37
  ret i64 16, !dbg !69

else45:                                           ; preds = %merge37
  br label %merge46, !dbg !69

merge46:                                          ; preds = %else45
  %name47 = load ptr, ptr %name, align 8, !dbg !69
  %v.i6448 = ptrtoint ptr %name47 to i64, !dbg !69
  %a.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !69
  %call50 = call i1 @str_eq(ptr %a.ptr49, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !69
  %p.nat51 = zext i1 %call50 to i64, !dbg !69
  %cond52 = trunc i64 %p.nat51 to i1, !dbg !69
  br i1 %cond52, label %then53, label %else54, !dbg !69

then53:                                           ; preds = %merge46
  ret i64 32, !dbg !70

else54:                                           ; preds = %merge46
  br label %merge55, !dbg !70

merge55:                                          ; preds = %else54
  %name56 = load ptr, ptr %name, align 8, !dbg !70
  %v.i6457 = ptrtoint ptr %name56 to i64, !dbg !70
  %a.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !70
  %call59 = call i1 @str_eq(ptr %a.ptr58, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr)), !dbg !70
  %p.nat60 = zext i1 %call59 to i64, !dbg !70
  %cond61 = trunc i64 %p.nat60 to i1, !dbg !70
  br i1 %cond61, label %then62, label %else63, !dbg !70

then62:                                           ; preds = %merge55
  ret i64 64, !dbg !71

else63:                                           ; preds = %merge55
  br label %merge64, !dbg !71

merge64:                                          ; preds = %else63
  ret i64 0, !dbg !72
}

declare i64 @List.push(i64, i64)

declare i64 @BitfieldDecl.__field_get_fields(i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @BitfieldFieldDecl.__field_get_name(i64)

declare i64 @BitfieldFieldDecl.__field_get_hi(i64)

declare i64 @BitfieldFieldDecl.__field_get_lo(i64)

define void @mmio_register_register(ptr %0) !dbg !73 {
entry:
  %d = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %d, align 8, !dbg !49
  call void @mmio_ensure_init(), !dbg !49
  %g_reg_names = load i64, ptr @g_reg_names, align 8, !dbg !49
  %d1 = load i64, ptr %d, align 8, !dbg !49
  %call = call i64 @RegisterDecl.__field_get_name(i64 %d1), !dbg !49
  %call2 = call i64 @List.push(i64 %g_reg_names, i64 %call), !dbg !49
  %g_reg_addrs = load i64, ptr @g_reg_addrs, align 8, !dbg !49
  %d3 = load i64, ptr %d, align 8, !dbg !49
  %call4 = call i64 @RegisterDecl.__field_get_address(i64 %d3), !dbg !49
  %call5 = call i64 @List.push(i64 %g_reg_addrs, i64 %call4), !dbg !49
  %g_reg_bf_types = load i64, ptr @g_reg_bf_types, align 8, !dbg !49
  %d6 = load i64, ptr %d, align 8, !dbg !49
  %call7 = call i64 @RegisterDecl.__field_get_bitfield_type(i64 %d6), !dbg !49
  %call8 = call i64 @List.push(i64 %g_reg_bf_types, i64 %call7), !dbg !49
  %g_reg_count = load i64, ptr @g_reg_count, align 8, !dbg !74
  %add = add i64 %g_reg_count, 1, !dbg !74
  store i64 %add, ptr @g_reg_count, align 8, !dbg !74
  ret void, !dbg !74
}

declare i64 @RegisterDecl.__field_get_name(i64)

declare i64 @RegisterDecl.__field_get_address(i64)

declare i64 @RegisterDecl.__field_get_bitfield_type(i64)

define void @mmio_register_periph(ptr %0) !dbg !75 {
entry:
  %d = alloca ptr, align 8, !dbg !74
  store ptr %0, ptr %d, align 8, !dbg !74
  call void @mmio_ensure_init(), !dbg !74
  %d1 = load i64, ptr %d, align 8, !dbg !82
  %call = call i64 @PeriphDecl.__field_get_name(i64 %d1), !dbg !82
  %pname = alloca i64, align 8, !dbg !82
  store i64 %call, ptr %pname, align 8, !dbg !82
    #dbg_declare(ptr %pname, !77, !DIExpression(), !83)
  %g_periph_names = load i64, ptr @g_periph_names, align 8, !dbg !82
  %call2 = call i64 @List.push(i64 %g_periph_names, i64 %call), !dbg !82
  %g_periph_bases = load i64, ptr @g_periph_bases, align 8, !dbg !82
  %d3 = load i64, ptr %d, align 8, !dbg !82
  %call4 = call i64 @PeriphDecl.__field_get_base_address(i64 %d3), !dbg !82
  %call5 = call i64 @List.push(i64 %g_periph_bases, i64 %call4), !dbg !82
  %g_periph_strides = load i64, ptr @g_periph_strides, align 8, !dbg !82
  %d6 = load i64, ptr %d, align 8, !dbg !82
  %call7 = call i64 @PeriphDecl.__field_get_stride(i64 %d6), !dbg !82
  %call8 = call i64 @List.push(i64 %g_periph_strides, i64 %call7), !dbg !82
  %d9 = load i64, ptr %d, align 8, !dbg !84
  %call10 = call i64 @PeriphDecl.__field_get_entries(i64 %d9), !dbg !84
  %entries = alloca i64, align 8, !dbg !84
  store i64 %call10, ptr %entries, align 8, !dbg !84
    #dbg_declare(ptr %entries, !78, !DIExpression(), !85)
  %call11 = call i64 @List.len(i64 %call10), !dbg !86
  %ecount = alloca i64, align 8, !dbg !86
  store i64 %call11, ptr %ecount, align 8, !dbg !86
    #dbg_declare(ptr %ecount, !79, !DIExpression(), !87)
  %ei = alloca i64, align 8, !dbg !88
  store i64 0, ptr %ei, align 8, !dbg !88
    #dbg_declare(ptr %ei, !80, !DIExpression(), !89)
  br label %while.cond, !dbg !90

while.cond:                                       ; preds = %while.body, %entry
  %ei12 = load i64, ptr %ei, align 8, !dbg !90
  %lt = icmp slt i64 %ei12, %call11, !dbg !90
  %lt.i64 = zext i1 %lt to i64, !dbg !90
  %cond = trunc i64 %lt.i64 to i1, !dbg !90
  br i1 %cond, label %while.body, label %while.end, !dbg !90

while.body:                                       ; preds = %while.cond
  %ei13 = load i64, ptr %ei, align 8, !dbg !91
  %idx = call i64 @List.__index(i64 %call10, i64 %ei13), !dbg !91
  %e = alloca i64, align 8, !dbg !91
  store i64 %idx, ptr %e, align 8, !dbg !91
    #dbg_declare(ptr %e, !81, !DIExpression(), !92)
  %g_pe_periph = load i64, ptr @g_pe_periph, align 8, !dbg !91
  %call14 = call i64 @List.push(i64 %g_pe_periph, i64 %call), !dbg !91
  %g_pe_names = load i64, ptr @g_pe_names, align 8, !dbg !91
  %call15 = call i64 @PeriphRegEntry.__field_get_name(i64 %idx), !dbg !91
  %call16 = call i64 @List.push(i64 %g_pe_names, i64 %call15), !dbg !91
  %g_pe_offsets = load i64, ptr @g_pe_offsets, align 8, !dbg !91
  %call17 = call i64 @PeriphRegEntry.__field_get_offset(i64 %idx), !dbg !91
  %call18 = call i64 @List.push(i64 %g_pe_offsets, i64 %call17), !dbg !91
  %g_pe_bf_types = load i64, ptr @g_pe_bf_types, align 8, !dbg !91
  %call19 = call i64 @PeriphRegEntry.__field_get_bitfield_type(i64 %idx), !dbg !91
  %call20 = call i64 @List.push(i64 %g_pe_bf_types, i64 %call19), !dbg !91
  %ei21 = load i64, ptr %ei, align 8, !dbg !93
  %add = add i64 %ei21, 1, !dbg !93
  store i64 %add, ptr %ei, align 8, !dbg !93
  br label %while.cond, !dbg !93

while.end:                                        ; preds = %while.cond
  %g_periph_count = load i64, ptr @g_periph_count, align 8, !dbg !94
  %add22 = add i64 %g_periph_count, 1, !dbg !94
  store i64 %add22, ptr @g_periph_count, align 8, !dbg !94
  ret void, !dbg !94
}

declare i64 @PeriphDecl.__field_get_name(i64)

declare i64 @PeriphDecl.__field_get_base_address(i64)

declare i64 @PeriphDecl.__field_get_stride(i64)

declare i64 @PeriphDecl.__field_get_entries(i64)

declare i64 @PeriphRegEntry.__field_get_name(i64)

declare i64 @PeriphRegEntry.__field_get_offset(i64)

declare i64 @PeriphRegEntry.__field_get_bitfield_type(i64)

define i64 @mmio_lookup_register(ptr %0) !dbg !95 {
entry:
  %name = alloca ptr, align 8, !dbg !94
  store ptr %0, ptr %name, align 8, !dbg !94
  %g_reg_count = load i64, ptr @g_reg_count, align 8, !dbg !94
  %eq = icmp eq i64 %g_reg_count, 0, !dbg !94
  %eq.i64 = zext i1 %eq to i64, !dbg !94
  %cond = trunc i64 %eq.i64 to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

then:                                             ; preds = %entry
  ret i64 -1, !dbg !98

else:                                             ; preds = %entry
  br label %merge, !dbg !98

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !99
  %g_reg_count1 = load i64, ptr @g_reg_count, align 8, !dbg !99
  store i64 %g_reg_count1, ptr %i, align 8, !dbg !99
    #dbg_declare(ptr %i, !97, !DIExpression(), !100)
  br label %while.cond, !dbg !101

while.cond:                                       ; preds = %merge11, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !101
  %gt = icmp sgt i64 %i2, 0, !dbg !101
  %gt.i64 = zext i1 %gt to i64, !dbg !101
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !101
  br i1 %cond3, label %while.body, label %while.end, !dbg !101

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !102
  %sub = sub i64 %i4, 1, !dbg !102
  store i64 %sub, ptr %i, align 8, !dbg !102
  %g_reg_names = load i64, ptr @g_reg_names, align 8, !dbg !102
  %i5 = load i64, ptr %i, align 8, !dbg !102
  %idx = call i64 @List.__index(i64 %g_reg_names, i64 %i5), !dbg !102
  %name6 = load ptr, ptr %name, align 8, !dbg !102
  %v.i64 = ptrtoint ptr %name6 to i64, !dbg !102
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !102
  %a.ptr7 = inttoptr i64 %v.i64 to ptr, !dbg !102
  %call = call i1 @str_eq(ptr %a.ptr, ptr %a.ptr7), !dbg !102
  %p.nat = zext i1 %call to i64, !dbg !102
  %cond8 = trunc i64 %p.nat to i1, !dbg !102
  br i1 %cond8, label %then9, label %else10, !dbg !102

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !103

then9:                                            ; preds = %while.body
  %i12 = load i64, ptr %i, align 8, !dbg !104
  ret i64 %i12, !dbg !104

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !104

merge11:                                          ; preds = %else10
  br label %while.cond, !dbg !104
}

define i64 @mmio_lookup_periph(ptr %0) !dbg !105 {
entry:
  %name = alloca ptr, align 8, !dbg !103
  store ptr %0, ptr %name, align 8, !dbg !103
  %g_periph_count = load i64, ptr @g_periph_count, align 8, !dbg !103
  %eq = icmp eq i64 %g_periph_count, 0, !dbg !103
  %eq.i64 = zext i1 %eq to i64, !dbg !103
  %cond = trunc i64 %eq.i64 to i1, !dbg !103
  br i1 %cond, label %then, label %else, !dbg !103

then:                                             ; preds = %entry
  ret i64 -1, !dbg !108

else:                                             ; preds = %entry
  br label %merge, !dbg !108

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !109
  %g_periph_count1 = load i64, ptr @g_periph_count, align 8, !dbg !109
  store i64 %g_periph_count1, ptr %i, align 8, !dbg !109
    #dbg_declare(ptr %i, !107, !DIExpression(), !110)
  br label %while.cond, !dbg !111

while.cond:                                       ; preds = %merge11, %merge
  %i2 = load i64, ptr %i, align 8, !dbg !111
  %gt = icmp sgt i64 %i2, 0, !dbg !111
  %gt.i64 = zext i1 %gt to i64, !dbg !111
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !111
  br i1 %cond3, label %while.body, label %while.end, !dbg !111

while.body:                                       ; preds = %while.cond
  %i4 = load i64, ptr %i, align 8, !dbg !112
  %sub = sub i64 %i4, 1, !dbg !112
  store i64 %sub, ptr %i, align 8, !dbg !112
  %g_periph_names = load i64, ptr @g_periph_names, align 8, !dbg !112
  %i5 = load i64, ptr %i, align 8, !dbg !112
  %idx = call i64 @List.__index(i64 %g_periph_names, i64 %i5), !dbg !112
  %name6 = load ptr, ptr %name, align 8, !dbg !112
  %v.i64 = ptrtoint ptr %name6 to i64, !dbg !112
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !112
  %a.ptr7 = inttoptr i64 %v.i64 to ptr, !dbg !112
  %call = call i1 @str_eq(ptr %a.ptr, ptr %a.ptr7), !dbg !112
  %p.nat = zext i1 %call to i64, !dbg !112
  %cond8 = trunc i64 %p.nat to i1, !dbg !112
  br i1 %cond8, label %then9, label %else10, !dbg !112

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !113

then9:                                            ; preds = %while.body
  %i12 = load i64, ptr %i, align 8, !dbg !114
  ret i64 %i12, !dbg !114

else10:                                           ; preds = %while.body
  br label %merge11, !dbg !114

merge11:                                          ; preds = %else10
  br label %while.cond, !dbg !114
}

define internal i64 @mmio_lookup_periph_entry(ptr %0, ptr %1) !dbg !115 {
entry:
  %periph_name = alloca ptr, align 8, !dbg !113
  store ptr %0, ptr %periph_name, align 8, !dbg !113
  %entry_name = alloca ptr, align 8, !dbg !113
  store ptr %1, ptr %entry_name, align 8, !dbg !113
  %g_periph_count = load i64, ptr @g_periph_count, align 8, !dbg !113
  %eq = icmp eq i64 %g_periph_count, 0, !dbg !113
  %eq.i64 = zext i1 %eq to i64, !dbg !113
  %cond = trunc i64 %eq.i64 to i1, !dbg !113
  br i1 %cond, label %then, label %else, !dbg !113

then:                                             ; preds = %entry
  ret i64 -1, !dbg !118

else:                                             ; preds = %entry
  br label %merge, !dbg !118

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !119
  %g_pe_names = load i64, ptr @g_pe_names, align 8, !dbg !119
  %call = call i64 @List.len(i64 %g_pe_names), !dbg !119
  store i64 %call, ptr %i, align 8, !dbg !119
    #dbg_declare(ptr %i, !117, !DIExpression(), !120)
  br label %while.cond, !dbg !121

while.cond:                                       ; preds = %merge20, %merge
  %i1 = load i64, ptr %i, align 8, !dbg !121
  %gt = icmp sgt i64 %i1, 0, !dbg !121
  %gt.i64 = zext i1 %gt to i64, !dbg !121
  %cond2 = trunc i64 %gt.i64 to i1, !dbg !121
  br i1 %cond2, label %while.body, label %while.end, !dbg !121

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !122
  %sub = sub i64 %i3, 1, !dbg !122
  store i64 %sub, ptr %i, align 8, !dbg !122
  %g_pe_periph = load i64, ptr @g_pe_periph, align 8, !dbg !122
  %i4 = load i64, ptr %i, align 8, !dbg !122
  %idx = call i64 @List.__index(i64 %g_pe_periph, i64 %i4), !dbg !122
  %periph_name5 = load ptr, ptr %periph_name, align 8, !dbg !122
  %v.i64 = ptrtoint ptr %periph_name5 to i64, !dbg !122
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !122
  %a.ptr6 = inttoptr i64 %v.i64 to ptr, !dbg !122
  %call7 = call i1 @str_eq(ptr %a.ptr, ptr %a.ptr6), !dbg !122
  %p.nat = zext i1 %call7 to i64, !dbg !122
  %and.l = trunc i64 %p.nat to i1, !dbg !122
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !122

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !123

and.rhs:                                          ; preds = %while.body
  %g_pe_names8 = load i64, ptr @g_pe_names, align 8, !dbg !122
  %i9 = load i64, ptr %i, align 8, !dbg !122
  %idx10 = call i64 @List.__index(i64 %g_pe_names8, i64 %i9), !dbg !122
  %entry_name11 = load ptr, ptr %entry_name, align 8, !dbg !122
  %v.i6412 = ptrtoint ptr %entry_name11 to i64, !dbg !122
  %a.ptr13 = inttoptr i64 %idx10 to ptr, !dbg !122
  %a.ptr14 = inttoptr i64 %v.i6412 to ptr, !dbg !122
  %call15 = call i1 @str_eq(ptr %a.ptr13, ptr %a.ptr14), !dbg !122
  %p.nat16 = zext i1 %call15 to i64, !dbg !122
  %and.r = trunc i64 %p.nat16 to i1, !dbg !122
  br label %and.merge, !dbg !122

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %p.nat16, %and.rhs ], !dbg !122
  %cond17 = trunc i64 %and to i1, !dbg !122
  br i1 %cond17, label %then18, label %else19, !dbg !122

then18:                                           ; preds = %and.merge
  %i21 = load i64, ptr %i, align 8, !dbg !124
  ret i64 %i21, !dbg !124

else19:                                           ; preds = %and.merge
  br label %merge20, !dbg !124

merge20:                                          ; preds = %else19
  br label %while.cond, !dbg !124
}

define internal i64 @mmio_lookup_bf_field(ptr %0, ptr %1) !dbg !125 {
entry:
  %bf_type = alloca ptr, align 8, !dbg !123
  store ptr %0, ptr %bf_type, align 8, !dbg !123
  %field_name = alloca ptr, align 8, !dbg !123
  store ptr %1, ptr %field_name, align 8, !dbg !123
  %g_mmio_inited = load i64, ptr @g_mmio_inited, align 8, !dbg !123
  %eq = icmp eq i64 %g_mmio_inited, 0, !dbg !123
  %eq.i64 = zext i1 %eq to i64, !dbg !123
  %cond = trunc i64 %eq.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  ret i64 -1, !dbg !128

else:                                             ; preds = %entry
  br label %merge, !dbg !128

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !129
  %g_bff_names = load i64, ptr @g_bff_names, align 8, !dbg !129
  %call = call i64 @List.len(i64 %g_bff_names), !dbg !129
  store i64 %call, ptr %i, align 8, !dbg !129
    #dbg_declare(ptr %i, !127, !DIExpression(), !130)
  br label %while.cond, !dbg !131

while.cond:                                       ; preds = %merge20, %merge
  %i1 = load i64, ptr %i, align 8, !dbg !131
  %gt = icmp sgt i64 %i1, 0, !dbg !131
  %gt.i64 = zext i1 %gt to i64, !dbg !131
  %cond2 = trunc i64 %gt.i64 to i1, !dbg !131
  br i1 %cond2, label %while.body, label %while.end, !dbg !131

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !132
  %sub = sub i64 %i3, 1, !dbg !132
  store i64 %sub, ptr %i, align 8, !dbg !132
  %g_bff_bf = load i64, ptr @g_bff_bf, align 8, !dbg !132
  %i4 = load i64, ptr %i, align 8, !dbg !132
  %idx = call i64 @List.__index(i64 %g_bff_bf, i64 %i4), !dbg !132
  %bf_type5 = load ptr, ptr %bf_type, align 8, !dbg !132
  %v.i64 = ptrtoint ptr %bf_type5 to i64, !dbg !132
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !132
  %a.ptr6 = inttoptr i64 %v.i64 to ptr, !dbg !132
  %call7 = call i1 @str_eq(ptr %a.ptr, ptr %a.ptr6), !dbg !132
  %p.nat = zext i1 %call7 to i64, !dbg !132
  %and.l = trunc i64 %p.nat to i1, !dbg !132
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !132

while.end:                                        ; preds = %while.cond
  ret i64 -1, !dbg !133

and.rhs:                                          ; preds = %while.body
  %g_bff_names8 = load i64, ptr @g_bff_names, align 8, !dbg !132
  %i9 = load i64, ptr %i, align 8, !dbg !132
  %idx10 = call i64 @List.__index(i64 %g_bff_names8, i64 %i9), !dbg !132
  %field_name11 = load ptr, ptr %field_name, align 8, !dbg !132
  %v.i6412 = ptrtoint ptr %field_name11 to i64, !dbg !132
  %a.ptr13 = inttoptr i64 %idx10 to ptr, !dbg !132
  %a.ptr14 = inttoptr i64 %v.i6412 to ptr, !dbg !132
  %call15 = call i1 @str_eq(ptr %a.ptr13, ptr %a.ptr14), !dbg !132
  %p.nat16 = zext i1 %call15 to i64, !dbg !132
  %and.r = trunc i64 %p.nat16 to i1, !dbg !132
  br label %and.merge, !dbg !132

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %p.nat16, %and.rhs ], !dbg !132
  %cond17 = trunc i64 %and to i1, !dbg !132
  br i1 %cond17, label %then18, label %else19, !dbg !132

then18:                                           ; preds = %and.merge
  %g_bff_hi = load i64, ptr @g_bff_hi, align 8, !dbg !134
  %i21 = load i64, ptr %i, align 8, !dbg !134
  %idx22 = call i64 @List.__index(i64 %g_bff_hi, i64 %i21), !dbg !134
  %mul = mul i64 %idx22, 256, !dbg !134
  %g_bff_lo = load i64, ptr @g_bff_lo, align 8, !dbg !134
  %i23 = load i64, ptr %i, align 8, !dbg !134
  %idx24 = call i64 @List.__index(i64 %g_bff_lo, i64 %i23), !dbg !134
  %add = add i64 %mul, %idx24, !dbg !134
  ret i64 %add, !dbg !134

else19:                                           ; preds = %and.merge
  br label %merge20, !dbg !134

merge20:                                          ; preds = %else19
  br label %while.cond, !dbg !134
}

define i64 @mmio_codegen_reg_read(ptr %0, i64 %1, ptr %2) !dbg !135 {
entry:
  %ctx = alloca ptr, align 8, !dbg !133
  store ptr %0, ptr %ctx, align 8, !dbg !133
  %reg_idx = alloca i64, align 8, !dbg !133
  store i64 %1, ptr %reg_idx, align 8, !dbg !133
  %field_name = alloca ptr, align 8, !dbg !133
  store ptr %2, ptr %field_name, align 8, !dbg !133
  %g_reg_addrs = load i64, ptr @g_reg_addrs, align 8, !dbg !143
  %reg_idx1 = load i64, ptr %reg_idx, align 8, !dbg !143
  %idx = call i64 @List.__index(i64 %g_reg_addrs, i64 %reg_idx1), !dbg !143
  %addr = alloca i64, align 8, !dbg !143
  store i64 %idx, ptr %addr, align 8, !dbg !143
    #dbg_declare(ptr %addr, !137, !DIExpression(), !144)
  %g_reg_bf_types = load i64, ptr @g_reg_bf_types, align 8, !dbg !145
  %reg_idx2 = load i64, ptr %reg_idx, align 8, !dbg !145
  %idx3 = call i64 @List.__index(i64 %g_reg_bf_types, i64 %reg_idx2), !dbg !145
  %bf_type = alloca i64, align 8, !dbg !145
  store i64 %idx3, ptr %bf_type, align 8, !dbg !145
    #dbg_declare(ptr %bf_type, !138, !DIExpression(), !146)
  %field_name4 = load ptr, ptr %field_name, align 8, !dbg !147
  %v.i64 = ptrtoint ptr %field_name4 to i64, !dbg !147
  %a.ptr = inttoptr i64 %idx3 to ptr, !dbg !147
  %a.ptr5 = inttoptr i64 %v.i64 to ptr, !dbg !147
  %call = call i64 @mmio_lookup_bf_field(ptr %a.ptr, ptr %a.ptr5), !dbg !147
  %packed = alloca i64, align 8, !dbg !147
  store i64 %call, ptr %packed, align 8, !dbg !147
    #dbg_declare(ptr %packed, !139, !DIExpression(), !148)
  %eq = icmp eq i64 %call, -1, !dbg !147
  %eq.i64 = zext i1 %eq to i64, !dbg !147
  %cond = trunc i64 %eq.i64 to i1, !dbg !147
  br i1 %cond, label %then, label %else, !dbg !147

then:                                             ; preds = %entry
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !147
  %field_name7 = load ptr, ptr %field_name, align 8, !dbg !147
  %v.i648 = ptrtoint ptr %field_name7 to i64, !dbg !147
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !147
  %call10 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), ptr %a.ptr9), !dbg !147
  %r.nat = ptrtoint ptr %call10 to i64, !dbg !147
  %call11 = call i64 @CodegenCtx.error(i64 %ctx6, i64 %r.nat), !dbg !147
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !149
  %a.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !149
  %call14 = call i64 @codegen_target_ty_size(ptr %a.ptr13), !dbg !149
  %call15 = call i64 @LLVMConstInt(i64 %call14, i64 0, i64 0), !dbg !149
  ret i64 %call15, !dbg !149

else:                                             ; preds = %entry
  br label %merge, !dbg !149

merge:                                            ; preds = %else
  %div = sdiv i64 %call, 256, !dbg !150
  %hi = alloca i64, align 8, !dbg !150
  store i64 %div, ptr %hi, align 8, !dbg !150
    #dbg_declare(ptr %hi, !140, !DIExpression(), !151)
  %rem = srem i64 %call, 256, !dbg !152
  %lo = alloca i64, align 8, !dbg !152
  store i64 %rem, ptr %lo, align 8, !dbg !152
    #dbg_declare(ptr %lo, !141, !DIExpression(), !153)
  %ctx16 = load i64, ptr %ctx, align 8, !dbg !154
  %a.ptr17 = inttoptr i64 %ctx16 to ptr, !dbg !154
  %call18 = call i64 @mmio_emit_volatile_load(ptr %a.ptr17, i64 %idx), !dbg !154
  %raw = alloca i64, align 8, !dbg !154
  store i64 %call18, ptr %raw, align 8, !dbg !154
    #dbg_declare(ptr %raw, !142, !DIExpression(), !155)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !156
  %a.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !156
  %call21 = call i64 @mmio_emit_extract_bits(ptr %a.ptr20, i64 %call18, i64 %div, i64 %rem), !dbg !156
  ret i64 %call21, !dbg !156
}

declare i64 @CodegenCtx.error(i64, i64)

define internal i64 @mmio_emit_volatile_load(ptr %0, i64 %1) !dbg !157 {
entry:
  %ctx = alloca ptr, align 8, !dbg !162
  store ptr %0, ptr %ctx, align 8, !dbg !162
  %addr = alloca i64, align 8, !dbg !162
  store i64 %1, ptr %addr, align 8, !dbg !162
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !174
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !174
  %call = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !174
  %addr2 = load i64, ptr %addr, align 8, !dbg !174
  %call3 = call i64 @LLVMConstInt(i64 %call, i64 %addr2, i64 0), !dbg !174
  %addr_val = alloca i64, align 8, !dbg !174
  store i64 %call3, ptr %addr_val, align 8, !dbg !174
    #dbg_declare(ptr %addr_val, !159, !DIExpression(), !175)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !176
  %xm.ptr = inttoptr i64 %ctx4 to ptr, !dbg !176
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !176
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !176
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !176
  %fget7 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr6), !dbg !176
  %call8 = call i64 @LLVMBuildIntToPtr(i64 %fget, i64 %call3, i64 %fget7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr)), !dbg !176
  %ptr = alloca i64, align 8, !dbg !176
  store i64 %call8, ptr %ptr, align 8, !dbg !176
    #dbg_declare(ptr %ptr, !160, !DIExpression(), !177)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !178
  %xm.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !178
  %fget11 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr10), !dbg !178
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !178
  %a.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !178
  %call14 = call i64 @codegen_target_ty_size(ptr %a.ptr13), !dbg !178
  %call15 = call i64 @LLVMBuildLoad2(i64 %fget11, i64 %call14, i64 %call8, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr)), !dbg !178
  %load = alloca i64, align 8, !dbg !178
  store i64 %call15, ptr %load, align 8, !dbg !178
    #dbg_declare(ptr %load, !161, !DIExpression(), !179)
  call void @LLVMSetVolatile(i64 %call15, i64 1), !dbg !178
  ret i64 %call15, !dbg !180
}

define internal i64 @mmio_emit_extract_bits(ptr %0, i64 %1, i64 %2, i64 %3) !dbg !181 {
entry:
  %ctx = alloca ptr, align 8, !dbg !188
  store ptr %0, ptr %ctx, align 8, !dbg !188
  %raw = alloca i64, align 8, !dbg !188
  store i64 %1, ptr %raw, align 8, !dbg !188
  %hi = alloca i64, align 8, !dbg !188
  store i64 %2, ptr %hi, align 8, !dbg !188
  %lo = alloca i64, align 8, !dbg !188
  store i64 %3, ptr %lo, align 8, !dbg !188
  %hi1 = load i64, ptr %hi, align 8, !dbg !194
  %lo2 = load i64, ptr %lo, align 8, !dbg !194
  %sub = sub i64 %hi1, %lo2, !dbg !194
  %add = add i64 %sub, 1, !dbg !194
  %width = alloca i64, align 8, !dbg !194
  store i64 %add, ptr %width, align 8, !dbg !194
    #dbg_declare(ptr %width, !183, !DIExpression(), !195)
  %shl = shl i64 1, %add, !dbg !196
  %sub3 = sub i64 %shl, 1, !dbg !196
  %mask_val = alloca i64, align 8, !dbg !196
  store i64 %sub3, ptr %mask_val, align 8, !dbg !196
    #dbg_declare(ptr %mask_val, !184, !DIExpression(), !197)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !198
  %a.ptr = inttoptr i64 %ctx4 to ptr, !dbg !198
  %call = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !198
  %lo5 = load i64, ptr %lo, align 8, !dbg !198
  %call6 = call i64 @LLVMConstInt(i64 %call, i64 %lo5, i64 0), !dbg !198
  %lo_const = alloca i64, align 8, !dbg !198
  store i64 %call6, ptr %lo_const, align 8, !dbg !198
    #dbg_declare(ptr %lo_const, !185, !DIExpression(), !199)
  %ctx7 = load i64, ptr %ctx, align 8, !dbg !200
  %xm.ptr = inttoptr i64 %ctx7 to ptr, !dbg !200
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !200
  %raw8 = load i64, ptr %raw, align 8, !dbg !200
  %call9 = call i64 @LLVMBuildLShr(i64 %fget, i64 %raw8, i64 %call6, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr)), !dbg !200
  %shifted = alloca i64, align 8, !dbg !200
  store i64 %call9, ptr %shifted, align 8, !dbg !200
    #dbg_declare(ptr %shifted, !186, !DIExpression(), !201)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !202
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !202
  %call12 = call i64 @codegen_target_ty_size(ptr %a.ptr11), !dbg !202
  %call13 = call i64 @LLVMConstInt(i64 %call12, i64 %sub3, i64 0), !dbg !202
  %mask_const = alloca i64, align 8, !dbg !202
  store i64 %call13, ptr %mask_const, align 8, !dbg !202
    #dbg_declare(ptr %mask_const, !187, !DIExpression(), !203)
  %ctx14 = load i64, ptr %ctx, align 8, !dbg !204
  %xm.ptr15 = inttoptr i64 %ctx14 to ptr, !dbg !204
  %fget16 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr15), !dbg !204
  %call17 = call i64 @LLVMBuildAnd(i64 %fget16, i64 %call9, i64 %call13, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !204
  ret i64 %call17, !dbg !204
}

define void @mmio_codegen_reg_write(ptr %0, i64 %1, ptr %2, i64 %3) !dbg !205 {
entry:
  %ctx = alloca ptr, align 8, !dbg !156
  store ptr %0, ptr %ctx, align 8, !dbg !156
  %reg_idx = alloca i64, align 8, !dbg !156
  store i64 %1, ptr %reg_idx, align 8, !dbg !156
  %field_name = alloca ptr, align 8, !dbg !156
  store ptr %2, ptr %field_name, align 8, !dbg !156
  %val = alloca i64, align 8, !dbg !156
  store i64 %3, ptr %val, align 8, !dbg !156
  %g_reg_addrs = load i64, ptr @g_reg_addrs, align 8, !dbg !214
  %reg_idx1 = load i64, ptr %reg_idx, align 8, !dbg !214
  %idx = call i64 @List.__index(i64 %g_reg_addrs, i64 %reg_idx1), !dbg !214
  %addr = alloca i64, align 8, !dbg !214
  store i64 %idx, ptr %addr, align 8, !dbg !214
    #dbg_declare(ptr %addr, !207, !DIExpression(), !215)
  %g_reg_bf_types = load i64, ptr @g_reg_bf_types, align 8, !dbg !216
  %reg_idx2 = load i64, ptr %reg_idx, align 8, !dbg !216
  %idx3 = call i64 @List.__index(i64 %g_reg_bf_types, i64 %reg_idx2), !dbg !216
  %bf_type = alloca i64, align 8, !dbg !216
  store i64 %idx3, ptr %bf_type, align 8, !dbg !216
    #dbg_declare(ptr %bf_type, !208, !DIExpression(), !217)
  %field_name4 = load ptr, ptr %field_name, align 8, !dbg !218
  %v.i64 = ptrtoint ptr %field_name4 to i64, !dbg !218
  %a.ptr = inttoptr i64 %idx3 to ptr, !dbg !218
  %a.ptr5 = inttoptr i64 %v.i64 to ptr, !dbg !218
  %call = call i64 @mmio_lookup_bf_field(ptr %a.ptr, ptr %a.ptr5), !dbg !218
  %packed = alloca i64, align 8, !dbg !218
  store i64 %call, ptr %packed, align 8, !dbg !218
    #dbg_declare(ptr %packed, !209, !DIExpression(), !219)
  %eq = icmp eq i64 %call, -1, !dbg !218
  %eq.i64 = zext i1 %eq to i64, !dbg !218
  %cond = trunc i64 %eq.i64 to i1, !dbg !218
  br i1 %cond, label %then, label %else, !dbg !218

then:                                             ; preds = %entry
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !218
  %field_name7 = load ptr, ptr %field_name, align 8, !dbg !218
  %v.i648 = ptrtoint ptr %field_name7 to i64, !dbg !218
  %a.ptr9 = inttoptr i64 %v.i648 to ptr, !dbg !218
  %call10 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), ptr %a.ptr9), !dbg !218
  %r.nat = ptrtoint ptr %call10 to i64, !dbg !218
  %call11 = call i64 @CodegenCtx.error(i64 %ctx6, i64 %r.nat), !dbg !218
  ret void, !dbg !220

else:                                             ; preds = %entry
  br label %merge, !dbg !220

merge:                                            ; preds = %else
  %div = sdiv i64 %call, 256, !dbg !221
  %hi = alloca i64, align 8, !dbg !221
  store i64 %div, ptr %hi, align 8, !dbg !221
    #dbg_declare(ptr %hi, !210, !DIExpression(), !222)
  %rem = srem i64 %call, 256, !dbg !223
  %lo = alloca i64, align 8, !dbg !223
  store i64 %rem, ptr %lo, align 8, !dbg !223
    #dbg_declare(ptr %lo, !211, !DIExpression(), !224)
  %ctx12 = load i64, ptr %ctx, align 8, !dbg !225
  %a.ptr13 = inttoptr i64 %ctx12 to ptr, !dbg !225
  %call14 = call i64 @mmio_emit_volatile_load(ptr %a.ptr13, i64 %idx), !dbg !225
  %raw = alloca i64, align 8, !dbg !225
  store i64 %call14, ptr %raw, align 8, !dbg !225
    #dbg_declare(ptr %raw, !212, !DIExpression(), !226)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !227
  %val16 = load i64, ptr %val, align 8, !dbg !227
  %a.ptr17 = inttoptr i64 %ctx15 to ptr, !dbg !227
  %call18 = call i64 @mmio_emit_insert_bits(ptr %a.ptr17, i64 %call14, i64 %val16, i64 %div, i64 %rem), !dbg !227
  %updated = alloca i64, align 8, !dbg !227
  store i64 %call18, ptr %updated, align 8, !dbg !227
    #dbg_declare(ptr %updated, !213, !DIExpression(), !228)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !227
  %a.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !227
  call void @mmio_emit_volatile_store(ptr %a.ptr20, i64 %idx, i64 %call18), !dbg !227
  ret void, !dbg !227
}

define internal i64 @mmio_emit_insert_bits(ptr %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !52 {
entry:
  %ctx = alloca ptr, align 8, !dbg !204
  store ptr %0, ptr %ctx, align 8, !dbg !204
  %raw = alloca i64, align 8, !dbg !204
  store i64 %1, ptr %raw, align 8, !dbg !204
  %val = alloca i64, align 8, !dbg !204
  store i64 %2, ptr %val, align 8, !dbg !204
  %hi = alloca i64, align 8, !dbg !204
  store i64 %3, ptr %hi, align 8, !dbg !204
  %lo = alloca i64, align 8, !dbg !204
  store i64 %4, ptr %lo, align 8, !dbg !204
  %hi1 = load i64, ptr %hi, align 8, !dbg !229
  %lo2 = load i64, ptr %lo, align 8, !dbg !229
  %sub = sub i64 %hi1, %lo2, !dbg !229
  %add = add i64 %sub, 1, !dbg !229
  %width = alloca i64, align 8, !dbg !229
  store i64 %add, ptr %width, align 8, !dbg !229
    #dbg_declare(ptr %width, !54, !DIExpression(), !230)
  %shl = shl i64 1, %add, !dbg !231
  %sub3 = sub i64 %shl, 1, !dbg !231
  %mask_val = alloca i64, align 8, !dbg !231
  store i64 %sub3, ptr %mask_val, align 8, !dbg !231
    #dbg_declare(ptr %mask_val, !55, !DIExpression(), !232)
  %lo4 = load i64, ptr %lo, align 8, !dbg !233
  %shl5 = shl i64 %sub3, %lo4, !dbg !233
  %shifted_mask = alloca i64, align 8, !dbg !233
  store i64 %shl5, ptr %shifted_mask, align 8, !dbg !233
    #dbg_declare(ptr %shifted_mask, !56, !DIExpression(), !234)
  %ctx6 = load i64, ptr %ctx, align 8, !dbg !235
  %a.ptr = inttoptr i64 %ctx6 to ptr, !dbg !235
  %call = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !235
  %call7 = call i64 @LLVMConstInt(i64 %call, i64 %shl5, i64 0), !dbg !235
  %clear_mask = alloca i64, align 8, !dbg !235
  store i64 %call7, ptr %clear_mask, align 8, !dbg !235
    #dbg_declare(ptr %clear_mask, !57, !DIExpression(), !236)
  %ctx8 = load i64, ptr %ctx, align 8, !dbg !237
  %xm.ptr = inttoptr i64 %ctx8 to ptr, !dbg !237
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !237
  %call9 = call i64 @LLVMBuildNot(i64 %fget, i64 %call7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !237
  %inv_mask = alloca i64, align 8, !dbg !237
  store i64 %call9, ptr %inv_mask, align 8, !dbg !237
    #dbg_declare(ptr %inv_mask, !58, !DIExpression(), !238)
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !239
  %xm.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !239
  %fget12 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr11), !dbg !239
  %raw13 = load i64, ptr %raw, align 8, !dbg !239
  %call14 = call i64 @LLVMBuildAnd(i64 %fget12, i64 %raw13, i64 %call9, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !239
  %cleared = alloca i64, align 8, !dbg !239
  store i64 %call14, ptr %cleared, align 8, !dbg !239
    #dbg_declare(ptr %cleared, !59, !DIExpression(), !240)
  %ctx15 = load i64, ptr %ctx, align 8, !dbg !241
  %a.ptr16 = inttoptr i64 %ctx15 to ptr, !dbg !241
  %call17 = call i64 @codegen_target_ty_size(ptr %a.ptr16), !dbg !241
  %call18 = call i64 @LLVMConstInt(i64 %call17, i64 %sub3, i64 0), !dbg !241
  %val_mask = alloca i64, align 8, !dbg !241
  store i64 %call18, ptr %val_mask, align 8, !dbg !241
    #dbg_declare(ptr %val_mask, !60, !DIExpression(), !242)
  %ctx19 = load i64, ptr %ctx, align 8, !dbg !243
  %xm.ptr20 = inttoptr i64 %ctx19 to ptr, !dbg !243
  %fget21 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr20), !dbg !243
  %val22 = load i64, ptr %val, align 8, !dbg !243
  %call23 = call i64 @LLVMBuildAnd(i64 %fget21, i64 %val22, i64 %call18, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !243
  %masked_val = alloca i64, align 8, !dbg !243
  store i64 %call23, ptr %masked_val, align 8, !dbg !243
    #dbg_declare(ptr %masked_val, !61, !DIExpression(), !244)
  %ctx24 = load i64, ptr %ctx, align 8, !dbg !245
  %a.ptr25 = inttoptr i64 %ctx24 to ptr, !dbg !245
  %call26 = call i64 @codegen_target_ty_size(ptr %a.ptr25), !dbg !245
  %lo27 = load i64, ptr %lo, align 8, !dbg !245
  %call28 = call i64 @LLVMConstInt(i64 %call26, i64 %lo27, i64 0), !dbg !245
  %lo_const = alloca i64, align 8, !dbg !245
  store i64 %call28, ptr %lo_const, align 8, !dbg !245
    #dbg_declare(ptr %lo_const, !62, !DIExpression(), !246)
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !247
  %xm.ptr30 = inttoptr i64 %ctx29 to ptr, !dbg !247
  %fget31 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr30), !dbg !247
  %call32 = call i64 @LLVMBuildShl(i64 %fget31, i64 %call23, i64 %call28, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !247
  %shifted_val = alloca i64, align 8, !dbg !247
  store i64 %call32, ptr %shifted_val, align 8, !dbg !247
    #dbg_declare(ptr %shifted_val, !63, !DIExpression(), !248)
  %ctx33 = load i64, ptr %ctx, align 8, !dbg !51
  %xm.ptr34 = inttoptr i64 %ctx33 to ptr, !dbg !51
  %fget35 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr34), !dbg !51
  %call36 = call i64 @LLVMBuildOr(i64 %fget35, i64 %call14, i64 %call32, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !51
  ret i64 %call36, !dbg !51
}

define internal void @mmio_emit_volatile_store(ptr %0, i64 %1, i64 %2) !dbg !189 {
entry:
  %ctx = alloca ptr, align 8, !dbg !180
  store ptr %0, ptr %ctx, align 8, !dbg !180
  %addr = alloca i64, align 8, !dbg !180
  store i64 %1, ptr %addr, align 8, !dbg !180
  %val = alloca i64, align 8, !dbg !180
  store i64 %2, ptr %val, align 8, !dbg !180
  %ctx1 = load i64, ptr %ctx, align 8, !dbg !249
  %a.ptr = inttoptr i64 %ctx1 to ptr, !dbg !249
  %call = call i64 @codegen_target_ty_size(ptr %a.ptr), !dbg !249
  %addr2 = load i64, ptr %addr, align 8, !dbg !249
  %call3 = call i64 @LLVMConstInt(i64 %call, i64 %addr2, i64 0), !dbg !249
  %addr_val = alloca i64, align 8, !dbg !249
  store i64 %call3, ptr %addr_val, align 8, !dbg !249
    #dbg_declare(ptr %addr_val, !191, !DIExpression(), !250)
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !251
  %xm.ptr = inttoptr i64 %ctx4 to ptr, !dbg !251
  %fget = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr), !dbg !251
  %ctx5 = load i64, ptr %ctx, align 8, !dbg !251
  %xm.ptr6 = inttoptr i64 %ctx5 to ptr, !dbg !251
  %fget7 = call i64 @CodegenCtx.__field_get_ty_ptr(ptr %xm.ptr6), !dbg !251
  %call8 = call i64 @LLVMBuildIntToPtr(i64 %fget, i64 %call3, i64 %fget7, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr)), !dbg !251
  %ptr = alloca i64, align 8, !dbg !251
  store i64 %call8, ptr %ptr, align 8, !dbg !251
    #dbg_declare(ptr %ptr, !192, !DIExpression(), !252)
  %ctx9 = load i64, ptr %ctx, align 8, !dbg !188
  %xm.ptr10 = inttoptr i64 %ctx9 to ptr, !dbg !188
  %fget11 = call i64 @CodegenCtx.__field_get_builder(ptr %xm.ptr10), !dbg !188
  %val12 = load i64, ptr %val, align 8, !dbg !188
  %call13 = call i64 @LLVMBuildStore(i64 %fget11, i64 %val12, i64 %call8), !dbg !188
  %store = alloca i64, align 8, !dbg !188
  store i64 %call13, ptr %store, align 8, !dbg !188
    #dbg_declare(ptr %store, !193, !DIExpression(), !253)
  call void @LLVMSetVolatile(i64 %call13, i64 1), !dbg !188
  ret void, !dbg !188
}

define void @mmio_codegen_reg_write_full(ptr %0, i64 %1, i64 %2) !dbg !254 {
entry:
  %ctx = alloca ptr, align 8, !dbg !227
  store ptr %0, ptr %ctx, align 8, !dbg !227
  %reg_idx = alloca i64, align 8, !dbg !227
  store i64 %1, ptr %reg_idx, align 8, !dbg !227
  %val = alloca i64, align 8, !dbg !227
  store i64 %2, ptr %val, align 8, !dbg !227
  %g_reg_addrs = load i64, ptr @g_reg_addrs, align 8, !dbg !257
  %reg_idx1 = load i64, ptr %reg_idx, align 8, !dbg !257
  %idx = call i64 @List.__index(i64 %g_reg_addrs, i64 %reg_idx1), !dbg !257
  %addr = alloca i64, align 8, !dbg !257
  store i64 %idx, ptr %addr, align 8, !dbg !257
    #dbg_declare(ptr %addr, !256, !DIExpression(), !258)
  %ctx2 = load i64, ptr %ctx, align 8, !dbg !257
  %val3 = load i64, ptr %val, align 8, !dbg !257
  %a.ptr = inttoptr i64 %ctx2 to ptr, !dbg !257
  call void @mmio_emit_volatile_store(ptr %a.ptr, i64 %idx, i64 %val3), !dbg !257
  ret void, !dbg !257
}

define i64 @mmio_codegen_periph_read(ptr %0, i64 %1, ptr %2, ptr %3) !dbg !259 {
entry:
  %ctx = alloca ptr, align 8, !dbg !257
  store ptr %0, ptr %ctx, align 8, !dbg !257
  %periph_idx = alloca i64, align 8, !dbg !257
  store i64 %1, ptr %periph_idx, align 8, !dbg !257
  %entry_name = alloca ptr, align 8, !dbg !257
  store ptr %2, ptr %entry_name, align 8, !dbg !257
  %field_name = alloca ptr, align 8, !dbg !257
  store ptr %3, ptr %field_name, align 8, !dbg !257
  %g_periph_names = load i64, ptr @g_periph_names, align 8, !dbg !269
  %periph_idx1 = load i64, ptr %periph_idx, align 8, !dbg !269
  %idx = call i64 @List.__index(i64 %g_periph_names, i64 %periph_idx1), !dbg !269
  %pname = alloca i64, align 8, !dbg !269
  store i64 %idx, ptr %pname, align 8, !dbg !269
    #dbg_declare(ptr %pname, !261, !DIExpression(), !270)
  %entry_name2 = load ptr, ptr %entry_name, align 8, !dbg !271
  %v.i64 = ptrtoint ptr %entry_name2 to i64, !dbg !271
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !271
  %a.ptr3 = inttoptr i64 %v.i64 to ptr, !dbg !271
  %call = call i64 @mmio_lookup_periph_entry(ptr %a.ptr, ptr %a.ptr3), !dbg !271
  %ei = alloca i64, align 8, !dbg !271
  store i64 %call, ptr %ei, align 8, !dbg !271
    #dbg_declare(ptr %ei, !262, !DIExpression(), !272)
  %eq = icmp eq i64 %call, -1, !dbg !271
  %eq.i64 = zext i1 %eq to i64, !dbg !271
  %cond = trunc i64 %eq.i64 to i1, !dbg !271
  br i1 %cond, label %then, label %else, !dbg !271

then:                                             ; preds = %entry
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !271
  %entry_name5 = load ptr, ptr %entry_name, align 8, !dbg !271
  %v.i646 = ptrtoint ptr %entry_name5 to i64, !dbg !271
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !271
  %call8 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), ptr %a.ptr7), !dbg !271
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !271
  %call9 = call i64 @CodegenCtx.error(i64 %ctx4, i64 %r.nat), !dbg !271
  %ctx10 = load i64, ptr %ctx, align 8, !dbg !273
  %a.ptr11 = inttoptr i64 %ctx10 to ptr, !dbg !273
  %call12 = call i64 @codegen_target_ty_size(ptr %a.ptr11), !dbg !273
  %call13 = call i64 @LLVMConstInt(i64 %call12, i64 0, i64 0), !dbg !273
  ret i64 %call13, !dbg !273

else:                                             ; preds = %entry
  br label %merge, !dbg !273

merge:                                            ; preds = %else
  %g_periph_bases = load i64, ptr @g_periph_bases, align 8, !dbg !274
  %periph_idx14 = load i64, ptr %periph_idx, align 8, !dbg !274
  %idx15 = call i64 @List.__index(i64 %g_periph_bases, i64 %periph_idx14), !dbg !274
  %g_pe_offsets = load i64, ptr @g_pe_offsets, align 8, !dbg !274
  %idx16 = call i64 @List.__index(i64 %g_pe_offsets, i64 %call), !dbg !274
  %add = add i64 %idx15, %idx16, !dbg !274
  %addr = alloca i64, align 8, !dbg !274
  store i64 %add, ptr %addr, align 8, !dbg !274
    #dbg_declare(ptr %addr, !263, !DIExpression(), !275)
  %g_pe_bf_types = load i64, ptr @g_pe_bf_types, align 8, !dbg !276
  %idx17 = call i64 @List.__index(i64 %g_pe_bf_types, i64 %call), !dbg !276
  %bf_type = alloca i64, align 8, !dbg !276
  store i64 %idx17, ptr %bf_type, align 8, !dbg !276
    #dbg_declare(ptr %bf_type, !264, !DIExpression(), !277)
  %field_name18 = load ptr, ptr %field_name, align 8, !dbg !278
  %v.i6419 = ptrtoint ptr %field_name18 to i64, !dbg !278
  %a.ptr20 = inttoptr i64 %idx17 to ptr, !dbg !278
  %a.ptr21 = inttoptr i64 %v.i6419 to ptr, !dbg !278
  %call22 = call i64 @mmio_lookup_bf_field(ptr %a.ptr20, ptr %a.ptr21), !dbg !278
  %packed = alloca i64, align 8, !dbg !278
  store i64 %call22, ptr %packed, align 8, !dbg !278
    #dbg_declare(ptr %packed, !265, !DIExpression(), !279)
  %eq23 = icmp eq i64 %call22, -1, !dbg !278
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !278
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !278
  br i1 %cond25, label %then26, label %else27, !dbg !278

then26:                                           ; preds = %merge
  %ctx29 = load i64, ptr %ctx, align 8, !dbg !278
  %field_name30 = load ptr, ptr %field_name, align 8, !dbg !278
  %v.i6431 = ptrtoint ptr %field_name30 to i64, !dbg !278
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !278
  %call33 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), ptr %a.ptr32), !dbg !278
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !278
  %call35 = call i64 @CodegenCtx.error(i64 %ctx29, i64 %r.nat34), !dbg !278
  %ctx36 = load i64, ptr %ctx, align 8, !dbg !280
  %a.ptr37 = inttoptr i64 %ctx36 to ptr, !dbg !280
  %call38 = call i64 @codegen_target_ty_size(ptr %a.ptr37), !dbg !280
  %call39 = call i64 @LLVMConstInt(i64 %call38, i64 0, i64 0), !dbg !280
  ret i64 %call39, !dbg !280

else27:                                           ; preds = %merge
  br label %merge28, !dbg !280

merge28:                                          ; preds = %else27
  %div = sdiv i64 %call22, 256, !dbg !281
  %hi = alloca i64, align 8, !dbg !281
  store i64 %div, ptr %hi, align 8, !dbg !281
    #dbg_declare(ptr %hi, !266, !DIExpression(), !282)
  %rem = srem i64 %call22, 256, !dbg !283
  %lo = alloca i64, align 8, !dbg !283
  store i64 %rem, ptr %lo, align 8, !dbg !283
    #dbg_declare(ptr %lo, !267, !DIExpression(), !284)
  %ctx40 = load i64, ptr %ctx, align 8, !dbg !285
  %a.ptr41 = inttoptr i64 %ctx40 to ptr, !dbg !285
  %call42 = call i64 @mmio_emit_volatile_load(ptr %a.ptr41, i64 %add), !dbg !285
  %raw = alloca i64, align 8, !dbg !285
  store i64 %call42, ptr %raw, align 8, !dbg !285
    #dbg_declare(ptr %raw, !268, !DIExpression(), !286)
  %ctx43 = load i64, ptr %ctx, align 8, !dbg !287
  %a.ptr44 = inttoptr i64 %ctx43 to ptr, !dbg !287
  %call45 = call i64 @mmio_emit_extract_bits(ptr %a.ptr44, i64 %call42, i64 %div, i64 %rem), !dbg !287
  ret i64 %call45, !dbg !287
}

define void @mmio_codegen_periph_write(ptr %0, i64 %1, ptr %2, ptr %3, i64 %4) !dbg !163 {
entry:
  %ctx = alloca ptr, align 8, !dbg !287
  store ptr %0, ptr %ctx, align 8, !dbg !287
  %periph_idx = alloca i64, align 8, !dbg !287
  store i64 %1, ptr %periph_idx, align 8, !dbg !287
  %entry_name = alloca ptr, align 8, !dbg !287
  store ptr %2, ptr %entry_name, align 8, !dbg !287
  %field_name = alloca ptr, align 8, !dbg !287
  store ptr %3, ptr %field_name, align 8, !dbg !287
  %val = alloca i64, align 8, !dbg !287
  store i64 %4, ptr %val, align 8, !dbg !287
  %g_periph_names = load i64, ptr @g_periph_names, align 8, !dbg !288
  %periph_idx1 = load i64, ptr %periph_idx, align 8, !dbg !288
  %idx = call i64 @List.__index(i64 %g_periph_names, i64 %periph_idx1), !dbg !288
  %pname = alloca i64, align 8, !dbg !288
  store i64 %idx, ptr %pname, align 8, !dbg !288
    #dbg_declare(ptr %pname, !165, !DIExpression(), !289)
  %entry_name2 = load ptr, ptr %entry_name, align 8, !dbg !290
  %v.i64 = ptrtoint ptr %entry_name2 to i64, !dbg !290
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !290
  %a.ptr3 = inttoptr i64 %v.i64 to ptr, !dbg !290
  %call = call i64 @mmio_lookup_periph_entry(ptr %a.ptr, ptr %a.ptr3), !dbg !290
  %ei = alloca i64, align 8, !dbg !290
  store i64 %call, ptr %ei, align 8, !dbg !290
    #dbg_declare(ptr %ei, !166, !DIExpression(), !291)
  %eq = icmp eq i64 %call, -1, !dbg !290
  %eq.i64 = zext i1 %eq to i64, !dbg !290
  %cond = trunc i64 %eq.i64 to i1, !dbg !290
  br i1 %cond, label %then, label %else, !dbg !290

then:                                             ; preds = %entry
  %ctx4 = load i64, ptr %ctx, align 8, !dbg !290
  %entry_name5 = load ptr, ptr %entry_name, align 8, !dbg !290
  %v.i646 = ptrtoint ptr %entry_name5 to i64, !dbg !290
  %a.ptr7 = inttoptr i64 %v.i646 to ptr, !dbg !290
  %call8 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), ptr %a.ptr7), !dbg !290
  %r.nat = ptrtoint ptr %call8 to i64, !dbg !290
  %call9 = call i64 @CodegenCtx.error(i64 %ctx4, i64 %r.nat), !dbg !290
  ret void, !dbg !292

else:                                             ; preds = %entry
  br label %merge, !dbg !292

merge:                                            ; preds = %else
  %g_periph_bases = load i64, ptr @g_periph_bases, align 8, !dbg !293
  %periph_idx10 = load i64, ptr %periph_idx, align 8, !dbg !293
  %idx11 = call i64 @List.__index(i64 %g_periph_bases, i64 %periph_idx10), !dbg !293
  %g_pe_offsets = load i64, ptr @g_pe_offsets, align 8, !dbg !293
  %idx12 = call i64 @List.__index(i64 %g_pe_offsets, i64 %call), !dbg !293
  %add = add i64 %idx11, %idx12, !dbg !293
  %addr = alloca i64, align 8, !dbg !293
  store i64 %add, ptr %addr, align 8, !dbg !293
    #dbg_declare(ptr %addr, !167, !DIExpression(), !294)
  %g_pe_bf_types = load i64, ptr @g_pe_bf_types, align 8, !dbg !295
  %idx13 = call i64 @List.__index(i64 %g_pe_bf_types, i64 %call), !dbg !295
  %bf_type = alloca i64, align 8, !dbg !295
  store i64 %idx13, ptr %bf_type, align 8, !dbg !295
    #dbg_declare(ptr %bf_type, !168, !DIExpression(), !296)
  %field_name14 = load ptr, ptr %field_name, align 8, !dbg !297
  %v.i6415 = ptrtoint ptr %field_name14 to i64, !dbg !297
  %a.ptr16 = inttoptr i64 %idx13 to ptr, !dbg !297
  %a.ptr17 = inttoptr i64 %v.i6415 to ptr, !dbg !297
  %call18 = call i64 @mmio_lookup_bf_field(ptr %a.ptr16, ptr %a.ptr17), !dbg !297
  %packed = alloca i64, align 8, !dbg !297
  store i64 %call18, ptr %packed, align 8, !dbg !297
    #dbg_declare(ptr %packed, !169, !DIExpression(), !298)
  %eq19 = icmp eq i64 %call18, -1, !dbg !297
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !297
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !297
  br i1 %cond21, label %then22, label %else23, !dbg !297

then22:                                           ; preds = %merge
  %ctx25 = load i64, ptr %ctx, align 8, !dbg !297
  %field_name26 = load ptr, ptr %field_name, align 8, !dbg !297
  %v.i6427 = ptrtoint ptr %field_name26 to i64, !dbg !297
  %a.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !297
  %call29 = call ptr @__vela_string_concat(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), ptr %a.ptr28), !dbg !297
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !297
  %call31 = call i64 @CodegenCtx.error(i64 %ctx25, i64 %r.nat30), !dbg !297
  ret void, !dbg !299

else23:                                           ; preds = %merge
  br label %merge24, !dbg !299

merge24:                                          ; preds = %else23
  %div = sdiv i64 %call18, 256, !dbg !300
  %hi = alloca i64, align 8, !dbg !300
  store i64 %div, ptr %hi, align 8, !dbg !300
    #dbg_declare(ptr %hi, !170, !DIExpression(), !301)
  %rem = srem i64 %call18, 256, !dbg !302
  %lo = alloca i64, align 8, !dbg !302
  store i64 %rem, ptr %lo, align 8, !dbg !302
    #dbg_declare(ptr %lo, !171, !DIExpression(), !303)
  %ctx32 = load i64, ptr %ctx, align 8, !dbg !304
  %a.ptr33 = inttoptr i64 %ctx32 to ptr, !dbg !304
  %call34 = call i64 @mmio_emit_volatile_load(ptr %a.ptr33, i64 %add), !dbg !304
  %raw = alloca i64, align 8, !dbg !304
  store i64 %call34, ptr %raw, align 8, !dbg !304
    #dbg_declare(ptr %raw, !172, !DIExpression(), !305)
  %ctx35 = load i64, ptr %ctx, align 8, !dbg !162
  %val36 = load i64, ptr %val, align 8, !dbg !162
  %a.ptr37 = inttoptr i64 %ctx35 to ptr, !dbg !162
  %call38 = call i64 @mmio_emit_insert_bits(ptr %a.ptr37, i64 %call34, i64 %val36, i64 %div, i64 %rem), !dbg !162
  %updated = alloca i64, align 8, !dbg !162
  store i64 %call38, ptr %updated, align 8, !dbg !162
    #dbg_declare(ptr %updated, !173, !DIExpression(), !306)
  %ctx39 = load i64, ptr %ctx, align 8, !dbg !162
  %a.ptr40 = inttoptr i64 %ctx39 to ptr, !dbg !162
  call void @mmio_emit_volatile_store(ptr %a.ptr40, i64 %add, i64 %call38), !dbg !162
  ret void, !dbg !162
}

declare i64 @CodegenCtx.__field_get_builder(i64)

declare i64 @CodegenCtx.__field_get_ty_ptr(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/mmio.vl", directory: ".")
!2 = distinct !DISubprogram(name: "mmio_ensure_init", linkageName: "mmio_ensure_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 72, column: 29, scope: !2)
!6 = !DILocation(line: 73, column: 19, scope: !2)
!7 = !DILocation(line: 74, column: 14, scope: !2)
!8 = !DILocation(line: 75, column: 17, scope: !2)
!9 = !DILocation(line: 76, column: 14, scope: !2)
!10 = !DILocation(line: 77, column: 14, scope: !2)
!11 = !DILocation(line: 78, column: 16, scope: !2)
!12 = !DILocation(line: 79, column: 17, scope: !2)
!13 = !DILocation(line: 80, column: 17, scope: !2)
!14 = !DILocation(line: 81, column: 17, scope: !2)
!15 = !DILocation(line: 82, column: 20, scope: !2)
!16 = !DILocation(line: 83, column: 20, scope: !2)
!17 = !DILocation(line: 84, column: 20, scope: !2)
!18 = !DILocation(line: 85, column: 22, scope: !2)
!19 = !DILocation(line: 86, column: 17, scope: !2)
!20 = !DILocation(line: 87, column: 16, scope: !2)
!21 = !DILocation(line: 88, column: 18, scope: !2)
!22 = !DILocation(line: 89, column: 19, scope: !2)
!23 = distinct !DISubprogram(name: "mmio_register_bitfield", linkageName: "mmio_register_bitfield", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25, !27, !28, !29, !30, !31, !32}
!25 = !DILocalVariable(name: "name", scope: !23, file: !1, line: 98, type: !26)
!26 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!27 = !DILocalVariable(name: "btype", scope: !23, file: !1, line: 99, type: !26)
!28 = !DILocalVariable(name: "width", scope: !23, file: !1, line: 100, type: !26)
!29 = !DILocalVariable(name: "fields", scope: !23, file: !1, line: 106, type: !26)
!30 = !DILocalVariable(name: "fcount", scope: !23, file: !1, line: 107, type: !26)
!31 = !DILocalVariable(name: "fi", scope: !23, file: !1, line: 108, type: !26)
!32 = !DILocalVariable(name: "f", scope: !23, file: !1, line: 110, type: !26)
!33 = !DILocation(line: 98, column: 5, scope: !23)
!34 = !DILocation(line: 98, scope: !23)
!35 = !DILocation(line: 99, column: 5, scope: !23)
!36 = !DILocation(line: 99, scope: !23)
!37 = !DILocation(line: 100, column: 5, scope: !23)
!38 = !DILocation(line: 100, scope: !23)
!39 = !DILocation(line: 101, column: 21, scope: !23)
!40 = !DILocation(line: 106, column: 5, scope: !23)
!41 = !DILocation(line: 106, scope: !23)
!42 = !DILocation(line: 107, column: 5, scope: !23)
!43 = !DILocation(line: 107, scope: !23)
!44 = !DILocation(line: 108, column: 5, scope: !23)
!45 = !DILocation(line: 108, scope: !23)
!46 = !DILocation(line: 109, column: 5, scope: !23)
!47 = !DILocation(line: 110, column: 9, scope: !23)
!48 = !DILocation(line: 110, scope: !23)
!49 = !DILocation(line: 115, column: 12, scope: !23)
!50 = distinct !DISubprogram(name: "mmio_backing_width", linkageName: "mmio_backing_width", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!51 = !DILocation(line: 326, column: 5, scope: !52)
!52 = distinct !DISubprogram(name: "mmio_emit_insert_bits", linkageName: "mmio_emit_insert_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54, !55, !56, !57, !58, !59, !60, !61, !62, !63}
!54 = !DILocalVariable(name: "width", scope: !52, file: !1, line: 316, type: !26)
!55 = !DILocalVariable(name: "mask_val", scope: !52, file: !1, line: 317, type: !26)
!56 = !DILocalVariable(name: "shifted_mask", scope: !52, file: !1, line: 318, type: !26)
!57 = !DILocalVariable(name: "clear_mask", scope: !52, file: !1, line: 319, type: !26)
!58 = !DILocalVariable(name: "inv_mask", scope: !52, file: !1, line: 320, type: !26)
!59 = !DILocalVariable(name: "cleared", scope: !52, file: !1, line: 321, type: !26)
!60 = !DILocalVariable(name: "val_mask", scope: !52, file: !1, line: 322, type: !26)
!61 = !DILocalVariable(name: "masked_val", scope: !52, file: !1, line: 323, type: !26)
!62 = !DILocalVariable(name: "lo_const", scope: !52, file: !1, line: 324, type: !26)
!63 = !DILocalVariable(name: "shifted_val", scope: !52, file: !1, line: 325, type: !26)
!64 = !DILocation(line: 330, column: 29, scope: !50)
!65 = !DILocation(line: 331, column: 30, scope: !50)
!66 = !DILocation(line: 332, column: 30, scope: !50)
!67 = !DILocation(line: 333, column: 30, scope: !50)
!68 = !DILocation(line: 334, column: 29, scope: !50)
!69 = !DILocation(line: 335, column: 30, scope: !50)
!70 = !DILocation(line: 336, column: 30, scope: !50)
!71 = !DILocation(line: 337, column: 30, scope: !50)
!72 = !DILocation(line: 338, column: 5, scope: !50)
!73 = distinct !DISubprogram(name: "mmio_register_register", linkageName: "mmio_register_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 124, column: 17, scope: !73)
!75 = distinct !DISubprogram(name: "mmio_register_periph", linkageName: "mmio_register_periph", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78, !79, !80, !81}
!77 = !DILocalVariable(name: "pname", scope: !75, file: !1, line: 129, type: !26)
!78 = !DILocalVariable(name: "entries", scope: !75, file: !1, line: 134, type: !26)
!79 = !DILocalVariable(name: "ecount", scope: !75, file: !1, line: 135, type: !26)
!80 = !DILocalVariable(name: "ei", scope: !75, file: !1, line: 136, type: !26)
!81 = !DILocalVariable(name: "e", scope: !75, file: !1, line: 138, type: !26)
!82 = !DILocation(line: 129, column: 5, scope: !75)
!83 = !DILocation(line: 129, scope: !75)
!84 = !DILocation(line: 134, column: 5, scope: !75)
!85 = !DILocation(line: 134, scope: !75)
!86 = !DILocation(line: 135, column: 5, scope: !75)
!87 = !DILocation(line: 135, scope: !75)
!88 = !DILocation(line: 136, column: 5, scope: !75)
!89 = !DILocation(line: 136, scope: !75)
!90 = !DILocation(line: 137, column: 5, scope: !75)
!91 = !DILocation(line: 138, column: 9, scope: !75)
!92 = !DILocation(line: 138, scope: !75)
!93 = !DILocation(line: 143, column: 12, scope: !75)
!94 = !DILocation(line: 145, column: 20, scope: !75)
!95 = distinct !DISubprogram(name: "mmio_lookup_register", linkageName: "mmio_lookup_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !96)
!96 = !{!97}
!97 = !DILocalVariable(name: "i", scope: !95, file: !1, line: 154, type: !26)
!98 = !DILocation(line: 153, column: 27, scope: !95)
!99 = !DILocation(line: 154, column: 5, scope: !95)
!100 = !DILocation(line: 154, scope: !95)
!101 = !DILocation(line: 155, column: 5, scope: !95)
!102 = !DILocation(line: 156, column: 11, scope: !95)
!103 = !DILocation(line: 159, column: 5, scope: !95)
!104 = !DILocation(line: 157, column: 43, scope: !95)
!105 = distinct !DISubprogram(name: "mmio_lookup_periph", linkageName: "mmio_lookup_periph", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !106)
!106 = !{!107}
!107 = !DILocalVariable(name: "i", scope: !105, file: !1, line: 164, type: !26)
!108 = !DILocation(line: 163, column: 30, scope: !105)
!109 = !DILocation(line: 164, column: 5, scope: !105)
!110 = !DILocation(line: 164, scope: !105)
!111 = !DILocation(line: 165, column: 5, scope: !105)
!112 = !DILocation(line: 166, column: 11, scope: !105)
!113 = !DILocation(line: 169, column: 5, scope: !105)
!114 = !DILocation(line: 167, column: 46, scope: !105)
!115 = distinct !DISubprogram(name: "mmio_lookup_periph_entry", linkageName: "mmio_lookup_periph_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !116)
!116 = !{!117}
!117 = !DILocalVariable(name: "i", scope: !115, file: !1, line: 174, type: !26)
!118 = !DILocation(line: 173, column: 30, scope: !115)
!119 = !DILocation(line: 174, column: 5, scope: !115)
!120 = !DILocation(line: 174, scope: !115)
!121 = !DILocation(line: 175, column: 5, scope: !115)
!122 = !DILocation(line: 176, column: 11, scope: !115)
!123 = !DILocation(line: 181, column: 5, scope: !115)
!124 = !DILocation(line: 178, column: 13, scope: !115)
!125 = distinct !DISubprogram(name: "mmio_lookup_bf_field", linkageName: "mmio_lookup_bf_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !126)
!126 = !{!127}
!127 = !DILocalVariable(name: "i", scope: !125, file: !1, line: 187, type: !26)
!128 = !DILocation(line: 186, column: 29, scope: !125)
!129 = !DILocation(line: 187, column: 5, scope: !125)
!130 = !DILocation(line: 187, scope: !125)
!131 = !DILocation(line: 188, column: 5, scope: !125)
!132 = !DILocation(line: 189, column: 11, scope: !125)
!133 = !DILocation(line: 194, column: 5, scope: !125)
!134 = !DILocation(line: 191, column: 13, scope: !125)
!135 = distinct !DISubprogram(name: "mmio_codegen_reg_read", linkageName: "mmio_codegen_reg_read", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137, !138, !139, !140, !141, !142}
!137 = !DILocalVariable(name: "addr", scope: !135, file: !1, line: 202, type: !26)
!138 = !DILocalVariable(name: "bf_type", scope: !135, file: !1, line: 203, type: !26)
!139 = !DILocalVariable(name: "packed", scope: !135, file: !1, line: 204, type: !26)
!140 = !DILocalVariable(name: "hi", scope: !135, file: !1, line: 209, type: !26)
!141 = !DILocalVariable(name: "lo", scope: !135, file: !1, line: 210, type: !26)
!142 = !DILocalVariable(name: "raw", scope: !135, file: !1, line: 211, type: !26)
!143 = !DILocation(line: 202, column: 5, scope: !135)
!144 = !DILocation(line: 202, scope: !135)
!145 = !DILocation(line: 203, column: 5, scope: !135)
!146 = !DILocation(line: 203, scope: !135)
!147 = !DILocation(line: 204, column: 5, scope: !135)
!148 = !DILocation(line: 204, scope: !135)
!149 = !DILocation(line: 207, column: 9, scope: !135)
!150 = !DILocation(line: 209, column: 5, scope: !135)
!151 = !DILocation(line: 209, scope: !135)
!152 = !DILocation(line: 210, column: 5, scope: !135)
!153 = !DILocation(line: 210, scope: !135)
!154 = !DILocation(line: 211, column: 5, scope: !135)
!155 = !DILocation(line: 211, scope: !135)
!156 = !DILocation(line: 212, column: 5, scope: !135)
!157 = distinct !DISubprogram(name: "mmio_emit_volatile_load", linkageName: "mmio_emit_volatile_load", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !158)
!158 = !{!159, !160, !161}
!159 = !DILocalVariable(name: "addr_val", scope: !157, file: !1, line: 290, type: !26)
!160 = !DILocalVariable(name: "ptr", scope: !157, file: !1, line: 291, type: !26)
!161 = !DILocalVariable(name: "load", scope: !157, file: !1, line: 292, type: !26)
!162 = !DILocation(line: 281, column: 5, scope: !163)
!163 = distinct !DISubprogram(name: "mmio_codegen_periph_write", linkageName: "mmio_codegen_periph_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !164)
!164 = !{!165, !166, !167, !168, !169, !170, !171, !172, !173}
!165 = !DILocalVariable(name: "pname", scope: !163, file: !1, line: 265, type: !26)
!166 = !DILocalVariable(name: "ei", scope: !163, file: !1, line: 266, type: !26)
!167 = !DILocalVariable(name: "addr", scope: !163, file: !1, line: 271, type: !26)
!168 = !DILocalVariable(name: "bf_type", scope: !163, file: !1, line: 272, type: !26)
!169 = !DILocalVariable(name: "packed", scope: !163, file: !1, line: 273, type: !26)
!170 = !DILocalVariable(name: "hi", scope: !163, file: !1, line: 278, type: !26)
!171 = !DILocalVariable(name: "lo", scope: !163, file: !1, line: 279, type: !26)
!172 = !DILocalVariable(name: "raw", scope: !163, file: !1, line: 280, type: !26)
!173 = !DILocalVariable(name: "updated", scope: !163, file: !1, line: 281, type: !26)
!174 = !DILocation(line: 290, column: 5, scope: !157)
!175 = !DILocation(line: 290, scope: !157)
!176 = !DILocation(line: 291, column: 5, scope: !157)
!177 = !DILocation(line: 291, scope: !157)
!178 = !DILocation(line: 292, column: 5, scope: !157)
!179 = !DILocation(line: 292, scope: !157)
!180 = !DILocation(line: 294, column: 5, scope: !157)
!181 = distinct !DISubprogram(name: "mmio_emit_extract_bits", linkageName: "mmio_emit_extract_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !182)
!182 = !{!183, !184, !185, !186, !187}
!183 = !DILocalVariable(name: "width", scope: !181, file: !1, line: 305, type: !26)
!184 = !DILocalVariable(name: "mask_val", scope: !181, file: !1, line: 308, type: !26)
!185 = !DILocalVariable(name: "lo_const", scope: !181, file: !1, line: 309, type: !26)
!186 = !DILocalVariable(name: "shifted", scope: !181, file: !1, line: 310, type: !26)
!187 = !DILocalVariable(name: "mask_const", scope: !181, file: !1, line: 311, type: !26)
!188 = !DILocation(line: 300, column: 5, scope: !189)
!189 = distinct !DISubprogram(name: "mmio_emit_volatile_store", linkageName: "mmio_emit_volatile_store", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191, !192, !193}
!191 = !DILocalVariable(name: "addr_val", scope: !189, file: !1, line: 298, type: !26)
!192 = !DILocalVariable(name: "ptr", scope: !189, file: !1, line: 299, type: !26)
!193 = !DILocalVariable(name: "store", scope: !189, file: !1, line: 300, type: !26)
!194 = !DILocation(line: 305, column: 5, scope: !181)
!195 = !DILocation(line: 305, scope: !181)
!196 = !DILocation(line: 308, column: 5, scope: !181)
!197 = !DILocation(line: 308, scope: !181)
!198 = !DILocation(line: 309, column: 5, scope: !181)
!199 = !DILocation(line: 309, scope: !181)
!200 = !DILocation(line: 310, column: 5, scope: !181)
!201 = !DILocation(line: 310, scope: !181)
!202 = !DILocation(line: 311, column: 5, scope: !181)
!203 = !DILocation(line: 311, scope: !181)
!204 = !DILocation(line: 312, column: 5, scope: !181)
!205 = distinct !DISubprogram(name: "mmio_codegen_reg_write", linkageName: "mmio_codegen_reg_write", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !206)
!206 = !{!207, !208, !209, !210, !211, !212, !213}
!207 = !DILocalVariable(name: "addr", scope: !205, file: !1, line: 220, type: !26)
!208 = !DILocalVariable(name: "bf_type", scope: !205, file: !1, line: 221, type: !26)
!209 = !DILocalVariable(name: "packed", scope: !205, file: !1, line: 222, type: !26)
!210 = !DILocalVariable(name: "hi", scope: !205, file: !1, line: 227, type: !26)
!211 = !DILocalVariable(name: "lo", scope: !205, file: !1, line: 228, type: !26)
!212 = !DILocalVariable(name: "raw", scope: !205, file: !1, line: 229, type: !26)
!213 = !DILocalVariable(name: "updated", scope: !205, file: !1, line: 230, type: !26)
!214 = !DILocation(line: 220, column: 5, scope: !205)
!215 = !DILocation(line: 220, scope: !205)
!216 = !DILocation(line: 221, column: 5, scope: !205)
!217 = !DILocation(line: 221, scope: !205)
!218 = !DILocation(line: 222, column: 5, scope: !205)
!219 = !DILocation(line: 222, scope: !205)
!220 = !DILocation(line: 225, column: 9, scope: !205)
!221 = !DILocation(line: 227, column: 5, scope: !205)
!222 = !DILocation(line: 227, scope: !205)
!223 = !DILocation(line: 228, column: 5, scope: !205)
!224 = !DILocation(line: 228, scope: !205)
!225 = !DILocation(line: 229, column: 5, scope: !205)
!226 = !DILocation(line: 229, scope: !205)
!227 = !DILocation(line: 230, column: 5, scope: !205)
!228 = !DILocation(line: 230, scope: !205)
!229 = !DILocation(line: 316, column: 5, scope: !52)
!230 = !DILocation(line: 316, scope: !52)
!231 = !DILocation(line: 317, column: 5, scope: !52)
!232 = !DILocation(line: 317, scope: !52)
!233 = !DILocation(line: 318, column: 5, scope: !52)
!234 = !DILocation(line: 318, scope: !52)
!235 = !DILocation(line: 319, column: 5, scope: !52)
!236 = !DILocation(line: 319, scope: !52)
!237 = !DILocation(line: 320, column: 5, scope: !52)
!238 = !DILocation(line: 320, scope: !52)
!239 = !DILocation(line: 321, column: 5, scope: !52)
!240 = !DILocation(line: 321, scope: !52)
!241 = !DILocation(line: 322, column: 5, scope: !52)
!242 = !DILocation(line: 322, scope: !52)
!243 = !DILocation(line: 323, column: 5, scope: !52)
!244 = !DILocation(line: 323, scope: !52)
!245 = !DILocation(line: 324, column: 5, scope: !52)
!246 = !DILocation(line: 324, scope: !52)
!247 = !DILocation(line: 325, column: 5, scope: !52)
!248 = !DILocation(line: 325, scope: !52)
!249 = !DILocation(line: 298, column: 5, scope: !189)
!250 = !DILocation(line: 298, scope: !189)
!251 = !DILocation(line: 299, column: 5, scope: !189)
!252 = !DILocation(line: 299, scope: !189)
!253 = !DILocation(line: 300, scope: !189)
!254 = distinct !DISubprogram(name: "mmio_codegen_reg_write_full", linkageName: "mmio_codegen_reg_write_full", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !255)
!255 = !{!256}
!256 = !DILocalVariable(name: "addr", scope: !254, file: !1, line: 236, type: !26)
!257 = !DILocation(line: 236, column: 5, scope: !254)
!258 = !DILocation(line: 236, scope: !254)
!259 = distinct !DISubprogram(name: "mmio_codegen_periph_read", linkageName: "mmio_codegen_periph_read", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !260)
!260 = !{!261, !262, !263, !264, !265, !266, !267, !268}
!261 = !DILocalVariable(name: "pname", scope: !259, file: !1, line: 245, type: !26)
!262 = !DILocalVariable(name: "ei", scope: !259, file: !1, line: 246, type: !26)
!263 = !DILocalVariable(name: "addr", scope: !259, file: !1, line: 251, type: !26)
!264 = !DILocalVariable(name: "bf_type", scope: !259, file: !1, line: 252, type: !26)
!265 = !DILocalVariable(name: "packed", scope: !259, file: !1, line: 253, type: !26)
!266 = !DILocalVariable(name: "hi", scope: !259, file: !1, line: 258, type: !26)
!267 = !DILocalVariable(name: "lo", scope: !259, file: !1, line: 259, type: !26)
!268 = !DILocalVariable(name: "raw", scope: !259, file: !1, line: 260, type: !26)
!269 = !DILocation(line: 245, column: 5, scope: !259)
!270 = !DILocation(line: 245, scope: !259)
!271 = !DILocation(line: 246, column: 5, scope: !259)
!272 = !DILocation(line: 246, scope: !259)
!273 = !DILocation(line: 249, column: 9, scope: !259)
!274 = !DILocation(line: 251, column: 5, scope: !259)
!275 = !DILocation(line: 251, scope: !259)
!276 = !DILocation(line: 252, column: 5, scope: !259)
!277 = !DILocation(line: 252, scope: !259)
!278 = !DILocation(line: 253, column: 5, scope: !259)
!279 = !DILocation(line: 253, scope: !259)
!280 = !DILocation(line: 256, column: 9, scope: !259)
!281 = !DILocation(line: 258, column: 5, scope: !259)
!282 = !DILocation(line: 258, scope: !259)
!283 = !DILocation(line: 259, column: 5, scope: !259)
!284 = !DILocation(line: 259, scope: !259)
!285 = !DILocation(line: 260, column: 5, scope: !259)
!286 = !DILocation(line: 260, scope: !259)
!287 = !DILocation(line: 261, column: 5, scope: !259)
!288 = !DILocation(line: 265, column: 5, scope: !163)
!289 = !DILocation(line: 265, scope: !163)
!290 = !DILocation(line: 266, column: 5, scope: !163)
!291 = !DILocation(line: 266, scope: !163)
!292 = !DILocation(line: 269, column: 9, scope: !163)
!293 = !DILocation(line: 271, column: 5, scope: !163)
!294 = !DILocation(line: 271, scope: !163)
!295 = !DILocation(line: 272, column: 5, scope: !163)
!296 = !DILocation(line: 272, scope: !163)
!297 = !DILocation(line: 273, column: 5, scope: !163)
!298 = !DILocation(line: 273, scope: !163)
!299 = !DILocation(line: 276, column: 9, scope: !163)
!300 = !DILocation(line: 278, column: 5, scope: !163)
!301 = !DILocation(line: 278, scope: !163)
!302 = !DILocation(line: 279, column: 5, scope: !163)
!303 = !DILocation(line: 279, scope: !163)
!304 = !DILocation(line: 280, column: 5, scope: !163)
!305 = !DILocation(line: 280, scope: !163)
!306 = !DILocation(line: 281, scope: !163)

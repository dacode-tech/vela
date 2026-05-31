; ModuleID = 'bootstrap/stage2/src/tools/svd/svd_codegen.vl'
source_filename = "bootstrap/stage2/src/tools/svd/svd_codegen.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.1 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.2 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pub fn \00" }>
@.vstr.5 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"_read(base: i64) i64 {\0A    return volatile_load_\00" }>
@.vstr.6 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"(base + \00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c")\0A}\0A\0A\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pub fn \00" }>
@.vstr.9 = internal constant <{ i64, [57 x i8] }> <{ i64 56, [57 x i8] c"_write(base: i64, value: i64) void {\0A    volatile_store_\00" }>
@.vstr.10 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"(base + \00" }>
@.vstr.11 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c", value)\0A}\0A\0A\00" }>
@.vstr.12 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"// Generated from \00" }>
@.vstr.13 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".svd\0A\00" }>
@.vstr.14 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"// CPU: \00" }>
@.vstr.15 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" revision \00" }>
@.vstr.16 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" endian \00" }>
@.vstr.17 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"\0A// peripherals: \00" }>
@.vstr.18 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c" default-width: \00" }>
@.vstr.19 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"_get\00" }>
@.vstr.21 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"_set\00" }>
@.vstr.22 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.23 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pub fn \00" }>
@.vstr.24 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"(reg_val: i64) i64 {\0A    return (reg_val >> \00" }>
@.vstr.25 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c") & \00" }>
@.vstr.26 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"\0A}\0A\0A\00" }>
@.vstr.27 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pub fn \00" }>
@.vstr.28 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"(reg_val: i64, field_val: i64) i64 {\0A    const mask = \00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\0A\00" }>
@.vstr.30 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"    return (reg_val & \00" }>
@.vstr.31 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c") | ((field_val & \00" }>
@.vstr.32 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c") << \00" }>
@.vstr.33 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c")\0A}\0A\0A\00" }>
@.vstr.34 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"pub struct \00" }>
@.vstr.35 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" {\0A\00" }>
@.vstr.36 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"    base: u32\0A}\0A\0A\00" }>
@.vstr.37 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"pub const \00" }>
@.vstr.38 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"_BASE: i64 = \00" }>
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\0A\0A\00" }>
@.vstr.40 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"u8\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u16\00" }>
@.vstr.42 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u32\00" }>
@.vstr.43 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"u64\00" }>
@.vstr.44 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.45 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.46 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"a\00" }>
@.vstr.48 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"b\00" }>
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"c\00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"d\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"e\00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"f\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"g\00" }>
@.vstr.54 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"h\00" }>
@.vstr.55 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"i\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"j\00" }>
@.vstr.57 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"k\00" }>
@.vstr.58 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"l\00" }>
@.vstr.59 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"m\00" }>
@.vstr.60 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"n\00" }>
@.vstr.61 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"o\00" }>
@.vstr.62 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"p\00" }>
@.vstr.63 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"q\00" }>
@.vstr.64 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.65 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.66 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"t\00" }>
@.vstr.67 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"u\00" }>
@.vstr.68 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"v\00" }>
@.vstr.69 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"w\00" }>
@.vstr.70 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"x\00" }>
@.vstr.71 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"y\00" }>
@.vstr.72 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"z\00" }>
@.vstr.73 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"A\00" }>
@.vstr.74 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"B\00" }>
@.vstr.75 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"C\00" }>
@.vstr.76 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"D\00" }>
@.vstr.77 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"E\00" }>
@.vstr.78 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"F\00" }>
@.vstr.79 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"G\00" }>
@.vstr.80 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"H\00" }>
@.vstr.81 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"I\00" }>
@.vstr.82 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"J\00" }>
@.vstr.83 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"K\00" }>
@.vstr.84 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"L\00" }>
@.vstr.85 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"M\00" }>
@.vstr.86 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"N\00" }>
@.vstr.87 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"O\00" }>
@.vstr.88 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"P\00" }>
@.vstr.89 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"Q\00" }>
@.vstr.90 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"R\00" }>
@.vstr.91 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"S\00" }>
@.vstr.92 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"T\00" }>
@.vstr.93 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"U\00" }>
@.vstr.94 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"V\00" }>
@.vstr.95 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"W\00" }>
@.vstr.96 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"X\00" }>
@.vstr.97 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"Y\00" }>
@.vstr.98 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"Z\00" }>

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @svd_gen_peripheral(i64 %0) !dbg !2 {
entry:
  %p = alloca i64, align 8
  store i64 %0, ptr %p, align 8
  %p1 = load i64, ptr %p, align 8, !dbg !14, !tbaa !15
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !14
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !14
  %name = load i64, ptr %field, align 8, !dbg !14
  %call = call i64 @svd_lower_ident(i64 %name), !dbg !14
  %periph_name = alloca i64, align 8, !dbg !14
  store i64 %call, ptr %periph_name, align 8, !dbg !14
    #dbg_declare(ptr %periph_name, !6, !DIExpression(), !19)
  %out = alloca i64, align 8, !dbg !20
  %p2 = load i64, ptr %p, align 8, !dbg !20, !tbaa !15
  %s.ptr3 = inttoptr i64 %p2 to ptr, !dbg !20
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !20
  %name5 = load i64, ptr %field4, align 8, !dbg !20
  %p6 = load i64, ptr %p, align 8, !dbg !20, !tbaa !15
  %s.ptr7 = inttoptr i64 %p6 to ptr, !dbg !20
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 1, !dbg !20
  %base_address = load i64, ptr %field8, align 8, !dbg !20
  %call9 = call i64 @svd_gen_struct_block(i64 %name5, i64 %base_address), !dbg !20
  store i64 %call9, ptr %out, align 8, !dbg !20, !tbaa !15
    #dbg_declare(ptr %out, !8, !DIExpression(), !21)
  %i = alloca i64, align 8, !dbg !22
  store i64 0, ptr %i, align 8, !dbg !22, !tbaa !15
    #dbg_declare(ptr %i, !9, !DIExpression(), !23)
  br label %while.cond, !dbg !24

while.cond:                                       ; preds = %while.end32, %entry
  %i10 = load i64, ptr %i, align 8, !dbg !24, !tbaa !15
  %p11 = load i64, ptr %p, align 8, !dbg !24, !tbaa !15
  %call12 = call i64 @svd_peripheral_register_count(i64 %p11), !dbg !24
  %lt = icmp slt i64 %i10, %call12, !dbg !24
  %lt.i64 = zext i1 %lt to i64, !dbg !24
  %cond = trunc i64 %lt.i64 to i1, !dbg !24
  br i1 %cond, label %while.body, label %while.end, !dbg !24

while.body:                                       ; preds = %while.cond
  %p13 = load i64, ptr %p, align 8, !dbg !25, !tbaa !15
  %i14 = load i64, ptr %i, align 8, !dbg !25, !tbaa !15
  %call15 = call i64 @svd_peripheral_register_name(i64 %p13, i64 %i14), !dbg !25
  %reg_name = alloca i64, align 8, !dbg !25
  store i64 %call15, ptr %reg_name, align 8, !dbg !25
    #dbg_declare(ptr %reg_name, !10, !DIExpression(), !26)
  %call16 = call i64 @svd_lower_ident(i64 %call15), !dbg !27
  %reg_ident = alloca i64, align 8, !dbg !27
  store i64 %call16, ptr %reg_ident, align 8, !dbg !27
    #dbg_declare(ptr %reg_ident, !11, !DIExpression(), !28)
  %call17 = call i64 @cat3(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %call16), !dbg !29
  %full_ident = alloca i64, align 8, !dbg !29
  store i64 %call17, ptr %full_ident, align 8, !dbg !29
    #dbg_declare(ptr %full_ident, !12, !DIExpression(), !30)
  %out18 = load i64, ptr %out, align 8, !dbg !31, !tbaa !15
  %p19 = load i64, ptr %p, align 8, !dbg !31, !tbaa !15
  %i20 = load i64, ptr %i, align 8, !dbg !31, !tbaa !15
  %call21 = call i64 @svd_peripheral_register_offset(i64 %p19, i64 %i20), !dbg !31
  %p22 = load i64, ptr %p, align 8, !dbg !31, !tbaa !15
  %i23 = load i64, ptr %i, align 8, !dbg !31, !tbaa !15
  %call24 = call i64 @svd_peripheral_register_size(i64 %p22, i64 %i23), !dbg !31
  %p25 = load i64, ptr %p, align 8, !dbg !31, !tbaa !15
  %i26 = load i64, ptr %i, align 8, !dbg !31, !tbaa !15
  %call27 = call i64 @svd_peripheral_register_access(i64 %p25, i64 %i26), !dbg !31
  %call28 = call i64 @svd_gen_register(i64 %call17, i64 %call21, i64 %call24, i64 %call27), !dbg !31
  %call29 = call i64 @cat2(i64 %out18, i64 %call28), !dbg !31
  store i64 %call29, ptr %out, align 8, !dbg !31, !tbaa !15
  %j = alloca i64, align 8, !dbg !32
  store i64 0, ptr %j, align 8, !dbg !32, !tbaa !15
    #dbg_declare(ptr %j, !13, !DIExpression(), !33)
  br label %while.cond30, !dbg !34

while.end:                                        ; preds = %while.cond
  %out64 = load i64, ptr %out, align 8, !dbg !35, !tbaa !15
  ret i64 %out64, !dbg !35

while.cond30:                                     ; preds = %merge, %while.body
  %j33 = load i64, ptr %j, align 8, !dbg !34, !tbaa !15
  %p34 = load i64, ptr %p, align 8, !dbg !34, !tbaa !15
  %call35 = call i64 @svd_peripheral_field_count(i64 %p34), !dbg !34
  %lt36 = icmp slt i64 %j33, %call35, !dbg !34
  %lt.i6437 = zext i1 %lt36 to i64, !dbg !34
  %cond38 = trunc i64 %lt.i6437 to i1, !dbg !34
  br i1 %cond38, label %while.body31, label %while.end32, !dbg !34

while.body31:                                     ; preds = %while.cond30
  %p39 = load i64, ptr %p, align 8, !dbg !34, !tbaa !15
  %j40 = load i64, ptr %j, align 8, !dbg !34, !tbaa !15
  %call41 = call i64 @svd_peripheral_field_reg_index(i64 %p39, i64 %j40), !dbg !34
  %i42 = load i64, ptr %i, align 8, !dbg !34, !tbaa !15
  %eq = icmp eq i64 %call41, %i42, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %cond43 = trunc i64 %eq.i64 to i1, !dbg !34
  br i1 %cond43, label %then, label %else, !dbg !34

while.end32:                                      ; preds = %while.cond30
  %i62 = load i64, ptr %i, align 8, !dbg !36, !tbaa !15
  %add63 = add i64 %i62, 1, !dbg !36
  store i64 %add63, ptr %i, align 8, !dbg !36, !tbaa !15
  br label %while.cond, !dbg !36

then:                                             ; preds = %while.body31
  %out44 = load i64, ptr %out, align 8, !dbg !37, !tbaa !15
  %p45 = load i64, ptr %p, align 8, !dbg !37, !tbaa !15
  %j46 = load i64, ptr %j, align 8, !dbg !37, !tbaa !15
  %call47 = call i64 @svd_peripheral_field_name(i64 %p45, i64 %j46), !dbg !37
  %call48 = call i64 @svd_lower_ident(i64 %call47), !dbg !37
  %call49 = call i64 @cat5(i64 %call, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), i64 %call16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), i64 %call48), !dbg !37
  %p50 = load i64, ptr %p, align 8, !dbg !37, !tbaa !15
  %j51 = load i64, ptr %j, align 8, !dbg !37, !tbaa !15
  %call52 = call i64 @svd_peripheral_field_bit_offset(i64 %p50, i64 %j51), !dbg !37
  %p53 = load i64, ptr %p, align 8, !dbg !37, !tbaa !15
  %j54 = load i64, ptr %j, align 8, !dbg !37, !tbaa !15
  %call55 = call i64 @svd_peripheral_field_bit_width(i64 %p53, i64 %j54), !dbg !37
  %p56 = load i64, ptr %p, align 8, !dbg !37, !tbaa !15
  %j57 = load i64, ptr %j, align 8, !dbg !37, !tbaa !15
  %call58 = call i64 @svd_peripheral_field_access(i64 %p56, i64 %j57), !dbg !37
  %call59 = call i64 @gen_named_field(i64 %call49, i64 %call52, i64 %call55, i64 %call58), !dbg !37
  %call60 = call i64 @cat2(i64 %out44, i64 %call59), !dbg !37
  store i64 %call60, ptr %out, align 8, !dbg !37, !tbaa !15
  br label %merge, !dbg !37

else:                                             ; preds = %while.body31
  br label %merge, !dbg !37

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call60, %then ], [ 0, %else ], !dbg !37
  %j61 = load i64, ptr %j, align 8, !dbg !38, !tbaa !15
  %add = add i64 %j61, 1, !dbg !38
  store i64 %add, ptr %j, align 8, !dbg !38, !tbaa !15
  br label %while.cond30, !dbg !38
}

define internal i64 @svd_lower_ident(i64 %0) !dbg !39 {
entry:
  %s = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %s, align 8, !dbg !45
  %out = alloca i64, align 8, !dbg !47
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !47, !tbaa !15
    #dbg_declare(ptr %out, !41, !DIExpression(), !48)
  %i = alloca i64, align 8, !dbg !49
  store i64 0, ptr %i, align 8, !dbg !49, !tbaa !15
    #dbg_declare(ptr %i, !42, !DIExpression(), !50)
  br label %while.cond, !dbg !51

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !51, !tbaa !15
  %s2 = load i64, ptr %s, align 8, !dbg !51, !tbaa !15
  %call = call i64 @len(i64 %s2), !dbg !51
  %lt = icmp slt i64 %i1, %call, !dbg !51
  %lt.i64 = zext i1 %lt to i64, !dbg !51
  %cond = trunc i64 %lt.i64 to i1, !dbg !51
  br i1 %cond, label %while.body, label %while.end, !dbg !51

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !52, !tbaa !15
  %i4 = load i64, ptr %i, align 8, !dbg !52, !tbaa !15
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !52
  %ch = alloca i64, align 8, !dbg !52
  store i64 %chr, ptr %ch, align 8, !dbg !52
    #dbg_declare(ptr %ch, !43, !DIExpression(), !53)
  %s5 = load i64, ptr %s, align 8, !dbg !54, !tbaa !15
  %i6 = load i64, ptr %i, align 8, !dbg !54, !tbaa !15
  %i7 = load i64, ptr %i, align 8, !dbg !54, !tbaa !15
  %add = add i64 %i7, 1, !dbg !54
  %call8 = call i64 @slice(i64 %s5, i64 %i6, i64 %add), !dbg !54
  %piece = alloca i64, align 8, !dbg !54
  store i64 %call8, ptr %piece, align 8, !dbg !54
    #dbg_declare(ptr %piece, !44, !DIExpression(), !55)
  %out9 = load i64, ptr %out, align 8, !dbg !56, !tbaa !15
  %call10 = call i64 @map_piece(i64 %call8, i64 %chr, i64 1), !dbg !56
  %call11 = call i64 @cat2(i64 %out9, i64 %call10), !dbg !56
  store i64 %call11, ptr %out, align 8, !dbg !56, !tbaa !15
  %i12 = load i64, ptr %i, align 8, !dbg !57, !tbaa !15
  %add13 = add i64 %i12, 1, !dbg !57
  store i64 %add13, ptr %i, align 8, !dbg !57, !tbaa !15
  br label %while.cond, !dbg !57

while.end:                                        ; preds = %while.cond
  %out14 = load i64, ptr %out, align 8, !dbg !58, !tbaa !15
  ret i64 %out14, !dbg !58
}

define internal i64 @svd_gen_struct_block(i64 %0, i64 %1) !dbg !59 {
entry:
  %name = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %name, align 8, !dbg !62
  %base_address = alloca i64, align 8, !dbg !62
  store i64 %1, ptr %base_address, align 8, !dbg !62
  %out = alloca i64, align 8, !dbg !74
  %name1 = load i64, ptr %name, align 8, !dbg !74, !tbaa !15
  %call = call i64 @cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !74
  store i64 %call, ptr %out, align 8, !dbg !74, !tbaa !15
    #dbg_declare(ptr %out, !61, !DIExpression(), !75)
  %out2 = load i64, ptr %out, align 8, !dbg !76, !tbaa !15
  %call3 = call i64 @cat2(i64 %out2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !76
  store i64 %call3, ptr %out, align 8, !dbg !76, !tbaa !15
  %out4 = load i64, ptr %out, align 8, !dbg !77, !tbaa !15
  %name5 = load i64, ptr %name, align 8, !dbg !77, !tbaa !15
  %call6 = call i64 @svd_upper_ident(i64 %name5), !dbg !77
  %call7 = call i64 @cat3(i64 %out4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %call6), !dbg !77
  store i64 %call7, ptr %out, align 8, !dbg !77, !tbaa !15
  %out8 = load i64, ptr %out, align 8, !dbg !78, !tbaa !15
  %base_address9 = load i64, ptr %base_address, align 8, !dbg !78, !tbaa !15
  %call10 = call i64 @__vela_i64_to_string(i64 %base_address9), !dbg !78
  %call11 = call i64 @cat4(i64 %out8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 %call10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !78
  store i64 %call11, ptr %out, align 8, !dbg !78, !tbaa !15
  %out12 = load i64, ptr %out, align 8, !dbg !79, !tbaa !15
  ret i64 %out12, !dbg !79
}

declare i64 @svd_peripheral_register_count(i64)

declare i64 @svd_peripheral_register_name(i64, i64)

define internal i64 @cat3(i64 %0, i64 %1, i64 %2) !dbg !80 {
entry:
  %a = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %a, align 8, !dbg !81
  %b = alloca i64, align 8, !dbg !81
  store i64 %1, ptr %b, align 8, !dbg !81
  %c = alloca i64, align 8, !dbg !81
  store i64 %2, ptr %c, align 8, !dbg !81
  %a1 = load i64, ptr %a, align 8, !dbg !83, !tbaa !15
  %b2 = load i64, ptr %b, align 8, !dbg !83, !tbaa !15
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !83
  %c3 = load i64, ptr %c, align 8, !dbg !83, !tbaa !15
  %call4 = call i64 @__vela_string_concat(i64 %call, i64 %c3), !dbg !83
  ret i64 %call4, !dbg !83
}

define internal i64 @cat2(i64 %0, i64 %1) !dbg !82 {
entry:
  %a = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %a, align 8, !dbg !84
  %b = alloca i64, align 8, !dbg !84
  store i64 %1, ptr %b, align 8, !dbg !84
  %a1 = load i64, ptr %a, align 8, !dbg !81, !tbaa !15
  %b2 = load i64, ptr %b, align 8, !dbg !81, !tbaa !15
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !81
  ret i64 %call, !dbg !81
}

define i64 @svd_gen_register(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !86 {
entry:
  %reg_name = alloca i64, align 8, !dbg !35
  store i64 %0, ptr %reg_name, align 8, !dbg !35
  %reg_offset = alloca i64, align 8, !dbg !35
  store i64 %1, ptr %reg_offset, align 8, !dbg !35
  %reg_size = alloca i64, align 8, !dbg !35
  store i64 %2, ptr %reg_size, align 8, !dbg !35
  %reg_access = alloca i64, align 8, !dbg !35
  store i64 %3, ptr %reg_access, align 8, !dbg !35
  %out = alloca i64, align 8, !dbg !91
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !91, !tbaa !15
    #dbg_declare(ptr %out, !88, !DIExpression(), !92)
  %reg_size1 = load i64, ptr %reg_size, align 8, !dbg !93, !tbaa !15
  %call = call i64 @svd_width_name(i64 %reg_size1), !dbg !93
  %width_name = alloca i64, align 8, !dbg !93
  store i64 %call, ptr %width_name, align 8, !dbg !93
    #dbg_declare(ptr %width_name, !89, !DIExpression(), !94)
  %reg_offset2 = load i64, ptr %reg_offset, align 8, !dbg !95, !tbaa !15
  %call3 = call i64 @__vela_i64_to_string(i64 %reg_offset2), !dbg !95
  %offset_text = alloca i64, align 8, !dbg !95
  store i64 %call3, ptr %offset_text, align 8, !dbg !95
    #dbg_declare(ptr %offset_text, !90, !DIExpression(), !96)
  %reg_access4 = load i64, ptr %reg_access, align 8, !dbg !95, !tbaa !15
  %ne = icmp ne i64 %reg_access4, 1, !dbg !95
  %ne.i64 = zext i1 %ne to i64, !dbg !95
  %cond = trunc i64 %ne.i64 to i1, !dbg !95
  br i1 %cond, label %then, label %else, !dbg !95

then:                                             ; preds = %entry
  %out5 = load i64, ptr %out, align 8, !dbg !97, !tbaa !15
  %reg_name6 = load i64, ptr %reg_name, align 8, !dbg !97, !tbaa !15
  %call7 = call i64 @cat5(i64 %out5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), i64 %reg_name6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %call), !dbg !97
  store i64 %call7, ptr %out, align 8, !dbg !97, !tbaa !15
  %out8 = load i64, ptr %out, align 8, !dbg !98, !tbaa !15
  %call9 = call i64 @cat4(i64 %out8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !98
  store i64 %call9, ptr %out, align 8, !dbg !98, !tbaa !15
  br label %merge, !dbg !98

else:                                             ; preds = %entry
  br label %merge, !dbg !98

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call9, %then ], [ 0, %else ], !dbg !98
  %reg_access10 = load i64, ptr %reg_access, align 8, !dbg !98, !tbaa !15
  %ne11 = icmp ne i64 %reg_access10, 0, !dbg !98
  %ne.i6412 = zext i1 %ne11 to i64, !dbg !98
  %cond13 = trunc i64 %ne.i6412 to i1, !dbg !98
  br i1 %cond13, label %then14, label %else15, !dbg !98

then14:                                           ; preds = %merge
  %out17 = load i64, ptr %out, align 8, !dbg !99, !tbaa !15
  %reg_name18 = load i64, ptr %reg_name, align 8, !dbg !99, !tbaa !15
  %call19 = call i64 @cat5(i64 %out17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %reg_name18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %call), !dbg !99
  store i64 %call19, ptr %out, align 8, !dbg !99, !tbaa !15
  %out20 = load i64, ptr %out, align 8, !dbg !100, !tbaa !15
  %call21 = call i64 @cat4(i64 %out20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !100
  store i64 %call21, ptr %out, align 8, !dbg !100, !tbaa !15
  br label %merge16, !dbg !100

else15:                                           ; preds = %merge
  br label %merge16, !dbg !100

merge16:                                          ; preds = %else15, %then14
  %ifval22 = phi i64 [ %call21, %then14 ], [ 0, %else15 ], !dbg !100
  %out23 = load i64, ptr %out, align 8, !dbg !101, !tbaa !15
  ret i64 %out23, !dbg !101
}

declare i64 @svd_peripheral_register_offset(i64, i64)

declare i64 @svd_peripheral_register_size(i64, i64)

declare i64 @svd_peripheral_register_access(i64, i64)

declare i64 @svd_peripheral_field_count(i64)

declare i64 @svd_peripheral_field_reg_index(i64, i64)

define internal i64 @gen_named_field(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !63 {
entry:
  %name = alloca i64, align 8, !dbg !102
  store i64 %0, ptr %name, align 8, !dbg !102
  %bit_offset = alloca i64, align 8, !dbg !102
  store i64 %1, ptr %bit_offset, align 8, !dbg !102
  %bit_width = alloca i64, align 8, !dbg !102
  store i64 %2, ptr %bit_width, align 8, !dbg !102
  %access = alloca i64, align 8, !dbg !102
  store i64 %3, ptr %access, align 8, !dbg !102
  %bit_width1 = load i64, ptr %bit_width, align 8, !dbg !107, !tbaa !15
  %call = call i64 @svd_field_mask(i64 %bit_width1), !dbg !107
  %low_mask = alloca i64, align 8, !dbg !107
  store i64 %call, ptr %low_mask, align 8, !dbg !107
    #dbg_declare(ptr %low_mask, !65, !DIExpression(), !108)
  %bit_offset2 = load i64, ptr %bit_offset, align 8, !dbg !109, !tbaa !15
  %bit_width3 = load i64, ptr %bit_width, align 8, !dbg !109, !tbaa !15
  %call4 = call i64 @svd_field_shifted_mask(i64 %bit_offset2, i64 %bit_width3), !dbg !109
  %shifted_mask = alloca i64, align 8, !dbg !109
  store i64 %call4, ptr %shifted_mask, align 8, !dbg !109
    #dbg_declare(ptr %shifted_mask, !66, !DIExpression(), !110)
  %name5 = load i64, ptr %name, align 8, !dbg !111, !tbaa !15
  %call6 = call i64 @cat2(i64 %name5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !111
  %getter_name = alloca i64, align 8, !dbg !111
  store i64 %call6, ptr %getter_name, align 8, !dbg !111
    #dbg_declare(ptr %getter_name, !67, !DIExpression(), !112)
  %name7 = load i64, ptr %name, align 8, !dbg !113, !tbaa !15
  %call8 = call i64 @cat2(i64 %name7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !113
  %setter_name = alloca i64, align 8, !dbg !113
  store i64 %call8, ptr %setter_name, align 8, !dbg !113
    #dbg_declare(ptr %setter_name, !68, !DIExpression(), !114)
  %bit_offset9 = load i64, ptr %bit_offset, align 8, !dbg !115, !tbaa !15
  %call10 = call i64 @__vela_i64_to_string(i64 %bit_offset9), !dbg !115
  %shift_text = alloca i64, align 8, !dbg !115
  store i64 %call10, ptr %shift_text, align 8, !dbg !115
    #dbg_declare(ptr %shift_text, !69, !DIExpression(), !116)
  %call11 = call i64 @__vela_i64_to_string(i64 %call), !dbg !117
  %low_mask_text = alloca i64, align 8, !dbg !117
  store i64 %call11, ptr %low_mask_text, align 8, !dbg !117
    #dbg_declare(ptr %low_mask_text, !70, !DIExpression(), !118)
  %call12 = call i64 @__vela_i64_to_string(i64 %call4), !dbg !119
  %shifted_mask_text = alloca i64, align 8, !dbg !119
  store i64 %call12, ptr %shifted_mask_text, align 8, !dbg !119
    #dbg_declare(ptr %shifted_mask_text, !71, !DIExpression(), !120)
  %sub = sub i64 -1, %call4, !dbg !121
  %call13 = call i64 @__vela_i64_to_string(i64 %sub), !dbg !121
  %clear_mask_text = alloca i64, align 8, !dbg !121
  store i64 %call13, ptr %clear_mask_text, align 8, !dbg !121
    #dbg_declare(ptr %clear_mask_text, !72, !DIExpression(), !122)
  %out = alloca i64, align 8, !dbg !123
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !123, !tbaa !15
    #dbg_declare(ptr %out, !73, !DIExpression(), !124)
  %access14 = load i64, ptr %access, align 8, !dbg !123, !tbaa !15
  %ne = icmp ne i64 %access14, 1, !dbg !123
  %ne.i64 = zext i1 %ne to i64, !dbg !123
  %cond = trunc i64 %ne.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  %out15 = load i64, ptr %out, align 8, !dbg !125, !tbaa !15
  %call16 = call i64 @cat5(i64 %out15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), i64 %call10), !dbg !125
  store i64 %call16, ptr %out, align 8, !dbg !125, !tbaa !15
  %out17 = load i64, ptr %out, align 8, !dbg !126, !tbaa !15
  %call18 = call i64 @cat4(i64 %out17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !126
  store i64 %call18, ptr %out, align 8, !dbg !126, !tbaa !15
  br label %merge, !dbg !126

else:                                             ; preds = %entry
  br label %merge, !dbg !126

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call18, %then ], [ 0, %else ], !dbg !126
  %access19 = load i64, ptr %access, align 8, !dbg !126, !tbaa !15
  %ne20 = icmp ne i64 %access19, 0, !dbg !126
  %ne.i6421 = zext i1 %ne20 to i64, !dbg !126
  %cond22 = trunc i64 %ne.i6421 to i1, !dbg !126
  br i1 %cond22, label %then23, label %else24, !dbg !126

then23:                                           ; preds = %merge
  %out26 = load i64, ptr %out, align 8, !dbg !127, !tbaa !15
  %call27 = call i64 @cat5(i64 %out26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %call8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), i64 %call12), !dbg !127
  store i64 %call27, ptr %out, align 8, !dbg !127, !tbaa !15
  %out28 = load i64, ptr %out, align 8, !dbg !128, !tbaa !15
  %call29 = call i64 @cat2(i64 %out28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !128
  store i64 %call29, ptr %out, align 8, !dbg !128, !tbaa !15
  %out30 = load i64, ptr %out, align 8, !dbg !129, !tbaa !15
  %call31 = call i64 @cat3(i64 %out30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 %call13), !dbg !129
  store i64 %call31, ptr %out, align 8, !dbg !129, !tbaa !15
  %out32 = load i64, ptr %out, align 8, !dbg !130, !tbaa !15
  %call33 = call i64 @cat5(i64 %out32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %call10), !dbg !130
  store i64 %call33, ptr %out, align 8, !dbg !130, !tbaa !15
  %out34 = load i64, ptr %out, align 8, !dbg !131, !tbaa !15
  %call35 = call i64 @cat2(i64 %out34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !131
  store i64 %call35, ptr %out, align 8, !dbg !131, !tbaa !15
  br label %merge25, !dbg !131

else24:                                           ; preds = %merge
  br label %merge25, !dbg !131

merge25:                                          ; preds = %else24, %then23
  %ifval36 = phi i64 [ %call35, %then23 ], [ 0, %else24 ], !dbg !131
  %out37 = load i64, ptr %out, align 8, !dbg !62, !tbaa !15
  ret i64 %out37, !dbg !62
}

define internal i64 @cat5(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !132 {
entry:
  %a = alloca i64, align 8, !dbg !133
  store i64 %0, ptr %a, align 8, !dbg !133
  %b = alloca i64, align 8, !dbg !133
  store i64 %1, ptr %b, align 8, !dbg !133
  %c = alloca i64, align 8, !dbg !133
  store i64 %2, ptr %c, align 8, !dbg !133
  %d = alloca i64, align 8, !dbg !133
  store i64 %3, ptr %d, align 8, !dbg !133
  %e = alloca i64, align 8, !dbg !133
  store i64 %4, ptr %e, align 8, !dbg !133
  %a1 = load i64, ptr %a, align 8, !dbg !135, !tbaa !15
  %b2 = load i64, ptr %b, align 8, !dbg !135, !tbaa !15
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !135
  %c3 = load i64, ptr %c, align 8, !dbg !135, !tbaa !15
  %d4 = load i64, ptr %d, align 8, !dbg !135, !tbaa !15
  %call5 = call i64 @__vela_string_concat(i64 %c3, i64 %d4), !dbg !135
  %call6 = call i64 @__vela_string_concat(i64 %call, i64 %call5), !dbg !135
  %e7 = load i64, ptr %e, align 8, !dbg !135, !tbaa !15
  %call8 = call i64 @__vela_string_concat(i64 %call6, i64 %e7), !dbg !135
  ret i64 %call8, !dbg !135
}

declare i64 @svd_peripheral_field_name(i64, i64)

declare i64 @svd_peripheral_field_bit_offset(i64, i64)

declare i64 @svd_peripheral_field_bit_width(i64, i64)

declare i64 @svd_peripheral_field_access(i64, i64)

define internal i64 @svd_width_name(i64 %0) !dbg !46 {
entry:
  %bits = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %bits, align 8, !dbg !79
  %bits1 = load i64, ptr %bits, align 8, !dbg !79, !tbaa !15
  %le = icmp sle i64 %bits1, 8, !dbg !79
  %le.i64 = zext i1 %le to i64, !dbg !79
  %cond = trunc i64 %le.i64 to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), !dbg !136

else:                                             ; preds = %entry
  br label %merge, !dbg !136

merge:                                            ; preds = %else
  %bits2 = load i64, ptr %bits, align 8, !dbg !136, !tbaa !15
  %le3 = icmp sle i64 %bits2, 16, !dbg !136
  %le.i644 = zext i1 %le3 to i64, !dbg !136
  %cond5 = trunc i64 %le.i644 to i1, !dbg !136
  br i1 %cond5, label %then6, label %else7, !dbg !136

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !137

else7:                                            ; preds = %merge
  br label %merge8, !dbg !137

merge8:                                           ; preds = %else7
  %bits9 = load i64, ptr %bits, align 8, !dbg !137, !tbaa !15
  %le10 = icmp sle i64 %bits9, 32, !dbg !137
  %le.i6411 = zext i1 %le10 to i64, !dbg !137
  %cond12 = trunc i64 %le.i6411 to i1, !dbg !137
  br i1 %cond12, label %then13, label %else14, !dbg !137

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !138

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !138

merge15:                                          ; preds = %else14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), !dbg !45
}

define internal i64 @cat4(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !134 {
entry:
  %a = alloca i64, align 8, !dbg !83
  store i64 %0, ptr %a, align 8, !dbg !83
  %b = alloca i64, align 8, !dbg !83
  store i64 %1, ptr %b, align 8, !dbg !83
  %c = alloca i64, align 8, !dbg !83
  store i64 %2, ptr %c, align 8, !dbg !83
  %d = alloca i64, align 8, !dbg !83
  store i64 %3, ptr %d, align 8, !dbg !83
  %a1 = load i64, ptr %a, align 8, !dbg !133, !tbaa !15
  %b2 = load i64, ptr %b, align 8, !dbg !133, !tbaa !15
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !133
  %c3 = load i64, ptr %c, align 8, !dbg !133, !tbaa !15
  %d4 = load i64, ptr %d, align 8, !dbg !133, !tbaa !15
  %call5 = call i64 @__vela_string_concat(i64 %c3, i64 %d4), !dbg !133
  %call6 = call i64 @__vela_string_concat(i64 %call, i64 %call5), !dbg !133
  ret i64 %call6, !dbg !133
}

define i64 @svd_gen_field(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !139 {
entry:
  %name = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %name, align 8, !dbg !101
  %bit_offset = alloca i64, align 8, !dbg !101
  store i64 %1, ptr %bit_offset, align 8, !dbg !101
  %bit_width = alloca i64, align 8, !dbg !101
  store i64 %2, ptr %bit_width, align 8, !dbg !101
  %access = alloca i64, align 8, !dbg !101
  store i64 %3, ptr %access, align 8, !dbg !101
  %name1 = load i64, ptr %name, align 8, !dbg !140, !tbaa !15
  %bit_offset2 = load i64, ptr %bit_offset, align 8, !dbg !140, !tbaa !15
  %bit_width3 = load i64, ptr %bit_width, align 8, !dbg !140, !tbaa !15
  %access4 = load i64, ptr %access, align 8, !dbg !140, !tbaa !15
  %call = call i64 @gen_named_field(i64 %name1, i64 %bit_offset2, i64 %bit_width3, i64 %access4), !dbg !140
  ret i64 %call, !dbg !140
}

define i64 @svd_gen_device_header(i64 %0) !dbg !103 {
entry:
  %dev = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %dev, align 8, !dbg !140
  %dev1 = load i64, ptr %dev, align 8, !dbg !141, !tbaa !15
  %call = call i64 @svd_device_peripheral_count(i64 %dev1), !dbg !141
  %periph_count = alloca i64, align 8, !dbg !141
  store i64 %call, ptr %periph_count, align 8, !dbg !141
    #dbg_declare(ptr %periph_count, !105, !DIExpression(), !142)
  %out = alloca i64, align 8, !dbg !143
  %dev2 = load i64, ptr %dev, align 8, !dbg !143, !tbaa !15
  %s.ptr = inttoptr i64 %dev2 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !143
  %name = load i64, ptr %field, align 8, !dbg !143
  %call3 = call i64 @cat3(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !143
  store i64 %call3, ptr %out, align 8, !dbg !143, !tbaa !15
    #dbg_declare(ptr %out, !106, !DIExpression(), !144)
  %out4 = load i64, ptr %out, align 8, !dbg !145, !tbaa !15
  %dev5 = load i64, ptr %dev, align 8, !dbg !145, !tbaa !15
  %s.ptr6 = inttoptr i64 %dev5 to ptr, !dbg !145
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !145
  %cpu_name = load i64, ptr %field7, align 8, !dbg !145
  %call8 = call i64 @cat3(i64 %out4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), i64 %cpu_name), !dbg !145
  store i64 %call8, ptr %out, align 8, !dbg !145, !tbaa !15
  %out9 = load i64, ptr %out, align 8, !dbg !146, !tbaa !15
  %dev10 = load i64, ptr %dev, align 8, !dbg !146, !tbaa !15
  %s.ptr11 = inttoptr i64 %dev10 to ptr, !dbg !146
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !146
  %cpu_revision = load i64, ptr %field12, align 8, !dbg !146
  %call13 = call i64 @cat3(i64 %out9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %cpu_revision), !dbg !146
  store i64 %call13, ptr %out, align 8, !dbg !146, !tbaa !15
  %out14 = load i64, ptr %out, align 8, !dbg !147, !tbaa !15
  %dev15 = load i64, ptr %dev, align 8, !dbg !147, !tbaa !15
  %s.ptr16 = inttoptr i64 %dev15 to ptr, !dbg !147
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !147
  %endian = load i64, ptr %field17, align 8, !dbg !147
  %call18 = call i64 @cat3(i64 %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %endian), !dbg !147
  store i64 %call18, ptr %out, align 8, !dbg !147, !tbaa !15
  %out19 = load i64, ptr %out, align 8, !dbg !148, !tbaa !15
  %call20 = call i64 @__vela_i64_to_string(i64 %call), !dbg !148
  %call21 = call i64 @cat3(i64 %out19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %call20), !dbg !148
  store i64 %call21, ptr %out, align 8, !dbg !148, !tbaa !15
  %out22 = load i64, ptr %out, align 8, !dbg !149, !tbaa !15
  %dev23 = load i64, ptr %dev, align 8, !dbg !149, !tbaa !15
  %s.ptr24 = inttoptr i64 %dev23 to ptr, !dbg !149
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 5, !dbg !149
  %width = load i64, ptr %field25, align 8, !dbg !149
  %call26 = call i64 @__vela_i64_to_string(i64 %width), !dbg !149
  %call27 = call i64 @cat3(i64 %out22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %call26), !dbg !149
  store i64 %call27, ptr %out, align 8, !dbg !149, !tbaa !15
  %out28 = load i64, ptr %out, align 8, !dbg !150, !tbaa !15
  %call29 = call i64 @cat2(i64 %out28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !150
  store i64 %call29, ptr %out, align 8, !dbg !150, !tbaa !15
  %out30 = load i64, ptr %out, align 8, !dbg !102, !tbaa !15
  ret i64 %out30, !dbg !102
}

declare i64 @svd_device_peripheral_count(i64)

declare i64 @svd_field_mask(i64)

declare i64 @svd_field_shifted_mask(i64, i64)

define internal i64 @svd_upper_ident(i64 %0) !dbg !151 {
entry:
  %s = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %s, align 8, !dbg !58
  %out = alloca i64, align 8, !dbg !157
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !157, !tbaa !15
    #dbg_declare(ptr %out, !153, !DIExpression(), !158)
  %i = alloca i64, align 8, !dbg !159
  store i64 0, ptr %i, align 8, !dbg !159, !tbaa !15
    #dbg_declare(ptr %i, !154, !DIExpression(), !160)
  br label %while.cond, !dbg !161

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !161, !tbaa !15
  %s2 = load i64, ptr %s, align 8, !dbg !161, !tbaa !15
  %call = call i64 @len(i64 %s2), !dbg !161
  %lt = icmp slt i64 %i1, %call, !dbg !161
  %lt.i64 = zext i1 %lt to i64, !dbg !161
  %cond = trunc i64 %lt.i64 to i1, !dbg !161
  br i1 %cond, label %while.body, label %while.end, !dbg !161

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !162, !tbaa !15
  %i4 = load i64, ptr %i, align 8, !dbg !162, !tbaa !15
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !162
  %ch = alloca i64, align 8, !dbg !162
  store i64 %chr, ptr %ch, align 8, !dbg !162
    #dbg_declare(ptr %ch, !155, !DIExpression(), !163)
  %s5 = load i64, ptr %s, align 8, !dbg !164, !tbaa !15
  %i6 = load i64, ptr %i, align 8, !dbg !164, !tbaa !15
  %i7 = load i64, ptr %i, align 8, !dbg !164, !tbaa !15
  %add = add i64 %i7, 1, !dbg !164
  %call8 = call i64 @slice(i64 %s5, i64 %i6, i64 %add), !dbg !164
  %piece = alloca i64, align 8, !dbg !164
  store i64 %call8, ptr %piece, align 8, !dbg !164
    #dbg_declare(ptr %piece, !156, !DIExpression(), !165)
  %out9 = load i64, ptr %out, align 8, !dbg !166, !tbaa !15
  %call10 = call i64 @map_piece(i64 %call8, i64 %chr, i64 0), !dbg !166
  %call11 = call i64 @cat2(i64 %out9, i64 %call10), !dbg !166
  store i64 %call11, ptr %out, align 8, !dbg !166, !tbaa !15
  %i12 = load i64, ptr %i, align 8, !dbg !167, !tbaa !15
  %add13 = add i64 %i12, 1, !dbg !167
  store i64 %add13, ptr %i, align 8, !dbg !167, !tbaa !15
  br label %while.cond, !dbg !167

while.end:                                        ; preds = %while.cond
  %out14 = load i64, ptr %out, align 8, !dbg !168, !tbaa !15
  ret i64 %out14, !dbg !168
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

declare i64 @slice(i64, i64, i64)

define internal i64 @map_piece(i64 %0, i64 %1, i64 %2) !dbg !85 {
entry:
  %piece = alloca i64, align 8, !dbg !168
  store i64 %0, ptr %piece, align 8, !dbg !168
  %ch = alloca i64, align 8, !dbg !168
  store i64 %1, ptr %ch, align 8, !dbg !168
  %lower = alloca i64, align 8, !dbg !168
  store i64 %2, ptr %lower, align 8, !dbg !168
  %ch1 = load i64, ptr %ch, align 8, !dbg !168, !tbaa !15
  %eq = icmp eq i64 %ch1, 45, !dbg !168
  %eq.i64 = zext i1 %eq to i64, !dbg !168
  %cond = trunc i64 %eq.i64 to i1, !dbg !168
  br i1 %cond, label %then, label %else, !dbg !168

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), !dbg !169

else:                                             ; preds = %entry
  br label %merge, !dbg !169

merge:                                            ; preds = %else
  %lower2 = load i64, ptr %lower, align 8, !dbg !169, !tbaa !15
  %cond3 = trunc i64 %lower2 to i1, !dbg !169
  br i1 %cond3, label %then4, label %else5, !dbg !169

then4:                                            ; preds = %merge
  %ch7 = load i64, ptr %ch, align 8, !dbg !169, !tbaa !15
  %eq8 = icmp eq i64 %ch7, 65, !dbg !169
  %eq.i649 = zext i1 %eq8 to i64, !dbg !169
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !169
  br i1 %cond10, label %then11, label %else12, !dbg !169

else5:                                            ; preds = %merge
  br label %merge6, !dbg !170

merge6:                                           ; preds = %else5
  %ch190 = load i64, ptr %ch, align 8, !dbg !170, !tbaa !15
  %eq191 = icmp eq i64 %ch190, 97, !dbg !170
  %eq.i64192 = zext i1 %eq191 to i64, !dbg !170
  %cond193 = trunc i64 %eq.i64192 to i1, !dbg !170
  br i1 %cond193, label %then194, label %else195, !dbg !170

then11:                                           ; preds = %then4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), !dbg !171

else12:                                           ; preds = %then4
  br label %merge13, !dbg !171

merge13:                                          ; preds = %else12
  %ch14 = load i64, ptr %ch, align 8, !dbg !171, !tbaa !15
  %eq15 = icmp eq i64 %ch14, 66, !dbg !171
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !171
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !171
  br i1 %cond17, label %then18, label %else19, !dbg !171

then18:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !172

else19:                                           ; preds = %merge13
  br label %merge20, !dbg !172

merge20:                                          ; preds = %else19
  %ch21 = load i64, ptr %ch, align 8, !dbg !172, !tbaa !15
  %eq22 = icmp eq i64 %ch21, 67, !dbg !172
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !172
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !172
  br i1 %cond24, label %then25, label %else26, !dbg !172

then25:                                           ; preds = %merge20
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), !dbg !173

else26:                                           ; preds = %merge20
  br label %merge27, !dbg !173

merge27:                                          ; preds = %else26
  %ch28 = load i64, ptr %ch, align 8, !dbg !173, !tbaa !15
  %eq29 = icmp eq i64 %ch28, 68, !dbg !173
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !173
  %cond31 = trunc i64 %eq.i6430 to i1, !dbg !173
  br i1 %cond31, label %then32, label %else33, !dbg !173

then32:                                           ; preds = %merge27
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), !dbg !174

else33:                                           ; preds = %merge27
  br label %merge34, !dbg !174

merge34:                                          ; preds = %else33
  %ch35 = load i64, ptr %ch, align 8, !dbg !174, !tbaa !15
  %eq36 = icmp eq i64 %ch35, 69, !dbg !174
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !174
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !174
  br i1 %cond38, label %then39, label %else40, !dbg !174

then39:                                           ; preds = %merge34
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), !dbg !175

else40:                                           ; preds = %merge34
  br label %merge41, !dbg !175

merge41:                                          ; preds = %else40
  %ch42 = load i64, ptr %ch, align 8, !dbg !175, !tbaa !15
  %eq43 = icmp eq i64 %ch42, 70, !dbg !175
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !175
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !175
  br i1 %cond45, label %then46, label %else47, !dbg !175

then46:                                           ; preds = %merge41
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), !dbg !176

else47:                                           ; preds = %merge41
  br label %merge48, !dbg !176

merge48:                                          ; preds = %else47
  %ch49 = load i64, ptr %ch, align 8, !dbg !176, !tbaa !15
  %eq50 = icmp eq i64 %ch49, 71, !dbg !176
  %eq.i6451 = zext i1 %eq50 to i64, !dbg !176
  %cond52 = trunc i64 %eq.i6451 to i1, !dbg !176
  br i1 %cond52, label %then53, label %else54, !dbg !176

then53:                                           ; preds = %merge48
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), !dbg !177

else54:                                           ; preds = %merge48
  br label %merge55, !dbg !177

merge55:                                          ; preds = %else54
  %ch56 = load i64, ptr %ch, align 8, !dbg !177, !tbaa !15
  %eq57 = icmp eq i64 %ch56, 72, !dbg !177
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !177
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !177
  br i1 %cond59, label %then60, label %else61, !dbg !177

then60:                                           ; preds = %merge55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), !dbg !178

else61:                                           ; preds = %merge55
  br label %merge62, !dbg !178

merge62:                                          ; preds = %else61
  %ch63 = load i64, ptr %ch, align 8, !dbg !178, !tbaa !15
  %eq64 = icmp eq i64 %ch63, 73, !dbg !178
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !178
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !178
  br i1 %cond66, label %then67, label %else68, !dbg !178

then67:                                           ; preds = %merge62
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), !dbg !179

else68:                                           ; preds = %merge62
  br label %merge69, !dbg !179

merge69:                                          ; preds = %else68
  %ch70 = load i64, ptr %ch, align 8, !dbg !179, !tbaa !15
  %eq71 = icmp eq i64 %ch70, 74, !dbg !179
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !179
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !179
  br i1 %cond73, label %then74, label %else75, !dbg !179

then74:                                           ; preds = %merge69
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), !dbg !180

else75:                                           ; preds = %merge69
  br label %merge76, !dbg !180

merge76:                                          ; preds = %else75
  %ch77 = load i64, ptr %ch, align 8, !dbg !180, !tbaa !15
  %eq78 = icmp eq i64 %ch77, 75, !dbg !180
  %eq.i6479 = zext i1 %eq78 to i64, !dbg !180
  %cond80 = trunc i64 %eq.i6479 to i1, !dbg !180
  br i1 %cond80, label %then81, label %else82, !dbg !180

then81:                                           ; preds = %merge76
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), !dbg !181

else82:                                           ; preds = %merge76
  br label %merge83, !dbg !181

merge83:                                          ; preds = %else82
  %ch84 = load i64, ptr %ch, align 8, !dbg !181, !tbaa !15
  %eq85 = icmp eq i64 %ch84, 76, !dbg !181
  %eq.i6486 = zext i1 %eq85 to i64, !dbg !181
  %cond87 = trunc i64 %eq.i6486 to i1, !dbg !181
  br i1 %cond87, label %then88, label %else89, !dbg !181

then88:                                           ; preds = %merge83
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), !dbg !182

else89:                                           ; preds = %merge83
  br label %merge90, !dbg !182

merge90:                                          ; preds = %else89
  %ch91 = load i64, ptr %ch, align 8, !dbg !182, !tbaa !15
  %eq92 = icmp eq i64 %ch91, 77, !dbg !182
  %eq.i6493 = zext i1 %eq92 to i64, !dbg !182
  %cond94 = trunc i64 %eq.i6493 to i1, !dbg !182
  br i1 %cond94, label %then95, label %else96, !dbg !182

then95:                                           ; preds = %merge90
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), !dbg !183

else96:                                           ; preds = %merge90
  br label %merge97, !dbg !183

merge97:                                          ; preds = %else96
  %ch98 = load i64, ptr %ch, align 8, !dbg !183, !tbaa !15
  %eq99 = icmp eq i64 %ch98, 78, !dbg !183
  %eq.i64100 = zext i1 %eq99 to i64, !dbg !183
  %cond101 = trunc i64 %eq.i64100 to i1, !dbg !183
  br i1 %cond101, label %then102, label %else103, !dbg !183

then102:                                          ; preds = %merge97
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), !dbg !184

else103:                                          ; preds = %merge97
  br label %merge104, !dbg !184

merge104:                                         ; preds = %else103
  %ch105 = load i64, ptr %ch, align 8, !dbg !184, !tbaa !15
  %eq106 = icmp eq i64 %ch105, 79, !dbg !184
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !184
  %cond108 = trunc i64 %eq.i64107 to i1, !dbg !184
  br i1 %cond108, label %then109, label %else110, !dbg !184

then109:                                          ; preds = %merge104
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), !dbg !185

else110:                                          ; preds = %merge104
  br label %merge111, !dbg !185

merge111:                                         ; preds = %else110
  %ch112 = load i64, ptr %ch, align 8, !dbg !185, !tbaa !15
  %eq113 = icmp eq i64 %ch112, 80, !dbg !185
  %eq.i64114 = zext i1 %eq113 to i64, !dbg !185
  %cond115 = trunc i64 %eq.i64114 to i1, !dbg !185
  br i1 %cond115, label %then116, label %else117, !dbg !185

then116:                                          ; preds = %merge111
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), !dbg !186

else117:                                          ; preds = %merge111
  br label %merge118, !dbg !186

merge118:                                         ; preds = %else117
  %ch119 = load i64, ptr %ch, align 8, !dbg !186, !tbaa !15
  %eq120 = icmp eq i64 %ch119, 81, !dbg !186
  %eq.i64121 = zext i1 %eq120 to i64, !dbg !186
  %cond122 = trunc i64 %eq.i64121 to i1, !dbg !186
  br i1 %cond122, label %then123, label %else124, !dbg !186

then123:                                          ; preds = %merge118
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), !dbg !187

else124:                                          ; preds = %merge118
  br label %merge125, !dbg !187

merge125:                                         ; preds = %else124
  %ch126 = load i64, ptr %ch, align 8, !dbg !187, !tbaa !15
  %eq127 = icmp eq i64 %ch126, 82, !dbg !187
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !187
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !187
  br i1 %cond129, label %then130, label %else131, !dbg !187

then130:                                          ; preds = %merge125
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), !dbg !188

else131:                                          ; preds = %merge125
  br label %merge132, !dbg !188

merge132:                                         ; preds = %else131
  %ch133 = load i64, ptr %ch, align 8, !dbg !188, !tbaa !15
  %eq134 = icmp eq i64 %ch133, 83, !dbg !188
  %eq.i64135 = zext i1 %eq134 to i64, !dbg !188
  %cond136 = trunc i64 %eq.i64135 to i1, !dbg !188
  br i1 %cond136, label %then137, label %else138, !dbg !188

then137:                                          ; preds = %merge132
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), !dbg !189

else138:                                          ; preds = %merge132
  br label %merge139, !dbg !189

merge139:                                         ; preds = %else138
  %ch140 = load i64, ptr %ch, align 8, !dbg !189, !tbaa !15
  %eq141 = icmp eq i64 %ch140, 84, !dbg !189
  %eq.i64142 = zext i1 %eq141 to i64, !dbg !189
  %cond143 = trunc i64 %eq.i64142 to i1, !dbg !189
  br i1 %cond143, label %then144, label %else145, !dbg !189

then144:                                          ; preds = %merge139
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), !dbg !190

else145:                                          ; preds = %merge139
  br label %merge146, !dbg !190

merge146:                                         ; preds = %else145
  %ch147 = load i64, ptr %ch, align 8, !dbg !190, !tbaa !15
  %eq148 = icmp eq i64 %ch147, 85, !dbg !190
  %eq.i64149 = zext i1 %eq148 to i64, !dbg !190
  %cond150 = trunc i64 %eq.i64149 to i1, !dbg !190
  br i1 %cond150, label %then151, label %else152, !dbg !190

then151:                                          ; preds = %merge146
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), !dbg !191

else152:                                          ; preds = %merge146
  br label %merge153, !dbg !191

merge153:                                         ; preds = %else152
  %ch154 = load i64, ptr %ch, align 8, !dbg !191, !tbaa !15
  %eq155 = icmp eq i64 %ch154, 86, !dbg !191
  %eq.i64156 = zext i1 %eq155 to i64, !dbg !191
  %cond157 = trunc i64 %eq.i64156 to i1, !dbg !191
  br i1 %cond157, label %then158, label %else159, !dbg !191

then158:                                          ; preds = %merge153
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), !dbg !192

else159:                                          ; preds = %merge153
  br label %merge160, !dbg !192

merge160:                                         ; preds = %else159
  %ch161 = load i64, ptr %ch, align 8, !dbg !192, !tbaa !15
  %eq162 = icmp eq i64 %ch161, 87, !dbg !192
  %eq.i64163 = zext i1 %eq162 to i64, !dbg !192
  %cond164 = trunc i64 %eq.i64163 to i1, !dbg !192
  br i1 %cond164, label %then165, label %else166, !dbg !192

then165:                                          ; preds = %merge160
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), !dbg !193

else166:                                          ; preds = %merge160
  br label %merge167, !dbg !193

merge167:                                         ; preds = %else166
  %ch168 = load i64, ptr %ch, align 8, !dbg !193, !tbaa !15
  %eq169 = icmp eq i64 %ch168, 88, !dbg !193
  %eq.i64170 = zext i1 %eq169 to i64, !dbg !193
  %cond171 = trunc i64 %eq.i64170 to i1, !dbg !193
  br i1 %cond171, label %then172, label %else173, !dbg !193

then172:                                          ; preds = %merge167
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), !dbg !194

else173:                                          ; preds = %merge167
  br label %merge174, !dbg !194

merge174:                                         ; preds = %else173
  %ch175 = load i64, ptr %ch, align 8, !dbg !194, !tbaa !15
  %eq176 = icmp eq i64 %ch175, 89, !dbg !194
  %eq.i64177 = zext i1 %eq176 to i64, !dbg !194
  %cond178 = trunc i64 %eq.i64177 to i1, !dbg !194
  br i1 %cond178, label %then179, label %else180, !dbg !194

then179:                                          ; preds = %merge174
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), !dbg !195

else180:                                          ; preds = %merge174
  br label %merge181, !dbg !195

merge181:                                         ; preds = %else180
  %ch182 = load i64, ptr %ch, align 8, !dbg !195, !tbaa !15
  %eq183 = icmp eq i64 %ch182, 90, !dbg !195
  %eq.i64184 = zext i1 %eq183 to i64, !dbg !195
  %cond185 = trunc i64 %eq.i64184 to i1, !dbg !195
  br i1 %cond185, label %then186, label %else187, !dbg !195

then186:                                          ; preds = %merge181
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), !dbg !196

else187:                                          ; preds = %merge181
  br label %merge188, !dbg !196

merge188:                                         ; preds = %else187
  %piece189 = load i64, ptr %piece, align 8, !dbg !170, !tbaa !15
  ret i64 %piece189, !dbg !170

then194:                                          ; preds = %merge6
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), !dbg !197

else195:                                          ; preds = %merge6
  br label %merge196, !dbg !197

merge196:                                         ; preds = %else195
  %ch197 = load i64, ptr %ch, align 8, !dbg !197, !tbaa !15
  %eq198 = icmp eq i64 %ch197, 98, !dbg !197
  %eq.i64199 = zext i1 %eq198 to i64, !dbg !197
  %cond200 = trunc i64 %eq.i64199 to i1, !dbg !197
  br i1 %cond200, label %then201, label %else202, !dbg !197

then201:                                          ; preds = %merge196
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), !dbg !198

else202:                                          ; preds = %merge196
  br label %merge203, !dbg !198

merge203:                                         ; preds = %else202
  %ch204 = load i64, ptr %ch, align 8, !dbg !198, !tbaa !15
  %eq205 = icmp eq i64 %ch204, 99, !dbg !198
  %eq.i64206 = zext i1 %eq205 to i64, !dbg !198
  %cond207 = trunc i64 %eq.i64206 to i1, !dbg !198
  br i1 %cond207, label %then208, label %else209, !dbg !198

then208:                                          ; preds = %merge203
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), !dbg !199

else209:                                          ; preds = %merge203
  br label %merge210, !dbg !199

merge210:                                         ; preds = %else209
  %ch211 = load i64, ptr %ch, align 8, !dbg !199, !tbaa !15
  %eq212 = icmp eq i64 %ch211, 100, !dbg !199
  %eq.i64213 = zext i1 %eq212 to i64, !dbg !199
  %cond214 = trunc i64 %eq.i64213 to i1, !dbg !199
  br i1 %cond214, label %then215, label %else216, !dbg !199

then215:                                          ; preds = %merge210
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), !dbg !200

else216:                                          ; preds = %merge210
  br label %merge217, !dbg !200

merge217:                                         ; preds = %else216
  %ch218 = load i64, ptr %ch, align 8, !dbg !200, !tbaa !15
  %eq219 = icmp eq i64 %ch218, 101, !dbg !200
  %eq.i64220 = zext i1 %eq219 to i64, !dbg !200
  %cond221 = trunc i64 %eq.i64220 to i1, !dbg !200
  br i1 %cond221, label %then222, label %else223, !dbg !200

then222:                                          ; preds = %merge217
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), !dbg !201

else223:                                          ; preds = %merge217
  br label %merge224, !dbg !201

merge224:                                         ; preds = %else223
  %ch225 = load i64, ptr %ch, align 8, !dbg !201, !tbaa !15
  %eq226 = icmp eq i64 %ch225, 102, !dbg !201
  %eq.i64227 = zext i1 %eq226 to i64, !dbg !201
  %cond228 = trunc i64 %eq.i64227 to i1, !dbg !201
  br i1 %cond228, label %then229, label %else230, !dbg !201

then229:                                          ; preds = %merge224
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), !dbg !202

else230:                                          ; preds = %merge224
  br label %merge231, !dbg !202

merge231:                                         ; preds = %else230
  %ch232 = load i64, ptr %ch, align 8, !dbg !202, !tbaa !15
  %eq233 = icmp eq i64 %ch232, 103, !dbg !202
  %eq.i64234 = zext i1 %eq233 to i64, !dbg !202
  %cond235 = trunc i64 %eq.i64234 to i1, !dbg !202
  br i1 %cond235, label %then236, label %else237, !dbg !202

then236:                                          ; preds = %merge231
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), !dbg !203

else237:                                          ; preds = %merge231
  br label %merge238, !dbg !203

merge238:                                         ; preds = %else237
  %ch239 = load i64, ptr %ch, align 8, !dbg !203, !tbaa !15
  %eq240 = icmp eq i64 %ch239, 104, !dbg !203
  %eq.i64241 = zext i1 %eq240 to i64, !dbg !203
  %cond242 = trunc i64 %eq.i64241 to i1, !dbg !203
  br i1 %cond242, label %then243, label %else244, !dbg !203

then243:                                          ; preds = %merge238
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), !dbg !204

else244:                                          ; preds = %merge238
  br label %merge245, !dbg !204

merge245:                                         ; preds = %else244
  %ch246 = load i64, ptr %ch, align 8, !dbg !204, !tbaa !15
  %eq247 = icmp eq i64 %ch246, 105, !dbg !204
  %eq.i64248 = zext i1 %eq247 to i64, !dbg !204
  %cond249 = trunc i64 %eq.i64248 to i1, !dbg !204
  br i1 %cond249, label %then250, label %else251, !dbg !204

then250:                                          ; preds = %merge245
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), !dbg !205

else251:                                          ; preds = %merge245
  br label %merge252, !dbg !205

merge252:                                         ; preds = %else251
  %ch253 = load i64, ptr %ch, align 8, !dbg !205, !tbaa !15
  %eq254 = icmp eq i64 %ch253, 106, !dbg !205
  %eq.i64255 = zext i1 %eq254 to i64, !dbg !205
  %cond256 = trunc i64 %eq.i64255 to i1, !dbg !205
  br i1 %cond256, label %then257, label %else258, !dbg !205

then257:                                          ; preds = %merge252
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), !dbg !206

else258:                                          ; preds = %merge252
  br label %merge259, !dbg !206

merge259:                                         ; preds = %else258
  %ch260 = load i64, ptr %ch, align 8, !dbg !206, !tbaa !15
  %eq261 = icmp eq i64 %ch260, 107, !dbg !206
  %eq.i64262 = zext i1 %eq261 to i64, !dbg !206
  %cond263 = trunc i64 %eq.i64262 to i1, !dbg !206
  br i1 %cond263, label %then264, label %else265, !dbg !206

then264:                                          ; preds = %merge259
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), !dbg !207

else265:                                          ; preds = %merge259
  br label %merge266, !dbg !207

merge266:                                         ; preds = %else265
  %ch267 = load i64, ptr %ch, align 8, !dbg !207, !tbaa !15
  %eq268 = icmp eq i64 %ch267, 108, !dbg !207
  %eq.i64269 = zext i1 %eq268 to i64, !dbg !207
  %cond270 = trunc i64 %eq.i64269 to i1, !dbg !207
  br i1 %cond270, label %then271, label %else272, !dbg !207

then271:                                          ; preds = %merge266
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), !dbg !208

else272:                                          ; preds = %merge266
  br label %merge273, !dbg !208

merge273:                                         ; preds = %else272
  %ch274 = load i64, ptr %ch, align 8, !dbg !208, !tbaa !15
  %eq275 = icmp eq i64 %ch274, 109, !dbg !208
  %eq.i64276 = zext i1 %eq275 to i64, !dbg !208
  %cond277 = trunc i64 %eq.i64276 to i1, !dbg !208
  br i1 %cond277, label %then278, label %else279, !dbg !208

then278:                                          ; preds = %merge273
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), !dbg !209

else279:                                          ; preds = %merge273
  br label %merge280, !dbg !209

merge280:                                         ; preds = %else279
  %ch281 = load i64, ptr %ch, align 8, !dbg !209, !tbaa !15
  %eq282 = icmp eq i64 %ch281, 110, !dbg !209
  %eq.i64283 = zext i1 %eq282 to i64, !dbg !209
  %cond284 = trunc i64 %eq.i64283 to i1, !dbg !209
  br i1 %cond284, label %then285, label %else286, !dbg !209

then285:                                          ; preds = %merge280
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), !dbg !210

else286:                                          ; preds = %merge280
  br label %merge287, !dbg !210

merge287:                                         ; preds = %else286
  %ch288 = load i64, ptr %ch, align 8, !dbg !210, !tbaa !15
  %eq289 = icmp eq i64 %ch288, 111, !dbg !210
  %eq.i64290 = zext i1 %eq289 to i64, !dbg !210
  %cond291 = trunc i64 %eq.i64290 to i1, !dbg !210
  br i1 %cond291, label %then292, label %else293, !dbg !210

then292:                                          ; preds = %merge287
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), !dbg !211

else293:                                          ; preds = %merge287
  br label %merge294, !dbg !211

merge294:                                         ; preds = %else293
  %ch295 = load i64, ptr %ch, align 8, !dbg !211, !tbaa !15
  %eq296 = icmp eq i64 %ch295, 112, !dbg !211
  %eq.i64297 = zext i1 %eq296 to i64, !dbg !211
  %cond298 = trunc i64 %eq.i64297 to i1, !dbg !211
  br i1 %cond298, label %then299, label %else300, !dbg !211

then299:                                          ; preds = %merge294
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), !dbg !212

else300:                                          ; preds = %merge294
  br label %merge301, !dbg !212

merge301:                                         ; preds = %else300
  %ch302 = load i64, ptr %ch, align 8, !dbg !212, !tbaa !15
  %eq303 = icmp eq i64 %ch302, 113, !dbg !212
  %eq.i64304 = zext i1 %eq303 to i64, !dbg !212
  %cond305 = trunc i64 %eq.i64304 to i1, !dbg !212
  br i1 %cond305, label %then306, label %else307, !dbg !212

then306:                                          ; preds = %merge301
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), !dbg !213

else307:                                          ; preds = %merge301
  br label %merge308, !dbg !213

merge308:                                         ; preds = %else307
  %ch309 = load i64, ptr %ch, align 8, !dbg !213, !tbaa !15
  %eq310 = icmp eq i64 %ch309, 114, !dbg !213
  %eq.i64311 = zext i1 %eq310 to i64, !dbg !213
  %cond312 = trunc i64 %eq.i64311 to i1, !dbg !213
  br i1 %cond312, label %then313, label %else314, !dbg !213

then313:                                          ; preds = %merge308
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), !dbg !214

else314:                                          ; preds = %merge308
  br label %merge315, !dbg !214

merge315:                                         ; preds = %else314
  %ch316 = load i64, ptr %ch, align 8, !dbg !214, !tbaa !15
  %eq317 = icmp eq i64 %ch316, 115, !dbg !214
  %eq.i64318 = zext i1 %eq317 to i64, !dbg !214
  %cond319 = trunc i64 %eq.i64318 to i1, !dbg !214
  br i1 %cond319, label %then320, label %else321, !dbg !214

then320:                                          ; preds = %merge315
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), !dbg !215

else321:                                          ; preds = %merge315
  br label %merge322, !dbg !215

merge322:                                         ; preds = %else321
  %ch323 = load i64, ptr %ch, align 8, !dbg !215, !tbaa !15
  %eq324 = icmp eq i64 %ch323, 116, !dbg !215
  %eq.i64325 = zext i1 %eq324 to i64, !dbg !215
  %cond326 = trunc i64 %eq.i64325 to i1, !dbg !215
  br i1 %cond326, label %then327, label %else328, !dbg !215

then327:                                          ; preds = %merge322
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), !dbg !216

else328:                                          ; preds = %merge322
  br label %merge329, !dbg !216

merge329:                                         ; preds = %else328
  %ch330 = load i64, ptr %ch, align 8, !dbg !216, !tbaa !15
  %eq331 = icmp eq i64 %ch330, 117, !dbg !216
  %eq.i64332 = zext i1 %eq331 to i64, !dbg !216
  %cond333 = trunc i64 %eq.i64332 to i1, !dbg !216
  br i1 %cond333, label %then334, label %else335, !dbg !216

then334:                                          ; preds = %merge329
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), !dbg !217

else335:                                          ; preds = %merge329
  br label %merge336, !dbg !217

merge336:                                         ; preds = %else335
  %ch337 = load i64, ptr %ch, align 8, !dbg !217, !tbaa !15
  %eq338 = icmp eq i64 %ch337, 118, !dbg !217
  %eq.i64339 = zext i1 %eq338 to i64, !dbg !217
  %cond340 = trunc i64 %eq.i64339 to i1, !dbg !217
  br i1 %cond340, label %then341, label %else342, !dbg !217

then341:                                          ; preds = %merge336
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), !dbg !218

else342:                                          ; preds = %merge336
  br label %merge343, !dbg !218

merge343:                                         ; preds = %else342
  %ch344 = load i64, ptr %ch, align 8, !dbg !218, !tbaa !15
  %eq345 = icmp eq i64 %ch344, 119, !dbg !218
  %eq.i64346 = zext i1 %eq345 to i64, !dbg !218
  %cond347 = trunc i64 %eq.i64346 to i1, !dbg !218
  br i1 %cond347, label %then348, label %else349, !dbg !218

then348:                                          ; preds = %merge343
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), !dbg !219

else349:                                          ; preds = %merge343
  br label %merge350, !dbg !219

merge350:                                         ; preds = %else349
  %ch351 = load i64, ptr %ch, align 8, !dbg !219, !tbaa !15
  %eq352 = icmp eq i64 %ch351, 120, !dbg !219
  %eq.i64353 = zext i1 %eq352 to i64, !dbg !219
  %cond354 = trunc i64 %eq.i64353 to i1, !dbg !219
  br i1 %cond354, label %then355, label %else356, !dbg !219

then355:                                          ; preds = %merge350
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), !dbg !220

else356:                                          ; preds = %merge350
  br label %merge357, !dbg !220

merge357:                                         ; preds = %else356
  %ch358 = load i64, ptr %ch, align 8, !dbg !220, !tbaa !15
  %eq359 = icmp eq i64 %ch358, 121, !dbg !220
  %eq.i64360 = zext i1 %eq359 to i64, !dbg !220
  %cond361 = trunc i64 %eq.i64360 to i1, !dbg !220
  br i1 %cond361, label %then362, label %else363, !dbg !220

then362:                                          ; preds = %merge357
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64), !dbg !221

else363:                                          ; preds = %merge357
  br label %merge364, !dbg !221

merge364:                                         ; preds = %else363
  %ch365 = load i64, ptr %ch, align 8, !dbg !221, !tbaa !15
  %eq366 = icmp eq i64 %ch365, 122, !dbg !221
  %eq.i64367 = zext i1 %eq366 to i64, !dbg !221
  %cond368 = trunc i64 %eq.i64367 to i1, !dbg !221
  br i1 %cond368, label %then369, label %else370, !dbg !221

then369:                                          ; preds = %merge364
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), !dbg !222

else370:                                          ; preds = %merge364
  br label %merge371, !dbg !222

merge371:                                         ; preds = %else370
  %piece372 = load i64, ptr %piece, align 8, !dbg !84, !tbaa !15
  ret i64 %piece372, !dbg !84
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/svd/svd_codegen.vl", directory: ".")
!2 = distinct !DISubprogram(name: "svd_gen_peripheral", linkageName: "svd_gen_peripheral", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !5)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !8, !9, !10, !11, !12, !13}
!6 = !DILocalVariable(name: "periph_name", scope: !2, file: !1, line: 9, type: !7)
!7 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!8 = !DILocalVariable(name: "out", scope: !2, file: !1, line: 10, type: !7)
!9 = !DILocalVariable(name: "i", scope: !2, file: !1, line: 11, type: !7)
!10 = !DILocalVariable(name: "reg_name", scope: !2, file: !1, line: 13, type: !7)
!11 = !DILocalVariable(name: "reg_ident", scope: !2, file: !1, line: 14, type: !7)
!12 = !DILocalVariable(name: "full_ident", scope: !2, file: !1, line: 15, type: !7)
!13 = !DILocalVariable(name: "j", scope: !2, file: !1, line: 18, type: !7)
!14 = !DILocation(line: 9, column: 5, scope: !2)
!15 = !{!16, !16, i64 0}
!16 = !{!"vela_i64", !17, i64 0}
!17 = !{!"omnipotent_char", !18, i64 0}
!18 = !{!"Vela TBAA"}
!19 = !DILocation(line: 9, scope: !2)
!20 = !DILocation(line: 10, column: 5, scope: !2)
!21 = !DILocation(line: 10, scope: !2)
!22 = !DILocation(line: 11, column: 5, scope: !2)
!23 = !DILocation(line: 11, scope: !2)
!24 = !DILocation(line: 12, column: 5, scope: !2)
!25 = !DILocation(line: 13, column: 9, scope: !2)
!26 = !DILocation(line: 13, scope: !2)
!27 = !DILocation(line: 14, column: 9, scope: !2)
!28 = !DILocation(line: 14, scope: !2)
!29 = !DILocation(line: 15, column: 9, scope: !2)
!30 = !DILocation(line: 15, scope: !2)
!31 = !DILocation(line: 16, column: 13, scope: !2)
!32 = !DILocation(line: 18, column: 9, scope: !2)
!33 = !DILocation(line: 18, scope: !2)
!34 = !DILocation(line: 19, column: 9, scope: !2)
!35 = !DILocation(line: 27, column: 5, scope: !2)
!36 = !DILocation(line: 25, column: 11, scope: !2)
!37 = !DILocation(line: 21, column: 21, scope: !2)
!38 = !DILocation(line: 23, column: 15, scope: !2)
!39 = distinct !DISubprogram(name: "svd_lower_ident", linkageName: "svd_lower_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41, !42, !43, !44}
!41 = !DILocalVariable(name: "out", scope: !39, file: !1, line: 102, type: !7)
!42 = !DILocalVariable(name: "i", scope: !39, file: !1, line: 103, type: !7)
!43 = !DILocalVariable(name: "ch", scope: !39, file: !1, line: 105, type: !7)
!44 = !DILocalVariable(name: "piece", scope: !39, file: !1, line: 106, type: !7)
!45 = !DILocation(line: 98, column: 5, scope: !46)
!46 = distinct !DISubprogram(name: "svd_width_name", linkageName: "svd_width_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 102, column: 5, scope: !39)
!48 = !DILocation(line: 102, scope: !39)
!49 = !DILocation(line: 103, column: 5, scope: !39)
!50 = !DILocation(line: 103, scope: !39)
!51 = !DILocation(line: 104, column: 5, scope: !39)
!52 = !DILocation(line: 105, column: 9, scope: !39)
!53 = !DILocation(line: 105, scope: !39)
!54 = !DILocation(line: 106, column: 9, scope: !39)
!55 = !DILocation(line: 106, scope: !39)
!56 = !DILocation(line: 107, column: 13, scope: !39)
!57 = !DILocation(line: 108, column: 11, scope: !39)
!58 = !DILocation(line: 110, column: 5, scope: !39)
!59 = distinct !DISubprogram(name: "svd_gen_struct_block", linkageName: "svd_gen_struct_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61}
!61 = !DILocalVariable(name: "out", scope: !59, file: !1, line: 87, type: !7)
!62 = !DILocation(line: 83, column: 5, scope: !63)
!63 = distinct !DISubprogram(name: "gen_named_field", linkageName: "gen_named_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65, !66, !67, !68, !69, !70, !71, !72, !73}
!65 = !DILocalVariable(name: "low_mask", scope: !63, file: !1, line: 62, type: !7)
!66 = !DILocalVariable(name: "shifted_mask", scope: !63, file: !1, line: 63, type: !7)
!67 = !DILocalVariable(name: "getter_name", scope: !63, file: !1, line: 64, type: !7)
!68 = !DILocalVariable(name: "setter_name", scope: !63, file: !1, line: 65, type: !7)
!69 = !DILocalVariable(name: "shift_text", scope: !63, file: !1, line: 66, type: !7)
!70 = !DILocalVariable(name: "low_mask_text", scope: !63, file: !1, line: 67, type: !7)
!71 = !DILocalVariable(name: "shifted_mask_text", scope: !63, file: !1, line: 68, type: !7)
!72 = !DILocalVariable(name: "clear_mask_text", scope: !63, file: !1, line: 69, type: !7)
!73 = !DILocalVariable(name: "out", scope: !63, file: !1, line: 70, type: !7)
!74 = !DILocation(line: 87, column: 5, scope: !59)
!75 = !DILocation(line: 87, scope: !59)
!76 = !DILocation(line: 88, column: 9, scope: !59)
!77 = !DILocation(line: 89, column: 9, scope: !59)
!78 = !DILocation(line: 90, column: 9, scope: !59)
!79 = !DILocation(line: 91, column: 5, scope: !59)
!80 = distinct !DISubprogram(name: "cat3", linkageName: "cat3", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 185, column: 40, scope: !82)
!82 = distinct !DISubprogram(name: "cat2", linkageName: "cat2", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 186, column: 51, scope: !80)
!84 = !DILocation(line: 182, column: 5, scope: !85)
!85 = distinct !DISubprogram(name: "map_piece", linkageName: "map_piece", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!86 = distinct !DISubprogram(name: "svd_gen_register", linkageName: "svd_gen_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88, !89, !90}
!88 = !DILocalVariable(name: "out", scope: !86, file: !1, line: 31, type: !7)
!89 = !DILocalVariable(name: "width_name", scope: !86, file: !1, line: 32, type: !7)
!90 = !DILocalVariable(name: "offset_text", scope: !86, file: !1, line: 33, type: !7)
!91 = !DILocation(line: 31, column: 5, scope: !86)
!92 = !DILocation(line: 31, scope: !86)
!93 = !DILocation(line: 32, column: 5, scope: !86)
!94 = !DILocation(line: 32, scope: !86)
!95 = !DILocation(line: 33, column: 5, scope: !86)
!96 = !DILocation(line: 33, scope: !86)
!97 = !DILocation(line: 35, column: 13, scope: !86)
!98 = !DILocation(line: 36, column: 13, scope: !86)
!99 = !DILocation(line: 39, column: 13, scope: !86)
!100 = !DILocation(line: 40, column: 13, scope: !86)
!101 = !DILocation(line: 42, column: 5, scope: !86)
!102 = !DILocation(line: 58, column: 5, scope: !103)
!103 = distinct !DISubprogram(name: "svd_gen_device_header", linkageName: "svd_gen_device_header", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !104)
!104 = !{!105, !106}
!105 = !DILocalVariable(name: "periph_count", scope: !103, file: !1, line: 50, type: !7)
!106 = !DILocalVariable(name: "out", scope: !103, file: !1, line: 51, type: !7)
!107 = !DILocation(line: 62, column: 5, scope: !63)
!108 = !DILocation(line: 62, scope: !63)
!109 = !DILocation(line: 63, column: 5, scope: !63)
!110 = !DILocation(line: 63, scope: !63)
!111 = !DILocation(line: 64, column: 5, scope: !63)
!112 = !DILocation(line: 64, scope: !63)
!113 = !DILocation(line: 65, column: 5, scope: !63)
!114 = !DILocation(line: 65, scope: !63)
!115 = !DILocation(line: 66, column: 5, scope: !63)
!116 = !DILocation(line: 66, scope: !63)
!117 = !DILocation(line: 67, column: 5, scope: !63)
!118 = !DILocation(line: 67, scope: !63)
!119 = !DILocation(line: 68, column: 5, scope: !63)
!120 = !DILocation(line: 68, scope: !63)
!121 = !DILocation(line: 69, column: 5, scope: !63)
!122 = !DILocation(line: 69, scope: !63)
!123 = !DILocation(line: 70, column: 5, scope: !63)
!124 = !DILocation(line: 70, scope: !63)
!125 = !DILocation(line: 73, column: 13, scope: !63)
!126 = !DILocation(line: 74, column: 13, scope: !63)
!127 = !DILocation(line: 77, column: 13, scope: !63)
!128 = !DILocation(line: 78, column: 13, scope: !63)
!129 = !DILocation(line: 79, column: 13, scope: !63)
!130 = !DILocation(line: 80, column: 13, scope: !63)
!131 = !DILocation(line: 81, column: 13, scope: !63)
!132 = distinct !DISubprogram(name: "cat5", linkageName: "cat5", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!133 = !DILocation(line: 188, column: 5, scope: !134)
!134 = distinct !DISubprogram(name: "cat4", linkageName: "cat4", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!135 = !DILocation(line: 191, column: 5, scope: !132)
!136 = !DILocation(line: 95, column: 20, scope: !46)
!137 = !DILocation(line: 96, column: 21, scope: !46)
!138 = !DILocation(line: 97, column: 21, scope: !46)
!139 = distinct !DISubprogram(name: "svd_gen_field", linkageName: "svd_gen_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!140 = !DILocation(line: 46, column: 5, scope: !139)
!141 = !DILocation(line: 50, column: 5, scope: !103)
!142 = !DILocation(line: 50, scope: !103)
!143 = !DILocation(line: 51, column: 5, scope: !103)
!144 = !DILocation(line: 51, scope: !103)
!145 = !DILocation(line: 52, column: 9, scope: !103)
!146 = !DILocation(line: 53, column: 9, scope: !103)
!147 = !DILocation(line: 54, column: 9, scope: !103)
!148 = !DILocation(line: 55, column: 9, scope: !103)
!149 = !DILocation(line: 56, column: 9, scope: !103)
!150 = !DILocation(line: 57, column: 9, scope: !103)
!151 = distinct !DISubprogram(name: "svd_upper_ident", linkageName: "svd_upper_ident", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !152)
!152 = !{!153, !154, !155, !156}
!153 = !DILocalVariable(name: "out", scope: !151, file: !1, line: 114, type: !7)
!154 = !DILocalVariable(name: "i", scope: !151, file: !1, line: 115, type: !7)
!155 = !DILocalVariable(name: "ch", scope: !151, file: !1, line: 117, type: !7)
!156 = !DILocalVariable(name: "piece", scope: !151, file: !1, line: 118, type: !7)
!157 = !DILocation(line: 114, column: 5, scope: !151)
!158 = !DILocation(line: 114, scope: !151)
!159 = !DILocation(line: 115, column: 5, scope: !151)
!160 = !DILocation(line: 115, scope: !151)
!161 = !DILocation(line: 116, column: 5, scope: !151)
!162 = !DILocation(line: 117, column: 9, scope: !151)
!163 = !DILocation(line: 117, scope: !151)
!164 = !DILocation(line: 118, column: 9, scope: !151)
!165 = !DILocation(line: 118, scope: !151)
!166 = !DILocation(line: 119, column: 13, scope: !151)
!167 = !DILocation(line: 120, column: 11, scope: !151)
!168 = !DILocation(line: 122, column: 5, scope: !151)
!169 = !DILocation(line: 126, column: 19, scope: !85)
!170 = !DILocation(line: 154, column: 9, scope: !85)
!171 = !DILocation(line: 128, column: 23, scope: !85)
!172 = !DILocation(line: 129, column: 23, scope: !85)
!173 = !DILocation(line: 130, column: 23, scope: !85)
!174 = !DILocation(line: 131, column: 23, scope: !85)
!175 = !DILocation(line: 132, column: 23, scope: !85)
!176 = !DILocation(line: 133, column: 23, scope: !85)
!177 = !DILocation(line: 134, column: 23, scope: !85)
!178 = !DILocation(line: 135, column: 23, scope: !85)
!179 = !DILocation(line: 136, column: 23, scope: !85)
!180 = !DILocation(line: 137, column: 23, scope: !85)
!181 = !DILocation(line: 138, column: 23, scope: !85)
!182 = !DILocation(line: 139, column: 23, scope: !85)
!183 = !DILocation(line: 140, column: 23, scope: !85)
!184 = !DILocation(line: 141, column: 23, scope: !85)
!185 = !DILocation(line: 142, column: 23, scope: !85)
!186 = !DILocation(line: 143, column: 23, scope: !85)
!187 = !DILocation(line: 144, column: 23, scope: !85)
!188 = !DILocation(line: 145, column: 23, scope: !85)
!189 = !DILocation(line: 146, column: 23, scope: !85)
!190 = !DILocation(line: 147, column: 23, scope: !85)
!191 = !DILocation(line: 148, column: 23, scope: !85)
!192 = !DILocation(line: 149, column: 23, scope: !85)
!193 = !DILocation(line: 150, column: 23, scope: !85)
!194 = !DILocation(line: 151, column: 23, scope: !85)
!195 = !DILocation(line: 152, column: 23, scope: !85)
!196 = !DILocation(line: 153, column: 23, scope: !85)
!197 = !DILocation(line: 156, column: 19, scope: !85)
!198 = !DILocation(line: 157, column: 19, scope: !85)
!199 = !DILocation(line: 158, column: 19, scope: !85)
!200 = !DILocation(line: 159, column: 20, scope: !85)
!201 = !DILocation(line: 160, column: 20, scope: !85)
!202 = !DILocation(line: 161, column: 20, scope: !85)
!203 = !DILocation(line: 162, column: 20, scope: !85)
!204 = !DILocation(line: 163, column: 20, scope: !85)
!205 = !DILocation(line: 164, column: 20, scope: !85)
!206 = !DILocation(line: 165, column: 20, scope: !85)
!207 = !DILocation(line: 166, column: 20, scope: !85)
!208 = !DILocation(line: 167, column: 20, scope: !85)
!209 = !DILocation(line: 168, column: 20, scope: !85)
!210 = !DILocation(line: 169, column: 20, scope: !85)
!211 = !DILocation(line: 170, column: 20, scope: !85)
!212 = !DILocation(line: 171, column: 20, scope: !85)
!213 = !DILocation(line: 172, column: 20, scope: !85)
!214 = !DILocation(line: 173, column: 20, scope: !85)
!215 = !DILocation(line: 174, column: 20, scope: !85)
!216 = !DILocation(line: 175, column: 20, scope: !85)
!217 = !DILocation(line: 176, column: 20, scope: !85)
!218 = !DILocation(line: 177, column: 20, scope: !85)
!219 = !DILocation(line: 178, column: 20, scope: !85)
!220 = !DILocation(line: 179, column: 20, scope: !85)
!221 = !DILocation(line: 180, column: 20, scope: !85)
!222 = !DILocation(line: 181, column: 20, scope: !85)

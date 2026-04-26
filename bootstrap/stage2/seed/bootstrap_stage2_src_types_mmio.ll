; ModuleID = 'bootstrap/stage2/src/types/mmio.vl'
source_filename = "bootstrap/stage2/src/types/mmio.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bitfield '\00" }>
@.vstr.1 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"': fields '\00" }>
@.vstr.2 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"' and '\00" }>
@.vstr.3 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"' overlap\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bitfield '\00" }>
@.vstr.6 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"': field '\00" }>
@.vstr.7 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"' has high_bit < low_bit\00" }>
@.vstr.8 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bitfield '\00" }>
@.vstr.9 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"': field '\00" }>
@.vstr.10 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"' has negative low_bit\00" }>
@.vstr.11 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bitfield '\00" }>
@.vstr.12 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"': field '\00" }>
@.vstr.13 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"' exceeds backing width\00" }>
@.vstr.14 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.15 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"bitfield '\00" }>
@.vstr.16 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"': total bits \00" }>
@.vstr.17 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c" != backing width \00" }>
@.vstr.18 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.19 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"read-write\00" }>
@.vstr.20 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"read-only\00" }>
@.vstr.21 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"write-only\00" }>
@.vstr.22 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"peripheral '\00" }>
@.vstr.23 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"': registers '\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"' and '\00" }>
@.vstr.25 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"' overlap\00" }>
@.vstr.26 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.27 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"peripheral '\00" }>
@.vstr.28 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"': stride must not be negative\00" }>
@.vstr.29 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"peripheral '\00" }>
@.vstr.30 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"': register '\00" }>
@.vstr.31 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"' has negative offset\00" }>
@.vstr.32 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"peripheral '\00" }>
@.vstr.33 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"': register '\00" }>
@.vstr.34 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"' offset \00" }>
@.vstr.35 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c" exceeds stride \00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"modify '\00" }>
@.vstr.38 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"': cannot modify read-only register\00" }>
@.vstr.39 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"modify '\00" }>
@.vstr.40 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"': cannot modify write-only register\00" }>
@.vstr.41 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"modify '\00" }>
@.vstr.42 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"': duplicate field '\00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.44 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"modify '\00" }>
@.vstr.45 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"': field '\00" }>
@.vstr.46 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"' not found in bitfield '\00" }>
@.vstr.47 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"'\00" }>
@.vstr.48 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.49 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @strlen(ptr)

define i64 @RegisterAccessMode.MmioReadWrite() {
entry:
  ret i64 0
}

define i64 @RegisterAccessMode.MmioReadOnly() {
entry:
  ret i64 1
}

define i64 @RegisterAccessMode.MmioWriteOnly() {
entry:
  ret i64 2
}

define i64 @BitRange.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @BitRange.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitRange.__field_get_high_bit(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %high_bit = load i64, ptr %f.ptr, align 8
  ret i64 %high_bit
}

define i64 @BitRange.__field_set_high_bit(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitRange.__field_get_low_bit(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %low_bit = load i64, ptr %f.ptr, align 8
  ret i64 %low_bit
}

define i64 @BitRange.__field_set_low_bit(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitRange.__field_get_is_reserved(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %is_reserved = load i64, ptr %f.ptr, align 8
  ret i64 %is_reserved
}

define i64 @BitRange.__field_set_is_reserved(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitRange.__field_get_bit_enum_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %bit_enum_name = load i64, ptr %f.ptr, align 8
  ret i64 %bit_enum_name
}

define i64 @BitRange.__field_set_bit_enum_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldDef.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @BitfieldDef.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldDef.__field_get_backing_type_width(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %backing_type_width = load i64, ptr %f.ptr, align 8
  ret i64 %backing_type_width
}

define i64 @BitfieldDef.__field_set_backing_type_width(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldDef.__field_get_fields(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @BitfieldDef.__field_set_fields(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDef.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @RegisterDef.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDef.__field_get_bitfield_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %bitfield_name = load i64, ptr %f.ptr, align 8
  ret i64 %bitfield_name
}

define i64 @RegisterDef.__field_set_bitfield_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDef.__field_get_address(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %address = load i64, ptr %f.ptr, align 8
  ret i64 %address
}

define i64 @RegisterDef.__field_set_address(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDef.__field_get_access_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %access_mode = load i64, ptr %f.ptr, align 8
  ret i64 %access_mode
}

define i64 @RegisterDef.__field_set_access_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDef.__field_get_is_volatile(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %is_volatile = load i64, ptr %f.ptr, align 8
  ret i64 %is_volatile
}

define i64 @RegisterDef.__field_set_is_volatile(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDef.__field_get_reg_width(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %reg_width = load i64, ptr %f.ptr, align 8
  ret i64 %reg_width
}

define i64 @RegisterDef.__field_set_reg_width(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeripheralDef.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @PeripheralDef.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeripheralDef.__field_get_base_address(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %base_address = load i64, ptr %f.ptr, align 8
  ret i64 %base_address
}

define i64 @PeripheralDef.__field_set_base_address(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeripheralDef.__field_get_stride(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %stride = load i64, ptr %f.ptr, align 8
  ret i64 %stride
}

define i64 @PeripheralDef.__field_set_stride(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeripheralDef.__field_get_registers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %registers = load i64, ptr %f.ptr, align 8
  ret i64 %registers
}

define i64 @PeripheralDef.__field_set_registers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MmioFieldAssign.__field_get_field_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %field_name = load i64, ptr %f.ptr, align 8
  ret i64 %field_name
}

define i64 @MmioFieldAssign.__field_set_field_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MmioFieldAssign.__field_get_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @MmioFieldAssign.__field_set_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModifyOp.__field_get_register_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %register_name = load i64, ptr %f.ptr, align 8
  ret i64 %register_name
}

define i64 @ModifyOp.__field_set_register_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModifyOp.__field_get_field_assignments(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %field_assignments = load i64, ptr %f.ptr, align 8
  ret i64 %field_assignments
}

define i64 @ModifyOp.__field_set_field_assignments(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i1 @starts_with_underscore(ptr %0) !dbg !2 {
entry:
  %name = alloca ptr, align 8
  store ptr %0, ptr %name, align 8
  %name1 = load ptr, ptr %name, align 8
  %v.i64 = ptrtoint ptr %name1 to i64
  %call = call i64 @len(i64 %v.i64)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i1 false, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !6
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !6
  %chr = call i64 @byte_at(i64 %v.i643, i64 0), !dbg !6
  %eq4 = icmp eq i64 %chr, 95, !dbg !6
  %eq.i645 = zext i1 %eq4 to i64, !dbg !6
  %r.i1 = trunc i64 %eq.i645 to i1, !dbg !6
  ret i1 %r.i1, !dbg !6
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define i64 @make_mask(i64 %0, i64 %1) !dbg !7 {
entry:
  %high = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %high, align 8, !dbg !6
  %low = alloca i64, align 8, !dbg !6
  store i64 %1, ptr %low, align 8, !dbg !6
  %high1 = load i64, ptr %high, align 8, !dbg !14
  %low2 = load i64, ptr %low, align 8, !dbg !14
  %sub = sub i64 %high1, %low2, !dbg !14
  %add = add i64 %sub, 1, !dbg !14
  %width = alloca i64, align 8, !dbg !14
  store i64 %add, ptr %width, align 8, !dbg !14
    #dbg_declare(ptr %width, !9, !DIExpression(), !15)
  %ge = icmp sge i64 %add, 64, !dbg !14
  %ge.i64 = zext i1 %ge to i64, !dbg !14
  %cond = trunc i64 %ge.i64 to i1, !dbg !14
  br i1 %cond, label %then, label %else, !dbg !14

then:                                             ; preds = %entry
  ret i64 -1, !dbg !16

else:                                             ; preds = %entry
  br label %merge, !dbg !16

merge:                                            ; preds = %else
  %ge3 = icmp sge i64 %add, 63, !dbg !16
  %ge.i644 = zext i1 %ge3 to i64, !dbg !16
  %cond5 = trunc i64 %ge.i644 to i1, !dbg !16
  br i1 %cond5, label %then6, label %else7, !dbg !16

then6:                                            ; preds = %merge
  %max_i64 = alloca i64, align 8, !dbg !17
  store i64 9223372036854775807, ptr %max_i64, align 8, !dbg !17
    #dbg_declare(ptr %max_i64, !11, !DIExpression(), !18)
  %low9 = load i64, ptr %low, align 8, !dbg !19
  %shl = shl i64 9223372036854775807, %low9, !dbg !19
  ret i64 %shl, !dbg !19

else7:                                            ; preds = %merge
  br label %merge8, !dbg !19

merge8:                                           ; preds = %else7
  %one = alloca i64, align 8, !dbg !20
  store i64 1, ptr %one, align 8, !dbg !20
    #dbg_declare(ptr %one, !12, !DIExpression(), !21)
  %shl10 = shl i64 1, %add, !dbg !22
  %sub11 = sub i64 %shl10, 1, !dbg !22
  %bits = alloca i64, align 8, !dbg !22
  store i64 %sub11, ptr %bits, align 8, !dbg !22
    #dbg_declare(ptr %bits, !13, !DIExpression(), !23)
  %low12 = load i64, ptr %low, align 8, !dbg !24
  %shl13 = shl i64 %sub11, %low12, !dbg !24
  ret i64 %shl13, !dbg !24
}

define i64 @extract_bits(i64 %0, i64 %1, i64 %2) !dbg !25 {
entry:
  %value = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %value, align 8, !dbg !24
  %high = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %high, align 8, !dbg !24
  %low = alloca i64, align 8, !dbg !24
  store i64 %2, ptr %low, align 8, !dbg !24
  %high1 = load i64, ptr %high, align 8, !dbg !33
  %low2 = load i64, ptr %low, align 8, !dbg !33
  %call = call i64 @make_mask(i64 %high1, i64 %low2), !dbg !33
  %mask = alloca i64, align 8, !dbg !33
  store i64 %call, ptr %mask, align 8, !dbg !33
    #dbg_declare(ptr %mask, !27, !DIExpression(), !34)
  %value3 = load i64, ptr %value, align 8, !dbg !35
  %and = and i64 %value3, %call, !dbg !35
  %masked = alloca i64, align 8, !dbg !35
  store i64 %and, ptr %masked, align 8, !dbg !35
    #dbg_declare(ptr %masked, !28, !DIExpression(), !36)
  %high4 = load i64, ptr %high, align 8, !dbg !37
  %low5 = load i64, ptr %low, align 8, !dbg !37
  %sub = sub i64 %high4, %low5, !dbg !37
  %add = add i64 %sub, 1, !dbg !37
  %width = alloca i64, align 8, !dbg !37
  store i64 %add, ptr %width, align 8, !dbg !37
    #dbg_declare(ptr %width, !29, !DIExpression(), !38)
  %ge = icmp sge i64 %add, 64, !dbg !37
  %ge.i64 = zext i1 %ge to i64, !dbg !37
  %cond = trunc i64 %ge.i64 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  ret i64 %and, !dbg !39

else:                                             ; preds = %entry
  br label %merge, !dbg !39

merge:                                            ; preds = %else
  %ge6 = icmp sge i64 %add, 63, !dbg !39
  %ge.i647 = zext i1 %ge6 to i64, !dbg !39
  %cond8 = trunc i64 %ge.i647 to i1, !dbg !39
  br i1 %cond8, label %then9, label %else10, !dbg !39

then9:                                            ; preds = %merge
  %max_i64 = alloca i64, align 8, !dbg !40
  store i64 9223372036854775807, ptr %max_i64, align 8, !dbg !40
    #dbg_declare(ptr %max_i64, !30, !DIExpression(), !41)
  %low12 = load i64, ptr %low, align 8, !dbg !42
  %shr = ashr i64 %and, %low12, !dbg !42
  %and13 = and i64 %shr, 9223372036854775807, !dbg !42
  ret i64 %and13, !dbg !42

else10:                                           ; preds = %merge
  br label %merge11, !dbg !42

merge11:                                          ; preds = %else10
  %one = alloca i64, align 8, !dbg !43
  store i64 1, ptr %one, align 8, !dbg !43
    #dbg_declare(ptr %one, !31, !DIExpression(), !44)
  %shl = shl i64 1, %add, !dbg !45
  %sub14 = sub i64 %shl, 1, !dbg !45
  %low_mask = alloca i64, align 8, !dbg !45
  store i64 %sub14, ptr %low_mask, align 8, !dbg !45
    #dbg_declare(ptr %low_mask, !32, !DIExpression(), !46)
  %low15 = load i64, ptr %low, align 8, !dbg !47
  %shr16 = ashr i64 %and, %low15, !dbg !47
  %and17 = and i64 %shr16, %sub14, !dbg !47
  ret i64 %and17, !dbg !47
}

define i64 @insert_bits(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !48 {
entry:
  %value = alloca i64, align 8, !dbg !47
  store i64 %0, ptr %value, align 8, !dbg !47
  %high = alloca i64, align 8, !dbg !47
  store i64 %1, ptr %high, align 8, !dbg !47
  %low = alloca i64, align 8, !dbg !47
  store i64 %2, ptr %low, align 8, !dbg !47
  %new_val = alloca i64, align 8, !dbg !47
  store i64 %3, ptr %new_val, align 8, !dbg !47
  %high1 = load i64, ptr %high, align 8, !dbg !53
  %low2 = load i64, ptr %low, align 8, !dbg !53
  %call = call i64 @make_mask(i64 %high1, i64 %low2), !dbg !53
  %mask = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %mask, align 8, !dbg !53
    #dbg_declare(ptr %mask, !50, !DIExpression(), !54)
  %value3 = load i64, ptr %value, align 8, !dbg !55
  %xor = xor i64 %call, -1, !dbg !55
  %and = and i64 %value3, %xor, !dbg !55
  %cleared = alloca i64, align 8, !dbg !55
  store i64 %and, ptr %cleared, align 8, !dbg !55
    #dbg_declare(ptr %cleared, !51, !DIExpression(), !56)
  %new_val4 = load i64, ptr %new_val, align 8, !dbg !57
  %low5 = load i64, ptr %low, align 8, !dbg !57
  %shl = shl i64 %new_val4, %low5, !dbg !57
  %shifted = alloca i64, align 8, !dbg !57
  store i64 %shl, ptr %shifted, align 8, !dbg !57
    #dbg_declare(ptr %shifted, !52, !DIExpression(), !58)
  %and6 = and i64 %shl, %call, !dbg !59
  %or = or i64 %and, %and6, !dbg !59
  ret i64 %or, !dbg !59
}

define i64 @bit_range_width(ptr %0) !dbg !60 {
entry:
  %r = alloca ptr, align 8, !dbg !59
  store ptr %0, ptr %r, align 8, !dbg !59
  %r1 = load ptr, ptr %r, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !61
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !61
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !61
  %high_bit = load i64, ptr %field, align 8, !dbg !61
  %r2 = load ptr, ptr %r, align 8, !dbg !61
  %v.i643 = ptrtoint ptr %r2 to i64, !dbg !61
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !61
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !61
  %low_bit = load i64, ptr %field5, align 8, !dbg !61
  %sub = sub i64 %high_bit, %low_bit, !dbg !61
  %add = add i64 %sub, 1, !dbg !61
  ret i64 %add, !dbg !61
}

define i64 @bit_range_shift(ptr %0) !dbg !62 {
entry:
  %r = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %r, align 8, !dbg !61
  %r1 = load ptr, ptr %r, align 8, !dbg !63
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !63
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !63
  %low_bit = load i64, ptr %field, align 8, !dbg !63
  ret i64 %low_bit, !dbg !63
}

define i64 @bit_range_mask(ptr %0) !dbg !64 {
entry:
  %r = alloca ptr, align 8, !dbg !63
  store ptr %0, ptr %r, align 8, !dbg !63
  %r1 = load ptr, ptr %r, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !65
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !65
  %high_bit = load i64, ptr %field, align 8, !dbg !65
  %r2 = load ptr, ptr %r, align 8, !dbg !65
  %v.i643 = ptrtoint ptr %r2 to i64, !dbg !65
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !65
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !65
  %low_bit = load i64, ptr %field5, align 8, !dbg !65
  %call = call i64 @make_mask(i64 %high_bit, i64 %low_bit), !dbg !65
  ret i64 %call, !dbg !65
}

define i1 @bit_range_is_reserved(ptr %0) !dbg !66 {
entry:
  %r = alloca ptr, align 8, !dbg !65
  store ptr %0, ptr %r, align 8, !dbg !65
  %r1 = load ptr, ptr %r, align 8, !dbg !65
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !65
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !65
  %is_reserved = load i64, ptr %field, align 8, !dbg !65
  %cond = trunc i64 %is_reserved to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %entry
  ret i1 true, !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %r2 = load ptr, ptr %r, align 8, !dbg !68
  %v.i643 = ptrtoint ptr %r2 to i64, !dbg !68
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !68
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !68
  %name = load i64, ptr %field5, align 8, !dbg !68
  %a.ptr = inttoptr i64 %name to ptr, !dbg !68
  %call = call i1 @starts_with_underscore(ptr %a.ptr), !dbg !68
  %p.nat = zext i1 %call to i64, !dbg !68
  %r.i1 = trunc i64 %p.nat to i1, !dbg !68
  ret i1 %r.i1, !dbg !68
}

define i1 @bit_range_has_enum(ptr %0) !dbg !69 {
entry:
  %r = alloca ptr, align 8, !dbg !68
  store ptr %0, ptr %r, align 8, !dbg !68
  %r1 = load ptr, ptr %r, align 8, !dbg !70
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !70
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !70
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !70
  %bit_enum_name = load i64, ptr %field, align 8, !dbg !70
  %a.ptr = inttoptr i64 %bit_enum_name to ptr, !dbg !70
  %call = call i64 @strlen(ptr %a.ptr), !dbg !70
  %gt = icmp sgt i64 %call, 0, !dbg !70
  %gt.i64 = zext i1 %gt to i64, !dbg !70
  %r.i1 = trunc i64 %gt.i64 to i1, !dbg !70
  ret i1 %r.i1, !dbg !70
}

define i64 @bitfield_total_bits(ptr %0) !dbg !71 {
entry:
  %def = alloca ptr, align 8, !dbg !70
  store ptr %0, ptr %def, align 8, !dbg !70
  %total = alloca i64, align 8, !dbg !75
  store i64 0, ptr %total, align 8, !dbg !75
    #dbg_declare(ptr %total, !73, !DIExpression(), !76)
  %def1 = load ptr, ptr %def, align 8, !dbg !77
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !77
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !77
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !77
  %fields = load i64, ptr %field, align 8, !dbg !77
  %call = call i64 @List.len(i64 %fields), !dbg !77
  %i = alloca i64, align 8, !dbg !77
  store i64 0, ptr %i, align 8, !dbg !77
  br label %for.cond, !dbg !77

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !77
  %cmp = icmp slt i64 %i2, %call, !dbg !77
  br i1 %cmp, label %for.body, label %for.end, !dbg !77

for.body:                                         ; preds = %for.cond
  %def3 = load ptr, ptr %def, align 8, !dbg !78
  %v.i644 = ptrtoint ptr %def3 to i64, !dbg !78
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !78
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !78
  %fields7 = load i64, ptr %field6, align 8, !dbg !78
  %i8 = load i64, ptr %i, align 8, !dbg !78
  %idx = call i64 @List.__index(i64 %fields7, i64 %i8), !dbg !78
  %f = alloca i64, align 8, !dbg !78
  store i64 %idx, ptr %f, align 8, !dbg !78
    #dbg_declare(ptr %f, !74, !DIExpression(), !79)
  %total9 = load i64, ptr %total, align 8, !dbg !80
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !80
  %call10 = call i64 @bit_range_width(ptr %a.ptr), !dbg !80
  %add = add i64 %total9, %call10, !dbg !80
  store i64 %add, ptr %total, align 8, !dbg !80
  br label %for.inc, !dbg !80

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !80
  %i.next = add i64 %i.cur, 1, !dbg !80
  store i64 %i.next, ptr %i, align 8, !dbg !80
  br label %for.cond, !dbg !80

for.end:                                          ; preds = %for.cond
  %total11 = load i64, ptr %total, align 8, !dbg !81
  ret i64 %total11, !dbg !81
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

define i64 @bitfield_field_count(ptr %0) !dbg !82 {
entry:
  %def = alloca ptr, align 8, !dbg !81
  store ptr %0, ptr %def, align 8, !dbg !81
  %def1 = load ptr, ptr %def, align 8, !dbg !83
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !83
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !83
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !83
  %fields = load i64, ptr %field, align 8, !dbg !83
  %call = call i64 @List.len(i64 %fields), !dbg !83
  ret i64 %call, !dbg !83
}

define i64 @bitfield_find_field(ptr %0, ptr %1) !dbg !84 {
entry:
  %def = alloca ptr, align 8, !dbg !83
  store ptr %0, ptr %def, align 8, !dbg !83
  %name = alloca ptr, align 8, !dbg !83
  store ptr %1, ptr %name, align 8, !dbg !83
  %def1 = load ptr, ptr %def, align 8, !dbg !85
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !85
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !85
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !85
  %fields = load i64, ptr %field, align 8, !dbg !85
  %call = call i64 @List.len(i64 %fields), !dbg !85
  %i = alloca i64, align 8, !dbg !85
  store i64 0, ptr %i, align 8, !dbg !85
  br label %for.cond, !dbg !85

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !85
  %cmp = icmp slt i64 %i2, %call, !dbg !85
  br i1 %cmp, label %for.body, label %for.end, !dbg !85

for.body:                                         ; preds = %for.cond
  %def3 = load ptr, ptr %def, align 8, !dbg !85
  %v.i644 = ptrtoint ptr %def3 to i64, !dbg !85
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !85
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !85
  %fields7 = load i64, ptr %field6, align 8, !dbg !85
  %i8 = load i64, ptr %i, align 8, !dbg !85
  %idx = call i64 @List.__index(i64 %fields7, i64 %i8), !dbg !85
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !85
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !85
  %name11 = load i64, ptr %field10, align 8, !dbg !85
  %name12 = load ptr, ptr %name, align 8, !dbg !85
  %v.i6413 = ptrtoint ptr %name12 to i64, !dbg !85
  %streq = call i64 @str_eq(i64 %name11, i64 %v.i6413), !dbg !85
  %cond = trunc i64 %streq to i1, !dbg !85
  br i1 %cond, label %then, label %else, !dbg !85

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !86
  %i.next = add i64 %i.cur, 1, !dbg !86
  store i64 %i.next, ptr %i, align 8, !dbg !86
  br label %for.cond, !dbg !86

for.end:                                          ; preds = %for.cond
  ret i64 -1, !dbg !87

then:                                             ; preds = %for.body
  %i14 = load i64, ptr %i, align 8, !dbg !86
  ret i64 %i14, !dbg !86

else:                                             ; preds = %for.body
  br label %merge, !dbg !86

merge:                                            ; preds = %else
  br label %for.inc, !dbg !86
}

declare i64 @str_eq(ptr, ptr)

define internal ptr @bitfield_validate_no_overlap(ptr %0) !dbg !88 {
entry:
  %def = alloca ptr, align 8, !dbg !87
  store ptr %0, ptr %def, align 8, !dbg !87
  %def1 = load ptr, ptr %def, align 8, !dbg !93
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !93
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !93
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !93
  %fields = load i64, ptr %field, align 8, !dbg !93
  %call = call i64 @List.len(i64 %fields), !dbg !93
  %i = alloca i64, align 8, !dbg !93
  store i64 0, ptr %i, align 8, !dbg !93
  br label %for.cond, !dbg !93

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !93
  %cmp = icmp slt i64 %i2, %call, !dbg !93
  br i1 %cmp, label %for.body, label %for.end, !dbg !93

for.body:                                         ; preds = %for.cond
  %def3 = load ptr, ptr %def, align 8, !dbg !94
  %v.i644 = ptrtoint ptr %def3 to i64, !dbg !94
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !94
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !94
  %fields7 = load i64, ptr %field6, align 8, !dbg !94
  %i8 = load i64, ptr %i, align 8, !dbg !94
  %idx = call i64 @List.__index(i64 %fields7, i64 %i8), !dbg !94
  %a = alloca i64, align 8, !dbg !94
  store i64 %idx, ptr %a, align 8, !dbg !94
    #dbg_declare(ptr %a, !90, !DIExpression(), !95)
  %j = alloca i64, align 8, !dbg !96
  %i9 = load i64, ptr %i, align 8, !dbg !96
  %add = add i64 %i9, 1, !dbg !96
  store i64 %add, ptr %j, align 8, !dbg !96
    #dbg_declare(ptr %j, !91, !DIExpression(), !97)
  br label %while.cond, !dbg !98

for.inc:                                          ; preds = %while.end
  %i.cur = load i64, ptr %i, align 8, !dbg !99
  %i.next = add i64 %i.cur, 1, !dbg !99
  store i64 %i.next, ptr %i, align 8, !dbg !99
  br label %for.cond, !dbg !99

for.end:                                          ; preds = %for.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !100

while.cond:                                       ; preds = %merge, %for.body
  %j10 = load i64, ptr %j, align 8, !dbg !98
  %def11 = load ptr, ptr %def, align 8, !dbg !98
  %v.i6412 = ptrtoint ptr %def11 to i64, !dbg !98
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !98
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !98
  %fields15 = load i64, ptr %field14, align 8, !dbg !98
  %call16 = call i64 @List.len(i64 %fields15), !dbg !98
  %lt = icmp slt i64 %j10, %call16, !dbg !98
  %lt.i64 = zext i1 %lt to i64, !dbg !98
  %cond = trunc i64 %lt.i64 to i1, !dbg !98
  br i1 %cond, label %while.body, label %while.end, !dbg !98

while.body:                                       ; preds = %while.cond
  %def17 = load ptr, ptr %def, align 8, !dbg !101
  %v.i6418 = ptrtoint ptr %def17 to i64, !dbg !101
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !101
  %field20 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !101
  %fields21 = load i64, ptr %field20, align 8, !dbg !101
  %j22 = load i64, ptr %j, align 8, !dbg !101
  %idx23 = call i64 @List.__index(i64 %fields21, i64 %j22), !dbg !101
  %b = alloca i64, align 8, !dbg !101
  store i64 %idx23, ptr %b, align 8, !dbg !101
    #dbg_declare(ptr %b, !92, !DIExpression(), !102)
  %s.ptr24 = inttoptr i64 %idx to ptr, !dbg !101
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !101
  %low_bit = load i64, ptr %field25, align 8, !dbg !101
  %s.ptr26 = inttoptr i64 %idx23 to ptr, !dbg !101
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !101
  %high_bit = load i64, ptr %field27, align 8, !dbg !101
  %le = icmp sle i64 %low_bit, %high_bit, !dbg !101
  %le.i64 = zext i1 %le to i64, !dbg !101
  %cond28 = trunc i64 %le.i64 to i1, !dbg !101
  br i1 %cond28, label %then, label %else, !dbg !101

while.end:                                        ; preds = %while.cond
  br label %for.inc, !dbg !99

then:                                             ; preds = %while.body
  %s.ptr29 = inttoptr i64 %idx23 to ptr, !dbg !101
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !101
  %low_bit31 = load i64, ptr %field30, align 8, !dbg !101
  %s.ptr32 = inttoptr i64 %idx to ptr, !dbg !101
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !101
  %high_bit34 = load i64, ptr %field33, align 8, !dbg !101
  %le35 = icmp sle i64 %low_bit31, %high_bit34, !dbg !101
  %le.i6436 = zext i1 %le35 to i64, !dbg !101
  %cond37 = trunc i64 %le.i6436 to i1, !dbg !101
  br i1 %cond37, label %then38, label %else39, !dbg !101

else:                                             ; preds = %while.body
  br label %merge, !dbg !103

merge:                                            ; preds = %else, %merge40
  %ifval = phi i64 [ 0, %merge40 ], [ 0, %else ], !dbg !103
  %j55 = load i64, ptr %j, align 8, !dbg !99
  %add56 = add i64 %j55, 1, !dbg !99
  store i64 %add56, ptr %j, align 8, !dbg !99
  br label %while.cond, !dbg !99

then38:                                           ; preds = %then
  %def41 = load ptr, ptr %def, align 8, !dbg !103
  %field42 = call i64 @BitfieldDef.__field_get_name(ptr %def41), !dbg !103
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %field42), !dbg !103
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !103
  %concat43 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !103
  %concat.i6444 = ptrtoint ptr %concat43 to i64, !dbg !103
  %field45 = call i64 @BitRange.__field_get_name(i64 %idx), !dbg !103
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6444, i64 %field45), !dbg !103
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !103
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !103
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !103
  %field50 = call i64 @BitRange.__field_get_name(i64 %idx23), !dbg !103
  %concat51 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 %field50), !dbg !103
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !103
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !103
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !103
  %ret.ptr = inttoptr i64 %concat.i6454 to ptr, !dbg !103
  ret ptr %ret.ptr, !dbg !103

else39:                                           ; preds = %then
  br label %merge40, !dbg !103

merge40:                                          ; preds = %else39
  br label %merge, !dbg !103
}

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @bitfield_validate_ranges(ptr %0) !dbg !104 {
entry:
  %def = alloca ptr, align 8, !dbg !100
  store ptr %0, ptr %def, align 8, !dbg !100
  %def1 = load ptr, ptr %def, align 8, !dbg !107
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !107
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !107
  %fields = load i64, ptr %field, align 8, !dbg !107
  %call = call i64 @List.len(i64 %fields), !dbg !107
  %i = alloca i64, align 8, !dbg !107
  store i64 0, ptr %i, align 8, !dbg !107
  br label %for.cond, !dbg !107

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !107
  %cmp = icmp slt i64 %i2, %call, !dbg !107
  br i1 %cmp, label %for.body, label %for.end, !dbg !107

for.body:                                         ; preds = %for.cond
  %def3 = load ptr, ptr %def, align 8, !dbg !108
  %v.i644 = ptrtoint ptr %def3 to i64, !dbg !108
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !108
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !108
  %fields7 = load i64, ptr %field6, align 8, !dbg !108
  %i8 = load i64, ptr %i, align 8, !dbg !108
  %idx = call i64 @List.__index(i64 %fields7, i64 %i8), !dbg !108
  %f = alloca i64, align 8, !dbg !108
  store i64 %idx, ptr %f, align 8, !dbg !108
    #dbg_declare(ptr %f, !106, !DIExpression(), !109)
  %s.ptr9 = inttoptr i64 %idx to ptr, !dbg !108
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !108
  %high_bit = load i64, ptr %field10, align 8, !dbg !108
  %s.ptr11 = inttoptr i64 %idx to ptr, !dbg !108
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !108
  %low_bit = load i64, ptr %field12, align 8, !dbg !108
  %lt = icmp slt i64 %high_bit, %low_bit, !dbg !108
  %lt.i64 = zext i1 %lt to i64, !dbg !108
  %cond = trunc i64 %lt.i64 to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

for.inc:                                          ; preds = %merge53
  %i.cur = load i64, ptr %i, align 8, !dbg !110
  %i.next = add i64 %i.cur, 1, !dbg !110
  store i64 %i.next, ptr %i, align 8, !dbg !110
  br label %for.cond, !dbg !110

for.end:                                          ; preds = %for.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !111

then:                                             ; preds = %for.body
  %def13 = load ptr, ptr %def, align 8, !dbg !112
  %field14 = call i64 @BitfieldDef.__field_get_name(ptr %def13), !dbg !112
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %field14), !dbg !112
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !112
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !112
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !112
  %field17 = call i64 @BitRange.__field_get_name(i64 %idx), !dbg !112
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 %field17), !dbg !112
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !112
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !112
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !112
  %ret.ptr = inttoptr i64 %concat.i6421 to ptr, !dbg !112
  ret ptr %ret.ptr, !dbg !112

else:                                             ; preds = %for.body
  br label %merge, !dbg !112

merge:                                            ; preds = %else
  %s.ptr22 = inttoptr i64 %idx to ptr, !dbg !112
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 2, !dbg !112
  %low_bit24 = load i64, ptr %field23, align 8, !dbg !112
  %lt25 = icmp slt i64 %low_bit24, 0, !dbg !112
  %lt.i6426 = zext i1 %lt25 to i64, !dbg !112
  %cond27 = trunc i64 %lt.i6426 to i1, !dbg !112
  br i1 %cond27, label %then28, label %else29, !dbg !112

then28:                                           ; preds = %merge
  %def31 = load ptr, ptr %def, align 8, !dbg !113
  %field32 = call i64 @BitfieldDef.__field_get_name(ptr %def31), !dbg !113
  %concat33 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %field32), !dbg !113
  %concat.i6434 = ptrtoint ptr %concat33 to i64, !dbg !113
  %concat35 = call ptr @__vela_string_concat(i64 %concat.i6434, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !113
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !113
  %field37 = call i64 @BitRange.__field_get_name(i64 %idx), !dbg !113
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 %field37), !dbg !113
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !113
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !113
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !113
  %ret.ptr42 = inttoptr i64 %concat.i6441 to ptr, !dbg !113
  ret ptr %ret.ptr42, !dbg !113

else29:                                           ; preds = %merge
  br label %merge30, !dbg !113

merge30:                                          ; preds = %else29
  %s.ptr43 = inttoptr i64 %idx to ptr, !dbg !113
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 1, !dbg !113
  %high_bit45 = load i64, ptr %field44, align 8, !dbg !113
  %def46 = load ptr, ptr %def, align 8, !dbg !113
  %v.i6447 = ptrtoint ptr %def46 to i64, !dbg !113
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !113
  %field49 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 1, !dbg !113
  %backing_type_width = load i64, ptr %field49, align 8, !dbg !113
  %ge = icmp sge i64 %high_bit45, %backing_type_width, !dbg !113
  %ge.i64 = zext i1 %ge to i64, !dbg !113
  %cond50 = trunc i64 %ge.i64 to i1, !dbg !113
  br i1 %cond50, label %then51, label %else52, !dbg !113

then51:                                           ; preds = %merge30
  %def54 = load ptr, ptr %def, align 8, !dbg !110
  %field55 = call i64 @BitfieldDef.__field_get_name(ptr %def54), !dbg !110
  %concat56 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %field55), !dbg !110
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !110
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !110
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !110
  %field60 = call i64 @BitRange.__field_get_name(i64 %idx), !dbg !110
  %concat61 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 %field60), !dbg !110
  %concat.i6462 = ptrtoint ptr %concat61 to i64, !dbg !110
  %concat63 = call ptr @__vela_string_concat(i64 %concat.i6462, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !110
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !110
  %ret.ptr65 = inttoptr i64 %concat.i6464 to ptr, !dbg !110
  ret ptr %ret.ptr65, !dbg !110

else52:                                           ; preds = %merge30
  br label %merge53, !dbg !110

merge53:                                          ; preds = %else52
  br label %for.inc, !dbg !110
}

define ptr @validate_bitfield(ptr %0) !dbg !114 {
entry:
  %def = alloca ptr, align 8, !dbg !111
  store ptr %0, ptr %def, align 8, !dbg !111
  %def1 = load ptr, ptr %def, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !119
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !119
  %call = call ptr @bitfield_validate_ranges(ptr %a.ptr), !dbg !119
  %r.nat = ptrtoint ptr %call to i64, !dbg !119
  %range_err = alloca i64, align 8, !dbg !119
  store i64 %r.nat, ptr %range_err, align 8, !dbg !119
    #dbg_declare(ptr %range_err, !116, !DIExpression(), !120)
  %call2 = call i64 @len(i64 %r.nat), !dbg !119
  %gt = icmp sgt i64 %call2, 0, !dbg !119
  %gt.i64 = zext i1 %gt to i64, !dbg !119
  %cond = trunc i64 %gt.i64 to i1, !dbg !119
  br i1 %cond, label %then, label %else, !dbg !119

then:                                             ; preds = %entry
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !121
  ret ptr %ret.ptr, !dbg !121

else:                                             ; preds = %entry
  br label %merge, !dbg !121

merge:                                            ; preds = %else
  %def3 = load ptr, ptr %def, align 8, !dbg !122
  %v.i644 = ptrtoint ptr %def3 to i64, !dbg !122
  %a.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !122
  %call6 = call ptr @bitfield_validate_no_overlap(ptr %a.ptr5), !dbg !122
  %r.nat7 = ptrtoint ptr %call6 to i64, !dbg !122
  %overlap_err = alloca i64, align 8, !dbg !122
  store i64 %r.nat7, ptr %overlap_err, align 8, !dbg !122
    #dbg_declare(ptr %overlap_err, !117, !DIExpression(), !123)
  %call8 = call i64 @len(i64 %r.nat7), !dbg !122
  %gt9 = icmp sgt i64 %call8, 0, !dbg !122
  %gt.i6410 = zext i1 %gt9 to i64, !dbg !122
  %cond11 = trunc i64 %gt.i6410 to i1, !dbg !122
  br i1 %cond11, label %then12, label %else13, !dbg !122

then12:                                           ; preds = %merge
  %ret.ptr15 = inttoptr i64 %r.nat7 to ptr, !dbg !124
  ret ptr %ret.ptr15, !dbg !124

else13:                                           ; preds = %merge
  br label %merge14, !dbg !124

merge14:                                          ; preds = %else13
  %def16 = load ptr, ptr %def, align 8, !dbg !125
  %v.i6417 = ptrtoint ptr %def16 to i64, !dbg !125
  %a.ptr18 = inttoptr i64 %v.i6417 to ptr, !dbg !125
  %call19 = call i64 @bitfield_total_bits(ptr %a.ptr18), !dbg !125
  %total = alloca i64, align 8, !dbg !125
  store i64 %call19, ptr %total, align 8, !dbg !125
    #dbg_declare(ptr %total, !118, !DIExpression(), !126)
  %def20 = load ptr, ptr %def, align 8, !dbg !125
  %v.i6421 = ptrtoint ptr %def20 to i64, !dbg !125
  %s.ptr = inttoptr i64 %v.i6421 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !125
  %backing_type_width = load i64, ptr %field, align 8, !dbg !125
  %ne = icmp ne i64 %call19, %backing_type_width, !dbg !125
  %ne.i64 = zext i1 %ne to i64, !dbg !125
  %cond22 = trunc i64 %ne.i64 to i1, !dbg !125
  br i1 %cond22, label %then23, label %else24, !dbg !125

then23:                                           ; preds = %merge14
  %def26 = load ptr, ptr %def, align 8, !dbg !127
  %field27 = call i64 @BitfieldDef.__field_get_name(ptr %def26), !dbg !127
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %field27), !dbg !127
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !127
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !127
  %istr = call ptr @__vela_i64_to_string(i64 %call19), !dbg !127
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !127
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 %istr.i64), !dbg !127
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !127
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !127
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !127
  %def34 = load ptr, ptr %def, align 8, !dbg !127
  %field35 = call i64 @BitfieldDef.__field_get_backing_type_width(ptr %def34), !dbg !127
  %istr36 = call ptr @__vela_i64_to_string(i64 %field35), !dbg !127
  %istr.i6437 = ptrtoint ptr %istr36 to i64, !dbg !127
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 %istr.i6437), !dbg !127
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !127
  %ret.ptr40 = inttoptr i64 %concat.i6439 to ptr, !dbg !127
  ret ptr %ret.ptr40, !dbg !127

else24:                                           ; preds = %merge14
  br label %merge25, !dbg !127

merge25:                                          ; preds = %else24
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !128
}

declare ptr @__vela_i64_to_string(i64)

define i1 @register_is_readable(ptr %0) !dbg !129 {
entry:
  %r = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %r, align 8, !dbg !128
  %r1 = load ptr, ptr %r, align 8, !dbg !128
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !128
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !128
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !128
  %access_mode = load i64, ptr %field, align 8, !dbg !128
  %match.res = alloca i64, align 8, !dbg !128
  store i64 0, ptr %match.res, align 8, !dbg !128
  %tag = and i64 %access_mode, 255, !dbg !128
  %match.cmp = icmp eq i64 %tag, 0, !dbg !128
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !128

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !130
  %r.i1 = trunc i64 %match.val to i1, !dbg !130
  ret i1 %r.i1, !dbg !130

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !131

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !131
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !131

match.arm2:                                       ; preds = %match.next
  ret i1 true, !dbg !132

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !132
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !132

match.arm5:                                       ; preds = %match.next4
  ret i1 false, !dbg !130
}

define i1 @register_is_writable(ptr %0) !dbg !133 {
entry:
  %r = alloca ptr, align 8, !dbg !130
  store ptr %0, ptr %r, align 8, !dbg !130
  %r1 = load ptr, ptr %r, align 8, !dbg !130
  %v.i64 = ptrtoint ptr %r1 to i64, !dbg !130
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !130
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !130
  %access_mode = load i64, ptr %field, align 8, !dbg !130
  %match.res = alloca i64, align 8, !dbg !130
  store i64 0, ptr %match.res, align 8, !dbg !130
  %tag = and i64 %access_mode, 255, !dbg !130
  %match.cmp = icmp eq i64 %tag, 0, !dbg !130
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !130

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !134
  %r.i1 = trunc i64 %match.val to i1, !dbg !134
  ret i1 %r.i1, !dbg !134

match.arm:                                        ; preds = %entry
  ret i1 true, !dbg !135

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !135
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !135

match.arm2:                                       ; preds = %match.next
  ret i1 false, !dbg !136

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !136
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !136

match.arm5:                                       ; preds = %match.next4
  ret i1 true, !dbg !134
}

define ptr @access_mode_name(i64 %0) !dbg !137 {
entry:
  %mode = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %mode, align 8, !dbg !134
  %mode1 = load i64, ptr %mode, align 8, !dbg !134
  %match.res = alloca i64, align 8, !dbg !134
  store i64 0, ptr %match.res, align 8, !dbg !134
  %tag = and i64 %mode1, 255, !dbg !134
  %match.cmp = icmp eq i64 %tag, 0, !dbg !134
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !134

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !138
  %ret.ptr = inttoptr i64 %match.val to ptr, !dbg !138
  ret ptr %ret.ptr, !dbg !138

match.arm:                                        ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !139

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !139
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !139

match.arm2:                                       ; preds = %match.next
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !140

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !140
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !140

match.arm5:                                       ; preds = %match.next4
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !138
}

define i64 @peripheral_instance_address(ptr %0, i64 %1) !dbg !141 {
entry:
  %def = alloca ptr, align 8, !dbg !138
  store ptr %0, ptr %def, align 8, !dbg !138
  %index = alloca i64, align 8, !dbg !138
  store i64 %1, ptr %index, align 8, !dbg !138
  %def1 = load ptr, ptr %def, align 8, !dbg !138
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !138
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !138
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !138
  %stride = load i64, ptr %field, align 8, !dbg !138
  %eq = icmp eq i64 %stride, 0, !dbg !138
  %eq.i64 = zext i1 %eq to i64, !dbg !138
  %cond = trunc i64 %eq.i64 to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

then:                                             ; preds = %entry
  %def2 = load ptr, ptr %def, align 8, !dbg !142
  %v.i643 = ptrtoint ptr %def2 to i64, !dbg !142
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !142
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !142
  %base_address = load i64, ptr %field5, align 8, !dbg !142
  ret i64 %base_address, !dbg !142

else:                                             ; preds = %entry
  br label %merge, !dbg !142

merge:                                            ; preds = %else
  %def6 = load ptr, ptr %def, align 8, !dbg !143
  %v.i647 = ptrtoint ptr %def6 to i64, !dbg !143
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !143
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !143
  %base_address10 = load i64, ptr %field9, align 8, !dbg !143
  %index11 = load i64, ptr %index, align 8, !dbg !143
  %def12 = load ptr, ptr %def, align 8, !dbg !143
  %v.i6413 = ptrtoint ptr %def12 to i64, !dbg !143
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !143
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !143
  %stride16 = load i64, ptr %field15, align 8, !dbg !143
  %mul = mul i64 %index11, %stride16, !dbg !143
  %add = add i64 %base_address10, %mul, !dbg !143
  ret i64 %add, !dbg !143
}

define i64 @peripheral_register_address(ptr %0, i64 %1) !dbg !144 {
entry:
  %def = alloca ptr, align 8, !dbg !143
  store ptr %0, ptr %def, align 8, !dbg !143
  %reg_index = alloca i64, align 8, !dbg !143
  store i64 %1, ptr %reg_index, align 8, !dbg !143
  %reg_index1 = load i64, ptr %reg_index, align 8, !dbg !143
  %lt = icmp slt i64 %reg_index1, 0, !dbg !143
  %lt.i64 = zext i1 %lt to i64, !dbg !143
  %cond = trunc i64 %lt.i64 to i1, !dbg !143
  br i1 %cond, label %then, label %else, !dbg !143

then:                                             ; preds = %entry
  %def2 = load ptr, ptr %def, align 8, !dbg !145
  %v.i64 = ptrtoint ptr %def2 to i64, !dbg !145
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !145
  %base_address = load i64, ptr %field, align 8, !dbg !145
  ret i64 %base_address, !dbg !145

else:                                             ; preds = %entry
  br label %merge, !dbg !145

merge:                                            ; preds = %else
  %reg_index3 = load i64, ptr %reg_index, align 8, !dbg !145
  %def4 = load ptr, ptr %def, align 8, !dbg !145
  %v.i645 = ptrtoint ptr %def4 to i64, !dbg !145
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !145
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !145
  %registers = load i64, ptr %field7, align 8, !dbg !145
  %call = call i64 @List.len(i64 %registers), !dbg !145
  %ge = icmp sge i64 %reg_index3, %call, !dbg !145
  %ge.i64 = zext i1 %ge to i64, !dbg !145
  %cond8 = trunc i64 %ge.i64 to i1, !dbg !145
  br i1 %cond8, label %then9, label %else10, !dbg !145

then9:                                            ; preds = %merge
  %def12 = load ptr, ptr %def, align 8, !dbg !146
  %v.i6413 = ptrtoint ptr %def12 to i64, !dbg !146
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !146
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !146
  %base_address16 = load i64, ptr %field15, align 8, !dbg !146
  ret i64 %base_address16, !dbg !146

else10:                                           ; preds = %merge
  br label %merge11, !dbg !146

merge11:                                          ; preds = %else10
  %def17 = load ptr, ptr %def, align 8, !dbg !147
  %v.i6418 = ptrtoint ptr %def17 to i64, !dbg !147
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !147
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !147
  %base_address21 = load i64, ptr %field20, align 8, !dbg !147
  %def22 = load ptr, ptr %def, align 8, !dbg !147
  %v.i6423 = ptrtoint ptr %def22 to i64, !dbg !147
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !147
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 3, !dbg !147
  %registers26 = load i64, ptr %field25, align 8, !dbg !147
  %reg_index27 = load i64, ptr %reg_index, align 8, !dbg !147
  %idx = call i64 @List.__index(i64 %registers26, i64 %reg_index27), !dbg !147
  %s.ptr28 = inttoptr i64 %idx to ptr, !dbg !147
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !147
  %address = load i64, ptr %field29, align 8, !dbg !147
  %add = add i64 %base_address21, %address, !dbg !147
  ret i64 %add, !dbg !147
}

define i64 @peripheral_register_abs_address(ptr %0, i64 %1, i64 %2) !dbg !148 {
entry:
  %def = alloca ptr, align 8, !dbg !147
  store ptr %0, ptr %def, align 8, !dbg !147
  %instance = alloca i64, align 8, !dbg !147
  store i64 %1, ptr %instance, align 8, !dbg !147
  %reg_index = alloca i64, align 8, !dbg !147
  store i64 %2, ptr %reg_index, align 8, !dbg !147
  %def1 = load ptr, ptr %def, align 8, !dbg !151
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !151
  %instance2 = load i64, ptr %instance, align 8, !dbg !151
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !151
  %call = call i64 @peripheral_instance_address(ptr %a.ptr, i64 %instance2), !dbg !151
  %base = alloca i64, align 8, !dbg !151
  store i64 %call, ptr %base, align 8, !dbg !151
    #dbg_declare(ptr %base, !150, !DIExpression(), !152)
  %reg_index3 = load i64, ptr %reg_index, align 8, !dbg !151
  %lt = icmp slt i64 %reg_index3, 0, !dbg !151
  %lt.i64 = zext i1 %lt to i64, !dbg !151
  %cond = trunc i64 %lt.i64 to i1, !dbg !151
  br i1 %cond, label %then, label %else, !dbg !151

then:                                             ; preds = %entry
  ret i64 %call, !dbg !153

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  %reg_index4 = load i64, ptr %reg_index, align 8, !dbg !153
  %def5 = load ptr, ptr %def, align 8, !dbg !153
  %v.i646 = ptrtoint ptr %def5 to i64, !dbg !153
  %s.ptr = inttoptr i64 %v.i646 to ptr, !dbg !153
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !153
  %registers = load i64, ptr %field, align 8, !dbg !153
  %call7 = call i64 @List.len(i64 %registers), !dbg !153
  %ge = icmp sge i64 %reg_index4, %call7, !dbg !153
  %ge.i64 = zext i1 %ge to i64, !dbg !153
  %cond8 = trunc i64 %ge.i64 to i1, !dbg !153
  br i1 %cond8, label %then9, label %else10, !dbg !153

then9:                                            ; preds = %merge
  ret i64 %call, !dbg !154

else10:                                           ; preds = %merge
  br label %merge11, !dbg !154

merge11:                                          ; preds = %else10
  %def12 = load ptr, ptr %def, align 8, !dbg !155
  %v.i6413 = ptrtoint ptr %def12 to i64, !dbg !155
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !155
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 3, !dbg !155
  %registers16 = load i64, ptr %field15, align 8, !dbg !155
  %reg_index17 = load i64, ptr %reg_index, align 8, !dbg !155
  %idx = call i64 @List.__index(i64 %registers16, i64 %reg_index17), !dbg !155
  %s.ptr18 = inttoptr i64 %idx to ptr, !dbg !155
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !155
  %address = load i64, ptr %field19, align 8, !dbg !155
  %add = add i64 %call, %address, !dbg !155
  ret i64 %add, !dbg !155
}

define internal ptr @peripheral_validate_no_overlap(ptr %0) !dbg !156 {
entry:
  %def = alloca ptr, align 8, !dbg !155
  store ptr %0, ptr %def, align 8, !dbg !155
  %def1 = load ptr, ptr %def, align 8, !dbg !163
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !163
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !163
  %registers = load i64, ptr %field, align 8, !dbg !163
  %call = call i64 @List.len(i64 %registers), !dbg !163
  %i = alloca i64, align 8, !dbg !163
  store i64 0, ptr %i, align 8, !dbg !163
  br label %for.cond, !dbg !163

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !163
  %cmp = icmp slt i64 %i2, %call, !dbg !163
  br i1 %cmp, label %for.body, label %for.end, !dbg !163

for.body:                                         ; preds = %for.cond
  %def3 = load ptr, ptr %def, align 8, !dbg !164
  %v.i644 = ptrtoint ptr %def3 to i64, !dbg !164
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !164
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !164
  %registers7 = load i64, ptr %field6, align 8, !dbg !164
  %i8 = load i64, ptr %i, align 8, !dbg !164
  %idx = call i64 @List.__index(i64 %registers7, i64 %i8), !dbg !164
  %a = alloca i64, align 8, !dbg !164
  store i64 %idx, ptr %a, align 8, !dbg !164
    #dbg_declare(ptr %a, !158, !DIExpression(), !165)
  %j = alloca i64, align 8, !dbg !166
  %i9 = load i64, ptr %i, align 8, !dbg !166
  %add = add i64 %i9, 1, !dbg !166
  store i64 %add, ptr %j, align 8, !dbg !166
    #dbg_declare(ptr %j, !159, !DIExpression(), !167)
  br label %while.cond, !dbg !168

for.inc:                                          ; preds = %while.end
  %i.cur = load i64, ptr %i, align 8, !dbg !169
  %i.next = add i64 %i.cur, 1, !dbg !169
  store i64 %i.next, ptr %i, align 8, !dbg !169
  br label %for.cond, !dbg !169

for.end:                                          ; preds = %for.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !170

while.cond:                                       ; preds = %merge, %for.body
  %j10 = load i64, ptr %j, align 8, !dbg !168
  %def11 = load ptr, ptr %def, align 8, !dbg !168
  %v.i6412 = ptrtoint ptr %def11 to i64, !dbg !168
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !168
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !168
  %registers15 = load i64, ptr %field14, align 8, !dbg !168
  %call16 = call i64 @List.len(i64 %registers15), !dbg !168
  %lt = icmp slt i64 %j10, %call16, !dbg !168
  %lt.i64 = zext i1 %lt to i64, !dbg !168
  %cond = trunc i64 %lt.i64 to i1, !dbg !168
  br i1 %cond, label %while.body, label %while.end, !dbg !168

while.body:                                       ; preds = %while.cond
  %def17 = load ptr, ptr %def, align 8, !dbg !171
  %v.i6418 = ptrtoint ptr %def17 to i64, !dbg !171
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !171
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !171
  %registers21 = load i64, ptr %field20, align 8, !dbg !171
  %j22 = load i64, ptr %j, align 8, !dbg !171
  %idx23 = call i64 @List.__index(i64 %registers21, i64 %j22), !dbg !171
  %b = alloca i64, align 8, !dbg !171
  store i64 %idx23, ptr %b, align 8, !dbg !171
    #dbg_declare(ptr %b, !160, !DIExpression(), !172)
  %s.ptr24 = inttoptr i64 %idx to ptr, !dbg !173
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !173
  %address = load i64, ptr %field25, align 8, !dbg !173
  %s.ptr26 = inttoptr i64 %idx to ptr, !dbg !173
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 5, !dbg !173
  %reg_width = load i64, ptr %field27, align 8, !dbg !173
  %add28 = add i64 %address, %reg_width, !dbg !173
  %a_end = alloca i64, align 8, !dbg !173
  store i64 %add28, ptr %a_end, align 8, !dbg !173
    #dbg_declare(ptr %a_end, !161, !DIExpression(), !174)
  %s.ptr29 = inttoptr i64 %idx23 to ptr, !dbg !175
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !175
  %address31 = load i64, ptr %field30, align 8, !dbg !175
  %s.ptr32 = inttoptr i64 %idx23 to ptr, !dbg !175
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 5, !dbg !175
  %reg_width34 = load i64, ptr %field33, align 8, !dbg !175
  %add35 = add i64 %address31, %reg_width34, !dbg !175
  %b_end = alloca i64, align 8, !dbg !175
  store i64 %add35, ptr %b_end, align 8, !dbg !175
    #dbg_declare(ptr %b_end, !162, !DIExpression(), !176)
  %s.ptr36 = inttoptr i64 %idx to ptr, !dbg !175
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !175
  %address38 = load i64, ptr %field37, align 8, !dbg !175
  %lt39 = icmp slt i64 %address38, %add35, !dbg !175
  %lt.i6440 = zext i1 %lt39 to i64, !dbg !175
  %cond41 = trunc i64 %lt.i6440 to i1, !dbg !175
  br i1 %cond41, label %then, label %else, !dbg !175

while.end:                                        ; preds = %while.cond
  br label %for.inc, !dbg !169

then:                                             ; preds = %while.body
  %s.ptr42 = inttoptr i64 %idx23 to ptr, !dbg !175
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 2, !dbg !175
  %address44 = load i64, ptr %field43, align 8, !dbg !175
  %lt45 = icmp slt i64 %address44, %add28, !dbg !175
  %lt.i6446 = zext i1 %lt45 to i64, !dbg !175
  %cond47 = trunc i64 %lt.i6446 to i1, !dbg !175
  br i1 %cond47, label %then48, label %else49, !dbg !175

else:                                             ; preds = %while.body
  br label %merge, !dbg !177

merge:                                            ; preds = %else, %merge50
  %ifval = phi i64 [ 0, %merge50 ], [ 0, %else ], !dbg !177
  %j65 = load i64, ptr %j, align 8, !dbg !169
  %add66 = add i64 %j65, 1, !dbg !169
  store i64 %add66, ptr %j, align 8, !dbg !169
  br label %while.cond, !dbg !169

then48:                                           ; preds = %then
  %def51 = load ptr, ptr %def, align 8, !dbg !177
  %field52 = call i64 @PeripheralDef.__field_get_name(ptr %def51), !dbg !177
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %field52), !dbg !177
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !177
  %concat53 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !177
  %field55 = call i64 @RegisterDef.__field_get_name(i64 %idx), !dbg !177
  %concat56 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 %field55), !dbg !177
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !177
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !177
  %field60 = call i64 @RegisterDef.__field_get_name(i64 %idx23), !dbg !177
  %concat61 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 %field60), !dbg !177
  %concat.i6462 = ptrtoint ptr %concat61 to i64, !dbg !177
  %concat63 = call ptr @__vela_string_concat(i64 %concat.i6462, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !177
  %ret.ptr = inttoptr i64 %concat.i6464 to ptr, !dbg !177
  ret ptr %ret.ptr, !dbg !177

else49:                                           ; preds = %then
  br label %merge50, !dbg !177

merge50:                                          ; preds = %else49
  br label %merge, !dbg !177
}

define ptr @validate_peripheral(ptr %0) !dbg !178 {
entry:
  %def = alloca ptr, align 8, !dbg !170
  store ptr %0, ptr %def, align 8, !dbg !170
  %def1 = load ptr, ptr %def, align 8, !dbg !170
  %v.i64 = ptrtoint ptr %def1 to i64, !dbg !170
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !170
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !170
  %stride = load i64, ptr %field, align 8, !dbg !170
  %lt = icmp slt i64 %stride, 0, !dbg !170
  %lt.i64 = zext i1 %lt to i64, !dbg !170
  %cond = trunc i64 %lt.i64 to i1, !dbg !170
  br i1 %cond, label %then, label %else, !dbg !170

then:                                             ; preds = %entry
  %def2 = load ptr, ptr %def, align 8, !dbg !183
  %field3 = call i64 @PeripheralDef.__field_get_name(ptr %def2), !dbg !183
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %field3), !dbg !183
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !183
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !183
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !183
  %ret.ptr = inttoptr i64 %concat.i645 to ptr, !dbg !183
  ret ptr %ret.ptr, !dbg !183

else:                                             ; preds = %entry
  br label %merge, !dbg !183

merge:                                            ; preds = %else
  %def6 = load ptr, ptr %def, align 8, !dbg !184
  %v.i647 = ptrtoint ptr %def6 to i64, !dbg !184
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !184
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !184
  %registers = load i64, ptr %field9, align 8, !dbg !184
  %call = call i64 @List.len(i64 %registers), !dbg !184
  %i = alloca i64, align 8, !dbg !184
  store i64 0, ptr %i, align 8, !dbg !184
  br label %for.cond, !dbg !184

for.cond:                                         ; preds = %for.inc, %merge
  %i10 = load i64, ptr %i, align 8, !dbg !184
  %cmp = icmp slt i64 %i10, %call, !dbg !184
  br i1 %cmp, label %for.body, label %for.end, !dbg !184

for.body:                                         ; preds = %for.cond
  %def11 = load ptr, ptr %def, align 8, !dbg !185
  %v.i6412 = ptrtoint ptr %def11 to i64, !dbg !185
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !185
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !185
  %registers15 = load i64, ptr %field14, align 8, !dbg !185
  %i16 = load i64, ptr %i, align 8, !dbg !185
  %idx = call i64 @List.__index(i64 %registers15, i64 %i16), !dbg !185
  %r = alloca i64, align 8, !dbg !185
  store i64 %idx, ptr %r, align 8, !dbg !185
    #dbg_declare(ptr %r, !180, !DIExpression(), !186)
  %s.ptr17 = inttoptr i64 %idx to ptr, !dbg !185
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !185
  %address = load i64, ptr %field18, align 8, !dbg !185
  %lt19 = icmp slt i64 %address, 0, !dbg !185
  %lt.i6420 = zext i1 %lt19 to i64, !dbg !185
  %cond21 = trunc i64 %lt.i6420 to i1, !dbg !185
  br i1 %cond21, label %then22, label %else23, !dbg !185

for.inc:                                          ; preds = %merge24
  %i.cur = load i64, ptr %i, align 8, !dbg !187
  %i.next = add i64 %i.cur, 1, !dbg !187
  store i64 %i.next, ptr %i, align 8, !dbg !187
  br label %for.cond, !dbg !187

for.end:                                          ; preds = %for.cond
  %def37 = load ptr, ptr %def, align 8, !dbg !188
  %v.i6438 = ptrtoint ptr %def37 to i64, !dbg !188
  %a.ptr = inttoptr i64 %v.i6438 to ptr, !dbg !188
  %call39 = call ptr @peripheral_validate_no_overlap(ptr %a.ptr), !dbg !188
  %r.nat = ptrtoint ptr %call39 to i64, !dbg !188
  %overlap_err = alloca i64, align 8, !dbg !188
  store i64 %r.nat, ptr %overlap_err, align 8, !dbg !188
    #dbg_declare(ptr %overlap_err, !181, !DIExpression(), !189)
  %call40 = call i64 @len(i64 %r.nat), !dbg !188
  %gt = icmp sgt i64 %call40, 0, !dbg !188
  %gt.i64 = zext i1 %gt to i64, !dbg !188
  %cond41 = trunc i64 %gt.i64 to i1, !dbg !188
  br i1 %cond41, label %then42, label %else43, !dbg !188

then22:                                           ; preds = %for.body
  %def25 = load ptr, ptr %def, align 8, !dbg !187
  %field26 = call i64 @PeripheralDef.__field_get_name(ptr %def25), !dbg !187
  %concat27 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %field26), !dbg !187
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !187
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !187
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !187
  %field31 = call i64 @RegisterDef.__field_get_name(i64 %idx), !dbg !187
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 %field31), !dbg !187
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !187
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !187
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !187
  %ret.ptr36 = inttoptr i64 %concat.i6435 to ptr, !dbg !187
  ret ptr %ret.ptr36, !dbg !187

else23:                                           ; preds = %for.body
  br label %merge24, !dbg !187

merge24:                                          ; preds = %else23
  br label %for.inc, !dbg !187

then42:                                           ; preds = %for.end
  %ret.ptr45 = inttoptr i64 %r.nat to ptr, !dbg !190
  ret ptr %ret.ptr45, !dbg !190

else43:                                           ; preds = %for.end
  br label %merge44, !dbg !190

merge44:                                          ; preds = %else43
  %def46 = load ptr, ptr %def, align 8, !dbg !190
  %v.i6447 = ptrtoint ptr %def46 to i64, !dbg !190
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !190
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !190
  %stride50 = load i64, ptr %field49, align 8, !dbg !190
  %gt51 = icmp sgt i64 %stride50, 0, !dbg !190
  %gt.i6452 = zext i1 %gt51 to i64, !dbg !190
  %cond53 = trunc i64 %gt.i6452 to i1, !dbg !190
  br i1 %cond53, label %then54, label %else55, !dbg !190

then54:                                           ; preds = %merge44
  %def57 = load ptr, ptr %def, align 8, !dbg !191
  %v.i6458 = ptrtoint ptr %def57 to i64, !dbg !191
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !191
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 3, !dbg !191
  %registers61 = load i64, ptr %field60, align 8, !dbg !191
  %call62 = call i64 @List.len(i64 %registers61), !dbg !191
  %i63 = alloca i64, align 8, !dbg !191
  store i64 0, ptr %i63, align 8, !dbg !191
  br label %for.cond64, !dbg !191

else55:                                           ; preds = %merge44
  br label %merge56, !dbg !192

merge56:                                          ; preds = %else55, %for.end67
  %ifval = phi i64 [ 0, %for.end67 ], [ 0, %else55 ], !dbg !192
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), !dbg !193

for.cond64:                                       ; preds = %for.inc66, %then54
  %i68 = load i64, ptr %i63, align 8, !dbg !191
  %cmp69 = icmp slt i64 %i68, %call62, !dbg !191
  br i1 %cmp69, label %for.body65, label %for.end67, !dbg !191

for.body65:                                       ; preds = %for.cond64
  %def70 = load ptr, ptr %def, align 8, !dbg !194
  %v.i6471 = ptrtoint ptr %def70 to i64, !dbg !194
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !194
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 3, !dbg !194
  %registers74 = load i64, ptr %field73, align 8, !dbg !194
  %i75 = load i64, ptr %i63, align 8, !dbg !194
  %idx76 = call i64 @List.__index(i64 %registers74, i64 %i75), !dbg !194
  %r77 = alloca i64, align 8, !dbg !194
  store i64 %idx76, ptr %r77, align 8, !dbg !194
    #dbg_declare(ptr %r77, !182, !DIExpression(), !195)
  %s.ptr78 = inttoptr i64 %idx76 to ptr, !dbg !194
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 2, !dbg !194
  %address80 = load i64, ptr %field79, align 8, !dbg !194
  %def81 = load ptr, ptr %def, align 8, !dbg !194
  %v.i6482 = ptrtoint ptr %def81 to i64, !dbg !194
  %s.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !194
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 2, !dbg !194
  %stride85 = load i64, ptr %field84, align 8, !dbg !194
  %ge = icmp sge i64 %address80, %stride85, !dbg !194
  %ge.i64 = zext i1 %ge to i64, !dbg !194
  %cond86 = trunc i64 %ge.i64 to i1, !dbg !194
  br i1 %cond86, label %then87, label %else88, !dbg !194

for.inc66:                                        ; preds = %merge89
  %i.cur113 = load i64, ptr %i63, align 8, !dbg !192
  %i.next114 = add i64 %i.cur113, 1, !dbg !192
  store i64 %i.next114, ptr %i63, align 8, !dbg !192
  br label %for.cond64, !dbg !192

for.end67:                                        ; preds = %for.cond64
  br label %merge56, !dbg !192

then87:                                           ; preds = %for.body65
  %def90 = load ptr, ptr %def, align 8, !dbg !192
  %field91 = call i64 @PeripheralDef.__field_get_name(ptr %def90), !dbg !192
  %concat92 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %field91), !dbg !192
  %concat.i6493 = ptrtoint ptr %concat92 to i64, !dbg !192
  %concat94 = call ptr @__vela_string_concat(i64 %concat.i6493, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !192
  %concat.i6495 = ptrtoint ptr %concat94 to i64, !dbg !192
  %field96 = call i64 @RegisterDef.__field_get_name(i64 %idx76), !dbg !192
  %concat97 = call ptr @__vela_string_concat(i64 %concat.i6495, i64 %field96), !dbg !192
  %concat.i6498 = ptrtoint ptr %concat97 to i64, !dbg !192
  %concat99 = call ptr @__vela_string_concat(i64 %concat.i6498, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !192
  %concat.i64100 = ptrtoint ptr %concat99 to i64, !dbg !192
  %field101 = call i64 @RegisterDef.__field_get_address(i64 %idx76), !dbg !192
  %istr = call ptr @__vela_i64_to_string(i64 %field101), !dbg !192
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !192
  %concat102 = call ptr @__vela_string_concat(i64 %concat.i64100, i64 %istr.i64), !dbg !192
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !192
  %concat104 = call ptr @__vela_string_concat(i64 %concat.i64103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !192
  %concat.i64105 = ptrtoint ptr %concat104 to i64, !dbg !192
  %def106 = load ptr, ptr %def, align 8, !dbg !192
  %field107 = call i64 @PeripheralDef.__field_get_stride(ptr %def106), !dbg !192
  %istr108 = call ptr @__vela_i64_to_string(i64 %field107), !dbg !192
  %istr.i64109 = ptrtoint ptr %istr108 to i64, !dbg !192
  %concat110 = call ptr @__vela_string_concat(i64 %concat.i64105, i64 %istr.i64109), !dbg !192
  %concat.i64111 = ptrtoint ptr %concat110 to i64, !dbg !192
  %ret.ptr112 = inttoptr i64 %concat.i64111 to ptr, !dbg !192
  ret ptr %ret.ptr112, !dbg !192

else88:                                           ; preds = %for.body65
  br label %merge89, !dbg !192

merge89:                                          ; preds = %else88
  br label %for.inc66, !dbg !192
}

define ptr @validate_modify_op(ptr %0, ptr %1, i64 %2) !dbg !196 {
entry:
  %op = alloca ptr, align 8, !dbg !193
  store ptr %0, ptr %op, align 8, !dbg !193
  %bf = alloca ptr, align 8, !dbg !193
  store ptr %1, ptr %bf, align 8, !dbg !193
  %access_mode = alloca i64, align 8, !dbg !193
  store i64 %2, ptr %access_mode, align 8, !dbg !193
  %access_mode1 = load i64, ptr %access_mode, align 8, !dbg !193
  %match.res = alloca i64, align 8, !dbg !193
  store i64 0, ptr %match.res, align 8, !dbg !193
  %tag = and i64 %access_mode1, 255, !dbg !193
  %match.cmp = icmp eq i64 %tag, 1, !dbg !193
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !193

match.end:                                        ; preds = %match.arm17, %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !201
  %op19 = load ptr, ptr %op, align 8, !dbg !202
  %v.i64 = ptrtoint ptr %op19 to i64, !dbg !202
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !202
  %field20 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !202
  %field_assignments = load i64, ptr %field20, align 8, !dbg !202
  %call = call i64 @List.len(i64 %field_assignments), !dbg !202
  %i = alloca i64, align 8, !dbg !202
  store i64 0, ptr %i, align 8, !dbg !202
  br label %for.cond, !dbg !202

match.arm:                                        ; preds = %entry
  %op2 = load ptr, ptr %op, align 8, !dbg !203
  %field = call i64 @ModifyOp.__field_get_register_name(ptr %op2), !dbg !203
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !203
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !203
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !203
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !203
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !203
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !203
  %ret.ptr = inttoptr i64 %concat.i644 to ptr, !dbg !203
  ret ptr %ret.ptr, !dbg !203

match.next:                                       ; preds = %entry
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !203
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !203

match.arm5:                                       ; preds = %match.next
  %op8 = load ptr, ptr %op, align 8, !dbg !201
  %field9 = call i64 @ModifyOp.__field_get_register_name(ptr %op8), !dbg !201
  %istr10 = call ptr @__vela_i64_to_string(i64 %field9), !dbg !201
  %istr.i6411 = ptrtoint ptr %istr10 to i64, !dbg !201
  %concat12 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 %istr.i6411), !dbg !201
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !201
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !201
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !201
  %ret.ptr16 = inttoptr i64 %concat.i6415 to ptr, !dbg !201
  ret ptr %ret.ptr16, !dbg !201

match.next7:                                      ; preds = %match.next
  %match.cmp18 = icmp eq i64 %tag, 0, !dbg !201
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !201

match.arm17:                                      ; preds = %match.next7
  br label %match.end, !dbg !201

for.cond:                                         ; preds = %for.inc, %match.end
  %i21 = load i64, ptr %i, align 8, !dbg !202
  %cmp = icmp slt i64 %i21, %call, !dbg !202
  br i1 %cmp, label %for.body, label %for.end, !dbg !202

for.body:                                         ; preds = %for.cond
  %op22 = load ptr, ptr %op, align 8, !dbg !204
  %v.i6423 = ptrtoint ptr %op22 to i64, !dbg !204
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !204
  %field25 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !204
  %field_assignments26 = load i64, ptr %field25, align 8, !dbg !204
  %i27 = load i64, ptr %i, align 8, !dbg !204
  %idx = call i64 @List.__index(i64 %field_assignments26, i64 %i27), !dbg !204
  %assign = alloca i64, align 8, !dbg !204
  store i64 %idx, ptr %assign, align 8, !dbg !204
    #dbg_declare(ptr %assign, !198, !DIExpression(), !205)
  %k = alloca i64, align 8, !dbg !206
  store i64 0, ptr %k, align 8, !dbg !206
    #dbg_declare(ptr %k, !199, !DIExpression(), !207)
  br label %while.cond, !dbg !208

for.inc:                                          ; preds = %merge73
  %i.cur = load i64, ptr %i, align 8, !dbg !209
  %i.next = add i64 %i.cur, 1, !dbg !209
  store i64 %i.next, ptr %i, align 8, !dbg !209
  br label %for.cond, !dbg !209

for.end:                                          ; preds = %for.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), !dbg !210

while.cond:                                       ; preds = %merge, %for.body
  %k28 = load i64, ptr %k, align 8, !dbg !208
  %i29 = load i64, ptr %i, align 8, !dbg !208
  %lt = icmp slt i64 %k28, %i29, !dbg !208
  %lt.i64 = zext i1 %lt to i64, !dbg !208
  %cond = trunc i64 %lt.i64 to i1, !dbg !208
  br i1 %cond, label %while.body, label %while.end, !dbg !208

while.body:                                       ; preds = %while.cond
  %op30 = load ptr, ptr %op, align 8, !dbg !208
  %v.i6431 = ptrtoint ptr %op30 to i64, !dbg !208
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !208
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr32, i32 0, i32 1, !dbg !208
  %field_assignments34 = load i64, ptr %field33, align 8, !dbg !208
  %k35 = load i64, ptr %k, align 8, !dbg !208
  %idx36 = call i64 @List.__index(i64 %field_assignments34, i64 %k35), !dbg !208
  %s.ptr37 = inttoptr i64 %idx36 to ptr, !dbg !208
  %field38 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr37, i32 0, i32 0, !dbg !208
  %field_name = load i64, ptr %field38, align 8, !dbg !208
  %s.ptr39 = inttoptr i64 %idx to ptr, !dbg !208
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !208
  %field_name41 = load i64, ptr %field40, align 8, !dbg !208
  %streq = call i64 @str_eq(i64 %field_name, i64 %field_name41), !dbg !208
  %cond42 = trunc i64 %streq to i1, !dbg !208
  br i1 %cond42, label %then, label %else, !dbg !208

while.end:                                        ; preds = %while.cond
  %bf60 = load ptr, ptr %bf, align 8, !dbg !211
  %v.i6461 = ptrtoint ptr %bf60 to i64, !dbg !211
  %s.ptr62 = inttoptr i64 %idx to ptr, !dbg !211
  %field63 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !211
  %field_name64 = load i64, ptr %field63, align 8, !dbg !211
  %a.ptr = inttoptr i64 %v.i6461 to ptr, !dbg !211
  %a.ptr65 = inttoptr i64 %field_name64 to ptr, !dbg !211
  %call66 = call i64 @bitfield_find_field(ptr %a.ptr, ptr %a.ptr65), !dbg !211
  %idx67 = alloca i64, align 8, !dbg !211
  store i64 %call66, ptr %idx67, align 8, !dbg !211
    #dbg_declare(ptr %idx67, !200, !DIExpression(), !212)
  %lt68 = icmp slt i64 %call66, 0, !dbg !211
  %lt.i6469 = zext i1 %lt68 to i64, !dbg !211
  %cond70 = trunc i64 %lt.i6469 to i1, !dbg !211
  br i1 %cond70, label %then71, label %else72, !dbg !211

then:                                             ; preds = %while.body
  %op43 = load ptr, ptr %op, align 8, !dbg !213
  %field44 = call i64 @ModifyOp.__field_get_register_name(ptr %op43), !dbg !213
  %istr45 = call ptr @__vela_i64_to_string(i64 %field44), !dbg !213
  %istr.i6446 = ptrtoint ptr %istr45 to i64, !dbg !213
  %concat47 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %istr.i6446), !dbg !213
  %concat.i6448 = ptrtoint ptr %concat47 to i64, !dbg !213
  %concat49 = call ptr @__vela_string_concat(i64 %concat.i6448, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !213
  %concat.i6450 = ptrtoint ptr %concat49 to i64, !dbg !213
  %field51 = call i64 @MmioFieldAssign.__field_get_field_name(i64 %idx), !dbg !213
  %istr52 = call ptr @__vela_i64_to_string(i64 %field51), !dbg !213
  %istr.i6453 = ptrtoint ptr %istr52 to i64, !dbg !213
  %concat54 = call ptr @__vela_string_concat(i64 %concat.i6450, i64 %istr.i6453), !dbg !213
  %concat.i6455 = ptrtoint ptr %concat54 to i64, !dbg !213
  %concat56 = call ptr @__vela_string_concat(i64 %concat.i6455, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !213
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !213
  %ret.ptr58 = inttoptr i64 %concat.i6457 to ptr, !dbg !213
  ret ptr %ret.ptr58, !dbg !213

else:                                             ; preds = %while.body
  br label %merge, !dbg !213

merge:                                            ; preds = %else
  %k59 = load i64, ptr %k, align 8, !dbg !214
  %add = add i64 %k59, 1, !dbg !214
  store i64 %add, ptr %k, align 8, !dbg !214
  br label %while.cond, !dbg !214

then71:                                           ; preds = %while.end
  %op74 = load ptr, ptr %op, align 8, !dbg !209
  %field75 = call i64 @ModifyOp.__field_get_register_name(ptr %op74), !dbg !209
  %istr76 = call ptr @__vela_i64_to_string(i64 %field75), !dbg !209
  %istr.i6477 = ptrtoint ptr %istr76 to i64, !dbg !209
  %concat78 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %istr.i6477), !dbg !209
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !209
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i6479, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !209
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !209
  %field82 = call i64 @MmioFieldAssign.__field_get_field_name(i64 %idx), !dbg !209
  %istr83 = call ptr @__vela_i64_to_string(i64 %field82), !dbg !209
  %istr.i6484 = ptrtoint ptr %istr83 to i64, !dbg !209
  %concat85 = call ptr @__vela_string_concat(i64 %concat.i6481, i64 %istr.i6484), !dbg !209
  %concat.i6486 = ptrtoint ptr %concat85 to i64, !dbg !209
  %concat87 = call ptr @__vela_string_concat(i64 %concat.i6486, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !209
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !209
  %bf89 = load ptr, ptr %bf, align 8, !dbg !209
  %field90 = call i64 @BitfieldDef.__field_get_name(ptr %bf89), !dbg !209
  %concat91 = call ptr @__vela_string_concat(i64 %concat.i6488, i64 %field90), !dbg !209
  %concat.i6492 = ptrtoint ptr %concat91 to i64, !dbg !209
  %concat93 = call ptr @__vela_string_concat(i64 %concat.i6492, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !209
  %concat.i6494 = ptrtoint ptr %concat93 to i64, !dbg !209
  %ret.ptr95 = inttoptr i64 %concat.i6494 to ptr, !dbg !209
  ret ptr %ret.ptr95, !dbg !209

else72:                                           ; preds = %while.end
  br label %merge73, !dbg !209

merge73:                                          ; preds = %else72
  br label %for.inc, !dbg !209
}

define i64 @modify_op_field_count(ptr %0) !dbg !215 {
entry:
  %op = alloca ptr, align 8, !dbg !210
  store ptr %0, ptr %op, align 8, !dbg !210
  %op1 = load ptr, ptr %op, align 8, !dbg !216
  %v.i64 = ptrtoint ptr %op1 to i64, !dbg !216
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !216
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !216
  %field_assignments = load i64, ptr %field, align 8, !dbg !216
  %call = call i64 @List.len(i64 %field_assignments), !dbg !216
  ret i64 %call, !dbg !216
}

define ptr @make_bit_range(ptr %0, i64 %1, i64 %2) !dbg !217 {
entry:
  %name = alloca ptr, align 8, !dbg !216
  store ptr %0, ptr %name, align 8, !dbg !216
  %high = alloca i64, align 8, !dbg !216
  store i64 %1, ptr %high, align 8, !dbg !216
  %low = alloca i64, align 8, !dbg !216
  store i64 %2, ptr %low, align 8, !dbg !216
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !218
  %name1 = load ptr, ptr %name, align 8, !dbg !218
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !218
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !218
  store i64 %v.i64, ptr %field, align 8, !dbg !218
  %high2 = load i64, ptr %high, align 8, !dbg !218
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !218
  store i64 %high2, ptr %field3, align 8, !dbg !218
  %low4 = load i64, ptr %low, align 8, !dbg !218
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !218
  store i64 %low4, ptr %field5, align 8, !dbg !218
  %name6 = load ptr, ptr %name, align 8, !dbg !218
  %v.i647 = ptrtoint ptr %name6 to i64, !dbg !218
  %a.ptr = inttoptr i64 %v.i647 to ptr, !dbg !218
  %call = call i1 @starts_with_underscore(ptr %a.ptr), !dbg !218
  %p.nat = zext i1 %call to i64, !dbg !218
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !218
  store i64 %p.nat, ptr %field8, align 8, !dbg !218
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !218
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !218
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !218
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !218
  ret ptr %ret.ptr, !dbg !218
}

declare noalias ptr @malloc(i32)

define ptr @make_bit_range_with_enum(ptr %0, i64 %1, i64 %2, ptr %3) !dbg !219 {
entry:
  %name = alloca ptr, align 8, !dbg !218
  store ptr %0, ptr %name, align 8, !dbg !218
  %high = alloca i64, align 8, !dbg !218
  store i64 %1, ptr %high, align 8, !dbg !218
  %low = alloca i64, align 8, !dbg !218
  store i64 %2, ptr %low, align 8, !dbg !218
  %enum_name = alloca ptr, align 8, !dbg !218
  store ptr %3, ptr %enum_name, align 8, !dbg !218
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !220
  %name1 = load ptr, ptr %name, align 8, !dbg !220
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !220
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !220
  store i64 %v.i64, ptr %field, align 8, !dbg !220
  %high2 = load i64, ptr %high, align 8, !dbg !220
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !220
  store i64 %high2, ptr %field3, align 8, !dbg !220
  %low4 = load i64, ptr %low, align 8, !dbg !220
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !220
  store i64 %low4, ptr %field5, align 8, !dbg !220
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !220
  store i64 0, ptr %field6, align 8, !dbg !220
  %enum_name7 = load ptr, ptr %enum_name, align 8, !dbg !220
  %v.i648 = ptrtoint ptr %enum_name7 to i64, !dbg !220
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !220
  store i64 %v.i648, ptr %field9, align 8, !dbg !220
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !220
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !220
  ret ptr %ret.ptr, !dbg !220
}

define ptr @make_register(ptr %0, ptr %1, i64 %2, i64 %3, i64 %4) !dbg !221 {
entry:
  %name = alloca ptr, align 8, !dbg !220
  store ptr %0, ptr %name, align 8, !dbg !220
  %bf_name = alloca ptr, align 8, !dbg !220
  store ptr %1, ptr %bf_name, align 8, !dbg !220
  %addr = alloca i64, align 8, !dbg !220
  store i64 %2, ptr %addr, align 8, !dbg !220
  %mode = alloca i64, align 8, !dbg !220
  store i64 %3, ptr %mode, align 8, !dbg !220
  %width = alloca i64, align 8, !dbg !220
  store i64 %4, ptr %width, align 8, !dbg !220
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !222
  %name1 = load ptr, ptr %name, align 8, !dbg !222
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !222
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !222
  store i64 %v.i64, ptr %field, align 8, !dbg !222
  %bf_name2 = load ptr, ptr %bf_name, align 8, !dbg !222
  %v.i643 = ptrtoint ptr %bf_name2 to i64, !dbg !222
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !222
  store i64 %v.i643, ptr %field4, align 8, !dbg !222
  %addr5 = load i64, ptr %addr, align 8, !dbg !222
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !222
  store i64 %addr5, ptr %field6, align 8, !dbg !222
  %mode7 = load i64, ptr %mode, align 8, !dbg !222
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !222
  store i64 %mode7, ptr %field8, align 8, !dbg !222
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !222
  store i64 1, ptr %field9, align 8, !dbg !222
  %width10 = load i64, ptr %width, align 8, !dbg !222
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !222
  store i64 %width10, ptr %field11, align 8, !dbg !222
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !222
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !222
  ret ptr %ret.ptr, !dbg !222
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/types/mmio.vl", directory: ".")
!2 = distinct !DISubprogram(name: "starts_with_underscore", linkageName: "starts_with_underscore", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 59, column: 9, scope: !2)
!6 = !DILocation(line: 61, column: 5, scope: !2)
!7 = distinct !DISubprogram(name: "make_mask", linkageName: "make_mask", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !8)
!8 = !{!9, !11, !12, !13}
!9 = !DILocalVariable(name: "width", scope: !7, file: !1, line: 64, type: !10)
!10 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!11 = !DILocalVariable(name: "max_i64", scope: !7, file: !1, line: 69, type: !10)
!12 = !DILocalVariable(name: "one", scope: !7, file: !1, line: 72, type: !10)
!13 = !DILocalVariable(name: "bits", scope: !7, file: !1, line: 73, type: !10)
!14 = !DILocation(line: 64, column: 5, scope: !7)
!15 = !DILocation(line: 64, scope: !7)
!16 = !DILocation(line: 66, column: 9, scope: !7)
!17 = !DILocation(line: 69, column: 9, scope: !7)
!18 = !DILocation(line: 69, scope: !7)
!19 = !DILocation(line: 70, column: 9, scope: !7)
!20 = !DILocation(line: 72, column: 5, scope: !7)
!21 = !DILocation(line: 72, scope: !7)
!22 = !DILocation(line: 73, column: 5, scope: !7)
!23 = !DILocation(line: 73, scope: !7)
!24 = !DILocation(line: 74, column: 5, scope: !7)
!25 = distinct !DISubprogram(name: "extract_bits", linkageName: "extract_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27, !28, !29, !30, !31, !32}
!27 = !DILocalVariable(name: "mask", scope: !25, file: !1, line: 78, type: !10)
!28 = !DILocalVariable(name: "masked", scope: !25, file: !1, line: 79, type: !10)
!29 = !DILocalVariable(name: "width", scope: !25, file: !1, line: 80, type: !10)
!30 = !DILocalVariable(name: "max_i64", scope: !25, file: !1, line: 85, type: !10)
!31 = !DILocalVariable(name: "one", scope: !25, file: !1, line: 88, type: !10)
!32 = !DILocalVariable(name: "low_mask", scope: !25, file: !1, line: 89, type: !10)
!33 = !DILocation(line: 78, column: 5, scope: !25)
!34 = !DILocation(line: 78, scope: !25)
!35 = !DILocation(line: 79, column: 5, scope: !25)
!36 = !DILocation(line: 79, scope: !25)
!37 = !DILocation(line: 80, column: 5, scope: !25)
!38 = !DILocation(line: 80, scope: !25)
!39 = !DILocation(line: 82, column: 9, scope: !25)
!40 = !DILocation(line: 85, column: 9, scope: !25)
!41 = !DILocation(line: 85, scope: !25)
!42 = !DILocation(line: 86, column: 9, scope: !25)
!43 = !DILocation(line: 88, column: 5, scope: !25)
!44 = !DILocation(line: 88, scope: !25)
!45 = !DILocation(line: 89, column: 5, scope: !25)
!46 = !DILocation(line: 89, scope: !25)
!47 = !DILocation(line: 90, column: 5, scope: !25)
!48 = distinct !DISubprogram(name: "insert_bits", linkageName: "insert_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !49)
!49 = !{!50, !51, !52}
!50 = !DILocalVariable(name: "mask", scope: !48, file: !1, line: 94, type: !10)
!51 = !DILocalVariable(name: "cleared", scope: !48, file: !1, line: 95, type: !10)
!52 = !DILocalVariable(name: "shifted", scope: !48, file: !1, line: 96, type: !10)
!53 = !DILocation(line: 94, column: 5, scope: !48)
!54 = !DILocation(line: 94, scope: !48)
!55 = !DILocation(line: 95, column: 5, scope: !48)
!56 = !DILocation(line: 95, scope: !48)
!57 = !DILocation(line: 96, column: 5, scope: !48)
!58 = !DILocation(line: 96, scope: !48)
!59 = !DILocation(line: 97, column: 5, scope: !48)
!60 = distinct !DISubprogram(name: "bit_range_width", linkageName: "bit_range_width", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!61 = !DILocation(line: 100, column: 5, scope: !60)
!62 = distinct !DISubprogram(name: "bit_range_shift", linkageName: "bit_range_shift", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 103, column: 5, scope: !62)
!64 = distinct !DISubprogram(name: "bit_range_mask", linkageName: "bit_range_mask", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 106, column: 5, scope: !64)
!66 = distinct !DISubprogram(name: "bit_range_is_reserved", linkageName: "bit_range_is_reserved", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 110, column: 9, scope: !66)
!68 = !DILocation(line: 112, column: 5, scope: !66)
!69 = distinct !DISubprogram(name: "bit_range_has_enum", linkageName: "bit_range_has_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!70 = !DILocation(line: 132, column: 5, scope: !69)
!71 = distinct !DISubprogram(name: "bitfield_total_bits", linkageName: "bitfield_total_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !72)
!72 = !{!73, !74}
!73 = !DILocalVariable(name: "total", scope: !71, file: !1, line: 135, type: !10)
!74 = !DILocalVariable(name: "f", scope: !71, file: !1, line: 137, type: !10)
!75 = !DILocation(line: 135, column: 5, scope: !71)
!76 = !DILocation(line: 135, scope: !71)
!77 = !DILocation(line: 136, column: 5, scope: !71)
!78 = !DILocation(line: 137, column: 9, scope: !71)
!79 = !DILocation(line: 137, scope: !71)
!80 = !DILocation(line: 138, column: 15, scope: !71)
!81 = !DILocation(line: 140, column: 5, scope: !71)
!82 = distinct !DISubprogram(name: "bitfield_field_count", linkageName: "bitfield_field_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!83 = !DILocation(line: 144, column: 5, scope: !82)
!84 = distinct !DISubprogram(name: "bitfield_find_field", linkageName: "bitfield_find_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!85 = !DILocation(line: 148, column: 5, scope: !84)
!86 = !DILocation(line: 150, column: 13, scope: !84)
!87 = !DILocation(line: 153, column: 5, scope: !84)
!88 = distinct !DISubprogram(name: "bitfield_validate_no_overlap", linkageName: "bitfield_validate_no_overlap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91, !92}
!90 = !DILocalVariable(name: "a", scope: !88, file: !1, line: 158, type: !10)
!91 = !DILocalVariable(name: "j", scope: !88, file: !1, line: 159, type: !10)
!92 = !DILocalVariable(name: "b", scope: !88, file: !1, line: 161, type: !10)
!93 = !DILocation(line: 157, column: 5, scope: !88)
!94 = !DILocation(line: 158, column: 9, scope: !88)
!95 = !DILocation(line: 158, scope: !88)
!96 = !DILocation(line: 159, column: 9, scope: !88)
!97 = !DILocation(line: 159, scope: !88)
!98 = !DILocation(line: 160, column: 9, scope: !88)
!99 = !DILocation(line: 167, column: 15, scope: !88)
!100 = !DILocation(line: 170, column: 5, scope: !88)
!101 = !DILocation(line: 161, column: 13, scope: !88)
!102 = !DILocation(line: 161, scope: !88)
!103 = !DILocation(line: 164, column: 21, scope: !88)
!104 = distinct !DISubprogram(name: "bitfield_validate_ranges", linkageName: "bitfield_validate_ranges", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !105)
!105 = !{!106}
!106 = !DILocalVariable(name: "f", scope: !104, file: !1, line: 175, type: !10)
!107 = !DILocation(line: 174, column: 5, scope: !104)
!108 = !DILocation(line: 175, column: 9, scope: !104)
!109 = !DILocation(line: 175, scope: !104)
!110 = !DILocation(line: 183, column: 13, scope: !104)
!111 = !DILocation(line: 186, column: 5, scope: !104)
!112 = !DILocation(line: 177, column: 13, scope: !104)
!113 = !DILocation(line: 180, column: 13, scope: !104)
!114 = distinct !DISubprogram(name: "validate_bitfield", linkageName: "validate_bitfield", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !115)
!115 = !{!116, !117, !118}
!116 = !DILocalVariable(name: "range_err", scope: !114, file: !1, line: 190, type: !10)
!117 = !DILocalVariable(name: "overlap_err", scope: !114, file: !1, line: 194, type: !10)
!118 = !DILocalVariable(name: "total", scope: !114, file: !1, line: 198, type: !10)
!119 = !DILocation(line: 190, column: 5, scope: !114)
!120 = !DILocation(line: 190, scope: !114)
!121 = !DILocation(line: 192, column: 9, scope: !114)
!122 = !DILocation(line: 194, column: 5, scope: !114)
!123 = !DILocation(line: 194, scope: !114)
!124 = !DILocation(line: 196, column: 9, scope: !114)
!125 = !DILocation(line: 198, column: 5, scope: !114)
!126 = !DILocation(line: 198, scope: !114)
!127 = !DILocation(line: 200, column: 9, scope: !114)
!128 = !DILocation(line: 202, column: 5, scope: !114)
!129 = distinct !DISubprogram(name: "register_is_readable", linkageName: "register_is_readable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = !DILocation(line: 209, column: 47, scope: !129)
!131 = !DILocation(line: 207, column: 47, scope: !129)
!132 = !DILocation(line: 208, column: 46, scope: !129)
!133 = distinct !DISubprogram(name: "register_is_writable", linkageName: "register_is_writable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 217, column: 47, scope: !133)
!135 = !DILocation(line: 215, column: 47, scope: !133)
!136 = !DILocation(line: 216, column: 46, scope: !133)
!137 = distinct !DISubprogram(name: "access_mode_name", linkageName: "access_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 225, column: 47, scope: !137)
!139 = !DILocation(line: 223, column: 47, scope: !137)
!140 = !DILocation(line: 224, column: 46, scope: !137)
!141 = distinct !DISubprogram(name: "peripheral_instance_address", linkageName: "peripheral_instance_address", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!142 = !DILocation(line: 231, column: 9, scope: !141)
!143 = !DILocation(line: 233, column: 5, scope: !141)
!144 = distinct !DISubprogram(name: "peripheral_register_address", linkageName: "peripheral_register_address", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 238, column: 9, scope: !144)
!146 = !DILocation(line: 241, column: 9, scope: !144)
!147 = !DILocation(line: 243, column: 5, scope: !144)
!148 = distinct !DISubprogram(name: "peripheral_register_abs_address", linkageName: "peripheral_register_abs_address", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !149)
!149 = !{!150}
!150 = !DILocalVariable(name: "base", scope: !148, file: !1, line: 247, type: !10)
!151 = !DILocation(line: 247, column: 5, scope: !148)
!152 = !DILocation(line: 247, scope: !148)
!153 = !DILocation(line: 249, column: 9, scope: !148)
!154 = !DILocation(line: 252, column: 9, scope: !148)
!155 = !DILocation(line: 254, column: 5, scope: !148)
!156 = distinct !DISubprogram(name: "peripheral_validate_no_overlap", linkageName: "peripheral_validate_no_overlap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158, !159, !160, !161, !162}
!158 = !DILocalVariable(name: "a", scope: !156, file: !1, line: 259, type: !10)
!159 = !DILocalVariable(name: "j", scope: !156, file: !1, line: 260, type: !10)
!160 = !DILocalVariable(name: "b", scope: !156, file: !1, line: 262, type: !10)
!161 = !DILocalVariable(name: "a_end", scope: !156, file: !1, line: 263, type: !10)
!162 = !DILocalVariable(name: "b_end", scope: !156, file: !1, line: 264, type: !10)
!163 = !DILocation(line: 258, column: 5, scope: !156)
!164 = !DILocation(line: 259, column: 9, scope: !156)
!165 = !DILocation(line: 259, scope: !156)
!166 = !DILocation(line: 260, column: 9, scope: !156)
!167 = !DILocation(line: 260, scope: !156)
!168 = !DILocation(line: 261, column: 9, scope: !156)
!169 = !DILocation(line: 270, column: 15, scope: !156)
!170 = !DILocation(line: 273, column: 5, scope: !156)
!171 = !DILocation(line: 262, column: 13, scope: !156)
!172 = !DILocation(line: 262, scope: !156)
!173 = !DILocation(line: 263, column: 13, scope: !156)
!174 = !DILocation(line: 263, scope: !156)
!175 = !DILocation(line: 264, column: 13, scope: !156)
!176 = !DILocation(line: 264, scope: !156)
!177 = !DILocation(line: 267, column: 21, scope: !156)
!178 = distinct !DISubprogram(name: "validate_peripheral", linkageName: "validate_peripheral", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !179)
!179 = !{!180, !181, !182}
!180 = !DILocalVariable(name: "r", scope: !178, file: !1, line: 281, type: !10)
!181 = !DILocalVariable(name: "overlap_err", scope: !178, file: !1, line: 286, type: !10)
!182 = !DILocalVariable(name: "r", scope: !178, file: !1, line: 292, type: !10)
!183 = !DILocation(line: 278, column: 9, scope: !178)
!184 = !DILocation(line: 280, column: 5, scope: !178)
!185 = !DILocation(line: 281, column: 9, scope: !178)
!186 = !DILocation(line: 281, scope: !178)
!187 = !DILocation(line: 283, column: 13, scope: !178)
!188 = !DILocation(line: 286, column: 5, scope: !178)
!189 = !DILocation(line: 286, scope: !178)
!190 = !DILocation(line: 288, column: 9, scope: !178)
!191 = !DILocation(line: 291, column: 9, scope: !178)
!192 = !DILocation(line: 294, column: 17, scope: !178)
!193 = !DILocation(line: 298, column: 5, scope: !178)
!194 = !DILocation(line: 292, column: 13, scope: !178)
!195 = !DILocation(line: 292, scope: !178)
!196 = distinct !DISubprogram(name: "validate_modify_op", linkageName: "validate_modify_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !197)
!197 = !{!198, !199, !200}
!198 = !DILocalVariable(name: "assign", scope: !196, file: !1, line: 308, type: !10)
!199 = !DILocalVariable(name: "k", scope: !196, file: !1, line: 309, type: !10)
!200 = !DILocalVariable(name: "idx", scope: !196, file: !1, line: 316, type: !10)
!201 = !DILocation(line: 304, column: 47, scope: !196)
!202 = !DILocation(line: 307, column: 5, scope: !196)
!203 = !DILocation(line: 303, column: 46, scope: !196)
!204 = !DILocation(line: 308, column: 9, scope: !196)
!205 = !DILocation(line: 308, scope: !196)
!206 = !DILocation(line: 309, column: 9, scope: !196)
!207 = !DILocation(line: 309, scope: !196)
!208 = !DILocation(line: 310, column: 9, scope: !196)
!209 = !DILocation(line: 318, column: 13, scope: !196)
!210 = !DILocation(line: 321, column: 5, scope: !196)
!211 = !DILocation(line: 316, column: 9, scope: !196)
!212 = !DILocation(line: 316, scope: !196)
!213 = !DILocation(line: 312, column: 17, scope: !196)
!214 = !DILocation(line: 314, column: 15, scope: !196)
!215 = distinct !DISubprogram(name: "modify_op_field_count", linkageName: "modify_op_field_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!216 = !DILocation(line: 325, column: 5, scope: !215)
!217 = distinct !DISubprogram(name: "make_bit_range", linkageName: "make_bit_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!218 = !DILocation(line: 329, column: 5, scope: !217)
!219 = distinct !DISubprogram(name: "make_bit_range_with_enum", linkageName: "make_bit_range_with_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!220 = !DILocation(line: 336, column: 5, scope: !219)
!221 = distinct !DISubprogram(name: "make_register", linkageName: "make_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!222 = !DILocation(line: 343, column: 5, scope: !221)

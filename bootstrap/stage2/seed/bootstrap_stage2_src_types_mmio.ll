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

declare i64 @strlen(i64)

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

define i64 @BitRange.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @BitRange.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitRange.__field_get_high_bit(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %high_bit = load i64, ptr %f.ptr, align 8
  ret i64 %high_bit
}

define i64 @BitRange.__field_set_high_bit(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitRange.__field_get_low_bit(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %low_bit = load i64, ptr %f.ptr, align 8
  ret i64 %low_bit
}

define i64 @BitRange.__field_set_low_bit(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitRange.__field_get_is_reserved(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %is_reserved = load i64, ptr %f.ptr, align 8
  ret i64 %is_reserved
}

define i64 @BitRange.__field_set_is_reserved(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitRange.__field_get_bit_enum_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %bit_enum_name = load i64, ptr %f.ptr, align 8
  ret i64 %bit_enum_name
}

define i64 @BitRange.__field_set_bit_enum_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldDef.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @BitfieldDef.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldDef.__field_get_backing_type_width(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %backing_type_width = load i64, ptr %f.ptr, align 8
  ret i64 %backing_type_width
}

define i64 @BitfieldDef.__field_set_backing_type_width(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @BitfieldDef.__field_get_fields(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @BitfieldDef.__field_set_fields(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDef.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @RegisterDef.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDef.__field_get_bitfield_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %bitfield_name = load i64, ptr %f.ptr, align 8
  ret i64 %bitfield_name
}

define i64 @RegisterDef.__field_set_bitfield_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDef.__field_get_address(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %address = load i64, ptr %f.ptr, align 8
  ret i64 %address
}

define i64 @RegisterDef.__field_set_address(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDef.__field_get_access_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %access_mode = load i64, ptr %f.ptr, align 8
  ret i64 %access_mode
}

define i64 @RegisterDef.__field_set_access_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDef.__field_get_is_volatile(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %is_volatile = load i64, ptr %f.ptr, align 8
  ret i64 %is_volatile
}

define i64 @RegisterDef.__field_set_is_volatile(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RegisterDef.__field_get_reg_width(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %reg_width = load i64, ptr %f.ptr, align 8
  ret i64 %reg_width
}

define i64 @RegisterDef.__field_set_reg_width(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeripheralDef.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @PeripheralDef.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeripheralDef.__field_get_base_address(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %base_address = load i64, ptr %f.ptr, align 8
  ret i64 %base_address
}

define i64 @PeripheralDef.__field_set_base_address(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeripheralDef.__field_get_stride(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %stride = load i64, ptr %f.ptr, align 8
  ret i64 %stride
}

define i64 @PeripheralDef.__field_set_stride(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @PeripheralDef.__field_get_registers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %registers = load i64, ptr %f.ptr, align 8
  ret i64 %registers
}

define i64 @PeripheralDef.__field_set_registers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MmioFieldAssign.__field_get_field_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %field_name = load i64, ptr %f.ptr, align 8
  ret i64 %field_name
}

define i64 @MmioFieldAssign.__field_set_field_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @MmioFieldAssign.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @MmioFieldAssign.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModifyOp.__field_get_register_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %register_name = load i64, ptr %f.ptr, align 8
  ret i64 %register_name
}

define i64 @ModifyOp.__field_set_register_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @ModifyOp.__field_get_field_assignments(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %field_assignments = load i64, ptr %f.ptr, align 8
  ret i64 %field_assignments
}

define i64 @ModifyOp.__field_set_field_assignments(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @starts_with_underscore(i64 %0) !dbg !2 {
entry:
  %name = alloca i64, align 8
  store i64 %0, ptr %name, align 8
  %name1 = load i64, ptr %name, align 8, !tbaa !5
  %call = call i64 @len(i64 %name1)
  %eq = icmp eq i64 %call, 0
  %eq.i64 = zext i1 %eq to i64
  %cond = trunc i64 %eq.i64 to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 0, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !10, !tbaa !5
  %chr = call i64 @byte_at(i64 %name2, i64 0), !dbg !10
  %eq3 = icmp eq i64 %chr, 95, !dbg !10
  %eq.i644 = zext i1 %eq3 to i64, !dbg !10
  ret i64 %eq.i644, !dbg !10
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define i64 @make_mask(i64 %0, i64 %1) !dbg !11 {
entry:
  %high = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %high, align 8, !dbg !10
  %low = alloca i64, align 8, !dbg !10
  store i64 %1, ptr %low, align 8, !dbg !10
  %high1 = load i64, ptr %high, align 8, !dbg !18, !tbaa !5
  %low2 = load i64, ptr %low, align 8, !dbg !18, !tbaa !5
  %sub = sub i64 %high1, %low2, !dbg !18
  %add = add i64 %sub, 1, !dbg !18
  %width = alloca i64, align 8, !dbg !18
  store i64 %add, ptr %width, align 8, !dbg !18
    #dbg_declare(ptr %width, !13, !DIExpression(), !19)
  %ge = icmp sge i64 %add, 64, !dbg !18
  %ge.i64 = zext i1 %ge to i64, !dbg !18
  %cond = trunc i64 %ge.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret i64 -1, !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %ge3 = icmp sge i64 %add, 63, !dbg !20
  %ge.i644 = zext i1 %ge3 to i64, !dbg !20
  %cond5 = trunc i64 %ge.i644 to i1, !dbg !20
  br i1 %cond5, label %then6, label %else7, !dbg !20

then6:                                            ; preds = %merge
  %max_i64 = alloca i64, align 8, !dbg !21
  store i64 9223372036854775807, ptr %max_i64, align 8, !dbg !21
    #dbg_declare(ptr %max_i64, !15, !DIExpression(), !22)
  %low9 = load i64, ptr %low, align 8, !dbg !23, !tbaa !5
  %shl = shl i64 9223372036854775807, %low9, !dbg !23
  ret i64 %shl, !dbg !23

else7:                                            ; preds = %merge
  br label %merge8, !dbg !23

merge8:                                           ; preds = %else7
  %one = alloca i64, align 8, !dbg !24
  store i64 1, ptr %one, align 8, !dbg !24
    #dbg_declare(ptr %one, !16, !DIExpression(), !25)
  %shl10 = shl i64 1, %add, !dbg !26
  %sub11 = sub i64 %shl10, 1, !dbg !26
  %bits = alloca i64, align 8, !dbg !26
  store i64 %sub11, ptr %bits, align 8, !dbg !26
    #dbg_declare(ptr %bits, !17, !DIExpression(), !27)
  %low12 = load i64, ptr %low, align 8, !dbg !28, !tbaa !5
  %shl13 = shl i64 %sub11, %low12, !dbg !28
  ret i64 %shl13, !dbg !28
}

define i64 @extract_bits(i64 %0, i64 %1, i64 %2) !dbg !29 {
entry:
  %value = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %value, align 8, !dbg !28
  %high = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %high, align 8, !dbg !28
  %low = alloca i64, align 8, !dbg !28
  store i64 %2, ptr %low, align 8, !dbg !28
  %high1 = load i64, ptr %high, align 8, !dbg !37, !tbaa !5
  %low2 = load i64, ptr %low, align 8, !dbg !37, !tbaa !5
  %call = call i64 @make_mask(i64 %high1, i64 %low2), !dbg !37
  %mask = alloca i64, align 8, !dbg !37
  store i64 %call, ptr %mask, align 8, !dbg !37
    #dbg_declare(ptr %mask, !31, !DIExpression(), !38)
  %value3 = load i64, ptr %value, align 8, !dbg !39, !tbaa !5
  %and = and i64 %value3, %call, !dbg !39
  %masked = alloca i64, align 8, !dbg !39
  store i64 %and, ptr %masked, align 8, !dbg !39
    #dbg_declare(ptr %masked, !32, !DIExpression(), !40)
  %high4 = load i64, ptr %high, align 8, !dbg !41, !tbaa !5
  %low5 = load i64, ptr %low, align 8, !dbg !41, !tbaa !5
  %sub = sub i64 %high4, %low5, !dbg !41
  %add = add i64 %sub, 1, !dbg !41
  %width = alloca i64, align 8, !dbg !41
  store i64 %add, ptr %width, align 8, !dbg !41
    #dbg_declare(ptr %width, !33, !DIExpression(), !42)
  %ge = icmp sge i64 %add, 64, !dbg !41
  %ge.i64 = zext i1 %ge to i64, !dbg !41
  %cond = trunc i64 %ge.i64 to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret i64 %and, !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %ge6 = icmp sge i64 %add, 63, !dbg !43
  %ge.i647 = zext i1 %ge6 to i64, !dbg !43
  %cond8 = trunc i64 %ge.i647 to i1, !dbg !43
  br i1 %cond8, label %then9, label %else10, !dbg !43

then9:                                            ; preds = %merge
  %max_i64 = alloca i64, align 8, !dbg !44
  store i64 9223372036854775807, ptr %max_i64, align 8, !dbg !44
    #dbg_declare(ptr %max_i64, !34, !DIExpression(), !45)
  %low12 = load i64, ptr %low, align 8, !dbg !46, !tbaa !5
  %shr = ashr i64 %and, %low12, !dbg !46
  %and13 = and i64 %shr, 9223372036854775807, !dbg !46
  ret i64 %and13, !dbg !46

else10:                                           ; preds = %merge
  br label %merge11, !dbg !46

merge11:                                          ; preds = %else10
  %one = alloca i64, align 8, !dbg !47
  store i64 1, ptr %one, align 8, !dbg !47
    #dbg_declare(ptr %one, !35, !DIExpression(), !48)
  %shl = shl i64 1, %add, !dbg !49
  %sub14 = sub i64 %shl, 1, !dbg !49
  %low_mask = alloca i64, align 8, !dbg !49
  store i64 %sub14, ptr %low_mask, align 8, !dbg !49
    #dbg_declare(ptr %low_mask, !36, !DIExpression(), !50)
  %low15 = load i64, ptr %low, align 8, !dbg !51, !tbaa !5
  %shr16 = ashr i64 %and, %low15, !dbg !51
  %and17 = and i64 %shr16, %sub14, !dbg !51
  ret i64 %and17, !dbg !51
}

define i64 @insert_bits(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !52 {
entry:
  %value = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %value, align 8, !dbg !51
  %high = alloca i64, align 8, !dbg !51
  store i64 %1, ptr %high, align 8, !dbg !51
  %low = alloca i64, align 8, !dbg !51
  store i64 %2, ptr %low, align 8, !dbg !51
  %new_val = alloca i64, align 8, !dbg !51
  store i64 %3, ptr %new_val, align 8, !dbg !51
  %high1 = load i64, ptr %high, align 8, !dbg !57, !tbaa !5
  %low2 = load i64, ptr %low, align 8, !dbg !57, !tbaa !5
  %call = call i64 @make_mask(i64 %high1, i64 %low2), !dbg !57
  %mask = alloca i64, align 8, !dbg !57
  store i64 %call, ptr %mask, align 8, !dbg !57
    #dbg_declare(ptr %mask, !54, !DIExpression(), !58)
  %value3 = load i64, ptr %value, align 8, !dbg !59, !tbaa !5
  %xor = xor i64 %call, -1, !dbg !59
  %and = and i64 %value3, %xor, !dbg !59
  %cleared = alloca i64, align 8, !dbg !59
  store i64 %and, ptr %cleared, align 8, !dbg !59
    #dbg_declare(ptr %cleared, !55, !DIExpression(), !60)
  %new_val4 = load i64, ptr %new_val, align 8, !dbg !61, !tbaa !5
  %low5 = load i64, ptr %low, align 8, !dbg !61, !tbaa !5
  %shl = shl i64 %new_val4, %low5, !dbg !61
  %shifted = alloca i64, align 8, !dbg !61
  store i64 %shl, ptr %shifted, align 8, !dbg !61
    #dbg_declare(ptr %shifted, !56, !DIExpression(), !62)
  %and6 = and i64 %shl, %call, !dbg !63
  %or = or i64 %and, %and6, !dbg !63
  ret i64 %or, !dbg !63
}

define i64 @bit_range_width(i64 %0) !dbg !64 {
entry:
  %r = alloca i64, align 8, !dbg !63
  store i64 %0, ptr %r, align 8, !dbg !63
  %r1 = load i64, ptr %r, align 8, !dbg !65, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !65
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !65
  %high_bit = load i64, ptr %field, align 8, !dbg !65
  %r2 = load i64, ptr %r, align 8, !dbg !65, !tbaa !5
  %s.ptr3 = inttoptr i64 %r2 to ptr, !dbg !65
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !65
  %low_bit = load i64, ptr %field4, align 8, !dbg !65
  %sub = sub i64 %high_bit, %low_bit, !dbg !65
  %add = add i64 %sub, 1, !dbg !65
  ret i64 %add, !dbg !65
}

define i64 @bit_range_shift(i64 %0) !dbg !66 {
entry:
  %r = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %r, align 8, !dbg !65
  %r1 = load i64, ptr %r, align 8, !dbg !67, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !67
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !67
  %low_bit = load i64, ptr %field, align 8, !dbg !67
  ret i64 %low_bit, !dbg !67
}

define i64 @bit_range_mask(i64 %0) !dbg !68 {
entry:
  %r = alloca i64, align 8, !dbg !67
  store i64 %0, ptr %r, align 8, !dbg !67
  %r1 = load i64, ptr %r, align 8, !dbg !69, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !69
  %high_bit = load i64, ptr %field, align 8, !dbg !69
  %r2 = load i64, ptr %r, align 8, !dbg !69, !tbaa !5
  %s.ptr3 = inttoptr i64 %r2 to ptr, !dbg !69
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !69
  %low_bit = load i64, ptr %field4, align 8, !dbg !69
  %call = call i64 @make_mask(i64 %high_bit, i64 %low_bit), !dbg !69
  ret i64 %call, !dbg !69
}

define i64 @bit_range_is_reserved(i64 %0) !dbg !70 {
entry:
  %r = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %r, align 8, !dbg !69
  %r1 = load i64, ptr %r, align 8, !dbg !69, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !69
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !69
  %is_reserved = load i64, ptr %field, align 8, !dbg !69
  %cond = trunc i64 %is_reserved to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  ret i64 1, !dbg !71

else:                                             ; preds = %entry
  br label %merge, !dbg !71

merge:                                            ; preds = %else
  %r2 = load i64, ptr %r, align 8, !dbg !72, !tbaa !5
  %s.ptr3 = inttoptr i64 %r2 to ptr, !dbg !72
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !72
  %name = load i64, ptr %field4, align 8, !dbg !72
  %call = call i64 @starts_with_underscore(i64 %name), !dbg !72
  ret i64 %call, !dbg !72
}

define i64 @bit_range_has_enum(i64 %0) !dbg !73 {
entry:
  %r = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %r, align 8, !dbg !72
  %r1 = load i64, ptr %r, align 8, !dbg !74, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !74
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !74
  %bit_enum_name = load i64, ptr %field, align 8, !dbg !74
  %call = call i64 @strlen(i64 %bit_enum_name), !dbg !74
  %gt = icmp sgt i64 %call, 0, !dbg !74
  %gt.i64 = zext i1 %gt to i64, !dbg !74
  ret i64 %gt.i64, !dbg !74
}

define i64 @bitfield_total_bits(i64 %0) !dbg !75 {
entry:
  %def = alloca i64, align 8, !dbg !74
  store i64 %0, ptr %def, align 8, !dbg !74
  %total = alloca i64, align 8, !dbg !79
  store i64 0, ptr %total, align 8, !dbg !79, !tbaa !5
    #dbg_declare(ptr %total, !77, !DIExpression(), !80)
  %def1 = load i64, ptr %def, align 8, !dbg !81, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !81
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !81
  %fields = load i64, ptr %field, align 8, !dbg !81
  %call = call i64 @List.len(i64 %fields), !dbg !81
  %i = alloca i64, align 8, !dbg !81
  store i64 0, ptr %i, align 8, !dbg !81
  br label %for.cond, !dbg !81

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !81
  %cmp = icmp slt i64 %i2, %call, !dbg !81
  br i1 %cmp, label %for.body, label %for.end, !dbg !81

for.body:                                         ; preds = %for.cond
  %def3 = load i64, ptr %def, align 8, !dbg !82, !tbaa !5
  %s.ptr4 = inttoptr i64 %def3 to ptr, !dbg !82
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !82
  %fields6 = load i64, ptr %field5, align 8, !dbg !82
  %i7 = load i64, ptr %i, align 8, !dbg !82, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %fields6, i64 %i7), !dbg !82
  %f = alloca i64, align 8, !dbg !82
  store i64 %tget, ptr %f, align 8, !dbg !82
    #dbg_declare(ptr %f, !78, !DIExpression(), !83)
  %total8 = load i64, ptr %total, align 8, !dbg !84, !tbaa !5
  %call9 = call i64 @bit_range_width(i64 %tget), !dbg !84
  %add = add i64 %total8, %call9, !dbg !84
  store i64 %add, ptr %total, align 8, !dbg !84, !tbaa !5
  br label %for.inc, !dbg !84

for.inc:                                          ; preds = %for.body
  %i.cur = load i64, ptr %i, align 8, !dbg !84
  %i.next = add i64 %i.cur, 1, !dbg !84
  store i64 %i.next, ptr %i, align 8, !dbg !84
  br label %for.cond, !dbg !84

for.end:                                          ; preds = %for.cond
  %total10 = load i64, ptr %total, align 8, !dbg !85, !tbaa !5
  ret i64 %total10, !dbg !85
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @bitfield_field_count(i64 %0) !dbg !86 {
entry:
  %def = alloca i64, align 8, !dbg !85
  store i64 %0, ptr %def, align 8, !dbg !85
  %def1 = load i64, ptr %def, align 8, !dbg !87, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !87
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !87
  %fields = load i64, ptr %field, align 8, !dbg !87
  %call = call i64 @List.len(i64 %fields), !dbg !87
  ret i64 %call, !dbg !87
}

define i64 @bitfield_find_field(i64 %0, i64 %1) !dbg !88 {
entry:
  %def = alloca i64, align 8, !dbg !87
  store i64 %0, ptr %def, align 8, !dbg !87
  %name = alloca i64, align 8, !dbg !87
  store i64 %1, ptr %name, align 8, !dbg !87
  %def1 = load i64, ptr %def, align 8, !dbg !89, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !89
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !89
  %fields = load i64, ptr %field, align 8, !dbg !89
  %call = call i64 @List.len(i64 %fields), !dbg !89
  %i = alloca i64, align 8, !dbg !89
  store i64 0, ptr %i, align 8, !dbg !89
  br label %for.cond, !dbg !89

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !89
  %cmp = icmp slt i64 %i2, %call, !dbg !89
  br i1 %cmp, label %for.body, label %for.end, !dbg !89

for.body:                                         ; preds = %for.cond
  %def3 = load i64, ptr %def, align 8, !dbg !89, !tbaa !5
  %s.ptr4 = inttoptr i64 %def3 to ptr, !dbg !89
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !89
  %fields6 = load i64, ptr %field5, align 8, !dbg !89
  %i7 = load i64, ptr %i, align 8, !dbg !89, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %fields6, i64 %i7), !dbg !89
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !89
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !89
  %name10 = load i64, ptr %field9, align 8, !dbg !89
  %name11 = load i64, ptr %name, align 8, !dbg !89, !tbaa !5
  %streq = call i64 @str_eq(i64 %name10, i64 %name11), !dbg !89
  %cond = trunc i64 %streq to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !90
  %i.next = add i64 %i.cur, 1, !dbg !90
  store i64 %i.next, ptr %i, align 8, !dbg !90
  br label %for.cond, !dbg !90

for.end:                                          ; preds = %for.cond
  ret i64 -1, !dbg !91

then:                                             ; preds = %for.body
  %i12 = load i64, ptr %i, align 8, !dbg !90, !tbaa !5
  ret i64 %i12, !dbg !90

else:                                             ; preds = %for.body
  br label %merge, !dbg !90

merge:                                            ; preds = %else
  br label %for.inc, !dbg !90
}

declare i64 @str_eq(i64, i64)

define internal i64 @bitfield_validate_no_overlap(i64 %0) !dbg !92 {
entry:
  %def = alloca i64, align 8, !dbg !91
  store i64 %0, ptr %def, align 8, !dbg !91
  %def1 = load i64, ptr %def, align 8, !dbg !97, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !97
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !97
  %fields = load i64, ptr %field, align 8, !dbg !97
  %call = call i64 @List.len(i64 %fields), !dbg !97
  %i = alloca i64, align 8, !dbg !97
  store i64 0, ptr %i, align 8, !dbg !97
  br label %for.cond, !dbg !97

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !97
  %cmp = icmp slt i64 %i2, %call, !dbg !97
  br i1 %cmp, label %for.body, label %for.end, !dbg !97

for.body:                                         ; preds = %for.cond
  %def3 = load i64, ptr %def, align 8, !dbg !98, !tbaa !5
  %s.ptr4 = inttoptr i64 %def3 to ptr, !dbg !98
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !98
  %fields6 = load i64, ptr %field5, align 8, !dbg !98
  %i7 = load i64, ptr %i, align 8, !dbg !98, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %fields6, i64 %i7), !dbg !98
  %a = alloca i64, align 8, !dbg !98
  store i64 %tget, ptr %a, align 8, !dbg !98
    #dbg_declare(ptr %a, !94, !DIExpression(), !99)
  %j = alloca i64, align 8, !dbg !100
  %i8 = load i64, ptr %i, align 8, !dbg !100, !tbaa !5
  %add = add i64 %i8, 1, !dbg !100
  store i64 %add, ptr %j, align 8, !dbg !100, !tbaa !5
    #dbg_declare(ptr %j, !95, !DIExpression(), !101)
  br label %while.cond, !dbg !102

for.inc:                                          ; preds = %while.end
  %i.cur = load i64, ptr %i, align 8, !dbg !103
  %i.next = add i64 %i.cur, 1, !dbg !103
  store i64 %i.next, ptr %i, align 8, !dbg !103
  br label %for.cond, !dbg !103

for.end:                                          ; preds = %for.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !104

while.cond:                                       ; preds = %merge, %for.body
  %j9 = load i64, ptr %j, align 8, !dbg !102, !tbaa !5
  %def10 = load i64, ptr %def, align 8, !dbg !102, !tbaa !5
  %s.ptr11 = inttoptr i64 %def10 to ptr, !dbg !102
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !102
  %fields13 = load i64, ptr %field12, align 8, !dbg !102
  %call14 = call i64 @List.len(i64 %fields13), !dbg !102
  %lt = icmp slt i64 %j9, %call14, !dbg !102
  %lt.i64 = zext i1 %lt to i64, !dbg !102
  %cond = trunc i64 %lt.i64 to i1, !dbg !102
  br i1 %cond, label %while.body, label %while.end, !dbg !102

while.body:                                       ; preds = %while.cond
  %def15 = load i64, ptr %def, align 8, !dbg !105, !tbaa !5
  %s.ptr16 = inttoptr i64 %def15 to ptr, !dbg !105
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !105
  %fields18 = load i64, ptr %field17, align 8, !dbg !105
  %j19 = load i64, ptr %j, align 8, !dbg !105, !tbaa !5
  %tget20 = call i64 @__typed_list_get_8(i64 %fields18, i64 %j19), !dbg !105
  %b = alloca i64, align 8, !dbg !105
  store i64 %tget20, ptr %b, align 8, !dbg !105
    #dbg_declare(ptr %b, !96, !DIExpression(), !106)
  %s.ptr21 = inttoptr i64 %tget to ptr, !dbg !105
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !105
  %low_bit = load i64, ptr %field22, align 8, !dbg !105
  %s.ptr23 = inttoptr i64 %tget20 to ptr, !dbg !105
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 1, !dbg !105
  %high_bit = load i64, ptr %field24, align 8, !dbg !105
  %le = icmp sle i64 %low_bit, %high_bit, !dbg !105
  %le.i64 = zext i1 %le to i64, !dbg !105
  %cond25 = trunc i64 %le.i64 to i1, !dbg !105
  br i1 %cond25, label %then, label %else, !dbg !105

while.end:                                        ; preds = %while.cond
  br label %for.inc, !dbg !103

then:                                             ; preds = %while.body
  %s.ptr26 = inttoptr i64 %tget20 to ptr, !dbg !105
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !105
  %low_bit28 = load i64, ptr %field27, align 8, !dbg !105
  %s.ptr29 = inttoptr i64 %tget to ptr, !dbg !105
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !105
  %high_bit31 = load i64, ptr %field30, align 8, !dbg !105
  %le32 = icmp sle i64 %low_bit28, %high_bit31, !dbg !105
  %le.i6433 = zext i1 %le32 to i64, !dbg !105
  %cond34 = trunc i64 %le.i6433 to i1, !dbg !105
  br i1 %cond34, label %then35, label %else36, !dbg !105

else:                                             ; preds = %while.body
  br label %merge, !dbg !107

merge:                                            ; preds = %else, %merge37
  %ifval = phi i64 [ 0, %merge37 ], [ 0, %else ], !dbg !107
  %j52 = load i64, ptr %j, align 8, !dbg !103, !tbaa !5
  %add53 = add i64 %j52, 1, !dbg !103
  store i64 %add53, ptr %j, align 8, !dbg !103, !tbaa !5
  br label %while.cond, !dbg !103

then35:                                           ; preds = %then
  %def38 = load i64, ptr %def, align 8, !dbg !107, !tbaa !5
  %s.ptr39 = inttoptr i64 %def38 to ptr, !dbg !107
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !107
  %name = load i64, ptr %field40, align 8, !dbg !107
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), i64 %name), !dbg !107
  %concat41 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !107
  %s.ptr42 = inttoptr i64 %tget to ptr, !dbg !107
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !107
  %name44 = load i64, ptr %field43, align 8, !dbg !107
  %concat45 = call i64 @__vela_string_concat(i64 %concat41, i64 %name44), !dbg !107
  %concat46 = call i64 @__vela_string_concat(i64 %concat45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !107
  %s.ptr47 = inttoptr i64 %tget20 to ptr, !dbg !107
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 0, !dbg !107
  %name49 = load i64, ptr %field48, align 8, !dbg !107
  %concat50 = call i64 @__vela_string_concat(i64 %concat46, i64 %name49), !dbg !107
  %concat51 = call i64 @__vela_string_concat(i64 %concat50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !107
  ret i64 %concat51, !dbg !107

else36:                                           ; preds = %then
  br label %merge37, !dbg !107

merge37:                                          ; preds = %else36
  br label %merge, !dbg !107
}

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @bitfield_validate_ranges(i64 %0) !dbg !108 {
entry:
  %def = alloca i64, align 8, !dbg !104
  store i64 %0, ptr %def, align 8, !dbg !104
  %def1 = load i64, ptr %def, align 8, !dbg !111, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !111
  %fields = load i64, ptr %field, align 8, !dbg !111
  %call = call i64 @List.len(i64 %fields), !dbg !111
  %i = alloca i64, align 8, !dbg !111
  store i64 0, ptr %i, align 8, !dbg !111
  br label %for.cond, !dbg !111

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !111
  %cmp = icmp slt i64 %i2, %call, !dbg !111
  br i1 %cmp, label %for.body, label %for.end, !dbg !111

for.body:                                         ; preds = %for.cond
  %def3 = load i64, ptr %def, align 8, !dbg !112, !tbaa !5
  %s.ptr4 = inttoptr i64 %def3 to ptr, !dbg !112
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !112
  %fields6 = load i64, ptr %field5, align 8, !dbg !112
  %i7 = load i64, ptr %i, align 8, !dbg !112, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %fields6, i64 %i7), !dbg !112
  %f = alloca i64, align 8, !dbg !112
  store i64 %tget, ptr %f, align 8, !dbg !112
    #dbg_declare(ptr %f, !110, !DIExpression(), !113)
  %s.ptr8 = inttoptr i64 %tget to ptr, !dbg !112
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !112
  %high_bit = load i64, ptr %field9, align 8, !dbg !112
  %s.ptr10 = inttoptr i64 %tget to ptr, !dbg !112
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !112
  %low_bit = load i64, ptr %field11, align 8, !dbg !112
  %lt = icmp slt i64 %high_bit, %low_bit, !dbg !112
  %lt.i64 = zext i1 %lt to i64, !dbg !112
  %cond = trunc i64 %lt.i64 to i1, !dbg !112
  br i1 %cond, label %then, label %else, !dbg !112

for.inc:                                          ; preds = %merge50
  %i.cur = load i64, ptr %i, align 8, !dbg !114
  %i.next = add i64 %i.cur, 1, !dbg !114
  store i64 %i.next, ptr %i, align 8, !dbg !114
  br label %for.cond, !dbg !114

for.end:                                          ; preds = %for.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !115

then:                                             ; preds = %for.body
  %def12 = load i64, ptr %def, align 8, !dbg !116, !tbaa !5
  %s.ptr13 = inttoptr i64 %def12 to ptr, !dbg !116
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !116
  %name = load i64, ptr %field14, align 8, !dbg !116
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), i64 %name), !dbg !116
  %concat15 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !116
  %s.ptr16 = inttoptr i64 %tget to ptr, !dbg !116
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !116
  %name18 = load i64, ptr %field17, align 8, !dbg !116
  %concat19 = call i64 @__vela_string_concat(i64 %concat15, i64 %name18), !dbg !116
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !116
  ret i64 %concat20, !dbg !116

else:                                             ; preds = %for.body
  br label %merge, !dbg !116

merge:                                            ; preds = %else
  %s.ptr21 = inttoptr i64 %tget to ptr, !dbg !116
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !116
  %low_bit23 = load i64, ptr %field22, align 8, !dbg !116
  %lt24 = icmp slt i64 %low_bit23, 0, !dbg !116
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !116
  %cond26 = trunc i64 %lt.i6425 to i1, !dbg !116
  br i1 %cond26, label %then27, label %else28, !dbg !116

then27:                                           ; preds = %merge
  %def30 = load i64, ptr %def, align 8, !dbg !117, !tbaa !5
  %s.ptr31 = inttoptr i64 %def30 to ptr, !dbg !117
  %field32 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !117
  %name33 = load i64, ptr %field32, align 8, !dbg !117
  %concat34 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), i64 %name33), !dbg !117
  %concat35 = call i64 @__vela_string_concat(i64 %concat34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !117
  %s.ptr36 = inttoptr i64 %tget to ptr, !dbg !117
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !117
  %name38 = load i64, ptr %field37, align 8, !dbg !117
  %concat39 = call i64 @__vela_string_concat(i64 %concat35, i64 %name38), !dbg !117
  %concat40 = call i64 @__vela_string_concat(i64 %concat39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !117
  ret i64 %concat40, !dbg !117

else28:                                           ; preds = %merge
  br label %merge29, !dbg !117

merge29:                                          ; preds = %else28
  %s.ptr41 = inttoptr i64 %tget to ptr, !dbg !117
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 1, !dbg !117
  %high_bit43 = load i64, ptr %field42, align 8, !dbg !117
  %def44 = load i64, ptr %def, align 8, !dbg !117, !tbaa !5
  %s.ptr45 = inttoptr i64 %def44 to ptr, !dbg !117
  %field46 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 1, !dbg !117
  %backing_type_width = load i64, ptr %field46, align 8, !dbg !117
  %ge = icmp sge i64 %high_bit43, %backing_type_width, !dbg !117
  %ge.i64 = zext i1 %ge to i64, !dbg !117
  %cond47 = trunc i64 %ge.i64 to i1, !dbg !117
  br i1 %cond47, label %then48, label %else49, !dbg !117

then48:                                           ; preds = %merge29
  %def51 = load i64, ptr %def, align 8, !dbg !114, !tbaa !5
  %s.ptr52 = inttoptr i64 %def51 to ptr, !dbg !114
  %field53 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !114
  %name54 = load i64, ptr %field53, align 8, !dbg !114
  %concat55 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), i64 %name54), !dbg !114
  %concat56 = call i64 @__vela_string_concat(i64 %concat55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !114
  %s.ptr57 = inttoptr i64 %tget to ptr, !dbg !114
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !114
  %name59 = load i64, ptr %field58, align 8, !dbg !114
  %concat60 = call i64 @__vela_string_concat(i64 %concat56, i64 %name59), !dbg !114
  %concat61 = call i64 @__vela_string_concat(i64 %concat60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !114
  ret i64 %concat61, !dbg !114

else49:                                           ; preds = %merge29
  br label %merge50, !dbg !114

merge50:                                          ; preds = %else49
  br label %for.inc, !dbg !114
}

define i64 @validate_bitfield(i64 %0) !dbg !118 {
entry:
  %def = alloca i64, align 8, !dbg !115
  store i64 %0, ptr %def, align 8, !dbg !115
  %def1 = load i64, ptr %def, align 8, !dbg !123, !tbaa !5
  %call = call i64 @bitfield_validate_ranges(i64 %def1), !dbg !123
  %range_err = alloca i64, align 8, !dbg !123
  store i64 %call, ptr %range_err, align 8, !dbg !123
    #dbg_declare(ptr %range_err, !120, !DIExpression(), !124)
  %call2 = call i64 @len(i64 %call), !dbg !123
  %gt = icmp sgt i64 %call2, 0, !dbg !123
  %gt.i64 = zext i1 %gt to i64, !dbg !123
  %cond = trunc i64 %gt.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  ret i64 %call, !dbg !125

else:                                             ; preds = %entry
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  %def3 = load i64, ptr %def, align 8, !dbg !126, !tbaa !5
  %call4 = call i64 @bitfield_validate_no_overlap(i64 %def3), !dbg !126
  %overlap_err = alloca i64, align 8, !dbg !126
  store i64 %call4, ptr %overlap_err, align 8, !dbg !126
    #dbg_declare(ptr %overlap_err, !121, !DIExpression(), !127)
  %call5 = call i64 @len(i64 %call4), !dbg !126
  %gt6 = icmp sgt i64 %call5, 0, !dbg !126
  %gt.i647 = zext i1 %gt6 to i64, !dbg !126
  %cond8 = trunc i64 %gt.i647 to i1, !dbg !126
  br i1 %cond8, label %then9, label %else10, !dbg !126

then9:                                            ; preds = %merge
  ret i64 %call4, !dbg !128

else10:                                           ; preds = %merge
  br label %merge11, !dbg !128

merge11:                                          ; preds = %else10
  %def12 = load i64, ptr %def, align 8, !dbg !129, !tbaa !5
  %call13 = call i64 @bitfield_total_bits(i64 %def12), !dbg !129
  %total = alloca i64, align 8, !dbg !129
  store i64 %call13, ptr %total, align 8, !dbg !129
    #dbg_declare(ptr %total, !122, !DIExpression(), !130)
  %def14 = load i64, ptr %def, align 8, !dbg !129, !tbaa !5
  %s.ptr = inttoptr i64 %def14 to ptr, !dbg !129
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !129
  %backing_type_width = load i64, ptr %field, align 8, !dbg !129
  %ne = icmp ne i64 %call13, %backing_type_width, !dbg !129
  %ne.i64 = zext i1 %ne to i64, !dbg !129
  %cond15 = trunc i64 %ne.i64 to i1, !dbg !129
  br i1 %cond15, label %then16, label %else17, !dbg !129

then16:                                           ; preds = %merge11
  %def19 = load i64, ptr %def, align 8, !dbg !131, !tbaa !5
  %s.ptr20 = inttoptr i64 %def19 to ptr, !dbg !131
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !131
  %name = load i64, ptr %field21, align 8, !dbg !131
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %name), !dbg !131
  %concat22 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !131
  %istr = call i64 @__vela_i64_to_string(i64 %call13), !dbg !131
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 %istr), !dbg !131
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !131
  %def25 = load i64, ptr %def, align 8, !dbg !131, !tbaa !5
  %s.ptr26 = inttoptr i64 %def25 to ptr, !dbg !131
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !131
  %backing_type_width28 = load i64, ptr %field27, align 8, !dbg !131
  %istr29 = call i64 @__vela_i64_to_string(i64 %backing_type_width28), !dbg !131
  %concat30 = call i64 @__vela_string_concat(i64 %concat24, i64 %istr29), !dbg !131
  ret i64 %concat30, !dbg !131

else17:                                           ; preds = %merge11
  br label %merge18, !dbg !131

merge18:                                          ; preds = %else17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !132
}

declare i64 @__vela_i64_to_string(i64)

define i64 @register_is_readable(i64 %0) !dbg !133 {
entry:
  %r = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %r, align 8, !dbg !132
  %r1 = load i64, ptr %r, align 8, !dbg !132, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !132
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !132
  %access_mode = load i64, ptr %field, align 8, !dbg !132
  %match.res = alloca i64, align 8, !dbg !132
  store i64 0, ptr %match.res, align 8, !dbg !132
  %tag = and i64 %access_mode, 255, !dbg !132
  %match.cmp = icmp eq i64 %tag, 0, !dbg !132
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !132

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !134
  ret i64 %match.val, !dbg !134

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !135

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !135
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !135

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !136

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !136
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !136

match.arm5:                                       ; preds = %match.next4
  ret i64 0, !dbg !134
}

define i64 @register_is_writable(i64 %0) !dbg !137 {
entry:
  %r = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %r, align 8, !dbg !134
  %r1 = load i64, ptr %r, align 8, !dbg !134, !tbaa !5
  %s.ptr = inttoptr i64 %r1 to ptr, !dbg !134
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !134
  %access_mode = load i64, ptr %field, align 8, !dbg !134
  %match.res = alloca i64, align 8, !dbg !134
  store i64 0, ptr %match.res, align 8, !dbg !134
  %tag = and i64 %access_mode, 255, !dbg !134
  %match.cmp = icmp eq i64 %tag, 0, !dbg !134
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !134

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !138
  ret i64 %match.val, !dbg !138

match.arm:                                        ; preds = %entry
  ret i64 1, !dbg !139

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !139
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !139

match.arm2:                                       ; preds = %match.next
  ret i64 0, !dbg !140

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !140
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !140

match.arm5:                                       ; preds = %match.next4
  ret i64 1, !dbg !138
}

define i64 @access_mode_name(i64 %0) !dbg !141 {
entry:
  %mode = alloca i64, align 8, !dbg !138
  store i64 %0, ptr %mode, align 8, !dbg !138
  %mode1 = load i64, ptr %mode, align 8, !dbg !138, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !138
  store i64 0, ptr %match.res, align 8, !dbg !138
  %tag = and i64 %mode1, 255, !dbg !138
  %match.cmp = icmp eq i64 %tag, 0, !dbg !138
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !138

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !142
  ret i64 %match.val, !dbg !142

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !143

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !143
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !143

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !144

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !144
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !144

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !142
}

define i64 @peripheral_instance_address(i64 %0, i64 %1) !dbg !145 {
entry:
  %def = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %def, align 8, !dbg !142
  %index = alloca i64, align 8, !dbg !142
  store i64 %1, ptr %index, align 8, !dbg !142
  %def1 = load i64, ptr %def, align 8, !dbg !142, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !142
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !142
  %stride = load i64, ptr %field, align 8, !dbg !142
  %eq = icmp eq i64 %stride, 0, !dbg !142
  %eq.i64 = zext i1 %eq to i64, !dbg !142
  %cond = trunc i64 %eq.i64 to i1, !dbg !142
  br i1 %cond, label %then, label %else, !dbg !142

then:                                             ; preds = %entry
  %def2 = load i64, ptr %def, align 8, !dbg !146, !tbaa !5
  %s.ptr3 = inttoptr i64 %def2 to ptr, !dbg !146
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !146
  %base_address = load i64, ptr %field4, align 8, !dbg !146
  ret i64 %base_address, !dbg !146

else:                                             ; preds = %entry
  br label %merge, !dbg !146

merge:                                            ; preds = %else
  %def5 = load i64, ptr %def, align 8, !dbg !147, !tbaa !5
  %s.ptr6 = inttoptr i64 %def5 to ptr, !dbg !147
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !147
  %base_address8 = load i64, ptr %field7, align 8, !dbg !147
  %index9 = load i64, ptr %index, align 8, !dbg !147, !tbaa !5
  %def10 = load i64, ptr %def, align 8, !dbg !147, !tbaa !5
  %s.ptr11 = inttoptr i64 %def10 to ptr, !dbg !147
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 2, !dbg !147
  %stride13 = load i64, ptr %field12, align 8, !dbg !147
  %mul = mul i64 %index9, %stride13, !dbg !147
  %add = add i64 %base_address8, %mul, !dbg !147
  ret i64 %add, !dbg !147
}

define i64 @peripheral_register_address(i64 %0, i64 %1) !dbg !148 {
entry:
  %def = alloca i64, align 8, !dbg !147
  store i64 %0, ptr %def, align 8, !dbg !147
  %reg_index = alloca i64, align 8, !dbg !147
  store i64 %1, ptr %reg_index, align 8, !dbg !147
  %reg_index1 = load i64, ptr %reg_index, align 8, !dbg !147, !tbaa !5
  %lt = icmp slt i64 %reg_index1, 0, !dbg !147
  %lt.i64 = zext i1 %lt to i64, !dbg !147
  %cond = trunc i64 %lt.i64 to i1, !dbg !147
  br i1 %cond, label %then, label %else, !dbg !147

then:                                             ; preds = %entry
  %def2 = load i64, ptr %def, align 8, !dbg !149, !tbaa !5
  %s.ptr = inttoptr i64 %def2 to ptr, !dbg !149
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !149
  %base_address = load i64, ptr %field, align 8, !dbg !149
  ret i64 %base_address, !dbg !149

else:                                             ; preds = %entry
  br label %merge, !dbg !149

merge:                                            ; preds = %else
  %reg_index3 = load i64, ptr %reg_index, align 8, !dbg !149, !tbaa !5
  %def4 = load i64, ptr %def, align 8, !dbg !149, !tbaa !5
  %s.ptr5 = inttoptr i64 %def4 to ptr, !dbg !149
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !149
  %registers = load i64, ptr %field6, align 8, !dbg !149
  %call = call i64 @List.len(i64 %registers), !dbg !149
  %ge = icmp sge i64 %reg_index3, %call, !dbg !149
  %ge.i64 = zext i1 %ge to i64, !dbg !149
  %cond7 = trunc i64 %ge.i64 to i1, !dbg !149
  br i1 %cond7, label %then8, label %else9, !dbg !149

then8:                                            ; preds = %merge
  %def11 = load i64, ptr %def, align 8, !dbg !150, !tbaa !5
  %s.ptr12 = inttoptr i64 %def11 to ptr, !dbg !150
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !150
  %base_address14 = load i64, ptr %field13, align 8, !dbg !150
  ret i64 %base_address14, !dbg !150

else9:                                            ; preds = %merge
  br label %merge10, !dbg !150

merge10:                                          ; preds = %else9
  %def15 = load i64, ptr %def, align 8, !dbg !151, !tbaa !5
  %s.ptr16 = inttoptr i64 %def15 to ptr, !dbg !151
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !151
  %base_address18 = load i64, ptr %field17, align 8, !dbg !151
  %def19 = load i64, ptr %def, align 8, !dbg !151, !tbaa !5
  %s.ptr20 = inttoptr i64 %def19 to ptr, !dbg !151
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !151
  %registers22 = load i64, ptr %field21, align 8, !dbg !151
  %reg_index23 = load i64, ptr %reg_index, align 8, !dbg !151, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %registers22, i64 %reg_index23), !dbg !151
  %s.ptr24 = inttoptr i64 %tget to ptr, !dbg !151
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !151
  %address = load i64, ptr %field25, align 8, !dbg !151
  %add = add i64 %base_address18, %address, !dbg !151
  ret i64 %add, !dbg !151
}

define i64 @peripheral_register_abs_address(i64 %0, i64 %1, i64 %2) !dbg !152 {
entry:
  %def = alloca i64, align 8, !dbg !151
  store i64 %0, ptr %def, align 8, !dbg !151
  %instance = alloca i64, align 8, !dbg !151
  store i64 %1, ptr %instance, align 8, !dbg !151
  %reg_index = alloca i64, align 8, !dbg !151
  store i64 %2, ptr %reg_index, align 8, !dbg !151
  %def1 = load i64, ptr %def, align 8, !dbg !155, !tbaa !5
  %instance2 = load i64, ptr %instance, align 8, !dbg !155, !tbaa !5
  %call = call i64 @peripheral_instance_address(i64 %def1, i64 %instance2), !dbg !155
  %base = alloca i64, align 8, !dbg !155
  store i64 %call, ptr %base, align 8, !dbg !155
    #dbg_declare(ptr %base, !154, !DIExpression(), !156)
  %reg_index3 = load i64, ptr %reg_index, align 8, !dbg !155, !tbaa !5
  %lt = icmp slt i64 %reg_index3, 0, !dbg !155
  %lt.i64 = zext i1 %lt to i64, !dbg !155
  %cond = trunc i64 %lt.i64 to i1, !dbg !155
  br i1 %cond, label %then, label %else, !dbg !155

then:                                             ; preds = %entry
  ret i64 %call, !dbg !157

else:                                             ; preds = %entry
  br label %merge, !dbg !157

merge:                                            ; preds = %else
  %reg_index4 = load i64, ptr %reg_index, align 8, !dbg !157, !tbaa !5
  %def5 = load i64, ptr %def, align 8, !dbg !157, !tbaa !5
  %s.ptr = inttoptr i64 %def5 to ptr, !dbg !157
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !157
  %registers = load i64, ptr %field, align 8, !dbg !157
  %call6 = call i64 @List.len(i64 %registers), !dbg !157
  %ge = icmp sge i64 %reg_index4, %call6, !dbg !157
  %ge.i64 = zext i1 %ge to i64, !dbg !157
  %cond7 = trunc i64 %ge.i64 to i1, !dbg !157
  br i1 %cond7, label %then8, label %else9, !dbg !157

then8:                                            ; preds = %merge
  ret i64 %call, !dbg !158

else9:                                            ; preds = %merge
  br label %merge10, !dbg !158

merge10:                                          ; preds = %else9
  %def11 = load i64, ptr %def, align 8, !dbg !159, !tbaa !5
  %s.ptr12 = inttoptr i64 %def11 to ptr, !dbg !159
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !159
  %registers14 = load i64, ptr %field13, align 8, !dbg !159
  %reg_index15 = load i64, ptr %reg_index, align 8, !dbg !159, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %registers14, i64 %reg_index15), !dbg !159
  %s.ptr16 = inttoptr i64 %tget to ptr, !dbg !159
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !159
  %address = load i64, ptr %field17, align 8, !dbg !159
  %add = add i64 %call, %address, !dbg !159
  ret i64 %add, !dbg !159
}

define internal i64 @peripheral_validate_no_overlap(i64 %0) !dbg !160 {
entry:
  %def = alloca i64, align 8, !dbg !159
  store i64 %0, ptr %def, align 8, !dbg !159
  %def1 = load i64, ptr %def, align 8, !dbg !167, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !167
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !167
  %registers = load i64, ptr %field, align 8, !dbg !167
  %call = call i64 @List.len(i64 %registers), !dbg !167
  %i = alloca i64, align 8, !dbg !167
  store i64 0, ptr %i, align 8, !dbg !167
  br label %for.cond, !dbg !167

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !167
  %cmp = icmp slt i64 %i2, %call, !dbg !167
  br i1 %cmp, label %for.body, label %for.end, !dbg !167

for.body:                                         ; preds = %for.cond
  %def3 = load i64, ptr %def, align 8, !dbg !168, !tbaa !5
  %s.ptr4 = inttoptr i64 %def3 to ptr, !dbg !168
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !168
  %registers6 = load i64, ptr %field5, align 8, !dbg !168
  %i7 = load i64, ptr %i, align 8, !dbg !168, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %registers6, i64 %i7), !dbg !168
  %a = alloca i64, align 8, !dbg !168
  store i64 %tget, ptr %a, align 8, !dbg !168
    #dbg_declare(ptr %a, !162, !DIExpression(), !169)
  %j = alloca i64, align 8, !dbg !170
  %i8 = load i64, ptr %i, align 8, !dbg !170, !tbaa !5
  %add = add i64 %i8, 1, !dbg !170
  store i64 %add, ptr %j, align 8, !dbg !170, !tbaa !5
    #dbg_declare(ptr %j, !163, !DIExpression(), !171)
  br label %while.cond, !dbg !172

for.inc:                                          ; preds = %while.end
  %i.cur = load i64, ptr %i, align 8, !dbg !173
  %i.next = add i64 %i.cur, 1, !dbg !173
  store i64 %i.next, ptr %i, align 8, !dbg !173
  br label %for.cond, !dbg !173

for.end:                                          ; preds = %for.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !174

while.cond:                                       ; preds = %merge, %for.body
  %j9 = load i64, ptr %j, align 8, !dbg !172, !tbaa !5
  %def10 = load i64, ptr %def, align 8, !dbg !172, !tbaa !5
  %s.ptr11 = inttoptr i64 %def10 to ptr, !dbg !172
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !172
  %registers13 = load i64, ptr %field12, align 8, !dbg !172
  %call14 = call i64 @List.len(i64 %registers13), !dbg !172
  %lt = icmp slt i64 %j9, %call14, !dbg !172
  %lt.i64 = zext i1 %lt to i64, !dbg !172
  %cond = trunc i64 %lt.i64 to i1, !dbg !172
  br i1 %cond, label %while.body, label %while.end, !dbg !172

while.body:                                       ; preds = %while.cond
  %def15 = load i64, ptr %def, align 8, !dbg !175, !tbaa !5
  %s.ptr16 = inttoptr i64 %def15 to ptr, !dbg !175
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !175
  %registers18 = load i64, ptr %field17, align 8, !dbg !175
  %j19 = load i64, ptr %j, align 8, !dbg !175, !tbaa !5
  %tget20 = call i64 @__typed_list_get_8(i64 %registers18, i64 %j19), !dbg !175
  %b = alloca i64, align 8, !dbg !175
  store i64 %tget20, ptr %b, align 8, !dbg !175
    #dbg_declare(ptr %b, !164, !DIExpression(), !176)
  %s.ptr21 = inttoptr i64 %tget to ptr, !dbg !177
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !177
  %address = load i64, ptr %field22, align 8, !dbg !177
  %s.ptr23 = inttoptr i64 %tget to ptr, !dbg !177
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 5, !dbg !177
  %reg_width = load i64, ptr %field24, align 8, !dbg !177
  %add25 = add i64 %address, %reg_width, !dbg !177
  %a_end = alloca i64, align 8, !dbg !177
  store i64 %add25, ptr %a_end, align 8, !dbg !177
    #dbg_declare(ptr %a_end, !165, !DIExpression(), !178)
  %s.ptr26 = inttoptr i64 %tget20 to ptr, !dbg !179
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !179
  %address28 = load i64, ptr %field27, align 8, !dbg !179
  %s.ptr29 = inttoptr i64 %tget20 to ptr, !dbg !179
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 5, !dbg !179
  %reg_width31 = load i64, ptr %field30, align 8, !dbg !179
  %add32 = add i64 %address28, %reg_width31, !dbg !179
  %b_end = alloca i64, align 8, !dbg !179
  store i64 %add32, ptr %b_end, align 8, !dbg !179
    #dbg_declare(ptr %b_end, !166, !DIExpression(), !180)
  %s.ptr33 = inttoptr i64 %tget to ptr, !dbg !179
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !179
  %address35 = load i64, ptr %field34, align 8, !dbg !179
  %lt36 = icmp slt i64 %address35, %add32, !dbg !179
  %lt.i6437 = zext i1 %lt36 to i64, !dbg !179
  %cond38 = trunc i64 %lt.i6437 to i1, !dbg !179
  br i1 %cond38, label %then, label %else, !dbg !179

while.end:                                        ; preds = %while.cond
  br label %for.inc, !dbg !173

then:                                             ; preds = %while.body
  %s.ptr39 = inttoptr i64 %tget20 to ptr, !dbg !179
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 2, !dbg !179
  %address41 = load i64, ptr %field40, align 8, !dbg !179
  %lt42 = icmp slt i64 %address41, %add25, !dbg !179
  %lt.i6443 = zext i1 %lt42 to i64, !dbg !179
  %cond44 = trunc i64 %lt.i6443 to i1, !dbg !179
  br i1 %cond44, label %then45, label %else46, !dbg !179

else:                                             ; preds = %while.body
  br label %merge, !dbg !181

merge:                                            ; preds = %else, %merge47
  %ifval = phi i64 [ 0, %merge47 ], [ 0, %else ], !dbg !181
  %j62 = load i64, ptr %j, align 8, !dbg !173, !tbaa !5
  %add63 = add i64 %j62, 1, !dbg !173
  store i64 %add63, ptr %j, align 8, !dbg !173, !tbaa !5
  br label %while.cond, !dbg !173

then45:                                           ; preds = %then
  %def48 = load i64, ptr %def, align 8, !dbg !181, !tbaa !5
  %s.ptr49 = inttoptr i64 %def48 to ptr, !dbg !181
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !181
  %name = load i64, ptr %field50, align 8, !dbg !181
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %name), !dbg !181
  %concat51 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !181
  %s.ptr52 = inttoptr i64 %tget to ptr, !dbg !181
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !181
  %name54 = load i64, ptr %field53, align 8, !dbg !181
  %concat55 = call i64 @__vela_string_concat(i64 %concat51, i64 %name54), !dbg !181
  %concat56 = call i64 @__vela_string_concat(i64 %concat55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !181
  %s.ptr57 = inttoptr i64 %tget20 to ptr, !dbg !181
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 0, !dbg !181
  %name59 = load i64, ptr %field58, align 8, !dbg !181
  %concat60 = call i64 @__vela_string_concat(i64 %concat56, i64 %name59), !dbg !181
  %concat61 = call i64 @__vela_string_concat(i64 %concat60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !181
  ret i64 %concat61, !dbg !181

else46:                                           ; preds = %then
  br label %merge47, !dbg !181

merge47:                                          ; preds = %else46
  br label %merge, !dbg !181
}

define i64 @validate_peripheral(i64 %0) !dbg !182 {
entry:
  %def = alloca i64, align 8, !dbg !174
  store i64 %0, ptr %def, align 8, !dbg !174
  %def1 = load i64, ptr %def, align 8, !dbg !174, !tbaa !5
  %s.ptr = inttoptr i64 %def1 to ptr, !dbg !174
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !174
  %stride = load i64, ptr %field, align 8, !dbg !174
  %lt = icmp slt i64 %stride, 0, !dbg !174
  %lt.i64 = zext i1 %lt to i64, !dbg !174
  %cond = trunc i64 %lt.i64 to i1, !dbg !174
  br i1 %cond, label %then, label %else, !dbg !174

then:                                             ; preds = %entry
  %def2 = load i64, ptr %def, align 8, !dbg !187, !tbaa !5
  %s.ptr3 = inttoptr i64 %def2 to ptr, !dbg !187
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !187
  %name = load i64, ptr %field4, align 8, !dbg !187
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), i64 %name), !dbg !187
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !187
  ret i64 %concat5, !dbg !187

else:                                             ; preds = %entry
  br label %merge, !dbg !187

merge:                                            ; preds = %else
  %def6 = load i64, ptr %def, align 8, !dbg !188, !tbaa !5
  %s.ptr7 = inttoptr i64 %def6 to ptr, !dbg !188
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr7, i32 0, i32 3, !dbg !188
  %registers = load i64, ptr %field8, align 8, !dbg !188
  %call = call i64 @List.len(i64 %registers), !dbg !188
  %i = alloca i64, align 8, !dbg !188
  store i64 0, ptr %i, align 8, !dbg !188
  br label %for.cond, !dbg !188

for.cond:                                         ; preds = %for.inc, %merge
  %i9 = load i64, ptr %i, align 8, !dbg !188
  %cmp = icmp slt i64 %i9, %call, !dbg !188
  br i1 %cmp, label %for.body, label %for.end, !dbg !188

for.body:                                         ; preds = %for.cond
  %def10 = load i64, ptr %def, align 8, !dbg !189, !tbaa !5
  %s.ptr11 = inttoptr i64 %def10 to ptr, !dbg !189
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !189
  %registers13 = load i64, ptr %field12, align 8, !dbg !189
  %i14 = load i64, ptr %i, align 8, !dbg !189, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %registers13, i64 %i14), !dbg !189
  %r = alloca i64, align 8, !dbg !189
  store i64 %tget, ptr %r, align 8, !dbg !189
    #dbg_declare(ptr %r, !184, !DIExpression(), !190)
  %s.ptr15 = inttoptr i64 %tget to ptr, !dbg !189
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !189
  %address = load i64, ptr %field16, align 8, !dbg !189
  %lt17 = icmp slt i64 %address, 0, !dbg !189
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !189
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !189
  br i1 %cond19, label %then20, label %else21, !dbg !189

for.inc:                                          ; preds = %merge22
  %i.cur = load i64, ptr %i, align 8, !dbg !191
  %i.next = add i64 %i.cur, 1, !dbg !191
  store i64 %i.next, ptr %i, align 8, !dbg !191
  br label %for.cond, !dbg !191

for.end:                                          ; preds = %for.cond
  %def34 = load i64, ptr %def, align 8, !dbg !192, !tbaa !5
  %call35 = call i64 @peripheral_validate_no_overlap(i64 %def34), !dbg !192
  %overlap_err = alloca i64, align 8, !dbg !192
  store i64 %call35, ptr %overlap_err, align 8, !dbg !192
    #dbg_declare(ptr %overlap_err, !185, !DIExpression(), !193)
  %call36 = call i64 @len(i64 %call35), !dbg !192
  %gt = icmp sgt i64 %call36, 0, !dbg !192
  %gt.i64 = zext i1 %gt to i64, !dbg !192
  %cond37 = trunc i64 %gt.i64 to i1, !dbg !192
  br i1 %cond37, label %then38, label %else39, !dbg !192

then20:                                           ; preds = %for.body
  %def23 = load i64, ptr %def, align 8, !dbg !191, !tbaa !5
  %s.ptr24 = inttoptr i64 %def23 to ptr, !dbg !191
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !191
  %name26 = load i64, ptr %field25, align 8, !dbg !191
  %concat27 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 %name26), !dbg !191
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !191
  %s.ptr29 = inttoptr i64 %tget to ptr, !dbg !191
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !191
  %name31 = load i64, ptr %field30, align 8, !dbg !191
  %concat32 = call i64 @__vela_string_concat(i64 %concat28, i64 %name31), !dbg !191
  %concat33 = call i64 @__vela_string_concat(i64 %concat32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !191
  ret i64 %concat33, !dbg !191

else21:                                           ; preds = %for.body
  br label %merge22, !dbg !191

merge22:                                          ; preds = %else21
  br label %for.inc, !dbg !191

then38:                                           ; preds = %for.end
  ret i64 %call35, !dbg !194

else39:                                           ; preds = %for.end
  br label %merge40, !dbg !194

merge40:                                          ; preds = %else39
  %def41 = load i64, ptr %def, align 8, !dbg !194, !tbaa !5
  %s.ptr42 = inttoptr i64 %def41 to ptr, !dbg !194
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 2, !dbg !194
  %stride44 = load i64, ptr %field43, align 8, !dbg !194
  %gt45 = icmp sgt i64 %stride44, 0, !dbg !194
  %gt.i6446 = zext i1 %gt45 to i64, !dbg !194
  %cond47 = trunc i64 %gt.i6446 to i1, !dbg !194
  br i1 %cond47, label %then48, label %else49, !dbg !194

then48:                                           ; preds = %merge40
  %def51 = load i64, ptr %def, align 8, !dbg !195, !tbaa !5
  %s.ptr52 = inttoptr i64 %def51 to ptr, !dbg !195
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 3, !dbg !195
  %registers54 = load i64, ptr %field53, align 8, !dbg !195
  %call55 = call i64 @List.len(i64 %registers54), !dbg !195
  %i56 = alloca i64, align 8, !dbg !195
  store i64 0, ptr %i56, align 8, !dbg !195
  br label %for.cond57, !dbg !195

else49:                                           ; preds = %merge40
  br label %merge50, !dbg !196

merge50:                                          ; preds = %else49, %for.end60
  %ifval = phi i64 [ 0, %for.end60 ], [ 0, %else49 ], !dbg !196
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), !dbg !197

for.cond57:                                       ; preds = %for.inc59, %then48
  %i61 = load i64, ptr %i56, align 8, !dbg !195
  %cmp62 = icmp slt i64 %i61, %call55, !dbg !195
  br i1 %cmp62, label %for.body58, label %for.end60, !dbg !195

for.body58:                                       ; preds = %for.cond57
  %def63 = load i64, ptr %def, align 8, !dbg !198, !tbaa !5
  %s.ptr64 = inttoptr i64 %def63 to ptr, !dbg !198
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 3, !dbg !198
  %registers66 = load i64, ptr %field65, align 8, !dbg !198
  %i67 = load i64, ptr %i56, align 8, !dbg !198, !tbaa !5
  %tget68 = call i64 @__typed_list_get_8(i64 %registers66, i64 %i67), !dbg !198
  %r69 = alloca i64, align 8, !dbg !198
  store i64 %tget68, ptr %r69, align 8, !dbg !198
    #dbg_declare(ptr %r69, !186, !DIExpression(), !199)
  %s.ptr70 = inttoptr i64 %tget68 to ptr, !dbg !198
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 2, !dbg !198
  %address72 = load i64, ptr %field71, align 8, !dbg !198
  %def73 = load i64, ptr %def, align 8, !dbg !198, !tbaa !5
  %s.ptr74 = inttoptr i64 %def73 to ptr, !dbg !198
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 2, !dbg !198
  %stride76 = load i64, ptr %field75, align 8, !dbg !198
  %ge = icmp sge i64 %address72, %stride76, !dbg !198
  %ge.i64 = zext i1 %ge to i64, !dbg !198
  %cond77 = trunc i64 %ge.i64 to i1, !dbg !198
  br i1 %cond77, label %then78, label %else79, !dbg !198

for.inc59:                                        ; preds = %merge80
  %i.cur103 = load i64, ptr %i56, align 8, !dbg !196
  %i.next104 = add i64 %i.cur103, 1, !dbg !196
  store i64 %i.next104, ptr %i56, align 8, !dbg !196
  br label %for.cond57, !dbg !196

for.end60:                                        ; preds = %for.cond57
  br label %merge50, !dbg !196

then78:                                           ; preds = %for.body58
  %def81 = load i64, ptr %def, align 8, !dbg !196, !tbaa !5
  %s.ptr82 = inttoptr i64 %def81 to ptr, !dbg !196
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 0, !dbg !196
  %name84 = load i64, ptr %field83, align 8, !dbg !196
  %concat85 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %name84), !dbg !196
  %concat86 = call i64 @__vela_string_concat(i64 %concat85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !196
  %s.ptr87 = inttoptr i64 %tget68 to ptr, !dbg !196
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 0, !dbg !196
  %name89 = load i64, ptr %field88, align 8, !dbg !196
  %concat90 = call i64 @__vela_string_concat(i64 %concat86, i64 %name89), !dbg !196
  %concat91 = call i64 @__vela_string_concat(i64 %concat90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !196
  %s.ptr92 = inttoptr i64 %tget68 to ptr, !dbg !196
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 2, !dbg !196
  %address94 = load i64, ptr %field93, align 8, !dbg !196
  %istr = call i64 @__vela_i64_to_string(i64 %address94), !dbg !196
  %concat95 = call i64 @__vela_string_concat(i64 %concat91, i64 %istr), !dbg !196
  %concat96 = call i64 @__vela_string_concat(i64 %concat95, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !196
  %def97 = load i64, ptr %def, align 8, !dbg !196, !tbaa !5
  %s.ptr98 = inttoptr i64 %def97 to ptr, !dbg !196
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 2, !dbg !196
  %stride100 = load i64, ptr %field99, align 8, !dbg !196
  %istr101 = call i64 @__vela_i64_to_string(i64 %stride100), !dbg !196
  %concat102 = call i64 @__vela_string_concat(i64 %concat96, i64 %istr101), !dbg !196
  ret i64 %concat102, !dbg !196

else79:                                           ; preds = %for.body58
  br label %merge80, !dbg !196

merge80:                                          ; preds = %else79
  br label %for.inc59, !dbg !196
}

define i64 @validate_modify_op(i64 %0, i64 %1, i64 %2) !dbg !200 {
entry:
  %op = alloca i64, align 8, !dbg !197
  store i64 %0, ptr %op, align 8, !dbg !197
  %bf = alloca i64, align 8, !dbg !197
  store i64 %1, ptr %bf, align 8, !dbg !197
  %access_mode = alloca i64, align 8, !dbg !197
  store i64 %2, ptr %access_mode, align 8, !dbg !197
  %access_mode1 = load i64, ptr %access_mode, align 8, !dbg !197, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !197
  store i64 0, ptr %match.res, align 8, !dbg !197
  %tag = and i64 %access_mode1, 255, !dbg !197
  %match.cmp = icmp eq i64 %tag, 1, !dbg !197
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !197

match.end:                                        ; preds = %match.arm13, %match.next6
  %match.val = load i64, ptr %match.res, align 8, !dbg !205
  %op15 = load i64, ptr %op, align 8, !dbg !206, !tbaa !5
  %s.ptr16 = inttoptr i64 %op15 to ptr, !dbg !206
  %field17 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !206
  %field_assignments = load i64, ptr %field17, align 8, !dbg !206
  %call = call i64 @List.len(i64 %field_assignments), !dbg !206
  %i = alloca i64, align 8, !dbg !206
  store i64 0, ptr %i, align 8, !dbg !206
  br label %for.cond, !dbg !206

match.arm:                                        ; preds = %entry
  %op2 = load i64, ptr %op, align 8, !dbg !207, !tbaa !5
  %s.ptr = inttoptr i64 %op2 to ptr, !dbg !207
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !207
  %register_name = load i64, ptr %field, align 8, !dbg !207
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 %register_name), !dbg !207
  %concat3 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !207
  ret i64 %concat3, !dbg !207

match.next:                                       ; preds = %entry
  %match.cmp5 = icmp eq i64 %tag, 2, !dbg !207
  br i1 %match.cmp5, label %match.arm4, label %match.next6, !dbg !207

match.arm4:                                       ; preds = %match.next
  %op7 = load i64, ptr %op, align 8, !dbg !205, !tbaa !5
  %s.ptr8 = inttoptr i64 %op7 to ptr, !dbg !205
  %field9 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !205
  %register_name10 = load i64, ptr %field9, align 8, !dbg !205
  %concat11 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 %register_name10), !dbg !205
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !205
  ret i64 %concat12, !dbg !205

match.next6:                                      ; preds = %match.next
  %match.cmp14 = icmp eq i64 %tag, 0, !dbg !205
  br i1 %match.cmp14, label %match.arm13, label %match.end, !dbg !205

match.arm13:                                      ; preds = %match.next6
  br label %match.end, !dbg !205

for.cond:                                         ; preds = %for.inc, %match.end
  %i18 = load i64, ptr %i, align 8, !dbg !206
  %cmp = icmp slt i64 %i18, %call, !dbg !206
  br i1 %cmp, label %for.body, label %for.end, !dbg !206

for.body:                                         ; preds = %for.cond
  %op19 = load i64, ptr %op, align 8, !dbg !208, !tbaa !5
  %s.ptr20 = inttoptr i64 %op19 to ptr, !dbg !208
  %field21 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !208
  %field_assignments22 = load i64, ptr %field21, align 8, !dbg !208
  %i23 = load i64, ptr %i, align 8, !dbg !208, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %field_assignments22, i64 %i23), !dbg !208
  %assign = alloca i64, align 8, !dbg !208
  store i64 %tget, ptr %assign, align 8, !dbg !208
    #dbg_declare(ptr %assign, !202, !DIExpression(), !209)
  %k = alloca i64, align 8, !dbg !210
  store i64 0, ptr %k, align 8, !dbg !210, !tbaa !5
    #dbg_declare(ptr %k, !203, !DIExpression(), !211)
  br label %while.cond, !dbg !212

for.inc:                                          ; preds = %merge60
  %i.cur = load i64, ptr %i, align 8, !dbg !213
  %i.next = add i64 %i.cur, 1, !dbg !213
  store i64 %i.next, ptr %i, align 8, !dbg !213
  br label %for.cond, !dbg !213

for.end:                                          ; preds = %for.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), !dbg !214

while.cond:                                       ; preds = %merge, %for.body
  %k24 = load i64, ptr %k, align 8, !dbg !212, !tbaa !5
  %i25 = load i64, ptr %i, align 8, !dbg !212, !tbaa !5
  %lt = icmp slt i64 %k24, %i25, !dbg !212
  %lt.i64 = zext i1 %lt to i64, !dbg !212
  %cond = trunc i64 %lt.i64 to i1, !dbg !212
  br i1 %cond, label %while.body, label %while.end, !dbg !212

while.body:                                       ; preds = %while.cond
  %op26 = load i64, ptr %op, align 8, !dbg !212, !tbaa !5
  %s.ptr27 = inttoptr i64 %op26 to ptr, !dbg !212
  %field28 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !212
  %field_assignments29 = load i64, ptr %field28, align 8, !dbg !212
  %k30 = load i64, ptr %k, align 8, !dbg !212, !tbaa !5
  %tget31 = call i64 @__typed_list_get_8(i64 %field_assignments29, i64 %k30), !dbg !212
  %s.ptr32 = inttoptr i64 %tget31 to ptr, !dbg !212
  %field33 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !212
  %field_name = load i64, ptr %field33, align 8, !dbg !212
  %s.ptr34 = inttoptr i64 %tget to ptr, !dbg !212
  %field35 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr34, i32 0, i32 0, !dbg !212
  %field_name36 = load i64, ptr %field35, align 8, !dbg !212
  %streq = call i64 @str_eq(i64 %field_name, i64 %field_name36), !dbg !212
  %cond37 = trunc i64 %streq to i1, !dbg !212
  br i1 %cond37, label %then, label %else, !dbg !212

while.end:                                        ; preds = %while.cond
  %bf50 = load i64, ptr %bf, align 8, !dbg !215, !tbaa !5
  %s.ptr51 = inttoptr i64 %tget to ptr, !dbg !215
  %field52 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !215
  %field_name53 = load i64, ptr %field52, align 8, !dbg !215
  %call54 = call i64 @bitfield_find_field(i64 %bf50, i64 %field_name53), !dbg !215
  %idx = alloca i64, align 8, !dbg !215
  store i64 %call54, ptr %idx, align 8, !dbg !215
    #dbg_declare(ptr %idx, !204, !DIExpression(), !216)
  %lt55 = icmp slt i64 %call54, 0, !dbg !215
  %lt.i6456 = zext i1 %lt55 to i64, !dbg !215
  %cond57 = trunc i64 %lt.i6456 to i1, !dbg !215
  br i1 %cond57, label %then58, label %else59, !dbg !215

then:                                             ; preds = %while.body
  %op38 = load i64, ptr %op, align 8, !dbg !217, !tbaa !5
  %s.ptr39 = inttoptr i64 %op38 to ptr, !dbg !217
  %field40 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !217
  %register_name41 = load i64, ptr %field40, align 8, !dbg !217
  %concat42 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 %register_name41), !dbg !217
  %concat43 = call i64 @__vela_string_concat(i64 %concat42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !217
  %s.ptr44 = inttoptr i64 %tget to ptr, !dbg !217
  %field45 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr44, i32 0, i32 0, !dbg !217
  %field_name46 = load i64, ptr %field45, align 8, !dbg !217
  %concat47 = call i64 @__vela_string_concat(i64 %concat43, i64 %field_name46), !dbg !217
  %concat48 = call i64 @__vela_string_concat(i64 %concat47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !217
  ret i64 %concat48, !dbg !217

else:                                             ; preds = %while.body
  br label %merge, !dbg !217

merge:                                            ; preds = %else
  %k49 = load i64, ptr %k, align 8, !dbg !218, !tbaa !5
  %add = add i64 %k49, 1, !dbg !218
  store i64 %add, ptr %k, align 8, !dbg !218, !tbaa !5
  br label %while.cond, !dbg !218

then58:                                           ; preds = %while.end
  %op61 = load i64, ptr %op, align 8, !dbg !213, !tbaa !5
  %s.ptr62 = inttoptr i64 %op61 to ptr, !dbg !213
  %field63 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !213
  %register_name64 = load i64, ptr %field63, align 8, !dbg !213
  %concat65 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %register_name64), !dbg !213
  %concat66 = call i64 @__vela_string_concat(i64 %concat65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !213
  %s.ptr67 = inttoptr i64 %tget to ptr, !dbg !213
  %field68 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr67, i32 0, i32 0, !dbg !213
  %field_name69 = load i64, ptr %field68, align 8, !dbg !213
  %concat70 = call i64 @__vela_string_concat(i64 %concat66, i64 %field_name69), !dbg !213
  %concat71 = call i64 @__vela_string_concat(i64 %concat70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !213
  %bf72 = load i64, ptr %bf, align 8, !dbg !213, !tbaa !5
  %s.ptr73 = inttoptr i64 %bf72 to ptr, !dbg !213
  %field74 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 0, !dbg !213
  %name = load i64, ptr %field74, align 8, !dbg !213
  %concat75 = call i64 @__vela_string_concat(i64 %concat71, i64 %name), !dbg !213
  %concat76 = call i64 @__vela_string_concat(i64 %concat75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !213
  ret i64 %concat76, !dbg !213

else59:                                           ; preds = %while.end
  br label %merge60, !dbg !213

merge60:                                          ; preds = %else59
  br label %for.inc, !dbg !213
}

define i64 @modify_op_field_count(i64 %0) !dbg !219 {
entry:
  %op = alloca i64, align 8, !dbg !214
  store i64 %0, ptr %op, align 8, !dbg !214
  %op1 = load i64, ptr %op, align 8, !dbg !220, !tbaa !5
  %s.ptr = inttoptr i64 %op1 to ptr, !dbg !220
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !220
  %field_assignments = load i64, ptr %field, align 8, !dbg !220
  %call = call i64 @List.len(i64 %field_assignments), !dbg !220
  ret i64 %call, !dbg !220
}

define i64 @make_bit_range(i64 %0, i64 %1, i64 %2) !dbg !221 {
entry:
  %name = alloca i64, align 8, !dbg !220
  store i64 %0, ptr %name, align 8, !dbg !220
  %high = alloca i64, align 8, !dbg !220
  store i64 %1, ptr %high, align 8, !dbg !220
  %low = alloca i64, align 8, !dbg !220
  store i64 %2, ptr %low, align 8, !dbg !220
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !222
  %name1 = load i64, ptr %name, align 8, !dbg !222, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !222
  store i64 %name1, ptr %field, align 8, !dbg !222
  %high2 = load i64, ptr %high, align 8, !dbg !222, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !222
  store i64 %high2, ptr %field3, align 8, !dbg !222
  %low4 = load i64, ptr %low, align 8, !dbg !222, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !222
  store i64 %low4, ptr %field5, align 8, !dbg !222
  %name6 = load i64, ptr %name, align 8, !dbg !222, !tbaa !5
  %call = call i64 @starts_with_underscore(i64 %name6), !dbg !222
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !222
  store i64 %call, ptr %field7, align 8, !dbg !222
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !222
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !222
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !222
  ret i64 %struct.i64, !dbg !222
}

declare noalias ptr @malloc(i32)

define i64 @make_bit_range_with_enum(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !223 {
entry:
  %name = alloca i64, align 8, !dbg !222
  store i64 %0, ptr %name, align 8, !dbg !222
  %high = alloca i64, align 8, !dbg !222
  store i64 %1, ptr %high, align 8, !dbg !222
  %low = alloca i64, align 8, !dbg !222
  store i64 %2, ptr %low, align 8, !dbg !222
  %enum_name = alloca i64, align 8, !dbg !222
  store i64 %3, ptr %enum_name, align 8, !dbg !222
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !224
  %name1 = load i64, ptr %name, align 8, !dbg !224, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !224
  store i64 %name1, ptr %field, align 8, !dbg !224
  %high2 = load i64, ptr %high, align 8, !dbg !224, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !224
  store i64 %high2, ptr %field3, align 8, !dbg !224
  %low4 = load i64, ptr %low, align 8, !dbg !224, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !224
  store i64 %low4, ptr %field5, align 8, !dbg !224
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !224
  store i64 0, ptr %field6, align 8, !dbg !224
  %enum_name7 = load i64, ptr %enum_name, align 8, !dbg !224, !tbaa !5
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !224
  store i64 %enum_name7, ptr %field8, align 8, !dbg !224
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !224
  ret i64 %struct.i64, !dbg !224
}

define i64 @make_register(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !225 {
entry:
  %name = alloca i64, align 8, !dbg !224
  store i64 %0, ptr %name, align 8, !dbg !224
  %bf_name = alloca i64, align 8, !dbg !224
  store i64 %1, ptr %bf_name, align 8, !dbg !224
  %addr = alloca i64, align 8, !dbg !224
  store i64 %2, ptr %addr, align 8, !dbg !224
  %mode = alloca i64, align 8, !dbg !224
  store i64 %3, ptr %mode, align 8, !dbg !224
  %width = alloca i64, align 8, !dbg !224
  store i64 %4, ptr %width, align 8, !dbg !224
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !226
  %name1 = load i64, ptr %name, align 8, !dbg !226, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !226
  store i64 %name1, ptr %field, align 8, !dbg !226
  %bf_name2 = load i64, ptr %bf_name, align 8, !dbg !226, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !226
  store i64 %bf_name2, ptr %field3, align 8, !dbg !226
  %addr4 = load i64, ptr %addr, align 8, !dbg !226, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !226
  store i64 %addr4, ptr %field5, align 8, !dbg !226
  %mode6 = load i64, ptr %mode, align 8, !dbg !226, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !226
  store i64 %mode6, ptr %field7, align 8, !dbg !226
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !226
  store i64 1, ptr %field8, align 8, !dbg !226
  %width9 = load i64, ptr %width, align 8, !dbg !226, !tbaa !5
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !226
  store i64 %width9, ptr %field10, align 8, !dbg !226
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !226
  ret i64 %struct.i64, !dbg !226
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/types/mmio.vl", directory: ".")
!2 = distinct !DISubprogram(name: "starts_with_underscore", linkageName: "starts_with_underscore", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 59, column: 9, scope: !2)
!10 = !DILocation(line: 61, column: 5, scope: !2)
!11 = distinct !DISubprogram(name: "make_mask", linkageName: "make_mask", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !12)
!12 = !{!13, !15, !16, !17}
!13 = !DILocalVariable(name: "width", scope: !11, file: !1, line: 64, type: !14)
!14 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!15 = !DILocalVariable(name: "max_i64", scope: !11, file: !1, line: 69, type: !14)
!16 = !DILocalVariable(name: "one", scope: !11, file: !1, line: 72, type: !14)
!17 = !DILocalVariable(name: "bits", scope: !11, file: !1, line: 73, type: !14)
!18 = !DILocation(line: 64, column: 5, scope: !11)
!19 = !DILocation(line: 64, scope: !11)
!20 = !DILocation(line: 66, column: 9, scope: !11)
!21 = !DILocation(line: 69, column: 9, scope: !11)
!22 = !DILocation(line: 69, scope: !11)
!23 = !DILocation(line: 70, column: 9, scope: !11)
!24 = !DILocation(line: 72, column: 5, scope: !11)
!25 = !DILocation(line: 72, scope: !11)
!26 = !DILocation(line: 73, column: 5, scope: !11)
!27 = !DILocation(line: 73, scope: !11)
!28 = !DILocation(line: 74, column: 5, scope: !11)
!29 = distinct !DISubprogram(name: "extract_bits", linkageName: "extract_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31, !32, !33, !34, !35, !36}
!31 = !DILocalVariable(name: "mask", scope: !29, file: !1, line: 78, type: !14)
!32 = !DILocalVariable(name: "masked", scope: !29, file: !1, line: 79, type: !14)
!33 = !DILocalVariable(name: "width", scope: !29, file: !1, line: 80, type: !14)
!34 = !DILocalVariable(name: "max_i64", scope: !29, file: !1, line: 85, type: !14)
!35 = !DILocalVariable(name: "one", scope: !29, file: !1, line: 88, type: !14)
!36 = !DILocalVariable(name: "low_mask", scope: !29, file: !1, line: 89, type: !14)
!37 = !DILocation(line: 78, column: 5, scope: !29)
!38 = !DILocation(line: 78, scope: !29)
!39 = !DILocation(line: 79, column: 5, scope: !29)
!40 = !DILocation(line: 79, scope: !29)
!41 = !DILocation(line: 80, column: 5, scope: !29)
!42 = !DILocation(line: 80, scope: !29)
!43 = !DILocation(line: 82, column: 9, scope: !29)
!44 = !DILocation(line: 85, column: 9, scope: !29)
!45 = !DILocation(line: 85, scope: !29)
!46 = !DILocation(line: 86, column: 9, scope: !29)
!47 = !DILocation(line: 88, column: 5, scope: !29)
!48 = !DILocation(line: 88, scope: !29)
!49 = !DILocation(line: 89, column: 5, scope: !29)
!50 = !DILocation(line: 89, scope: !29)
!51 = !DILocation(line: 90, column: 5, scope: !29)
!52 = distinct !DISubprogram(name: "insert_bits", linkageName: "insert_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !53)
!53 = !{!54, !55, !56}
!54 = !DILocalVariable(name: "mask", scope: !52, file: !1, line: 94, type: !14)
!55 = !DILocalVariable(name: "cleared", scope: !52, file: !1, line: 95, type: !14)
!56 = !DILocalVariable(name: "shifted", scope: !52, file: !1, line: 96, type: !14)
!57 = !DILocation(line: 94, column: 5, scope: !52)
!58 = !DILocation(line: 94, scope: !52)
!59 = !DILocation(line: 95, column: 5, scope: !52)
!60 = !DILocation(line: 95, scope: !52)
!61 = !DILocation(line: 96, column: 5, scope: !52)
!62 = !DILocation(line: 96, scope: !52)
!63 = !DILocation(line: 97, column: 5, scope: !52)
!64 = distinct !DISubprogram(name: "bit_range_width", linkageName: "bit_range_width", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!65 = !DILocation(line: 100, column: 5, scope: !64)
!66 = distinct !DISubprogram(name: "bit_range_shift", linkageName: "bit_range_shift", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 103, column: 5, scope: !66)
!68 = distinct !DISubprogram(name: "bit_range_mask", linkageName: "bit_range_mask", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!69 = !DILocation(line: 106, column: 5, scope: !68)
!70 = distinct !DISubprogram(name: "bit_range_is_reserved", linkageName: "bit_range_is_reserved", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!71 = !DILocation(line: 110, column: 9, scope: !70)
!72 = !DILocation(line: 112, column: 5, scope: !70)
!73 = distinct !DISubprogram(name: "bit_range_has_enum", linkageName: "bit_range_has_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!74 = !DILocation(line: 132, column: 5, scope: !73)
!75 = distinct !DISubprogram(name: "bitfield_total_bits", linkageName: "bitfield_total_bits", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !76)
!76 = !{!77, !78}
!77 = !DILocalVariable(name: "total", scope: !75, file: !1, line: 135, type: !14)
!78 = !DILocalVariable(name: "f", scope: !75, file: !1, line: 137, type: !14)
!79 = !DILocation(line: 135, column: 5, scope: !75)
!80 = !DILocation(line: 135, scope: !75)
!81 = !DILocation(line: 136, column: 5, scope: !75)
!82 = !DILocation(line: 137, column: 9, scope: !75)
!83 = !DILocation(line: 137, scope: !75)
!84 = !DILocation(line: 138, column: 15, scope: !75)
!85 = !DILocation(line: 140, column: 5, scope: !75)
!86 = distinct !DISubprogram(name: "bitfield_field_count", linkageName: "bitfield_field_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 144, column: 5, scope: !86)
!88 = distinct !DISubprogram(name: "bitfield_find_field", linkageName: "bitfield_find_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!89 = !DILocation(line: 148, column: 5, scope: !88)
!90 = !DILocation(line: 150, column: 13, scope: !88)
!91 = !DILocation(line: 153, column: 5, scope: !88)
!92 = distinct !DISubprogram(name: "bitfield_validate_no_overlap", linkageName: "bitfield_validate_no_overlap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95, !96}
!94 = !DILocalVariable(name: "a", scope: !92, file: !1, line: 158, type: !14)
!95 = !DILocalVariable(name: "j", scope: !92, file: !1, line: 159, type: !14)
!96 = !DILocalVariable(name: "b", scope: !92, file: !1, line: 161, type: !14)
!97 = !DILocation(line: 157, column: 5, scope: !92)
!98 = !DILocation(line: 158, column: 9, scope: !92)
!99 = !DILocation(line: 158, scope: !92)
!100 = !DILocation(line: 159, column: 9, scope: !92)
!101 = !DILocation(line: 159, scope: !92)
!102 = !DILocation(line: 160, column: 9, scope: !92)
!103 = !DILocation(line: 167, column: 15, scope: !92)
!104 = !DILocation(line: 170, column: 5, scope: !92)
!105 = !DILocation(line: 161, column: 13, scope: !92)
!106 = !DILocation(line: 161, scope: !92)
!107 = !DILocation(line: 164, column: 21, scope: !92)
!108 = distinct !DISubprogram(name: "bitfield_validate_ranges", linkageName: "bitfield_validate_ranges", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !109)
!109 = !{!110}
!110 = !DILocalVariable(name: "f", scope: !108, file: !1, line: 175, type: !14)
!111 = !DILocation(line: 174, column: 5, scope: !108)
!112 = !DILocation(line: 175, column: 9, scope: !108)
!113 = !DILocation(line: 175, scope: !108)
!114 = !DILocation(line: 183, column: 13, scope: !108)
!115 = !DILocation(line: 186, column: 5, scope: !108)
!116 = !DILocation(line: 177, column: 13, scope: !108)
!117 = !DILocation(line: 180, column: 13, scope: !108)
!118 = distinct !DISubprogram(name: "validate_bitfield", linkageName: "validate_bitfield", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !119)
!119 = !{!120, !121, !122}
!120 = !DILocalVariable(name: "range_err", scope: !118, file: !1, line: 190, type: !14)
!121 = !DILocalVariable(name: "overlap_err", scope: !118, file: !1, line: 194, type: !14)
!122 = !DILocalVariable(name: "total", scope: !118, file: !1, line: 198, type: !14)
!123 = !DILocation(line: 190, column: 5, scope: !118)
!124 = !DILocation(line: 190, scope: !118)
!125 = !DILocation(line: 192, column: 9, scope: !118)
!126 = !DILocation(line: 194, column: 5, scope: !118)
!127 = !DILocation(line: 194, scope: !118)
!128 = !DILocation(line: 196, column: 9, scope: !118)
!129 = !DILocation(line: 198, column: 5, scope: !118)
!130 = !DILocation(line: 198, scope: !118)
!131 = !DILocation(line: 200, column: 9, scope: !118)
!132 = !DILocation(line: 202, column: 5, scope: !118)
!133 = distinct !DISubprogram(name: "register_is_readable", linkageName: "register_is_readable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 209, column: 47, scope: !133)
!135 = !DILocation(line: 207, column: 47, scope: !133)
!136 = !DILocation(line: 208, column: 46, scope: !133)
!137 = distinct !DISubprogram(name: "register_is_writable", linkageName: "register_is_writable", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!138 = !DILocation(line: 217, column: 47, scope: !137)
!139 = !DILocation(line: 215, column: 47, scope: !137)
!140 = !DILocation(line: 216, column: 46, scope: !137)
!141 = distinct !DISubprogram(name: "access_mode_name", linkageName: "access_mode_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!142 = !DILocation(line: 225, column: 47, scope: !141)
!143 = !DILocation(line: 223, column: 47, scope: !141)
!144 = !DILocation(line: 224, column: 46, scope: !141)
!145 = distinct !DISubprogram(name: "peripheral_instance_address", linkageName: "peripheral_instance_address", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!146 = !DILocation(line: 231, column: 9, scope: !145)
!147 = !DILocation(line: 233, column: 5, scope: !145)
!148 = distinct !DISubprogram(name: "peripheral_register_address", linkageName: "peripheral_register_address", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!149 = !DILocation(line: 238, column: 9, scope: !148)
!150 = !DILocation(line: 241, column: 9, scope: !148)
!151 = !DILocation(line: 243, column: 5, scope: !148)
!152 = distinct !DISubprogram(name: "peripheral_register_abs_address", linkageName: "peripheral_register_abs_address", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !153)
!153 = !{!154}
!154 = !DILocalVariable(name: "base", scope: !152, file: !1, line: 247, type: !14)
!155 = !DILocation(line: 247, column: 5, scope: !152)
!156 = !DILocation(line: 247, scope: !152)
!157 = !DILocation(line: 249, column: 9, scope: !152)
!158 = !DILocation(line: 252, column: 9, scope: !152)
!159 = !DILocation(line: 254, column: 5, scope: !152)
!160 = distinct !DISubprogram(name: "peripheral_validate_no_overlap", linkageName: "peripheral_validate_no_overlap", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !161)
!161 = !{!162, !163, !164, !165, !166}
!162 = !DILocalVariable(name: "a", scope: !160, file: !1, line: 259, type: !14)
!163 = !DILocalVariable(name: "j", scope: !160, file: !1, line: 260, type: !14)
!164 = !DILocalVariable(name: "b", scope: !160, file: !1, line: 262, type: !14)
!165 = !DILocalVariable(name: "a_end", scope: !160, file: !1, line: 263, type: !14)
!166 = !DILocalVariable(name: "b_end", scope: !160, file: !1, line: 264, type: !14)
!167 = !DILocation(line: 258, column: 5, scope: !160)
!168 = !DILocation(line: 259, column: 9, scope: !160)
!169 = !DILocation(line: 259, scope: !160)
!170 = !DILocation(line: 260, column: 9, scope: !160)
!171 = !DILocation(line: 260, scope: !160)
!172 = !DILocation(line: 261, column: 9, scope: !160)
!173 = !DILocation(line: 270, column: 15, scope: !160)
!174 = !DILocation(line: 273, column: 5, scope: !160)
!175 = !DILocation(line: 262, column: 13, scope: !160)
!176 = !DILocation(line: 262, scope: !160)
!177 = !DILocation(line: 263, column: 13, scope: !160)
!178 = !DILocation(line: 263, scope: !160)
!179 = !DILocation(line: 264, column: 13, scope: !160)
!180 = !DILocation(line: 264, scope: !160)
!181 = !DILocation(line: 267, column: 21, scope: !160)
!182 = distinct !DISubprogram(name: "validate_peripheral", linkageName: "validate_peripheral", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !183)
!183 = !{!184, !185, !186}
!184 = !DILocalVariable(name: "r", scope: !182, file: !1, line: 281, type: !14)
!185 = !DILocalVariable(name: "overlap_err", scope: !182, file: !1, line: 286, type: !14)
!186 = !DILocalVariable(name: "r", scope: !182, file: !1, line: 292, type: !14)
!187 = !DILocation(line: 278, column: 9, scope: !182)
!188 = !DILocation(line: 280, column: 5, scope: !182)
!189 = !DILocation(line: 281, column: 9, scope: !182)
!190 = !DILocation(line: 281, scope: !182)
!191 = !DILocation(line: 283, column: 13, scope: !182)
!192 = !DILocation(line: 286, column: 5, scope: !182)
!193 = !DILocation(line: 286, scope: !182)
!194 = !DILocation(line: 288, column: 9, scope: !182)
!195 = !DILocation(line: 291, column: 9, scope: !182)
!196 = !DILocation(line: 294, column: 17, scope: !182)
!197 = !DILocation(line: 298, column: 5, scope: !182)
!198 = !DILocation(line: 292, column: 13, scope: !182)
!199 = !DILocation(line: 292, scope: !182)
!200 = distinct !DISubprogram(name: "validate_modify_op", linkageName: "validate_modify_op", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !201)
!201 = !{!202, !203, !204}
!202 = !DILocalVariable(name: "assign", scope: !200, file: !1, line: 308, type: !14)
!203 = !DILocalVariable(name: "k", scope: !200, file: !1, line: 309, type: !14)
!204 = !DILocalVariable(name: "idx", scope: !200, file: !1, line: 316, type: !14)
!205 = !DILocation(line: 304, column: 47, scope: !200)
!206 = !DILocation(line: 307, column: 5, scope: !200)
!207 = !DILocation(line: 303, column: 46, scope: !200)
!208 = !DILocation(line: 308, column: 9, scope: !200)
!209 = !DILocation(line: 308, scope: !200)
!210 = !DILocation(line: 309, column: 9, scope: !200)
!211 = !DILocation(line: 309, scope: !200)
!212 = !DILocation(line: 310, column: 9, scope: !200)
!213 = !DILocation(line: 318, column: 13, scope: !200)
!214 = !DILocation(line: 321, column: 5, scope: !200)
!215 = !DILocation(line: 316, column: 9, scope: !200)
!216 = !DILocation(line: 316, scope: !200)
!217 = !DILocation(line: 312, column: 17, scope: !200)
!218 = !DILocation(line: 314, column: 15, scope: !200)
!219 = distinct !DISubprogram(name: "modify_op_field_count", linkageName: "modify_op_field_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!220 = !DILocation(line: 325, column: 5, scope: !219)
!221 = distinct !DISubprogram(name: "make_bit_range", linkageName: "make_bit_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!222 = !DILocation(line: 329, column: 5, scope: !221)
!223 = distinct !DISubprogram(name: "make_bit_range_with_enum", linkageName: "make_bit_range_with_enum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!224 = !DILocation(line: 336, column: 5, scope: !223)
!225 = distinct !DISubprogram(name: "make_register", linkageName: "make_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!226 = !DILocation(line: 343, column: 5, scope: !225)

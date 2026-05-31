; ModuleID = 'bootstrap/stage2/src/tools/svd/svd_types.vl'
source_filename = "bootstrap/stage2/src/tools/svd/svd_types.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"read-only\00" }>
@.vstr.1 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"write-only\00" }>
@.vstr.2 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"read-write\00" }>
@.vstr.3 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"normal\00" }>
@.vstr.4 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"one-to-clear\00" }>
@.vstr.5 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"one-to-set\00" }>
@.vstr.6 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"one-to-toggle\00" }>
@.vstr.7 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"zero-to-clear\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"normal\00" }>
@.vstr.9 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"clear\00" }>
@.vstr.10 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"set\00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"modify\00" }>
@.vstr.12 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c":\00" }>
@.vstr.13 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.14 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

define i64 @RegisterAccess.ReadOnly() {
entry:
  ret i64 0
}

define i64 @RegisterAccess.WriteOnly() {
entry:
  ret i64 1
}

define i64 @RegisterAccess.ReadWrite() {
entry:
  ret i64 2
}

define i64 @ModifiedWrite.Normal() {
entry:
  ret i64 0
}

define i64 @ModifiedWrite.OneToClear() {
entry:
  ret i64 1
}

define i64 @ModifiedWrite.OneToSet() {
entry:
  ret i64 2
}

define i64 @ModifiedWrite.OneToToggle() {
entry:
  ret i64 3
}

define i64 @ModifiedWrite.ZeroToClear() {
entry:
  ret i64 4
}

define i64 @ReadAction.Normal() {
entry:
  ret i64 0
}

define i64 @ReadAction.Clear() {
entry:
  ret i64 1
}

define i64 @ReadAction.Set() {
entry:
  ret i64 2
}

define i64 @ReadAction.Modify() {
entry:
  ret i64 3
}

define i64 @SvdDevicePeripherals.__field_get_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %names = load i64, ptr %f.ptr, align 8
  ret i64 %names
}

define i64 @SvdDevicePeripherals.__field_set_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdDevicePeripherals.__field_get_base_addresses(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %base_addresses = load i64, ptr %f.ptr, align 8
  ret i64 %base_addresses
}

define i64 @SvdDevicePeripherals.__field_set_base_addresses(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdDevicePeripherals.__field_get_descriptions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %descriptions = load i64, ptr %f.ptr, align 8
  ret i64 %descriptions
}

define i64 @SvdDevicePeripherals.__field_set_descriptions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdDevicePeripherals.__field_get_derived_from(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %derived_from = load i64, ptr %f.ptr, align 8
  ret i64 %derived_from
}

define i64 @SvdDevicePeripherals.__field_set_derived_from(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdDevicePeripherals.__field_get_register_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %register_counts = load i64, ptr %f.ptr, align 8
  ret i64 %register_counts
}

define i64 @SvdDevicePeripherals.__field_set_register_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdDevicePeripherals.__field_get_interrupt_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %interrupt_counts = load i64, ptr %f.ptr, align 8
  ret i64 %interrupt_counts
}

define i64 @SvdDevicePeripherals.__field_set_interrupt_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdDevicePeripherals.__field_get_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @SvdDevicePeripherals.__field_set_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegisterTable.__field_get_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %names = load i64, ptr %f.ptr, align 8
  ret i64 %names
}

define i64 @SvdRegisterTable.__field_set_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegisterTable.__field_get_offsets(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %offsets = load i64, ptr %f.ptr, align 8
  ret i64 %offsets
}

define i64 @SvdRegisterTable.__field_set_offsets(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegisterTable.__field_get_sizes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %sizes = load i64, ptr %f.ptr, align 8
  ret i64 %sizes
}

define i64 @SvdRegisterTable.__field_set_sizes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegisterTable.__field_get_access_codes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %access_codes = load i64, ptr %f.ptr, align 8
  ret i64 %access_codes
}

define i64 @SvdRegisterTable.__field_set_access_codes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegisterTable.__field_get_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @SvdRegisterTable.__field_set_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegisterMeta.__field_get_reset_values(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %reset_values = load i64, ptr %f.ptr, align 8
  ret i64 %reset_values
}

define i64 @SvdRegisterMeta.__field_set_reset_values(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegisterMeta.__field_get_modified_write_codes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %modified_write_codes = load i64, ptr %f.ptr, align 8
  ret i64 %modified_write_codes
}

define i64 @SvdRegisterMeta.__field_set_modified_write_codes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegisterMeta.__field_get_read_action_codes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %read_action_codes = load i64, ptr %f.ptr, align 8
  ret i64 %read_action_codes
}

define i64 @SvdRegisterMeta.__field_set_read_action_codes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegisterMeta.__field_get_descriptions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %descriptions = load i64, ptr %f.ptr, align 8
  ret i64 %descriptions
}

define i64 @SvdRegisterMeta.__field_set_descriptions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegisterMeta.__field_get_field_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %field_counts = load i64, ptr %f.ptr, align 8
  ret i64 %field_counts
}

define i64 @SvdRegisterMeta.__field_set_field_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdFieldTable.__field_get_reg_indices(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %reg_indices = load i64, ptr %f.ptr, align 8
  ret i64 %reg_indices
}

define i64 @SvdFieldTable.__field_set_reg_indices(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdFieldTable.__field_get_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %names = load i64, ptr %f.ptr, align 8
  ret i64 %names
}

define i64 @SvdFieldTable.__field_set_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdFieldTable.__field_get_bit_offsets(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %bit_offsets = load i64, ptr %f.ptr, align 8
  ret i64 %bit_offsets
}

define i64 @SvdFieldTable.__field_set_bit_offsets(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdFieldTable.__field_get_bit_widths(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %bit_widths = load i64, ptr %f.ptr, align 8
  ret i64 %bit_widths
}

define i64 @SvdFieldTable.__field_set_bit_widths(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdFieldTable.__field_get_access_codes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %access_codes = load i64, ptr %f.ptr, align 8
  ret i64 %access_codes
}

define i64 @SvdFieldTable.__field_set_access_codes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdFieldTable.__field_get_descriptions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %descriptions = load i64, ptr %f.ptr, align 8
  ret i64 %descriptions
}

define i64 @SvdFieldTable.__field_set_descriptions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdFieldTable.__field_get_enum_value_counts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %enum_value_counts = load i64, ptr %f.ptr, align 8
  ret i64 %enum_value_counts
}

define i64 @SvdFieldTable.__field_set_enum_value_counts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdFieldTable.__field_get_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @SvdFieldTable.__field_set_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdInterruptTable.__field_get_names(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %names = load i64, ptr %f.ptr, align 8
  ret i64 %names
}

define i64 @SvdInterruptTable.__field_set_names(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdInterruptTable.__field_get_values(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %values = load i64, ptr %f.ptr, align 8
  ret i64 %values
}

define i64 @SvdInterruptTable.__field_set_values(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdInterruptTable.__field_get_descriptions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %descriptions = load i64, ptr %f.ptr, align 8
  ret i64 %descriptions
}

define i64 @SvdInterruptTable.__field_set_descriptions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdInterruptTable.__field_get_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %count = load i64, ptr %f.ptr, align 8
  ret i64 %count
}

define i64 @SvdInterruptTable.__field_set_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdDevice.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @SvdDevice.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdDevice.__field_get_cpu_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %cpu_name = load i64, ptr %f.ptr, align 8
  ret i64 %cpu_name
}

define i64 @SvdDevice.__field_set_cpu_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdDevice.__field_get_cpu_revision(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %cpu_revision = load i64, ptr %f.ptr, align 8
  ret i64 %cpu_revision
}

define i64 @SvdDevice.__field_set_cpu_revision(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdDevice.__field_get_endian(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %endian = load i64, ptr %f.ptr, align 8
  ret i64 %endian
}

define i64 @SvdDevice.__field_set_endian(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdDevice.__field_get_address_unit_bits(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %address_unit_bits = load i64, ptr %f.ptr, align 8
  ret i64 %address_unit_bits
}

define i64 @SvdDevice.__field_set_address_unit_bits(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdDevice.__field_get_width(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %width = load i64, ptr %f.ptr, align 8
  ret i64 %width
}

define i64 @SvdDevice.__field_set_width(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdDevice.__field_get_peripherals(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %peripherals = load i64, ptr %f.ptr, align 8
  ret i64 %peripherals
}

define i64 @SvdDevice.__field_set_peripherals(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdPeripheral.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @SvdPeripheral.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdPeripheral.__field_get_base_address(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %base_address = load i64, ptr %f.ptr, align 8
  ret i64 %base_address
}

define i64 @SvdPeripheral.__field_set_base_address(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdPeripheral.__field_get_description(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @SvdPeripheral.__field_set_description(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdPeripheral.__field_get_derived_from(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %derived_from = load i64, ptr %f.ptr, align 8
  ret i64 %derived_from
}

define i64 @SvdPeripheral.__field_set_derived_from(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdPeripheral.__field_get_regs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %regs = load i64, ptr %f.ptr, align 8
  ret i64 %regs
}

define i64 @SvdPeripheral.__field_set_regs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdPeripheral.__field_get_reg_meta(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %reg_meta = load i64, ptr %f.ptr, align 8
  ret i64 %reg_meta
}

define i64 @SvdPeripheral.__field_set_reg_meta(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdPeripheral.__field_get_fields(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %fields = load i64, ptr %f.ptr, align 8
  ret i64 %fields
}

define i64 @SvdPeripheral.__field_set_fields(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdPeripheral.__field_get_irqs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %irqs = load i64, ptr %f.ptr, align 8
  ret i64 %irqs
}

define i64 @SvdPeripheral.__field_set_irqs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegister.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @SvdRegister.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegister.__field_get_offset(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %offset = load i64, ptr %f.ptr, align 8
  ret i64 %offset
}

define i64 @SvdRegister.__field_set_offset(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegister.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @SvdRegister.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegister.__field_get_access(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %access = load i64, ptr %f.ptr, align 8
  ret i64 %access
}

define i64 @SvdRegister.__field_set_access(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegister.__field_get_reset_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %reset_value = load i64, ptr %f.ptr, align 8
  ret i64 %reset_value
}

define i64 @SvdRegister.__field_set_reset_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegister.__field_get_modified_write(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %modified_write = load i64, ptr %f.ptr, align 8
  ret i64 %modified_write
}

define i64 @SvdRegister.__field_set_modified_write(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegister.__field_get_read_action(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %read_action = load i64, ptr %f.ptr, align 8
  ret i64 %read_action
}

define i64 @SvdRegister.__field_set_read_action(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegister.__field_get_description(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @SvdRegister.__field_set_description(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdRegister.__field_get_field_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %field_count = load i64, ptr %f.ptr, align 8
  ret i64 %field_count
}

define i64 @SvdRegister.__field_set_field_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdField.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @SvdField.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdField.__field_get_bit_offset(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %bit_offset = load i64, ptr %f.ptr, align 8
  ret i64 %bit_offset
}

define i64 @SvdField.__field_set_bit_offset(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdField.__field_get_bit_width(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %bit_width = load i64, ptr %f.ptr, align 8
  ret i64 %bit_width
}

define i64 @SvdField.__field_set_bit_width(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdField.__field_get_access(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %access = load i64, ptr %f.ptr, align 8
  ret i64 %access
}

define i64 @SvdField.__field_set_access(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdField.__field_get_description(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @SvdField.__field_set_description(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdField.__field_get_enum_value_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %enum_value_count = load i64, ptr %f.ptr, align 8
  ret i64 %enum_value_count
}

define i64 @SvdField.__field_set_enum_value_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdEnumValue.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @SvdEnumValue.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdEnumValue.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @SvdEnumValue.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdEnumValue.__field_get_description(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @SvdEnumValue.__field_set_description(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdInterrupt.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @SvdInterrupt.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdInterrupt.__field_get_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %value = load i64, ptr %f.ptr, align 8
  ret i64 %value
}

define i64 @SvdInterrupt.__field_set_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SvdInterrupt.__field_get_description(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %description = load i64, ptr %f.ptr, align 8
  ret i64 %description
}

define i64 @SvdInterrupt.__field_set_description(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @svd_device_new(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5) !dbg !2 {
entry:
  %name = alloca i64, align 8
  store i64 %0, ptr %name, align 8
  %cpu_name = alloca i64, align 8
  store i64 %1, ptr %cpu_name, align 8
  %cpu_revision = alloca i64, align 8
  store i64 %2, ptr %cpu_revision, align 8
  %endian = alloca i64, align 8
  store i64 %3, ptr %endian, align 8
  %address_unit_bits = alloca i64, align 8
  store i64 %4, ptr %address_unit_bits, align 8
  %width = alloca i64, align 8
  store i64 %5, ptr %width, align 8
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %name1 = load i64, ptr %name, align 8, !dbg !5, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 %name1, ptr %field, align 8, !dbg !5
  %cpu_name2 = load i64, ptr %cpu_name, align 8, !dbg !5, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 %cpu_name2, ptr %field3, align 8, !dbg !5
  %cpu_revision4 = load i64, ptr %cpu_revision, align 8, !dbg !5, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 %cpu_revision4, ptr %field5, align 8, !dbg !5
  %endian6 = load i64, ptr %endian, align 8, !dbg !5, !tbaa !6
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %endian6, ptr %field7, align 8, !dbg !5
  %address_unit_bits8 = load i64, ptr %address_unit_bits, align 8, !dbg !5, !tbaa !6
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 %address_unit_bits8, ptr %field9, align 8, !dbg !5
  %width10 = load i64, ptr %width, align 8, !dbg !5, !tbaa !6
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 %width10, ptr %field11, align 8, !dbg !5
  %struct12 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 0, !dbg !5
  store i64 %call, ptr %field13, align 8, !dbg !5
  %call14 = call i64 @List.new(), !dbg !5
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 1, !dbg !5
  store i64 %call14, ptr %field15, align 8, !dbg !5
  %call16 = call i64 @List.new(), !dbg !5
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 2, !dbg !5
  store i64 %call16, ptr %field17, align 8, !dbg !5
  %call18 = call i64 @List.new(), !dbg !5
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 3, !dbg !5
  store i64 %call18, ptr %field19, align 8, !dbg !5
  %call20 = call i64 @List.new(), !dbg !5
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 4, !dbg !5
  store i64 %call20, ptr %field21, align 8, !dbg !5
  %call22 = call i64 @List.new(), !dbg !5
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 5, !dbg !5
  store i64 %call22, ptr %field23, align 8, !dbg !5
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct12, i32 0, i32 6, !dbg !5
  store i64 0, ptr %field24, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct12 to i64, !dbg !5
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 %struct.i64, ptr %field25, align 8, !dbg !5
  %struct.i6426 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i6426, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @svd_peripheral_new(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !10 {
entry:
  %name = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %name, align 8, !dbg !5
  %base_address = alloca i64, align 8, !dbg !5
  store i64 %1, ptr %base_address, align 8, !dbg !5
  %description = alloca i64, align 8, !dbg !5
  store i64 %2, ptr %description, align 8, !dbg !5
  %derived_from = alloca i64, align 8, !dbg !5
  store i64 %3, ptr %derived_from, align 8, !dbg !5
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %name1 = load i64, ptr %name, align 8, !dbg !11, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %name1, ptr %field, align 8, !dbg !11
  %base_address2 = load i64, ptr %base_address, align 8, !dbg !11, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 %base_address2, ptr %field3, align 8, !dbg !11
  %description4 = load i64, ptr %description, align 8, !dbg !11, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 %description4, ptr %field5, align 8, !dbg !11
  %derived_from6 = load i64, ptr %derived_from, align 8, !dbg !11, !tbaa !6
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 %derived_from6, ptr %field7, align 8, !dbg !11
  %struct8 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %call = call i64 @List.new(), !dbg !11
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 0, !dbg !11
  store i64 %call, ptr %field9, align 8, !dbg !11
  %call10 = call i64 @List.new(), !dbg !11
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 1, !dbg !11
  store i64 %call10, ptr %field11, align 8, !dbg !11
  %call12 = call i64 @List.new(), !dbg !11
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 2, !dbg !11
  store i64 %call12, ptr %field13, align 8, !dbg !11
  %call14 = call i64 @List.new(), !dbg !11
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 3, !dbg !11
  store i64 %call14, ptr %field15, align 8, !dbg !11
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct8, i32 0, i32 4, !dbg !11
  store i64 0, ptr %field16, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct8 to i64, !dbg !11
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 %struct.i64, ptr %field17, align 8, !dbg !11
  %struct18 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %call19 = call i64 @List.new(), !dbg !11
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct18, i32 0, i32 0, !dbg !11
  store i64 %call19, ptr %field20, align 8, !dbg !11
  %call21 = call i64 @List.new(), !dbg !11
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct18, i32 0, i32 1, !dbg !11
  store i64 %call21, ptr %field22, align 8, !dbg !11
  %call23 = call i64 @List.new(), !dbg !11
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct18, i32 0, i32 2, !dbg !11
  store i64 %call23, ptr %field24, align 8, !dbg !11
  %call25 = call i64 @List.new(), !dbg !11
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct18, i32 0, i32 3, !dbg !11
  store i64 %call25, ptr %field26, align 8, !dbg !11
  %call27 = call i64 @List.new(), !dbg !11
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct18, i32 0, i32 4, !dbg !11
  store i64 %call27, ptr %field28, align 8, !dbg !11
  %struct.i6429 = ptrtoint ptr %struct18 to i64, !dbg !11
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !11
  store i64 %struct.i6429, ptr %field30, align 8, !dbg !11
  %struct31 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %call32 = call i64 @List.new(), !dbg !11
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 0, !dbg !11
  store i64 %call32, ptr %field33, align 8, !dbg !11
  %call34 = call i64 @List.new(), !dbg !11
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 1, !dbg !11
  store i64 %call34, ptr %field35, align 8, !dbg !11
  %call36 = call i64 @List.new(), !dbg !11
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 2, !dbg !11
  store i64 %call36, ptr %field37, align 8, !dbg !11
  %call38 = call i64 @List.new(), !dbg !11
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 3, !dbg !11
  store i64 %call38, ptr %field39, align 8, !dbg !11
  %call40 = call i64 @List.new(), !dbg !11
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 4, !dbg !11
  store i64 %call40, ptr %field41, align 8, !dbg !11
  %call42 = call i64 @List.new(), !dbg !11
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 5, !dbg !11
  store i64 %call42, ptr %field43, align 8, !dbg !11
  %call44 = call i64 @List.new(), !dbg !11
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 6, !dbg !11
  store i64 %call44, ptr %field45, align 8, !dbg !11
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 7, !dbg !11
  store i64 0, ptr %field46, align 8, !dbg !11
  %struct.i6447 = ptrtoint ptr %struct31 to i64, !dbg !11
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !11
  store i64 %struct.i6447, ptr %field48, align 8, !dbg !11
  %struct49 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %call50 = call i64 @List.new(), !dbg !11
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 0, !dbg !11
  store i64 %call50, ptr %field51, align 8, !dbg !11
  %call52 = call i64 @List.new(), !dbg !11
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 1, !dbg !11
  store i64 %call52, ptr %field53, align 8, !dbg !11
  %call54 = call i64 @List.new(), !dbg !11
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 2, !dbg !11
  store i64 %call54, ptr %field55, align 8, !dbg !11
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 3, !dbg !11
  store i64 0, ptr %field56, align 8, !dbg !11
  %struct.i6457 = ptrtoint ptr %struct49 to i64, !dbg !11
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !11
  store i64 %struct.i6457, ptr %field58, align 8, !dbg !11
  %struct.i6459 = ptrtoint ptr %struct to i64, !dbg !11
  ret i64 %struct.i6459, !dbg !11
}

define i64 @svd_register_new(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7) !dbg !12 {
entry:
  %name = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %name, align 8, !dbg !11
  %offset = alloca i64, align 8, !dbg !11
  store i64 %1, ptr %offset, align 8, !dbg !11
  %size = alloca i64, align 8, !dbg !11
  store i64 %2, ptr %size, align 8, !dbg !11
  %access = alloca i64, align 8, !dbg !11
  store i64 %3, ptr %access, align 8, !dbg !11
  %reset_value = alloca i64, align 8, !dbg !11
  store i64 %4, ptr %reset_value, align 8, !dbg !11
  %modified_write = alloca i64, align 8, !dbg !11
  store i64 %5, ptr %modified_write, align 8, !dbg !11
  %read_action = alloca i64, align 8, !dbg !11
  store i64 %6, ptr %read_action, align 8, !dbg !11
  %description = alloca i64, align 8, !dbg !11
  store i64 %7, ptr %description, align 8, !dbg !11
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !13
  %name1 = load i64, ptr %name, align 8, !dbg !13, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !13
  store i64 %name1, ptr %field, align 8, !dbg !13
  %offset2 = load i64, ptr %offset, align 8, !dbg !13, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !13
  store i64 %offset2, ptr %field3, align 8, !dbg !13
  %size4 = load i64, ptr %size, align 8, !dbg !13, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !13
  store i64 %size4, ptr %field5, align 8, !dbg !13
  %access6 = load i64, ptr %access, align 8, !dbg !13, !tbaa !6
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !13
  store i64 %access6, ptr %field7, align 8, !dbg !13
  %reset_value8 = load i64, ptr %reset_value, align 8, !dbg !13, !tbaa !6
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !13
  store i64 %reset_value8, ptr %field9, align 8, !dbg !13
  %modified_write10 = load i64, ptr %modified_write, align 8, !dbg !13, !tbaa !6
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !13
  store i64 %modified_write10, ptr %field11, align 8, !dbg !13
  %read_action12 = load i64, ptr %read_action, align 8, !dbg !13, !tbaa !6
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !13
  store i64 %read_action12, ptr %field13, align 8, !dbg !13
  %description14 = load i64, ptr %description, align 8, !dbg !13, !tbaa !6
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !13
  store i64 %description14, ptr %field15, align 8, !dbg !13
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !13
  store i64 0, ptr %field16, align 8, !dbg !13
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !13
  ret i64 %struct.i64, !dbg !13
}

define i64 @svd_register_with_field_count(i64 %0, i64 %1) !dbg !14 {
entry:
  %reg = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %reg, align 8, !dbg !13
  %field_count = alloca i64, align 8, !dbg !13
  store i64 %1, ptr %field_count, align 8, !dbg !13
  %next = alloca i64, align 8, !dbg !18
  %reg1 = load i64, ptr %reg, align 8, !dbg !18, !tbaa !6
  store i64 %reg1, ptr %next, align 8, !dbg !18, !tbaa !6
    #dbg_declare(ptr %next, !16, !DIExpression(), !19)
  %field_count2 = load i64, ptr %field_count, align 8, !dbg !20, !tbaa !6
  %next3 = load i64, ptr %next, align 8, !dbg !20, !tbaa !6
  %s.ptr = inttoptr i64 %next3 to ptr, !dbg !20
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !20
  store i64 %field_count2, ptr %field, align 8, !dbg !20
  %next4 = load i64, ptr %next, align 8, !dbg !21, !tbaa !6
  ret i64 %next4, !dbg !21
}

define i64 @svd_field_new(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !22 {
entry:
  %name = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %name, align 8, !dbg !21
  %bit_offset = alloca i64, align 8, !dbg !21
  store i64 %1, ptr %bit_offset, align 8, !dbg !21
  %bit_width = alloca i64, align 8, !dbg !21
  store i64 %2, ptr %bit_width, align 8, !dbg !21
  %access = alloca i64, align 8, !dbg !21
  store i64 %3, ptr %access, align 8, !dbg !21
  %description = alloca i64, align 8, !dbg !21
  store i64 %4, ptr %description, align 8, !dbg !21
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !23
  %name1 = load i64, ptr %name, align 8, !dbg !23, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !23
  store i64 %name1, ptr %field, align 8, !dbg !23
  %bit_offset2 = load i64, ptr %bit_offset, align 8, !dbg !23, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !23
  store i64 %bit_offset2, ptr %field3, align 8, !dbg !23
  %bit_width4 = load i64, ptr %bit_width, align 8, !dbg !23, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !23
  store i64 %bit_width4, ptr %field5, align 8, !dbg !23
  %access6 = load i64, ptr %access, align 8, !dbg !23, !tbaa !6
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !23
  store i64 %access6, ptr %field7, align 8, !dbg !23
  %description8 = load i64, ptr %description, align 8, !dbg !23, !tbaa !6
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !23
  store i64 %description8, ptr %field9, align 8, !dbg !23
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !23
  store i64 0, ptr %field10, align 8, !dbg !23
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !23
  ret i64 %struct.i64, !dbg !23
}

define i64 @svd_field_with_enum_count(i64 %0, i64 %1) !dbg !24 {
entry:
  %fld = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %fld, align 8, !dbg !23
  %enum_value_count = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %enum_value_count, align 8, !dbg !23
  %next = alloca i64, align 8, !dbg !27
  %fld1 = load i64, ptr %fld, align 8, !dbg !27, !tbaa !6
  store i64 %fld1, ptr %next, align 8, !dbg !27, !tbaa !6
    #dbg_declare(ptr %next, !26, !DIExpression(), !28)
  %enum_value_count2 = load i64, ptr %enum_value_count, align 8, !dbg !29, !tbaa !6
  %next3 = load i64, ptr %next, align 8, !dbg !29, !tbaa !6
  %s.ptr = inttoptr i64 %next3 to ptr, !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !29
  store i64 %enum_value_count2, ptr %field, align 8, !dbg !29
  %next4 = load i64, ptr %next, align 8, !dbg !30, !tbaa !6
  ret i64 %next4, !dbg !30
}

define i64 @svd_interrupt_new(i64 %0, i64 %1, i64 %2) !dbg !31 {
entry:
  %name = alloca i64, align 8, !dbg !30
  store i64 %0, ptr %name, align 8, !dbg !30
  %value = alloca i64, align 8, !dbg !30
  store i64 %1, ptr %value, align 8, !dbg !30
  %description = alloca i64, align 8, !dbg !30
  store i64 %2, ptr %description, align 8, !dbg !30
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %name1 = load i64, ptr %name, align 8, !dbg !32, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 %name1, ptr %field, align 8, !dbg !32
  %value2 = load i64, ptr %value, align 8, !dbg !32, !tbaa !6
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 %value2, ptr %field3, align 8, !dbg !32
  %description4 = load i64, ptr %description, align 8, !dbg !32, !tbaa !6
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !32
  store i64 %description4, ptr %field5, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !32
  ret i64 %struct.i64, !dbg !32
}

define i64 @svd_device_add_peripheral(i64 %0, i64 %1) !dbg !33 {
entry:
  %dev = alloca i64, align 8, !dbg !32
  store i64 %0, ptr %dev, align 8, !dbg !32
  %p = alloca i64, align 8, !dbg !32
  store i64 %1, ptr %p, align 8, !dbg !32
  %next = alloca i64, align 8, !dbg !39
  %dev1 = load i64, ptr %dev, align 8, !dbg !39, !tbaa !6
  store i64 %dev1, ptr %next, align 8, !dbg !39, !tbaa !6
    #dbg_declare(ptr %next, !35, !DIExpression(), !40)
  %periphs = alloca i64, align 8, !dbg !41
  %next2 = load i64, ptr %next, align 8, !dbg !41, !tbaa !6
  %s.ptr = inttoptr i64 %next2 to ptr, !dbg !41
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !41
  %peripherals = load i64, ptr %field, align 8, !dbg !41
  store i64 %peripherals, ptr %periphs, align 8, !dbg !41, !tbaa !6
    #dbg_declare(ptr %periphs, !36, !DIExpression(), !42)
  %p3 = load i64, ptr %p, align 8, !dbg !43, !tbaa !6
  %s.ptr4 = inttoptr i64 %p3 to ptr, !dbg !43
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !43
  %regs = load i64, ptr %field5, align 8, !dbg !43
  %s.ptr6 = inttoptr i64 %regs to ptr, !dbg !43
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 4, !dbg !43
  %count = load i64, ptr %field7, align 8, !dbg !43
  %reg_count = alloca i64, align 8, !dbg !43
  store i64 %count, ptr %reg_count, align 8, !dbg !43
    #dbg_declare(ptr %reg_count, !37, !DIExpression(), !44)
  %p8 = load i64, ptr %p, align 8, !dbg !45, !tbaa !6
  %s.ptr9 = inttoptr i64 %p8 to ptr, !dbg !45
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 7, !dbg !45
  %irqs = load i64, ptr %field10, align 8, !dbg !45
  %s.ptr11 = inttoptr i64 %irqs to ptr, !dbg !45
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !45
  %count13 = load i64, ptr %field12, align 8, !dbg !45
  %irq_count = alloca i64, align 8, !dbg !45
  store i64 %count13, ptr %irq_count, align 8, !dbg !45
    #dbg_declare(ptr %irq_count, !38, !DIExpression(), !46)
  %periphs14 = load i64, ptr %periphs, align 8, !dbg !45, !tbaa !6
  %s.ptr15 = inttoptr i64 %periphs14 to ptr, !dbg !45
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !45
  %names = load i64, ptr %field16, align 8, !dbg !45
  %p17 = load i64, ptr %p, align 8, !dbg !45, !tbaa !6
  %s.ptr18 = inttoptr i64 %p17 to ptr, !dbg !45
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 0, !dbg !45
  %name = load i64, ptr %field19, align 8, !dbg !45
  %call = call i64 @List.push(i64 %names, i64 %name), !dbg !45
  %periphs20 = load i64, ptr %periphs, align 8, !dbg !45, !tbaa !6
  %s.ptr21 = inttoptr i64 %periphs20 to ptr, !dbg !45
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !45
  %base_addresses = load i64, ptr %field22, align 8, !dbg !45
  %p23 = load i64, ptr %p, align 8, !dbg !45, !tbaa !6
  %s.ptr24 = inttoptr i64 %p23 to ptr, !dbg !45
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 1, !dbg !45
  %base_address = load i64, ptr %field25, align 8, !dbg !45
  %call26 = call i64 @List.push(i64 %base_addresses, i64 %base_address), !dbg !45
  %periphs27 = load i64, ptr %periphs, align 8, !dbg !45, !tbaa !6
  %s.ptr28 = inttoptr i64 %periphs27 to ptr, !dbg !45
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !45
  %descriptions = load i64, ptr %field29, align 8, !dbg !45
  %p30 = load i64, ptr %p, align 8, !dbg !45, !tbaa !6
  %s.ptr31 = inttoptr i64 %p30 to ptr, !dbg !45
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !45
  %description = load i64, ptr %field32, align 8, !dbg !45
  %call33 = call i64 @List.push(i64 %descriptions, i64 %description), !dbg !45
  %periphs34 = load i64, ptr %periphs, align 8, !dbg !45, !tbaa !6
  %s.ptr35 = inttoptr i64 %periphs34 to ptr, !dbg !45
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 3, !dbg !45
  %derived_from = load i64, ptr %field36, align 8, !dbg !45
  %p37 = load i64, ptr %p, align 8, !dbg !45, !tbaa !6
  %s.ptr38 = inttoptr i64 %p37 to ptr, !dbg !45
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !45
  %derived_from40 = load i64, ptr %field39, align 8, !dbg !45
  %call41 = call i64 @List.push(i64 %derived_from, i64 %derived_from40), !dbg !45
  %periphs42 = load i64, ptr %periphs, align 8, !dbg !45, !tbaa !6
  %s.ptr43 = inttoptr i64 %periphs42 to ptr, !dbg !45
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 4, !dbg !45
  %register_counts = load i64, ptr %field44, align 8, !dbg !45
  %call45 = call i64 @List.push(i64 %register_counts, i64 %count), !dbg !45
  %periphs46 = load i64, ptr %periphs, align 8, !dbg !45, !tbaa !6
  %s.ptr47 = inttoptr i64 %periphs46 to ptr, !dbg !45
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 5, !dbg !45
  %interrupt_counts = load i64, ptr %field48, align 8, !dbg !45
  %call49 = call i64 @List.push(i64 %interrupt_counts, i64 %count13), !dbg !45
  %periphs50 = load i64, ptr %periphs, align 8, !dbg !47, !tbaa !6
  %s.ptr51 = inttoptr i64 %periphs50 to ptr, !dbg !47
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 6, !dbg !47
  %count53 = load i64, ptr %field52, align 8, !dbg !47
  %add = add i64 %count53, 1, !dbg !47
  %periphs54 = load i64, ptr %periphs, align 8, !dbg !47, !tbaa !6
  %s.ptr55 = inttoptr i64 %periphs54 to ptr, !dbg !47
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 6, !dbg !47
  store i64 %add, ptr %field56, align 8, !dbg !47
  %periphs57 = load i64, ptr %periphs, align 8, !dbg !48, !tbaa !6
  %next58 = load i64, ptr %next, align 8, !dbg !48, !tbaa !6
  %s.ptr59 = inttoptr i64 %next58 to ptr, !dbg !48
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 6, !dbg !48
  store i64 %periphs57, ptr %field60, align 8, !dbg !48
  %next61 = load i64, ptr %next, align 8, !dbg !49, !tbaa !6
  ret i64 %next61, !dbg !49
}

declare i64 @List.push(i64, i64)

define i64 @svd_peripheral_add_register(i64 %0, i64 %1) !dbg !50 {
entry:
  %p = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %p, align 8, !dbg !49
  %reg = alloca i64, align 8, !dbg !49
  store i64 %1, ptr %reg, align 8, !dbg !49
  %next = alloca i64, align 8, !dbg !55
  %p1 = load i64, ptr %p, align 8, !dbg !55, !tbaa !6
  store i64 %p1, ptr %next, align 8, !dbg !55, !tbaa !6
    #dbg_declare(ptr %next, !52, !DIExpression(), !56)
  %regs = alloca i64, align 8, !dbg !57
  %next2 = load i64, ptr %next, align 8, !dbg !57, !tbaa !6
  %s.ptr = inttoptr i64 %next2 to ptr, !dbg !57
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !57
  %regs3 = load i64, ptr %field, align 8, !dbg !57
  store i64 %regs3, ptr %regs, align 8, !dbg !57, !tbaa !6
    #dbg_declare(ptr %regs, !53, !DIExpression(), !58)
  %regs4 = load i64, ptr %regs, align 8, !dbg !57, !tbaa !6
  %s.ptr5 = inttoptr i64 %regs4 to ptr, !dbg !57
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !57
  %names = load i64, ptr %field6, align 8, !dbg !57
  %reg7 = load i64, ptr %reg, align 8, !dbg !57, !tbaa !6
  %s.ptr8 = inttoptr i64 %reg7 to ptr, !dbg !57
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !57
  %name = load i64, ptr %field9, align 8, !dbg !57
  %call = call i64 @List.push(i64 %names, i64 %name), !dbg !57
  %regs10 = load i64, ptr %regs, align 8, !dbg !57, !tbaa !6
  %s.ptr11 = inttoptr i64 %regs10 to ptr, !dbg !57
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !57
  %offsets = load i64, ptr %field12, align 8, !dbg !57
  %reg13 = load i64, ptr %reg, align 8, !dbg !57, !tbaa !6
  %s.ptr14 = inttoptr i64 %reg13 to ptr, !dbg !57
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !57
  %offset = load i64, ptr %field15, align 8, !dbg !57
  %call16 = call i64 @List.push(i64 %offsets, i64 %offset), !dbg !57
  %regs17 = load i64, ptr %regs, align 8, !dbg !57, !tbaa !6
  %s.ptr18 = inttoptr i64 %regs17 to ptr, !dbg !57
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !57
  %sizes = load i64, ptr %field19, align 8, !dbg !57
  %reg20 = load i64, ptr %reg, align 8, !dbg !57, !tbaa !6
  %s.ptr21 = inttoptr i64 %reg20 to ptr, !dbg !57
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !57
  %size = load i64, ptr %field22, align 8, !dbg !57
  %call23 = call i64 @List.push(i64 %sizes, i64 %size), !dbg !57
  %regs24 = load i64, ptr %regs, align 8, !dbg !57, !tbaa !6
  %s.ptr25 = inttoptr i64 %regs24 to ptr, !dbg !57
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 3, !dbg !57
  %access_codes = load i64, ptr %field26, align 8, !dbg !57
  %reg27 = load i64, ptr %reg, align 8, !dbg !57, !tbaa !6
  %s.ptr28 = inttoptr i64 %reg27 to ptr, !dbg !57
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 3, !dbg !57
  %access = load i64, ptr %field29, align 8, !dbg !57
  %call30 = call i64 @svd_register_access_code(i64 %access), !dbg !57
  %call31 = call i64 @List.push(i64 %access_codes, i64 %call30), !dbg !57
  %regs32 = load i64, ptr %regs, align 8, !dbg !59, !tbaa !6
  %s.ptr33 = inttoptr i64 %regs32 to ptr, !dbg !59
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 4, !dbg !59
  %count = load i64, ptr %field34, align 8, !dbg !59
  %add = add i64 %count, 1, !dbg !59
  %regs35 = load i64, ptr %regs, align 8, !dbg !59, !tbaa !6
  %s.ptr36 = inttoptr i64 %regs35 to ptr, !dbg !59
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 4, !dbg !59
  store i64 %add, ptr %field37, align 8, !dbg !59
  %regs38 = load i64, ptr %regs, align 8, !dbg !60, !tbaa !6
  %next39 = load i64, ptr %next, align 8, !dbg !60, !tbaa !6
  %s.ptr40 = inttoptr i64 %next39 to ptr, !dbg !60
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 4, !dbg !60
  store i64 %regs38, ptr %field41, align 8, !dbg !60
  %meta = alloca i64, align 8, !dbg !61
  %next42 = load i64, ptr %next, align 8, !dbg !61, !tbaa !6
  %s.ptr43 = inttoptr i64 %next42 to ptr, !dbg !61
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 5, !dbg !61
  %reg_meta = load i64, ptr %field44, align 8, !dbg !61
  store i64 %reg_meta, ptr %meta, align 8, !dbg !61, !tbaa !6
    #dbg_declare(ptr %meta, !54, !DIExpression(), !62)
  %meta45 = load i64, ptr %meta, align 8, !dbg !61, !tbaa !6
  %s.ptr46 = inttoptr i64 %meta45 to ptr, !dbg !61
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !61
  %reset_values = load i64, ptr %field47, align 8, !dbg !61
  %reg48 = load i64, ptr %reg, align 8, !dbg !61, !tbaa !6
  %s.ptr49 = inttoptr i64 %reg48 to ptr, !dbg !61
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 4, !dbg !61
  %reset_value = load i64, ptr %field50, align 8, !dbg !61
  %call51 = call i64 @List.push(i64 %reset_values, i64 %reset_value), !dbg !61
  %meta52 = load i64, ptr %meta, align 8, !dbg !61, !tbaa !6
  %s.ptr53 = inttoptr i64 %meta52 to ptr, !dbg !61
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 1, !dbg !61
  %modified_write_codes = load i64, ptr %field54, align 8, !dbg !61
  %reg55 = load i64, ptr %reg, align 8, !dbg !61, !tbaa !6
  %s.ptr56 = inttoptr i64 %reg55 to ptr, !dbg !61
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 5, !dbg !61
  %modified_write = load i64, ptr %field57, align 8, !dbg !61
  %call58 = call i64 @svd_modified_write_code(i64 %modified_write), !dbg !61
  %call59 = call i64 @List.push(i64 %modified_write_codes, i64 %call58), !dbg !61
  %meta60 = load i64, ptr %meta, align 8, !dbg !61, !tbaa !6
  %s.ptr61 = inttoptr i64 %meta60 to ptr, !dbg !61
  %field62 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr61, i32 0, i32 2, !dbg !61
  %read_action_codes = load i64, ptr %field62, align 8, !dbg !61
  %reg63 = load i64, ptr %reg, align 8, !dbg !61, !tbaa !6
  %s.ptr64 = inttoptr i64 %reg63 to ptr, !dbg !61
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 6, !dbg !61
  %read_action = load i64, ptr %field65, align 8, !dbg !61
  %call66 = call i64 @svd_read_action_code(i64 %read_action), !dbg !61
  %call67 = call i64 @List.push(i64 %read_action_codes, i64 %call66), !dbg !61
  %meta68 = load i64, ptr %meta, align 8, !dbg !61, !tbaa !6
  %s.ptr69 = inttoptr i64 %meta68 to ptr, !dbg !61
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 3, !dbg !61
  %descriptions = load i64, ptr %field70, align 8, !dbg !61
  %reg71 = load i64, ptr %reg, align 8, !dbg !61, !tbaa !6
  %s.ptr72 = inttoptr i64 %reg71 to ptr, !dbg !61
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 7, !dbg !61
  %description = load i64, ptr %field73, align 8, !dbg !61
  %call74 = call i64 @List.push(i64 %descriptions, i64 %description), !dbg !61
  %meta75 = load i64, ptr %meta, align 8, !dbg !61, !tbaa !6
  %s.ptr76 = inttoptr i64 %meta75 to ptr, !dbg !61
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 4, !dbg !61
  %field_counts = load i64, ptr %field77, align 8, !dbg !61
  %reg78 = load i64, ptr %reg, align 8, !dbg !61, !tbaa !6
  %s.ptr79 = inttoptr i64 %reg78 to ptr, !dbg !61
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 8, !dbg !61
  %field_count = load i64, ptr %field80, align 8, !dbg !61
  %call81 = call i64 @List.push(i64 %field_counts, i64 %field_count), !dbg !61
  %meta82 = load i64, ptr %meta, align 8, !dbg !63, !tbaa !6
  %next83 = load i64, ptr %next, align 8, !dbg !63, !tbaa !6
  %s.ptr84 = inttoptr i64 %next83 to ptr, !dbg !63
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr84, i32 0, i32 5, !dbg !63
  store i64 %meta82, ptr %field85, align 8, !dbg !63
  %next86 = load i64, ptr %next, align 8, !dbg !64, !tbaa !6
  ret i64 %next86, !dbg !64
}

define i64 @svd_register_access_code(i64 %0) !dbg !65 {
entry:
  %access = alloca i64, align 8, !dbg !66
  store i64 %0, ptr %access, align 8, !dbg !66
  %access1 = load i64, ptr %access, align 8, !dbg !66, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !66
  store i64 0, ptr %match.res, align 8, !dbg !66
  %tag = and i64 %access1, 255, !dbg !66
  %match.cmp = icmp eq i64 %tag, 0, !dbg !66
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !66

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !68
  ret i64 %match.val, !dbg !68

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !69

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !69
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !69

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !70

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !70
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !70

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !68
}

define i64 @svd_modified_write_code(i64 %0) !dbg !71 {
entry:
  %mode = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %mode, align 8, !dbg !68
  %mode1 = load i64, ptr %mode, align 8, !dbg !68, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !68
  store i64 0, ptr %match.res, align 8, !dbg !68
  %tag = and i64 %mode1, 255, !dbg !68
  %match.cmp = icmp eq i64 %tag, 0, !dbg !68
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !68

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !72
  ret i64 %match.val, !dbg !72

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !73

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !73
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !73

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !74

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !74
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !74

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !75

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !75
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !75

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !76

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !76
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !76

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !72
}

define i64 @svd_read_action_code(i64 %0) !dbg !77 {
entry:
  %action = alloca i64, align 8, !dbg !72
  store i64 %0, ptr %action, align 8, !dbg !72
  %action1 = load i64, ptr %action, align 8, !dbg !72, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !72
  store i64 0, ptr %match.res, align 8, !dbg !72
  %tag = and i64 %action1, 255, !dbg !72
  %match.cmp = icmp eq i64 %tag, 0, !dbg !72
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !72

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !78
  ret i64 %match.val, !dbg !78

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !79

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !79
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !79

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !80

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !80
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !80

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !81

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !81
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !81

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !78
}

define i64 @svd_peripheral_add_field(i64 %0, i64 %1, i64 %2) !dbg !82 {
entry:
  %p = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %p, align 8, !dbg !64
  %reg_index = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %reg_index, align 8, !dbg !64
  %fld = alloca i64, align 8, !dbg !64
  store i64 %2, ptr %fld, align 8, !dbg !64
  %next = alloca i64, align 8, !dbg !86
  %p1 = load i64, ptr %p, align 8, !dbg !86, !tbaa !6
  store i64 %p1, ptr %next, align 8, !dbg !86, !tbaa !6
    #dbg_declare(ptr %next, !84, !DIExpression(), !87)
  %fields = alloca i64, align 8, !dbg !88
  %next2 = load i64, ptr %next, align 8, !dbg !88, !tbaa !6
  %s.ptr = inttoptr i64 %next2 to ptr, !dbg !88
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !88
  %fields3 = load i64, ptr %field, align 8, !dbg !88
  store i64 %fields3, ptr %fields, align 8, !dbg !88, !tbaa !6
    #dbg_declare(ptr %fields, !85, !DIExpression(), !89)
  %fields4 = load i64, ptr %fields, align 8, !dbg !88, !tbaa !6
  %s.ptr5 = inttoptr i64 %fields4 to ptr, !dbg !88
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !88
  %reg_indices = load i64, ptr %field6, align 8, !dbg !88
  %reg_index7 = load i64, ptr %reg_index, align 8, !dbg !88, !tbaa !6
  %call = call i64 @List.push(i64 %reg_indices, i64 %reg_index7), !dbg !88
  %fields8 = load i64, ptr %fields, align 8, !dbg !88, !tbaa !6
  %s.ptr9 = inttoptr i64 %fields8 to ptr, !dbg !88
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 1, !dbg !88
  %names = load i64, ptr %field10, align 8, !dbg !88
  %fld11 = load i64, ptr %fld, align 8, !dbg !88, !tbaa !6
  %s.ptr12 = inttoptr i64 %fld11 to ptr, !dbg !88
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !88
  %name = load i64, ptr %field13, align 8, !dbg !88
  %call14 = call i64 @List.push(i64 %names, i64 %name), !dbg !88
  %fields15 = load i64, ptr %fields, align 8, !dbg !88, !tbaa !6
  %s.ptr16 = inttoptr i64 %fields15 to ptr, !dbg !88
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !88
  %bit_offsets = load i64, ptr %field17, align 8, !dbg !88
  %fld18 = load i64, ptr %fld, align 8, !dbg !88, !tbaa !6
  %s.ptr19 = inttoptr i64 %fld18 to ptr, !dbg !88
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !88
  %bit_offset = load i64, ptr %field20, align 8, !dbg !88
  %call21 = call i64 @List.push(i64 %bit_offsets, i64 %bit_offset), !dbg !88
  %fields22 = load i64, ptr %fields, align 8, !dbg !88, !tbaa !6
  %s.ptr23 = inttoptr i64 %fields22 to ptr, !dbg !88
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !88
  %bit_widths = load i64, ptr %field24, align 8, !dbg !88
  %fld25 = load i64, ptr %fld, align 8, !dbg !88, !tbaa !6
  %s.ptr26 = inttoptr i64 %fld25 to ptr, !dbg !88
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !88
  %bit_width = load i64, ptr %field27, align 8, !dbg !88
  %call28 = call i64 @List.push(i64 %bit_widths, i64 %bit_width), !dbg !88
  %fields29 = load i64, ptr %fields, align 8, !dbg !88, !tbaa !6
  %s.ptr30 = inttoptr i64 %fields29 to ptr, !dbg !88
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 4, !dbg !88
  %access_codes = load i64, ptr %field31, align 8, !dbg !88
  %fld32 = load i64, ptr %fld, align 8, !dbg !88, !tbaa !6
  %s.ptr33 = inttoptr i64 %fld32 to ptr, !dbg !88
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 3, !dbg !88
  %access = load i64, ptr %field34, align 8, !dbg !88
  %call35 = call i64 @svd_register_access_code(i64 %access), !dbg !88
  %call36 = call i64 @List.push(i64 %access_codes, i64 %call35), !dbg !88
  %fields37 = load i64, ptr %fields, align 8, !dbg !88, !tbaa !6
  %s.ptr38 = inttoptr i64 %fields37 to ptr, !dbg !88
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 5, !dbg !88
  %descriptions = load i64, ptr %field39, align 8, !dbg !88
  %fld40 = load i64, ptr %fld, align 8, !dbg !88, !tbaa !6
  %s.ptr41 = inttoptr i64 %fld40 to ptr, !dbg !88
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 4, !dbg !88
  %description = load i64, ptr %field42, align 8, !dbg !88
  %call43 = call i64 @List.push(i64 %descriptions, i64 %description), !dbg !88
  %fields44 = load i64, ptr %fields, align 8, !dbg !88, !tbaa !6
  %s.ptr45 = inttoptr i64 %fields44 to ptr, !dbg !88
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 6, !dbg !88
  %enum_value_counts = load i64, ptr %field46, align 8, !dbg !88
  %fld47 = load i64, ptr %fld, align 8, !dbg !88, !tbaa !6
  %s.ptr48 = inttoptr i64 %fld47 to ptr, !dbg !88
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 5, !dbg !88
  %enum_value_count = load i64, ptr %field49, align 8, !dbg !88
  %call50 = call i64 @List.push(i64 %enum_value_counts, i64 %enum_value_count), !dbg !88
  %fields51 = load i64, ptr %fields, align 8, !dbg !90, !tbaa !6
  %s.ptr52 = inttoptr i64 %fields51 to ptr, !dbg !90
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 7, !dbg !90
  %count = load i64, ptr %field53, align 8, !dbg !90
  %add = add i64 %count, 1, !dbg !90
  %fields54 = load i64, ptr %fields, align 8, !dbg !90, !tbaa !6
  %s.ptr55 = inttoptr i64 %fields54 to ptr, !dbg !90
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 7, !dbg !90
  store i64 %add, ptr %field56, align 8, !dbg !90
  %fields57 = load i64, ptr %fields, align 8, !dbg !91, !tbaa !6
  %next58 = load i64, ptr %next, align 8, !dbg !91, !tbaa !6
  %s.ptr59 = inttoptr i64 %next58 to ptr, !dbg !91
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 6, !dbg !91
  store i64 %fields57, ptr %field60, align 8, !dbg !91
  %next61 = load i64, ptr %next, align 8, !dbg !92, !tbaa !6
  ret i64 %next61, !dbg !92
}

define i64 @svd_peripheral_add_interrupt(i64 %0, i64 %1) !dbg !93 {
entry:
  %p = alloca i64, align 8, !dbg !92
  store i64 %0, ptr %p, align 8, !dbg !92
  %irq = alloca i64, align 8, !dbg !92
  store i64 %1, ptr %irq, align 8, !dbg !92
  %next = alloca i64, align 8, !dbg !97
  %p1 = load i64, ptr %p, align 8, !dbg !97, !tbaa !6
  store i64 %p1, ptr %next, align 8, !dbg !97, !tbaa !6
    #dbg_declare(ptr %next, !95, !DIExpression(), !98)
  %irqs = alloca i64, align 8, !dbg !99
  %next2 = load i64, ptr %next, align 8, !dbg !99, !tbaa !6
  %s.ptr = inttoptr i64 %next2 to ptr, !dbg !99
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !99
  %irqs3 = load i64, ptr %field, align 8, !dbg !99
  store i64 %irqs3, ptr %irqs, align 8, !dbg !99, !tbaa !6
    #dbg_declare(ptr %irqs, !96, !DIExpression(), !100)
  %irqs4 = load i64, ptr %irqs, align 8, !dbg !99, !tbaa !6
  %s.ptr5 = inttoptr i64 %irqs4 to ptr, !dbg !99
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !99
  %names = load i64, ptr %field6, align 8, !dbg !99
  %irq7 = load i64, ptr %irq, align 8, !dbg !99, !tbaa !6
  %s.ptr8 = inttoptr i64 %irq7 to ptr, !dbg !99
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !99
  %name = load i64, ptr %field9, align 8, !dbg !99
  %call = call i64 @List.push(i64 %names, i64 %name), !dbg !99
  %irqs10 = load i64, ptr %irqs, align 8, !dbg !99, !tbaa !6
  %s.ptr11 = inttoptr i64 %irqs10 to ptr, !dbg !99
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !99
  %values = load i64, ptr %field12, align 8, !dbg !99
  %irq13 = load i64, ptr %irq, align 8, !dbg !99, !tbaa !6
  %s.ptr14 = inttoptr i64 %irq13 to ptr, !dbg !99
  %field15 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 1, !dbg !99
  %value = load i64, ptr %field15, align 8, !dbg !99
  %call16 = call i64 @List.push(i64 %values, i64 %value), !dbg !99
  %irqs17 = load i64, ptr %irqs, align 8, !dbg !99, !tbaa !6
  %s.ptr18 = inttoptr i64 %irqs17 to ptr, !dbg !99
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 2, !dbg !99
  %descriptions = load i64, ptr %field19, align 8, !dbg !99
  %irq20 = load i64, ptr %irq, align 8, !dbg !99, !tbaa !6
  %s.ptr21 = inttoptr i64 %irq20 to ptr, !dbg !99
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !99
  %description = load i64, ptr %field22, align 8, !dbg !99
  %call23 = call i64 @List.push(i64 %descriptions, i64 %description), !dbg !99
  %irqs24 = load i64, ptr %irqs, align 8, !dbg !101, !tbaa !6
  %s.ptr25 = inttoptr i64 %irqs24 to ptr, !dbg !101
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 3, !dbg !101
  %count = load i64, ptr %field26, align 8, !dbg !101
  %add = add i64 %count, 1, !dbg !101
  %irqs27 = load i64, ptr %irqs, align 8, !dbg !101, !tbaa !6
  %s.ptr28 = inttoptr i64 %irqs27 to ptr, !dbg !101
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 3, !dbg !101
  store i64 %add, ptr %field29, align 8, !dbg !101
  %irqs30 = load i64, ptr %irqs, align 8, !dbg !102, !tbaa !6
  %next31 = load i64, ptr %next, align 8, !dbg !102, !tbaa !6
  %s.ptr32 = inttoptr i64 %next31 to ptr, !dbg !102
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 7, !dbg !102
  store i64 %irqs30, ptr %field33, align 8, !dbg !102
  %next34 = load i64, ptr %next, align 8, !dbg !103, !tbaa !6
  ret i64 %next34, !dbg !103
}

define i64 @svd_device_peripheral_count(i64 %0) !dbg !104 {
entry:
  %dev = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %dev, align 8, !dbg !103
  %dev1 = load i64, ptr %dev, align 8, !dbg !105, !tbaa !6
  %s.ptr = inttoptr i64 %dev1 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !105
  %peripherals = load i64, ptr %field, align 8, !dbg !105
  %s.ptr2 = inttoptr i64 %peripherals to ptr, !dbg !105
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 6, !dbg !105
  %count = load i64, ptr %field3, align 8, !dbg !105
  ret i64 %count, !dbg !105
}

define i64 @svd_device_name(i64 %0) !dbg !106 {
entry:
  %dev = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %dev, align 8, !dbg !105
  %dev1 = load i64, ptr %dev, align 8, !dbg !107, !tbaa !6
  %s.ptr = inttoptr i64 %dev1 to ptr, !dbg !107
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !107
  %name = load i64, ptr %field, align 8, !dbg !107
  ret i64 %name, !dbg !107
}

define i64 @svd_peripheral_register_count(i64 %0) !dbg !108 {
entry:
  %p = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %p, align 8, !dbg !107
  %p1 = load i64, ptr %p, align 8, !dbg !109, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !109
  %regs = load i64, ptr %field, align 8, !dbg !109
  %s.ptr2 = inttoptr i64 %regs to ptr, !dbg !109
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 4, !dbg !109
  %count = load i64, ptr %field3, align 8, !dbg !109
  ret i64 %count, !dbg !109
}

define i64 @svd_peripheral_field_count(i64 %0) !dbg !110 {
entry:
  %p = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %p, align 8, !dbg !109
  %p1 = load i64, ptr %p, align 8, !dbg !111, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !111
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !111
  %fields = load i64, ptr %field, align 8, !dbg !111
  %s.ptr2 = inttoptr i64 %fields to ptr, !dbg !111
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 7, !dbg !111
  %count = load i64, ptr %field3, align 8, !dbg !111
  ret i64 %count, !dbg !111
}

define i64 @svd_peripheral_interrupt_count(i64 %0) !dbg !112 {
entry:
  %p = alloca i64, align 8, !dbg !111
  store i64 %0, ptr %p, align 8, !dbg !111
  %p1 = load i64, ptr %p, align 8, !dbg !113, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !113
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7, !dbg !113
  %irqs = load i64, ptr %field, align 8, !dbg !113
  %s.ptr2 = inttoptr i64 %irqs to ptr, !dbg !113
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 3, !dbg !113
  %count = load i64, ptr %field3, align 8, !dbg !113
  ret i64 %count, !dbg !113
}

define i64 @svd_register_field_count(i64 %0) !dbg !114 {
entry:
  %reg = alloca i64, align 8, !dbg !113
  store i64 %0, ptr %reg, align 8, !dbg !113
  %reg1 = load i64, ptr %reg, align 8, !dbg !115, !tbaa !6
  %s.ptr = inttoptr i64 %reg1 to ptr, !dbg !115
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8, !dbg !115
  %field_count = load i64, ptr %field, align 8, !dbg !115
  ret i64 %field_count, !dbg !115
}

define i64 @svd_peripheral_register_name(i64 %0, i64 %1) !dbg !116 {
entry:
  %p = alloca i64, align 8, !dbg !115
  store i64 %0, ptr %p, align 8, !dbg !115
  %index = alloca i64, align 8, !dbg !115
  store i64 %1, ptr %index, align 8, !dbg !115
  %p1 = load i64, ptr %p, align 8, !dbg !117, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !117
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !117
  %regs = load i64, ptr %field, align 8, !dbg !117
  %s.ptr2 = inttoptr i64 %regs to ptr, !dbg !117
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !117
  %names = load i64, ptr %field3, align 8, !dbg !117
  %index4 = load i64, ptr %index, align 8, !dbg !117, !tbaa !6
  %idx = call i64 @List.__index(i64 %names, i64 %index4), !dbg !117
  ret i64 %idx, !dbg !117
}

declare i64 @List.__index(i64, i64)

define i64 @svd_peripheral_register_offset(i64 %0, i64 %1) !dbg !118 {
entry:
  %p = alloca i64, align 8, !dbg !117
  store i64 %0, ptr %p, align 8, !dbg !117
  %index = alloca i64, align 8, !dbg !117
  store i64 %1, ptr %index, align 8, !dbg !117
  %p1 = load i64, ptr %p, align 8, !dbg !119, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !119
  %regs = load i64, ptr %field, align 8, !dbg !119
  %s.ptr2 = inttoptr i64 %regs to ptr, !dbg !119
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !119
  %offsets = load i64, ptr %field3, align 8, !dbg !119
  %index4 = load i64, ptr %index, align 8, !dbg !119, !tbaa !6
  %idx = call i64 @List.__index(i64 %offsets, i64 %index4), !dbg !119
  ret i64 %idx, !dbg !119
}

define i64 @svd_peripheral_register_size(i64 %0, i64 %1) !dbg !120 {
entry:
  %p = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %p, align 8, !dbg !119
  %index = alloca i64, align 8, !dbg !119
  store i64 %1, ptr %index, align 8, !dbg !119
  %p1 = load i64, ptr %p, align 8, !dbg !121, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !121
  %regs = load i64, ptr %field, align 8, !dbg !121
  %s.ptr2 = inttoptr i64 %regs to ptr, !dbg !121
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 2, !dbg !121
  %sizes = load i64, ptr %field3, align 8, !dbg !121
  %index4 = load i64, ptr %index, align 8, !dbg !121, !tbaa !6
  %idx = call i64 @List.__index(i64 %sizes, i64 %index4), !dbg !121
  ret i64 %idx, !dbg !121
}

define i64 @svd_peripheral_register_access(i64 %0, i64 %1) !dbg !122 {
entry:
  %p = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %p, align 8, !dbg !121
  %index = alloca i64, align 8, !dbg !121
  store i64 %1, ptr %index, align 8, !dbg !121
  %p1 = load i64, ptr %p, align 8, !dbg !123, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !123
  %regs = load i64, ptr %field, align 8, !dbg !123
  %s.ptr2 = inttoptr i64 %regs to ptr, !dbg !123
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 3, !dbg !123
  %access_codes = load i64, ptr %field3, align 8, !dbg !123
  %index4 = load i64, ptr %index, align 8, !dbg !123, !tbaa !6
  %idx = call i64 @List.__index(i64 %access_codes, i64 %index4), !dbg !123
  ret i64 %idx, !dbg !123
}

define i64 @svd_peripheral_field_reg_index(i64 %0, i64 %1) !dbg !124 {
entry:
  %p = alloca i64, align 8, !dbg !123
  store i64 %0, ptr %p, align 8, !dbg !123
  %index = alloca i64, align 8, !dbg !123
  store i64 %1, ptr %index, align 8, !dbg !123
  %p1 = load i64, ptr %p, align 8, !dbg !125, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !125
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !125
  %fields = load i64, ptr %field, align 8, !dbg !125
  %s.ptr2 = inttoptr i64 %fields to ptr, !dbg !125
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 0, !dbg !125
  %reg_indices = load i64, ptr %field3, align 8, !dbg !125
  %index4 = load i64, ptr %index, align 8, !dbg !125, !tbaa !6
  %idx = call i64 @List.__index(i64 %reg_indices, i64 %index4), !dbg !125
  ret i64 %idx, !dbg !125
}

define i64 @svd_peripheral_field_name(i64 %0, i64 %1) !dbg !126 {
entry:
  %p = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %p, align 8, !dbg !125
  %index = alloca i64, align 8, !dbg !125
  store i64 %1, ptr %index, align 8, !dbg !125
  %p1 = load i64, ptr %p, align 8, !dbg !127, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !127
  %fields = load i64, ptr %field, align 8, !dbg !127
  %s.ptr2 = inttoptr i64 %fields to ptr, !dbg !127
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 1, !dbg !127
  %names = load i64, ptr %field3, align 8, !dbg !127
  %index4 = load i64, ptr %index, align 8, !dbg !127, !tbaa !6
  %idx = call i64 @List.__index(i64 %names, i64 %index4), !dbg !127
  ret i64 %idx, !dbg !127
}

define i64 @svd_peripheral_field_bit_offset(i64 %0, i64 %1) !dbg !128 {
entry:
  %p = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %p, align 8, !dbg !127
  %index = alloca i64, align 8, !dbg !127
  store i64 %1, ptr %index, align 8, !dbg !127
  %p1 = load i64, ptr %p, align 8, !dbg !129, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !129
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !129
  %fields = load i64, ptr %field, align 8, !dbg !129
  %s.ptr2 = inttoptr i64 %fields to ptr, !dbg !129
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 2, !dbg !129
  %bit_offsets = load i64, ptr %field3, align 8, !dbg !129
  %index4 = load i64, ptr %index, align 8, !dbg !129, !tbaa !6
  %idx = call i64 @List.__index(i64 %bit_offsets, i64 %index4), !dbg !129
  ret i64 %idx, !dbg !129
}

define i64 @svd_peripheral_field_bit_width(i64 %0, i64 %1) !dbg !130 {
entry:
  %p = alloca i64, align 8, !dbg !129
  store i64 %0, ptr %p, align 8, !dbg !129
  %index = alloca i64, align 8, !dbg !129
  store i64 %1, ptr %index, align 8, !dbg !129
  %p1 = load i64, ptr %p, align 8, !dbg !131, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !131
  %fields = load i64, ptr %field, align 8, !dbg !131
  %s.ptr2 = inttoptr i64 %fields to ptr, !dbg !131
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 3, !dbg !131
  %bit_widths = load i64, ptr %field3, align 8, !dbg !131
  %index4 = load i64, ptr %index, align 8, !dbg !131, !tbaa !6
  %idx = call i64 @List.__index(i64 %bit_widths, i64 %index4), !dbg !131
  ret i64 %idx, !dbg !131
}

define i64 @svd_peripheral_field_access(i64 %0, i64 %1) !dbg !67 {
entry:
  %p = alloca i64, align 8, !dbg !131
  store i64 %0, ptr %p, align 8, !dbg !131
  %index = alloca i64, align 8, !dbg !131
  store i64 %1, ptr %index, align 8, !dbg !131
  %p1 = load i64, ptr %p, align 8, !dbg !66, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !66
  %fields = load i64, ptr %field, align 8, !dbg !66
  %s.ptr2 = inttoptr i64 %fields to ptr, !dbg !66
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr2, i32 0, i32 4, !dbg !66
  %access_codes = load i64, ptr %field3, align 8, !dbg !66
  %index4 = load i64, ptr %index, align 8, !dbg !66, !tbaa !6
  %idx = call i64 @List.__index(i64 %access_codes, i64 %index4), !dbg !66
  ret i64 %idx, !dbg !66
}

define i64 @svd_register_access_name(i64 %0) !dbg !132 {
entry:
  %access = alloca i64, align 8, !dbg !78
  store i64 %0, ptr %access, align 8, !dbg !78
  %access1 = load i64, ptr %access, align 8, !dbg !78, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !78
  store i64 0, ptr %match.res, align 8, !dbg !78
  %tag = and i64 %access1, 255, !dbg !78
  %match.cmp = icmp eq i64 %tag, 0, !dbg !78
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !78

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !133
  ret i64 %match.val, !dbg !133

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !134

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !134
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !134

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !135

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !135
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !135

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !133
}

define i64 @svd_modified_write_name(i64 %0) !dbg !136 {
entry:
  %mode = alloca i64, align 8, !dbg !133
  store i64 %0, ptr %mode, align 8, !dbg !133
  %mode1 = load i64, ptr %mode, align 8, !dbg !133, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !133
  store i64 0, ptr %match.res, align 8, !dbg !133
  %tag = and i64 %mode1, 255, !dbg !133
  %match.cmp = icmp eq i64 %tag, 0, !dbg !133
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !133

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !137
  ret i64 %match.val, !dbg !137

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !138

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !138
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !138

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !139

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !139
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !139

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !140

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !140
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !140

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !141

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !141
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !141

match.arm11:                                      ; preds = %match.next10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !137
}

define i64 @svd_read_action_name(i64 %0) !dbg !142 {
entry:
  %action = alloca i64, align 8, !dbg !137
  store i64 %0, ptr %action, align 8, !dbg !137
  %action1 = load i64, ptr %action, align 8, !dbg !137, !tbaa !6
  %match.res = alloca i64, align 8, !dbg !137
  store i64 0, ptr %match.res, align 8, !dbg !137
  %tag = and i64 %action1, 255, !dbg !137
  %match.cmp = icmp eq i64 %tag, 0, !dbg !137
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !137

match.end:                                        ; preds = %match.next7
  %match.val = load i64, ptr %match.res, align 8, !dbg !143
  ret i64 %match.val, !dbg !143

match.arm:                                        ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !144

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !144
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !144

match.arm2:                                       ; preds = %match.next
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !145

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !145
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !145

match.arm5:                                       ; preds = %match.next4
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !146

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !146
  br i1 %match.cmp9, label %match.arm8, label %match.end, !dbg !146

match.arm8:                                       ; preds = %match.next7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !143
}

define i64 @svd_field_mask(i64 %0) !dbg !147 {
entry:
  %bit_width = alloca i64, align 8, !dbg !143
  store i64 %0, ptr %bit_width, align 8, !dbg !143
  %bit_width1 = load i64, ptr %bit_width, align 8, !dbg !143, !tbaa !6
  %le = icmp sle i64 %bit_width1, 0, !dbg !143
  %le.i64 = zext i1 %le to i64, !dbg !143
  %cond = trunc i64 %le.i64 to i1, !dbg !143
  br i1 %cond, label %then, label %else, !dbg !143

then:                                             ; preds = %entry
  ret i64 0, !dbg !148

else:                                             ; preds = %entry
  br label %merge, !dbg !148

merge:                                            ; preds = %else
  %bit_width2 = load i64, ptr %bit_width, align 8, !dbg !148, !tbaa !6
  %ge = icmp sge i64 %bit_width2, 64, !dbg !148
  %ge.i64 = zext i1 %ge to i64, !dbg !148
  %cond3 = trunc i64 %ge.i64 to i1, !dbg !148
  br i1 %cond3, label %then4, label %else5, !dbg !148

then4:                                            ; preds = %merge
  ret i64 -1, !dbg !149

else5:                                            ; preds = %merge
  br label %merge6, !dbg !149

merge6:                                           ; preds = %else5
  %bit_width7 = load i64, ptr %bit_width, align 8, !dbg !149, !tbaa !6
  %eq = icmp eq i64 %bit_width7, 63, !dbg !149
  %eq.i64 = zext i1 %eq to i64, !dbg !149
  %cond8 = trunc i64 %eq.i64 to i1, !dbg !149
  br i1 %cond8, label %then9, label %else10, !dbg !149

then9:                                            ; preds = %merge6
  ret i64 9223372036854775807, !dbg !150

else10:                                           ; preds = %merge6
  br label %merge11, !dbg !150

merge11:                                          ; preds = %else10
  %bit_width12 = load i64, ptr %bit_width, align 8, !dbg !151, !tbaa !6
  %shl = shl i64 1, %bit_width12, !dbg !151
  %sub = sub i64 %shl, 1, !dbg !151
  ret i64 %sub, !dbg !151
}

define i64 @svd_field_shifted_mask(i64 %0, i64 %1) !dbg !152 {
entry:
  %bit_offset = alloca i64, align 8, !dbg !151
  store i64 %0, ptr %bit_offset, align 8, !dbg !151
  %bit_width = alloca i64, align 8, !dbg !151
  store i64 %1, ptr %bit_width, align 8, !dbg !151
  %bit_width1 = load i64, ptr %bit_width, align 8, !dbg !153, !tbaa !6
  %call = call i64 @svd_field_mask(i64 %bit_width1), !dbg !153
  %bit_offset2 = load i64, ptr %bit_offset, align 8, !dbg !153, !tbaa !6
  %shl = shl i64 %call, %bit_offset2, !dbg !153
  ret i64 %shl, !dbg !153
}

define i64 @svd_bit_range_text(i64 %0, i64 %1) !dbg !154 {
entry:
  %bit_offset = alloca i64, align 8, !dbg !153
  store i64 %0, ptr %bit_offset, align 8, !dbg !153
  %bit_width = alloca i64, align 8, !dbg !153
  store i64 %1, ptr %bit_width, align 8, !dbg !153
  %bit_offset1 = load i64, ptr %bit_offset, align 8, !dbg !159, !tbaa !6
  %call = call i64 @__vela_i64_to_string(i64 %bit_offset1), !dbg !159
  %start = alloca i64, align 8, !dbg !159
  store i64 %call, ptr %start, align 8, !dbg !159
    #dbg_declare(ptr %start, !156, !DIExpression(), !160)
  %bit_offset2 = load i64, ptr %bit_offset, align 8, !dbg !161, !tbaa !6
  %bit_width3 = load i64, ptr %bit_width, align 8, !dbg !161, !tbaa !6
  %add = add i64 %bit_offset2, %bit_width3, !dbg !161
  %sub = sub i64 %add, 1, !dbg !161
  %call4 = call i64 @__vela_i64_to_string(i64 %sub), !dbg !161
  %end = alloca i64, align 8, !dbg !161
  store i64 %call4, ptr %end, align 8, !dbg !161
    #dbg_declare(ptr %end, !157, !DIExpression(), !162)
  %call5 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %call4), !dbg !163
  %call6 = call i64 @__vela_string_concat(i64 %call, i64 %call5), !dbg !163
  %inner = alloca i64, align 8, !dbg !163
  store i64 %call6, ptr %inner, align 8, !dbg !163
    #dbg_declare(ptr %inner, !158, !DIExpression(), !164)
  %call7 = call i64 @__vela_string_concat(i64 %call6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !165
  %call8 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %call7), !dbg !165
  ret i64 %call8, !dbg !165
}

define i64 @svd_field_bit_range(i64 %0) !dbg !166 {
entry:
  %fld = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %fld, align 8, !dbg !165
  %fld1 = load i64, ptr %fld, align 8, !dbg !167, !tbaa !6
  %s.ptr = inttoptr i64 %fld1 to ptr, !dbg !167
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !167
  %bit_offset = load i64, ptr %field, align 8, !dbg !167
  %fld2 = load i64, ptr %fld, align 8, !dbg !167, !tbaa !6
  %s.ptr3 = inttoptr i64 %fld2 to ptr, !dbg !167
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !167
  %bit_width = load i64, ptr %field4, align 8, !dbg !167
  %call = call i64 @svd_bit_range_text(i64 %bit_offset, i64 %bit_width), !dbg !167
  ret i64 %call, !dbg !167
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/svd/svd_types.vl", directory: ".")
!2 = distinct !DISubprogram(name: "svd_device_new", linkageName: "svd_device_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 126, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "svd_peripheral_new", linkageName: "svd_peripheral_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 146, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "svd_register_new", linkageName: "svd_register_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 185, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "svd_register_with_field_count", linkageName: "svd_register_with_field_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16}
!16 = !DILocalVariable(name: "next", scope: !14, file: !1, line: 189, type: !17)
!17 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!18 = !DILocation(line: 189, column: 5, scope: !14)
!19 = !DILocation(line: 189, scope: !14)
!20 = !DILocation(line: 190, column: 22, scope: !14)
!21 = !DILocation(line: 191, column: 5, scope: !14)
!22 = distinct !DISubprogram(name: "svd_field_new", linkageName: "svd_field_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 195, column: 5, scope: !22)
!24 = distinct !DISubprogram(name: "svd_field_with_enum_count", linkageName: "svd_field_with_enum_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26}
!26 = !DILocalVariable(name: "next", scope: !24, file: !1, line: 199, type: !17)
!27 = !DILocation(line: 199, column: 5, scope: !24)
!28 = !DILocation(line: 199, scope: !24)
!29 = !DILocation(line: 200, column: 27, scope: !24)
!30 = !DILocation(line: 201, column: 5, scope: !24)
!31 = distinct !DISubprogram(name: "svd_interrupt_new", linkageName: "svd_interrupt_new", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 205, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "svd_device_add_peripheral", linkageName: "svd_device_add_peripheral", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !34)
!34 = !{!35, !36, !37, !38}
!35 = !DILocalVariable(name: "next", scope: !33, file: !1, line: 209, type: !17)
!36 = !DILocalVariable(name: "periphs", scope: !33, file: !1, line: 210, type: !17)
!37 = !DILocalVariable(name: "reg_count", scope: !33, file: !1, line: 211, type: !17)
!38 = !DILocalVariable(name: "irq_count", scope: !33, file: !1, line: 212, type: !17)
!39 = !DILocation(line: 209, column: 5, scope: !33)
!40 = !DILocation(line: 209, scope: !33)
!41 = !DILocation(line: 210, column: 5, scope: !33)
!42 = !DILocation(line: 210, scope: !33)
!43 = !DILocation(line: 211, column: 5, scope: !33)
!44 = !DILocation(line: 211, scope: !33)
!45 = !DILocation(line: 212, column: 5, scope: !33)
!46 = !DILocation(line: 212, scope: !33)
!47 = !DILocation(line: 219, column: 19, scope: !33)
!48 = !DILocation(line: 220, column: 22, scope: !33)
!49 = !DILocation(line: 221, column: 5, scope: !33)
!50 = distinct !DISubprogram(name: "svd_peripheral_add_register", linkageName: "svd_peripheral_add_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52, !53, !54}
!52 = !DILocalVariable(name: "next", scope: !50, file: !1, line: 225, type: !17)
!53 = !DILocalVariable(name: "regs", scope: !50, file: !1, line: 226, type: !17)
!54 = !DILocalVariable(name: "meta", scope: !50, file: !1, line: 234, type: !17)
!55 = !DILocation(line: 225, column: 5, scope: !50)
!56 = !DILocation(line: 225, scope: !50)
!57 = !DILocation(line: 226, column: 5, scope: !50)
!58 = !DILocation(line: 226, scope: !50)
!59 = !DILocation(line: 231, column: 16, scope: !50)
!60 = !DILocation(line: 232, column: 15, scope: !50)
!61 = !DILocation(line: 234, column: 5, scope: !50)
!62 = !DILocation(line: 234, scope: !50)
!63 = !DILocation(line: 240, column: 19, scope: !50)
!64 = !DILocation(line: 241, column: 5, scope: !50)
!65 = distinct !DISubprogram(name: "svd_register_access_code", linkageName: "svd_register_access_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 284, column: 73, scope: !67)
!67 = distinct !DISubprogram(name: "svd_peripheral_field_access", linkageName: "svd_peripheral_field_access", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 291, column: 39, scope: !65)
!69 = !DILocation(line: 289, column: 38, scope: !65)
!70 = !DILocation(line: 290, column: 39, scope: !65)
!71 = distinct !DISubprogram(name: "svd_modified_write_code", linkageName: "svd_modified_write_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!72 = !DILocation(line: 301, column: 40, scope: !71)
!73 = !DILocation(line: 297, column: 35, scope: !71)
!74 = !DILocation(line: 298, column: 39, scope: !71)
!75 = !DILocation(line: 299, column: 37, scope: !71)
!76 = !DILocation(line: 300, column: 40, scope: !71)
!77 = distinct !DISubprogram(name: "svd_read_action_code", linkageName: "svd_read_action_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!78 = !DILocation(line: 310, column: 32, scope: !77)
!79 = !DILocation(line: 307, column: 32, scope: !77)
!80 = !DILocation(line: 308, column: 31, scope: !77)
!81 = !DILocation(line: 309, column: 29, scope: !77)
!82 = distinct !DISubprogram(name: "svd_peripheral_add_field", linkageName: "svd_peripheral_add_field", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85}
!84 = !DILocalVariable(name: "next", scope: !82, file: !1, line: 245, type: !17)
!85 = !DILocalVariable(name: "fields", scope: !82, file: !1, line: 246, type: !17)
!86 = !DILocation(line: 245, column: 5, scope: !82)
!87 = !DILocation(line: 245, scope: !82)
!88 = !DILocation(line: 246, column: 5, scope: !82)
!89 = !DILocation(line: 246, scope: !82)
!90 = !DILocation(line: 254, column: 18, scope: !82)
!91 = !DILocation(line: 255, column: 17, scope: !82)
!92 = !DILocation(line: 256, column: 5, scope: !82)
!93 = distinct !DISubprogram(name: "svd_peripheral_add_interrupt", linkageName: "svd_peripheral_add_interrupt", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !94)
!94 = !{!95, !96}
!95 = !DILocalVariable(name: "next", scope: !93, file: !1, line: 260, type: !17)
!96 = !DILocalVariable(name: "irqs", scope: !93, file: !1, line: 261, type: !17)
!97 = !DILocation(line: 260, column: 5, scope: !93)
!98 = !DILocation(line: 260, scope: !93)
!99 = !DILocation(line: 261, column: 5, scope: !93)
!100 = !DILocation(line: 261, scope: !93)
!101 = !DILocation(line: 265, column: 16, scope: !93)
!102 = !DILocation(line: 266, column: 15, scope: !93)
!103 = !DILocation(line: 267, column: 5, scope: !93)
!104 = distinct !DISubprogram(name: "svd_device_peripheral_count", linkageName: "svd_device_peripheral_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 270, column: 59, scope: !104)
!106 = distinct !DISubprogram(name: "svd_device_name", linkageName: "svd_device_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!107 = !DILocation(line: 271, column: 50, scope: !106)
!108 = distinct !DISubprogram(name: "svd_peripheral_register_count", linkageName: "svd_peripheral_register_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 272, column: 63, scope: !108)
!110 = distinct !DISubprogram(name: "svd_peripheral_field_count", linkageName: "svd_peripheral_field_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!111 = !DILocation(line: 273, column: 60, scope: !110)
!112 = distinct !DISubprogram(name: "svd_peripheral_interrupt_count", linkageName: "svd_peripheral_interrupt_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!113 = !DILocation(line: 274, column: 64, scope: !112)
!114 = distinct !DISubprogram(name: "svd_register_field_count", linkageName: "svd_register_field_count", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 275, column: 58, scope: !114)
!116 = distinct !DISubprogram(name: "svd_peripheral_register_name", linkageName: "svd_peripheral_register_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!117 = !DILocation(line: 276, column: 77, scope: !116)
!118 = distinct !DISubprogram(name: "svd_peripheral_register_offset", linkageName: "svd_peripheral_register_offset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!119 = !DILocation(line: 277, column: 76, scope: !118)
!120 = distinct !DISubprogram(name: "svd_peripheral_register_size", linkageName: "svd_peripheral_register_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!121 = !DILocation(line: 278, column: 74, scope: !120)
!122 = distinct !DISubprogram(name: "svd_peripheral_register_access", linkageName: "svd_peripheral_register_access", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!123 = !DILocation(line: 279, column: 76, scope: !122)
!124 = distinct !DISubprogram(name: "svd_peripheral_field_reg_index", linkageName: "svd_peripheral_field_reg_index", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!125 = !DILocation(line: 280, column: 76, scope: !124)
!126 = distinct !DISubprogram(name: "svd_peripheral_field_name", linkageName: "svd_peripheral_field_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!127 = !DILocation(line: 281, column: 74, scope: !126)
!128 = distinct !DISubprogram(name: "svd_peripheral_field_bit_offset", linkageName: "svd_peripheral_field_bit_offset", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!129 = !DILocation(line: 282, column: 77, scope: !128)
!130 = distinct !DISubprogram(name: "svd_peripheral_field_bit_width", linkageName: "svd_peripheral_field_bit_width", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!131 = !DILocation(line: 283, column: 76, scope: !130)
!132 = distinct !DISubprogram(name: "svd_register_access_name", linkageName: "svd_register_access_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!133 = !DILocation(line: 318, column: 39, scope: !132)
!134 = !DILocation(line: 316, column: 38, scope: !132)
!135 = !DILocation(line: 317, column: 39, scope: !132)
!136 = distinct !DISubprogram(name: "svd_modified_write_name", linkageName: "svd_modified_write_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!137 = !DILocation(line: 328, column: 40, scope: !136)
!138 = !DILocation(line: 324, column: 35, scope: !136)
!139 = !DILocation(line: 325, column: 39, scope: !136)
!140 = !DILocation(line: 326, column: 37, scope: !136)
!141 = !DILocation(line: 327, column: 40, scope: !136)
!142 = distinct !DISubprogram(name: "svd_read_action_name", linkageName: "svd_read_action_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 337, column: 32, scope: !142)
!144 = !DILocation(line: 334, column: 32, scope: !142)
!145 = !DILocation(line: 335, column: 31, scope: !142)
!146 = !DILocation(line: 336, column: 29, scope: !142)
!147 = distinct !DISubprogram(name: "svd_field_mask", linkageName: "svd_field_mask", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!148 = !DILocation(line: 342, column: 25, scope: !147)
!149 = !DILocation(line: 343, column: 26, scope: !147)
!150 = !DILocation(line: 345, column: 26, scope: !147)
!151 = !DILocation(line: 346, column: 5, scope: !147)
!152 = distinct !DISubprogram(name: "svd_field_shifted_mask", linkageName: "svd_field_shifted_mask", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!153 = !DILocation(line: 350, column: 5, scope: !152)
!154 = distinct !DISubprogram(name: "svd_bit_range_text", linkageName: "svd_bit_range_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !155)
!155 = !{!156, !157, !158}
!156 = !DILocalVariable(name: "start", scope: !154, file: !1, line: 354, type: !17)
!157 = !DILocalVariable(name: "end", scope: !154, file: !1, line: 355, type: !17)
!158 = !DILocalVariable(name: "inner", scope: !154, file: !1, line: 356, type: !17)
!159 = !DILocation(line: 354, column: 5, scope: !154)
!160 = !DILocation(line: 354, scope: !154)
!161 = !DILocation(line: 355, column: 5, scope: !154)
!162 = !DILocation(line: 355, scope: !154)
!163 = !DILocation(line: 356, column: 5, scope: !154)
!164 = !DILocation(line: 356, scope: !154)
!165 = !DILocation(line: 357, column: 5, scope: !154)
!166 = distinct !DISubprogram(name: "svd_field_bit_range", linkageName: "svd_field_bit_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!167 = !DILocation(line: 361, column: 5, scope: !166)

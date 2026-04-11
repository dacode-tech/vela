; ModuleID = 'bootstrap/stage2/src/codegen/target/avr.vl'
source_filename = "bootstrap/stage2/src/codegen/target/avr.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"avr-atmel-none\00" }>
@.vstr.1 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"atmega328p\00" }>
@.vstr.2 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"atmega2560\00" }>
@.vstr.3 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"atmega32u4\00" }>
@.vstr.4 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"attiny85\00" }>
@.vstr.5 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"attiny13a\00" }>
@.vstr.6 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"atmega4809\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.8 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"Y\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.10 = internal constant <{ i64, [57 x i8] }> <{ i64 56, [57 x i8] c"e-P1-p:16:8-i8:8-i16:8-i32:8-i64:8-f32:8-f64:8-n8:16-a:8\00" }>
@.vstr.11 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"code size exceeds ATmega328P flash (32KB)\00" }>
@.vstr.12 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"code size exceeds ATmega2560 flash (256KB)\00" }>
@.vstr.13 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"code size exceeds ATmega32U4 flash (32KB)\00" }>
@.vstr.14 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"code size exceeds ATtiny85 flash (8KB)\00" }>
@.vstr.15 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"code size exceeds ATtiny13A flash (1KB)\00" }>
@.vstr.16 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"code size exceeds ATmega4809 flash (48KB)\00" }>
@.vstr.17 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.18 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"-mmcu=atmega328p\00" }>
@.vstr.19 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"-mmcu=atmega2560\00" }>
@.vstr.20 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"-mmcu=atmega32u4\00" }>
@.vstr.21 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"-mmcu=attiny85\00" }>
@.vstr.22 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"-mmcu=attiny13a\00" }>
@.vstr.23 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"-mmcu=atmega4809\00" }>
@.vstr.24 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"-nostdlib\00" }>
@.vstr.25 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"-Wl,--gc-sections\00" }>
@.vstr.26 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+avr5\00" }>
@.vstr.27 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"+mul\00" }>
@.vstr.28 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+movw\00" }>
@.vstr.29 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+lpmx\00" }>
@.vstr.30 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"+jmpcall\00" }>
@.vstr.31 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+avr6\00" }>
@.vstr.32 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"+mul\00" }>
@.vstr.33 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+movw\00" }>
@.vstr.34 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+lpmx\00" }>
@.vstr.35 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+elpm\00" }>
@.vstr.36 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"+jmpcall\00" }>
@.vstr.37 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+avr5\00" }>
@.vstr.38 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"+mul\00" }>
@.vstr.39 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+movw\00" }>
@.vstr.40 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+lpmx\00" }>
@.vstr.41 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"+jmpcall\00" }>
@.vstr.42 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"+avr25\00" }>
@.vstr.43 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+movw\00" }>
@.vstr.44 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+lpmx\00" }>
@.vstr.45 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+avr2\00" }>
@.vstr.46 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"+avrxmega3\00" }>
@.vstr.47 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"+mul\00" }>
@.vstr.48 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+movw\00" }>
@.vstr.49 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"+lpmx\00" }>
@.vstr.50 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"+jmpcall\00" }>
@.vstr.51 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"halt\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

define i64 @AvrMcu.ATmega328P() {
entry:
  ret i64 0
}

define i64 @AvrMcu.ATmega2560() {
entry:
  ret i64 1
}

define i64 @AvrMcu.ATmega32U4() {
entry:
  ret i64 2
}

define i64 @AvrMcu.ATtiny85() {
entry:
  ret i64 3
}

define i64 @AvrMcu.ATtiny13A() {
entry:
  ret i64 4
}

define i64 @AvrMcu.ATmega4809() {
entry:
  ret i64 5
}

define i64 @AvrTargetCaps.__field_get_pointer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @AvrTargetCaps.__field_set_pointer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_flash_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %flash_size = load i64, ptr %f.ptr, align 8
  ret i64 %flash_size
}

define i64 @AvrTargetCaps.__field_set_flash_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_sram_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %sram_size = load i64, ptr %f.ptr, align 8
  ret i64 %sram_size
}

define i64 @AvrTargetCaps.__field_set_sram_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_eeprom_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %eeprom_size = load i64, ptr %f.ptr, align 8
  ret i64 %eeprom_size
}

define i64 @AvrTargetCaps.__field_set_eeprom_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_has_multiply(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %has_multiply = load i64, ptr %f.ptr, align 8
  ret i64 %has_multiply
}

define i64 @AvrTargetCaps.__field_set_has_multiply(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_has_jmp_call(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %has_jmp_call = load i64, ptr %f.ptr, align 8
  ret i64 %has_jmp_call
}

define i64 @AvrTargetCaps.__field_set_has_jmp_call(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_has_movw(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %has_movw = load i64, ptr %f.ptr, align 8
  ret i64 %has_movw
}

define i64 @AvrTargetCaps.__field_set_has_movw(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_has_lpm_x(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %has_lpm_x = load i64, ptr %f.ptr, align 8
  ret i64 %has_lpm_x
}

define i64 @AvrTargetCaps.__field_set_has_lpm_x(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_has_elpm(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %has_elpm = load i64, ptr %f.ptr, align 8
  ret i64 %has_elpm
}

define i64 @AvrTargetCaps.__field_set_has_elpm(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_num_io_registers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %num_io_registers = load i64, ptr %f.ptr, align 8
  ret i64 %num_io_registers
}

define i64 @AvrTargetCaps.__field_set_num_io_registers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_num_gp_registers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %num_gp_registers = load i64, ptr %f.ptr, align 8
  ret i64 %num_gp_registers
}

define i64 @AvrTargetCaps.__field_set_num_gp_registers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_interrupt_vectors(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %interrupt_vectors = load i64, ptr %f.ptr, align 8
  ret i64 %interrupt_vectors
}

define i64 @AvrTargetCaps.__field_set_interrupt_vectors(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_clock_mhz(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %clock_mhz = load i64, ptr %f.ptr, align 8
  ret i64 %clock_mhz
}

define i64 @AvrTargetCaps.__field_set_clock_mhz(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_pointer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @AvrAbiInfo.__field_set_pointer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_stack_grows_down(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %stack_grows_down = load i64, ptr %f.ptr, align 8
  ret i64 %stack_grows_down
}

define i64 @AvrAbiInfo.__field_set_stack_grows_down(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_call_arg_regs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %call_arg_regs = load i64, ptr %f.ptr, align 8
  ret i64 %call_arg_regs
}

define i64 @AvrAbiInfo.__field_set_call_arg_regs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_return_reg_pairs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %return_reg_pairs = load i64, ptr %f.ptr, align 8
  ret i64 %return_reg_pairs
}

define i64 @AvrAbiInfo.__field_set_return_reg_pairs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_callee_saved_start(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %callee_saved_start = load i64, ptr %f.ptr, align 8
  ret i64 %callee_saved_start
}

define i64 @AvrAbiInfo.__field_set_callee_saved_start(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_callee_saved_end(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %callee_saved_end = load i64, ptr %f.ptr, align 8
  ret i64 %callee_saved_end
}

define i64 @AvrAbiInfo.__field_set_callee_saved_end(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_frame_pointer_reg(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %frame_pointer_reg = load i64, ptr %f.ptr, align 8
  ret i64 %frame_pointer_reg
}

define i64 @AvrAbiInfo.__field_set_frame_pointer_reg(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_frame_pointer_callee_saved(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %frame_pointer_callee_saved = load i64, ptr %f.ptr, align 8
  ret i64 %frame_pointer_callee_saved
}

define i64 @AvrAbiInfo.__field_set_frame_pointer_callee_saved(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_stack_pointer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %stack_pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %stack_pointer_size
}

define i64 @AvrAbiInfo.__field_set_stack_pointer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_endianness(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %endianness = load i64, ptr %f.ptr, align 8
  ret i64 %endianness
}

define i64 @AvrDataLayout.__field_set_endianness(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_pointer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @AvrDataLayout.__field_set_pointer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_pointer_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pointer_align = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_align
}

define i64 @AvrDataLayout.__field_set_pointer_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_i8_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %i8_align = load i64, ptr %f.ptr, align 8
  ret i64 %i8_align
}

define i64 @AvrDataLayout.__field_set_i8_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_i16_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %i16_align = load i64, ptr %f.ptr, align 8
  ret i64 %i16_align
}

define i64 @AvrDataLayout.__field_set_i16_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_i32_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %i32_align = load i64, ptr %f.ptr, align 8
  ret i64 %i32_align
}

define i64 @AvrDataLayout.__field_set_i32_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_f32_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %f32_align = load i64, ptr %f.ptr, align 8
  ret i64 %f32_align
}

define i64 @AvrDataLayout.__field_set_f32_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_stack_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %stack_align = load i64, ptr %f.ptr, align 8
  ret i64 %stack_align
}

define i64 @AvrDataLayout.__field_set_stack_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_llvm_data_layout(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %llvm_data_layout = load i64, ptr %f.ptr, align 8
  ret i64 %llvm_data_layout
}

define i64 @AvrDataLayout.__field_set_llvm_data_layout(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_flash_start(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %flash_start = load i64, ptr %f.ptr, align 8
  ret i64 %flash_start
}

define i64 @AvrMemoryMap.__field_set_flash_start(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_flash_end(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %flash_end = load i64, ptr %f.ptr, align 8
  ret i64 %flash_end
}

define i64 @AvrMemoryMap.__field_set_flash_end(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_sram_start(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %sram_start = load i64, ptr %f.ptr, align 8
  ret i64 %sram_start
}

define i64 @AvrMemoryMap.__field_set_sram_start(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_sram_end(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %sram_end = load i64, ptr %f.ptr, align 8
  ret i64 %sram_end
}

define i64 @AvrMemoryMap.__field_set_sram_end(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_io_start(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %io_start = load i64, ptr %f.ptr, align 8
  ret i64 %io_start
}

define i64 @AvrMemoryMap.__field_set_io_start(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_io_end(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %io_end = load i64, ptr %f.ptr, align 8
  ret i64 %io_end
}

define i64 @AvrMemoryMap.__field_set_io_end(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_eeprom_start(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %eeprom_start = load i64, ptr %f.ptr, align 8
  ret i64 %eeprom_start
}

define i64 @AvrMemoryMap.__field_set_eeprom_start(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_eeprom_end(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %eeprom_end = load i64, ptr %f.ptr, align 8
  ret i64 %eeprom_end
}

define i64 @AvrMemoryMap.__field_set_eeprom_end(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @avr_mcu_id(i64 %0) !dbg !2 {
entry:
  %mcu = alloca i64, align 8
  store i64 %0, ptr %mcu, align 8
  %mcu1 = load i64, ptr %mcu, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %mcu1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret i64 99, !dbg !6

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !7

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !7
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !7

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !8

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !8
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !8

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !9

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !9
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !9

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !10

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !10
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !10

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !11

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !11
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !11

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !5
}

define ptr @avr_triple(i64 %0) !dbg !12 {
entry:
  %mcu = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %mcu, align 8, !dbg !6
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !13
}

define ptr @avr_mcu_name(i64 %0) !dbg !14 {
entry:
  %mcu = alloca i64, align 8, !dbg !13
  store i64 %0, ptr %mcu, align 8, !dbg !13
  %mcu1 = load i64, ptr %mcu, align 8, !dbg !18
  %a.ptr = inttoptr i64 %mcu1 to ptr, !dbg !18
  %call = call i64 @avr_mcu_id(ptr %a.ptr), !dbg !18
  %mid = alloca i64, align 8, !dbg !18
  store i64 %call, ptr %mid, align 8, !dbg !18
    #dbg_declare(ptr %mid, !16, !DIExpression(), !19)
  %eq = icmp eq i64 %call, 0, !dbg !18
  %eq.i64 = zext i1 %eq to i64, !dbg !18
  %cond = trunc i64 %eq.i64 to i1, !dbg !18
  br i1 %cond, label %then, label %else, !dbg !18

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !20

else:                                             ; preds = %entry
  br label %merge, !dbg !20

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !20
  %eq.i643 = zext i1 %eq2 to i64, !dbg !20
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !20
  br i1 %cond4, label %then5, label %else6, !dbg !20

then5:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !21

else6:                                            ; preds = %merge
  br label %merge7, !dbg !21

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !21
  %eq.i649 = zext i1 %eq8 to i64, !dbg !21
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !21
  br i1 %cond10, label %then11, label %else12, !dbg !21

then11:                                           ; preds = %merge7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !22

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !22

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !22
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !22
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !22
  br i1 %cond16, label %then17, label %else18, !dbg !22

then17:                                           ; preds = %merge13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !23

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !23

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !23
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !23
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !23
  br i1 %cond22, label %then23, label %else24, !dbg !23

then23:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !24

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !24

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %call, 5, !dbg !24
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !24
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !24
  br i1 %cond28, label %then29, label %else30, !dbg !24

then29:                                           ; preds = %merge25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !25

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !25

merge31:                                          ; preds = %else30
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !26
}

define internal ptr @make_mega328p_caps() !dbg !27 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !28
  store i64 16, ptr %field, align 8, !dbg !28
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !28
  store i64 32768, ptr %field1, align 8, !dbg !28
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !28
  store i64 2048, ptr %field2, align 8, !dbg !28
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !28
  store i64 1024, ptr %field3, align 8, !dbg !28
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !28
  store i64 1, ptr %field4, align 8, !dbg !28
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !28
  store i64 1, ptr %field5, align 8, !dbg !28
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !28
  store i64 1, ptr %field6, align 8, !dbg !28
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !28
  store i64 1, ptr %field7, align 8, !dbg !28
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !28
  store i64 0, ptr %field8, align 8, !dbg !28
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !28
  store i64 64, ptr %field9, align 8, !dbg !28
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !28
  store i64 32, ptr %field10, align 8, !dbg !28
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !28
  store i64 26, ptr %field11, align 8, !dbg !28
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !28
  store i64 16, ptr %field12, align 8, !dbg !28
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !28
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !28
  ret ptr %ret.ptr, !dbg !28
}

declare noalias ptr @malloc(i32)

define internal ptr @make_mega2560_caps() !dbg !29 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !30
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !30
  store i64 16, ptr %field, align 8, !dbg !30
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !30
  store i64 262144, ptr %field1, align 8, !dbg !30
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !30
  store i64 8192, ptr %field2, align 8, !dbg !30
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !30
  store i64 4096, ptr %field3, align 8, !dbg !30
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !30
  store i64 1, ptr %field4, align 8, !dbg !30
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !30
  store i64 1, ptr %field5, align 8, !dbg !30
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !30
  store i64 1, ptr %field6, align 8, !dbg !30
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !30
  store i64 1, ptr %field7, align 8, !dbg !30
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !30
  store i64 1, ptr %field8, align 8, !dbg !30
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !30
  store i64 64, ptr %field9, align 8, !dbg !30
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !30
  store i64 32, ptr %field10, align 8, !dbg !30
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !30
  store i64 57, ptr %field11, align 8, !dbg !30
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !30
  store i64 16, ptr %field12, align 8, !dbg !30
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !30
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !30
  ret ptr %ret.ptr, !dbg !30
}

define internal ptr @make_mega32u4_caps() !dbg !31 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 16, ptr %field, align 8, !dbg !32
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 32768, ptr %field1, align 8, !dbg !32
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !32
  store i64 2560, ptr %field2, align 8, !dbg !32
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !32
  store i64 1024, ptr %field3, align 8, !dbg !32
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !32
  store i64 1, ptr %field4, align 8, !dbg !32
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !32
  store i64 1, ptr %field5, align 8, !dbg !32
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !32
  store i64 1, ptr %field6, align 8, !dbg !32
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !32
  store i64 1, ptr %field7, align 8, !dbg !32
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !32
  store i64 0, ptr %field8, align 8, !dbg !32
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !32
  store i64 64, ptr %field9, align 8, !dbg !32
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !32
  store i64 32, ptr %field10, align 8, !dbg !32
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !32
  store i64 43, ptr %field11, align 8, !dbg !32
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !32
  store i64 16, ptr %field12, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !32
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !32
  ret ptr %ret.ptr, !dbg !32
}

define internal ptr @make_tiny85_caps() !dbg !33 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 16, ptr %field, align 8, !dbg !34
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 8192, ptr %field1, align 8, !dbg !34
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !34
  store i64 512, ptr %field2, align 8, !dbg !34
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !34
  store i64 512, ptr %field3, align 8, !dbg !34
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !34
  store i64 0, ptr %field4, align 8, !dbg !34
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !34
  store i64 0, ptr %field5, align 8, !dbg !34
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !34
  store i64 1, ptr %field6, align 8, !dbg !34
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !34
  store i64 1, ptr %field7, align 8, !dbg !34
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !34
  store i64 0, ptr %field8, align 8, !dbg !34
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !34
  store i64 64, ptr %field9, align 8, !dbg !34
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !34
  store i64 32, ptr %field10, align 8, !dbg !34
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !34
  store i64 15, ptr %field11, align 8, !dbg !34
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !34
  store i64 8, ptr %field12, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !34
  ret ptr %ret.ptr, !dbg !34
}

define internal ptr @make_tiny13a_caps() !dbg !35 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !36
  store i64 16, ptr %field, align 8, !dbg !36
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !36
  store i64 1024, ptr %field1, align 8, !dbg !36
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !36
  store i64 64, ptr %field2, align 8, !dbg !36
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !36
  store i64 64, ptr %field3, align 8, !dbg !36
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !36
  store i64 0, ptr %field4, align 8, !dbg !36
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !36
  store i64 0, ptr %field5, align 8, !dbg !36
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !36
  store i64 0, ptr %field6, align 8, !dbg !36
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !36
  store i64 0, ptr %field7, align 8, !dbg !36
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !36
  store i64 0, ptr %field8, align 8, !dbg !36
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !36
  store i64 64, ptr %field9, align 8, !dbg !36
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !36
  store i64 32, ptr %field10, align 8, !dbg !36
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !36
  store i64 10, ptr %field11, align 8, !dbg !36
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !36
  store i64 1, ptr %field12, align 8, !dbg !36
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !36
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !36
  ret ptr %ret.ptr, !dbg !36
}

define internal ptr @make_mega4809_caps() !dbg !37 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !38
  store i64 16, ptr %field, align 8, !dbg !38
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !38
  store i64 49152, ptr %field1, align 8, !dbg !38
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !38
  store i64 6144, ptr %field2, align 8, !dbg !38
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !38
  store i64 256, ptr %field3, align 8, !dbg !38
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !38
  store i64 1, ptr %field4, align 8, !dbg !38
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !38
  store i64 1, ptr %field5, align 8, !dbg !38
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !38
  store i64 1, ptr %field6, align 8, !dbg !38
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !38
  store i64 1, ptr %field7, align 8, !dbg !38
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !38
  store i64 0, ptr %field8, align 8, !dbg !38
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !38
  store i64 64, ptr %field9, align 8, !dbg !38
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !38
  store i64 32, ptr %field10, align 8, !dbg !38
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !38
  store i64 40, ptr %field11, align 8, !dbg !38
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !38
  store i64 20, ptr %field12, align 8, !dbg !38
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !38
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !38
  ret ptr %ret.ptr, !dbg !38
}

define ptr @avr_target_caps(i64 %0) !dbg !39 {
entry:
  %mcu = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %mcu, align 8, !dbg !38
  %mcu1 = load i64, ptr %mcu, align 8, !dbg !42
  %a.ptr = inttoptr i64 %mcu1 to ptr, !dbg !42
  %call = call i64 @avr_mcu_id(ptr %a.ptr), !dbg !42
  %mid = alloca i64, align 8, !dbg !42
  store i64 %call, ptr %mid, align 8, !dbg !42
    #dbg_declare(ptr %mid, !41, !DIExpression(), !43)
  %eq = icmp eq i64 %call, 0, !dbg !42
  %eq.i64 = zext i1 %eq to i64, !dbg !42
  %cond = trunc i64 %eq.i64 to i1, !dbg !42
  br i1 %cond, label %then, label %else, !dbg !42

then:                                             ; preds = %entry
  %call2 = call ptr @make_mega328p_caps(), !dbg !44
  %r.i64 = ptrtoint ptr %call2 to i64, !dbg !44
  %ret.ptr = inttoptr i64 %r.i64 to ptr, !dbg !44
  ret ptr %ret.ptr, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %eq3 = icmp eq i64 %call, 1, !dbg !44
  %eq.i644 = zext i1 %eq3 to i64, !dbg !44
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !44
  br i1 %cond5, label %then6, label %else7, !dbg !44

then6:                                            ; preds = %merge
  %call9 = call ptr @make_mega2560_caps(), !dbg !45
  %r.i6410 = ptrtoint ptr %call9 to i64, !dbg !45
  %ret.ptr11 = inttoptr i64 %r.i6410 to ptr, !dbg !45
  ret ptr %ret.ptr11, !dbg !45

else7:                                            ; preds = %merge
  br label %merge8, !dbg !45

merge8:                                           ; preds = %else7
  %eq12 = icmp eq i64 %call, 2, !dbg !45
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !45
  %cond14 = trunc i64 %eq.i6413 to i1, !dbg !45
  br i1 %cond14, label %then15, label %else16, !dbg !45

then15:                                           ; preds = %merge8
  %call18 = call ptr @make_mega32u4_caps(), !dbg !46
  %r.i6419 = ptrtoint ptr %call18 to i64, !dbg !46
  %ret.ptr20 = inttoptr i64 %r.i6419 to ptr, !dbg !46
  ret ptr %ret.ptr20, !dbg !46

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !46

merge17:                                          ; preds = %else16
  %eq21 = icmp eq i64 %call, 3, !dbg !46
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !46
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !46
  br i1 %cond23, label %then24, label %else25, !dbg !46

then24:                                           ; preds = %merge17
  %call27 = call ptr @make_tiny85_caps(), !dbg !47
  %r.i6428 = ptrtoint ptr %call27 to i64, !dbg !47
  %ret.ptr29 = inttoptr i64 %r.i6428 to ptr, !dbg !47
  ret ptr %ret.ptr29, !dbg !47

else25:                                           ; preds = %merge17
  br label %merge26, !dbg !47

merge26:                                          ; preds = %else25
  %eq30 = icmp eq i64 %call, 4, !dbg !47
  %eq.i6431 = zext i1 %eq30 to i64, !dbg !47
  %cond32 = trunc i64 %eq.i6431 to i1, !dbg !47
  br i1 %cond32, label %then33, label %else34, !dbg !47

then33:                                           ; preds = %merge26
  %call36 = call ptr @make_tiny13a_caps(), !dbg !48
  %r.i6437 = ptrtoint ptr %call36 to i64, !dbg !48
  %ret.ptr38 = inttoptr i64 %r.i6437 to ptr, !dbg !48
  ret ptr %ret.ptr38, !dbg !48

else34:                                           ; preds = %merge26
  br label %merge35, !dbg !48

merge35:                                          ; preds = %else34
  %eq39 = icmp eq i64 %call, 5, !dbg !48
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !48
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !48
  br i1 %cond41, label %then42, label %else43, !dbg !48

then42:                                           ; preds = %merge35
  %call45 = call ptr @make_mega4809_caps(), !dbg !49
  %r.i6446 = ptrtoint ptr %call45 to i64, !dbg !49
  %ret.ptr47 = inttoptr i64 %r.i6446 to ptr, !dbg !49
  ret ptr %ret.ptr47, !dbg !49

else43:                                           ; preds = %merge35
  br label %merge44, !dbg !49

merge44:                                          ; preds = %else43
  %call48 = call ptr @make_mega328p_caps(), !dbg !50
  %r.i6449 = ptrtoint ptr %call48 to i64, !dbg !50
  %ret.ptr50 = inttoptr i64 %r.i6449 to ptr, !dbg !50
  ret ptr %ret.ptr50, !dbg !50
}

define ptr @avr_abi_info() !dbg !51 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !52
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !52
  store i64 16, ptr %field, align 8, !dbg !52
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !52
  store i64 1, ptr %field1, align 8, !dbg !52
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !52
  store i64 9, ptr %field2, align 8, !dbg !52
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !52
  store i64 4, ptr %field3, align 8, !dbg !52
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !52
  store i64 2, ptr %field4, align 8, !dbg !52
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !52
  store i64 17, ptr %field5, align 8, !dbg !52
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !52
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !52
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !52
  store i64 1, ptr %field7, align 8, !dbg !52
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !52
  store i64 16, ptr %field8, align 8, !dbg !52
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !52
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !52
  ret ptr %ret.ptr, !dbg !52
}

define ptr @avr_data_layout() !dbg !53 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !54
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !54
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !54
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !54
  store i64 16, ptr %field1, align 8, !dbg !54
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !54
  store i64 1, ptr %field2, align 8, !dbg !54
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !54
  store i64 1, ptr %field3, align 8, !dbg !54
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !54
  store i64 1, ptr %field4, align 8, !dbg !54
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !54
  store i64 1, ptr %field5, align 8, !dbg !54
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !54
  store i64 1, ptr %field6, align 8, !dbg !54
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !54
  store i64 1, ptr %field7, align 8, !dbg !54
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !54
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !54
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !54
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !54
  ret ptr %ret.ptr, !dbg !54
}

define ptr @avr_memory_map(i64 %0) !dbg !55 {
entry:
  %mcu = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %mcu, align 8, !dbg !54
  %mcu1 = load i64, ptr %mcu, align 8, !dbg !58
  %a.ptr = inttoptr i64 %mcu1 to ptr, !dbg !58
  %call = call i64 @avr_mcu_id(ptr %a.ptr), !dbg !58
  %mid = alloca i64, align 8, !dbg !58
  store i64 %call, ptr %mid, align 8, !dbg !58
    #dbg_declare(ptr %mid, !57, !DIExpression(), !59)
  %eq = icmp eq i64 %call, 0, !dbg !58
  %eq.i64 = zext i1 %eq to i64, !dbg !58
  %cond = trunc i64 %eq.i64 to i1, !dbg !58
  br i1 %cond, label %then, label %else, !dbg !58

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !60
  store i64 0, ptr %field, align 8, !dbg !60
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !60
  store i64 32767, ptr %field2, align 8, !dbg !60
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !60
  store i64 256, ptr %field3, align 8, !dbg !60
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !60
  store i64 2303, ptr %field4, align 8, !dbg !60
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !60
  store i64 32, ptr %field5, align 8, !dbg !60
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !60
  store i64 95, ptr %field6, align 8, !dbg !60
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !60
  store i64 0, ptr %field7, align 8, !dbg !60
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !60
  store i64 1023, ptr %field8, align 8, !dbg !60
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !60
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !60
  ret ptr %ret.ptr, !dbg !60

else:                                             ; preds = %entry
  br label %merge, !dbg !60

merge:                                            ; preds = %else
  %eq9 = icmp eq i64 %call, 1, !dbg !60
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !60
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !60
  br i1 %cond11, label %then12, label %else13, !dbg !60

then12:                                           ; preds = %merge
  %struct15 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !61
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 0, !dbg !61
  store i64 0, ptr %field16, align 8, !dbg !61
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 1, !dbg !61
  store i64 262143, ptr %field17, align 8, !dbg !61
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 2, !dbg !61
  store i64 512, ptr %field18, align 8, !dbg !61
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 3, !dbg !61
  store i64 8703, ptr %field19, align 8, !dbg !61
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 4, !dbg !61
  store i64 32, ptr %field20, align 8, !dbg !61
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 5, !dbg !61
  store i64 95, ptr %field21, align 8, !dbg !61
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 6, !dbg !61
  store i64 0, ptr %field22, align 8, !dbg !61
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 7, !dbg !61
  store i64 4095, ptr %field23, align 8, !dbg !61
  %struct.i6424 = ptrtoint ptr %struct15 to i64, !dbg !61
  %ret.ptr25 = inttoptr i64 %struct.i6424 to ptr, !dbg !61
  ret ptr %ret.ptr25, !dbg !61

else13:                                           ; preds = %merge
  br label %merge14, !dbg !61

merge14:                                          ; preds = %else13
  %eq26 = icmp eq i64 %call, 2, !dbg !61
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !61
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !61
  br i1 %cond28, label %then29, label %else30, !dbg !61

then29:                                           ; preds = %merge14
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !62
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !62
  store i64 0, ptr %field33, align 8, !dbg !62
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !62
  store i64 32767, ptr %field34, align 8, !dbg !62
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !62
  store i64 256, ptr %field35, align 8, !dbg !62
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 3, !dbg !62
  store i64 2815, ptr %field36, align 8, !dbg !62
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 4, !dbg !62
  store i64 32, ptr %field37, align 8, !dbg !62
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 5, !dbg !62
  store i64 95, ptr %field38, align 8, !dbg !62
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 6, !dbg !62
  store i64 0, ptr %field39, align 8, !dbg !62
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct32, i32 0, i32 7, !dbg !62
  store i64 1023, ptr %field40, align 8, !dbg !62
  %struct.i6441 = ptrtoint ptr %struct32 to i64, !dbg !62
  %ret.ptr42 = inttoptr i64 %struct.i6441 to ptr, !dbg !62
  ret ptr %ret.ptr42, !dbg !62

else30:                                           ; preds = %merge14
  br label %merge31, !dbg !62

merge31:                                          ; preds = %else30
  %eq43 = icmp eq i64 %call, 3, !dbg !62
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !62
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !62
  br i1 %cond45, label %then46, label %else47, !dbg !62

then46:                                           ; preds = %merge31
  %struct49 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !63
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 0, !dbg !63
  store i64 0, ptr %field50, align 8, !dbg !63
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 1, !dbg !63
  store i64 8191, ptr %field51, align 8, !dbg !63
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 2, !dbg !63
  store i64 96, ptr %field52, align 8, !dbg !63
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 3, !dbg !63
  store i64 607, ptr %field53, align 8, !dbg !63
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 4, !dbg !63
  store i64 32, ptr %field54, align 8, !dbg !63
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 5, !dbg !63
  store i64 95, ptr %field55, align 8, !dbg !63
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 6, !dbg !63
  store i64 0, ptr %field56, align 8, !dbg !63
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct49, i32 0, i32 7, !dbg !63
  store i64 511, ptr %field57, align 8, !dbg !63
  %struct.i6458 = ptrtoint ptr %struct49 to i64, !dbg !63
  %ret.ptr59 = inttoptr i64 %struct.i6458 to ptr, !dbg !63
  ret ptr %ret.ptr59, !dbg !63

else47:                                           ; preds = %merge31
  br label %merge48, !dbg !63

merge48:                                          ; preds = %else47
  %eq60 = icmp eq i64 %call, 4, !dbg !63
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !63
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !63
  br i1 %cond62, label %then63, label %else64, !dbg !63

then63:                                           ; preds = %merge48
  %struct66 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 0, !dbg !64
  store i64 0, ptr %field67, align 8, !dbg !64
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 1, !dbg !64
  store i64 1023, ptr %field68, align 8, !dbg !64
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 2, !dbg !64
  store i64 96, ptr %field69, align 8, !dbg !64
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 3, !dbg !64
  store i64 159, ptr %field70, align 8, !dbg !64
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 4, !dbg !64
  store i64 32, ptr %field71, align 8, !dbg !64
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 5, !dbg !64
  store i64 95, ptr %field72, align 8, !dbg !64
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 6, !dbg !64
  store i64 0, ptr %field73, align 8, !dbg !64
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct66, i32 0, i32 7, !dbg !64
  store i64 63, ptr %field74, align 8, !dbg !64
  %struct.i6475 = ptrtoint ptr %struct66 to i64, !dbg !64
  %ret.ptr76 = inttoptr i64 %struct.i6475 to ptr, !dbg !64
  ret ptr %ret.ptr76, !dbg !64

else64:                                           ; preds = %merge48
  br label %merge65, !dbg !64

merge65:                                          ; preds = %else64
  %struct77 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !65
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 0, !dbg !65
  store i64 0, ptr %field78, align 8, !dbg !65
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 1, !dbg !65
  store i64 49151, ptr %field79, align 8, !dbg !65
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 2, !dbg !65
  store i64 10240, ptr %field80, align 8, !dbg !65
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 3, !dbg !65
  store i64 16383, ptr %field81, align 8, !dbg !65
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 4, !dbg !65
  store i64 0, ptr %field82, align 8, !dbg !65
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 5, !dbg !65
  store i64 63, ptr %field83, align 8, !dbg !65
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 6, !dbg !65
  store i64 0, ptr %field84, align 8, !dbg !65
  %field85 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct77, i32 0, i32 7, !dbg !65
  store i64 255, ptr %field85, align 8, !dbg !65
  %struct.i6486 = ptrtoint ptr %struct77 to i64, !dbg !65
  %ret.ptr87 = inttoptr i64 %struct.i6486 to ptr, !dbg !65
  ret ptr %ret.ptr87, !dbg !65
}

define ptr @avr_validate_mcu(i64 %0, i64 %1) !dbg !66 {
entry:
  %mcu = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %mcu, align 8, !dbg !65
  %code_size = alloca i64, align 8, !dbg !65
  store i64 %1, ptr %code_size, align 8, !dbg !65
  %mcu1 = load i64, ptr %mcu, align 8, !dbg !69
  %a.ptr = inttoptr i64 %mcu1 to ptr, !dbg !69
  %call = call i64 @avr_mcu_id(ptr %a.ptr), !dbg !69
  %mid = alloca i64, align 8, !dbg !69
  store i64 %call, ptr %mid, align 8, !dbg !69
    #dbg_declare(ptr %mid, !68, !DIExpression(), !70)
  %eq = icmp eq i64 %call, 0, !dbg !69
  %eq.i64 = zext i1 %eq to i64, !dbg !69
  %cond = trunc i64 %eq.i64 to i1, !dbg !69
  br i1 %cond, label %then, label %else, !dbg !69

then:                                             ; preds = %entry
  %code_size2 = load i64, ptr %code_size, align 8, !dbg !69
  %gt = icmp sgt i64 %code_size2, 32768, !dbg !69
  %gt.i64 = zext i1 %gt to i64, !dbg !69
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !69
  br i1 %cond3, label %then4, label %else5, !dbg !69

else:                                             ; preds = %entry
  br label %merge, !dbg !71

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !71
  %eq7 = icmp eq i64 %call, 1, !dbg !71
  %eq.i648 = zext i1 %eq7 to i64, !dbg !71
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !71
  br i1 %cond9, label %then10, label %else11, !dbg !71

then4:                                            ; preds = %then
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !71

else5:                                            ; preds = %then
  br label %merge6, !dbg !71

merge6:                                           ; preds = %else5
  br label %merge, !dbg !71

then10:                                           ; preds = %merge
  %code_size13 = load i64, ptr %code_size, align 8, !dbg !71
  %gt14 = icmp sgt i64 %code_size13, 262144, !dbg !71
  %gt.i6415 = zext i1 %gt14 to i64, !dbg !71
  %cond16 = trunc i64 %gt.i6415 to i1, !dbg !71
  br i1 %cond16, label %then17, label %else18, !dbg !71

else11:                                           ; preds = %merge
  br label %merge12, !dbg !72

merge12:                                          ; preds = %else11, %merge19
  %ifval20 = phi i64 [ 0, %merge19 ], [ 0, %else11 ], !dbg !72
  %eq21 = icmp eq i64 %call, 2, !dbg !72
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !72
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !72
  br i1 %cond23, label %then24, label %else25, !dbg !72

then17:                                           ; preds = %then10
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !72

else18:                                           ; preds = %then10
  br label %merge19, !dbg !72

merge19:                                          ; preds = %else18
  br label %merge12, !dbg !72

then24:                                           ; preds = %merge12
  %code_size27 = load i64, ptr %code_size, align 8, !dbg !72
  %gt28 = icmp sgt i64 %code_size27, 32768, !dbg !72
  %gt.i6429 = zext i1 %gt28 to i64, !dbg !72
  %cond30 = trunc i64 %gt.i6429 to i1, !dbg !72
  br i1 %cond30, label %then31, label %else32, !dbg !72

else25:                                           ; preds = %merge12
  br label %merge26, !dbg !73

merge26:                                          ; preds = %else25, %merge33
  %ifval34 = phi i64 [ 0, %merge33 ], [ 0, %else25 ], !dbg !73
  %eq35 = icmp eq i64 %call, 3, !dbg !73
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !73
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !73
  br i1 %cond37, label %then38, label %else39, !dbg !73

then31:                                           ; preds = %then24
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !73

else32:                                           ; preds = %then24
  br label %merge33, !dbg !73

merge33:                                          ; preds = %else32
  br label %merge26, !dbg !73

then38:                                           ; preds = %merge26
  %code_size41 = load i64, ptr %code_size, align 8, !dbg !73
  %gt42 = icmp sgt i64 %code_size41, 8192, !dbg !73
  %gt.i6443 = zext i1 %gt42 to i64, !dbg !73
  %cond44 = trunc i64 %gt.i6443 to i1, !dbg !73
  br i1 %cond44, label %then45, label %else46, !dbg !73

else39:                                           ; preds = %merge26
  br label %merge40, !dbg !74

merge40:                                          ; preds = %else39, %merge47
  %ifval48 = phi i64 [ 0, %merge47 ], [ 0, %else39 ], !dbg !74
  %eq49 = icmp eq i64 %call, 4, !dbg !74
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !74
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !74
  br i1 %cond51, label %then52, label %else53, !dbg !74

then45:                                           ; preds = %then38
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !74

else46:                                           ; preds = %then38
  br label %merge47, !dbg !74

merge47:                                          ; preds = %else46
  br label %merge40, !dbg !74

then52:                                           ; preds = %merge40
  %code_size55 = load i64, ptr %code_size, align 8, !dbg !74
  %gt56 = icmp sgt i64 %code_size55, 1024, !dbg !74
  %gt.i6457 = zext i1 %gt56 to i64, !dbg !74
  %cond58 = trunc i64 %gt.i6457 to i1, !dbg !74
  br i1 %cond58, label %then59, label %else60, !dbg !74

else53:                                           ; preds = %merge40
  br label %merge54, !dbg !75

merge54:                                          ; preds = %else53, %merge61
  %ifval62 = phi i64 [ 0, %merge61 ], [ 0, %else53 ], !dbg !75
  %eq63 = icmp eq i64 %call, 5, !dbg !75
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !75
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !75
  br i1 %cond65, label %then66, label %else67, !dbg !75

then59:                                           ; preds = %then52
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !75

else60:                                           ; preds = %then52
  br label %merge61, !dbg !75

merge61:                                          ; preds = %else60
  br label %merge54, !dbg !75

then66:                                           ; preds = %merge54
  %code_size69 = load i64, ptr %code_size, align 8, !dbg !75
  %gt70 = icmp sgt i64 %code_size69, 49152, !dbg !75
  %gt.i6471 = zext i1 %gt70 to i64, !dbg !75
  %cond72 = trunc i64 %gt.i6471 to i1, !dbg !75
  br i1 %cond72, label %then73, label %else74, !dbg !75

else67:                                           ; preds = %merge54
  br label %merge68, !dbg !76

merge68:                                          ; preds = %else67, %merge75
  %ifval76 = phi i64 [ 0, %merge75 ], [ 0, %else67 ], !dbg !76
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !77

then73:                                           ; preds = %then66
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !76

else74:                                           ; preds = %then66
  br label %merge75, !dbg !76

merge75:                                          ; preds = %else74
  br label %merge68, !dbg !76
}

define ptr @avr_linker_flags(i64 %0) !dbg !78 {
entry:
  %mcu = alloca i64, align 8, !dbg !77
  store i64 %0, ptr %mcu, align 8, !dbg !77
  %flags = alloca i64, align 8, !dbg !82
  %call = call i64 @List.new(), !dbg !82
  store i64 %call, ptr %flags, align 8, !dbg !82
    #dbg_declare(ptr %flags, !80, !DIExpression(), !83)
  %mcu1 = load i64, ptr %mcu, align 8, !dbg !84
  %a.ptr = inttoptr i64 %mcu1 to ptr, !dbg !84
  %call2 = call i64 @avr_mcu_id(ptr %a.ptr), !dbg !84
  %mid = alloca i64, align 8, !dbg !84
  store i64 %call2, ptr %mid, align 8, !dbg !84
    #dbg_declare(ptr %mid, !81, !DIExpression(), !85)
  %eq = icmp eq i64 %call2, 0, !dbg !84
  %eq.i64 = zext i1 %eq to i64, !dbg !84
  %cond = trunc i64 %eq.i64 to i1, !dbg !84
  br i1 %cond, label %then, label %else, !dbg !84

then:                                             ; preds = %entry
  %flags3 = load i64, ptr %flags, align 8, !dbg !84
  %call4 = call i64 @List.push(i64 %flags3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !84
  br label %merge, !dbg !84

else:                                             ; preds = %entry
  br label %merge, !dbg !84

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !84
  %eq5 = icmp eq i64 %call2, 1, !dbg !84
  %eq.i646 = zext i1 %eq5 to i64, !dbg !84
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !84
  br i1 %cond7, label %then8, label %else9, !dbg !84

then8:                                            ; preds = %merge
  %flags11 = load i64, ptr %flags, align 8, !dbg !84
  %call12 = call i64 @List.push(i64 %flags11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !84
  br label %merge10, !dbg !84

else9:                                            ; preds = %merge
  br label %merge10, !dbg !84

merge10:                                          ; preds = %else9, %then8
  %ifval13 = phi i64 [ %call12, %then8 ], [ 0, %else9 ], !dbg !84
  %eq14 = icmp eq i64 %call2, 2, !dbg !84
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !84
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !84
  br i1 %cond16, label %then17, label %else18, !dbg !84

then17:                                           ; preds = %merge10
  %flags20 = load i64, ptr %flags, align 8, !dbg !84
  %call21 = call i64 @List.push(i64 %flags20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !84
  br label %merge19, !dbg !84

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !84

merge19:                                          ; preds = %else18, %then17
  %ifval22 = phi i64 [ %call21, %then17 ], [ 0, %else18 ], !dbg !84
  %eq23 = icmp eq i64 %call2, 3, !dbg !84
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !84
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !84
  br i1 %cond25, label %then26, label %else27, !dbg !84

then26:                                           ; preds = %merge19
  %flags29 = load i64, ptr %flags, align 8, !dbg !84
  %call30 = call i64 @List.push(i64 %flags29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !84
  br label %merge28, !dbg !84

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !84

merge28:                                          ; preds = %else27, %then26
  %ifval31 = phi i64 [ %call30, %then26 ], [ 0, %else27 ], !dbg !84
  %eq32 = icmp eq i64 %call2, 4, !dbg !84
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !84
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !84
  br i1 %cond34, label %then35, label %else36, !dbg !84

then35:                                           ; preds = %merge28
  %flags38 = load i64, ptr %flags, align 8, !dbg !84
  %call39 = call i64 @List.push(i64 %flags38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !84
  br label %merge37, !dbg !84

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !84

merge37:                                          ; preds = %else36, %then35
  %ifval40 = phi i64 [ %call39, %then35 ], [ 0, %else36 ], !dbg !84
  %eq41 = icmp eq i64 %call2, 5, !dbg !84
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !84
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !84
  br i1 %cond43, label %then44, label %else45, !dbg !84

then44:                                           ; preds = %merge37
  %flags47 = load i64, ptr %flags, align 8, !dbg !84
  %call48 = call i64 @List.push(i64 %flags47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !84
  br label %merge46, !dbg !84

else45:                                           ; preds = %merge37
  br label %merge46, !dbg !84

merge46:                                          ; preds = %else45, %then44
  %ifval49 = phi i64 [ %call48, %then44 ], [ 0, %else45 ], !dbg !84
  %flags50 = load i64, ptr %flags, align 8, !dbg !84
  %call51 = call i64 @List.push(i64 %flags50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !84
  %flags52 = load i64, ptr %flags, align 8, !dbg !84
  %call53 = call i64 @List.push(i64 %flags52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !84
  %flags54 = load i64, ptr %flags, align 8, !dbg !86
  %ret.ptr = inttoptr i64 %flags54 to ptr, !dbg !86
  ret ptr %ret.ptr, !dbg !86
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define ptr @avr_default_features(i64 %0) !dbg !87 {
entry:
  %mcu = alloca i64, align 8, !dbg !86
  store i64 %0, ptr %mcu, align 8, !dbg !86
  %feats = alloca i64, align 8, !dbg !91
  %call = call i64 @List.new(), !dbg !91
  store i64 %call, ptr %feats, align 8, !dbg !91
    #dbg_declare(ptr %feats, !89, !DIExpression(), !92)
  %mcu1 = load i64, ptr %mcu, align 8, !dbg !93
  %a.ptr = inttoptr i64 %mcu1 to ptr, !dbg !93
  %call2 = call i64 @avr_mcu_id(ptr %a.ptr), !dbg !93
  %mid = alloca i64, align 8, !dbg !93
  store i64 %call2, ptr %mid, align 8, !dbg !93
    #dbg_declare(ptr %mid, !90, !DIExpression(), !94)
  %eq = icmp eq i64 %call2, 0, !dbg !93
  %eq.i64 = zext i1 %eq to i64, !dbg !93
  %cond = trunc i64 %eq.i64 to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  %feats3 = load i64, ptr %feats, align 8, !dbg !93
  %call4 = call i64 @List.push(i64 %feats3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !93
  %feats5 = load i64, ptr %feats, align 8, !dbg !93
  %call6 = call i64 @List.push(i64 %feats5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !93
  %feats7 = load i64, ptr %feats, align 8, !dbg !93
  %call8 = call i64 @List.push(i64 %feats7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !93
  %feats9 = load i64, ptr %feats, align 8, !dbg !93
  %call10 = call i64 @List.push(i64 %feats9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !93
  %feats11 = load i64, ptr %feats, align 8, !dbg !93
  %call12 = call i64 @List.push(i64 %feats11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !93
  br label %merge, !dbg !93

else:                                             ; preds = %entry
  br label %merge, !dbg !93

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ], !dbg !93
  %eq13 = icmp eq i64 %call2, 1, !dbg !93
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !93
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !93
  br i1 %cond15, label %then16, label %else17, !dbg !93

then16:                                           ; preds = %merge
  %feats19 = load i64, ptr %feats, align 8, !dbg !93
  %call20 = call i64 @List.push(i64 %feats19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !93
  %feats21 = load i64, ptr %feats, align 8, !dbg !93
  %call22 = call i64 @List.push(i64 %feats21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !93
  %feats23 = load i64, ptr %feats, align 8, !dbg !93
  %call24 = call i64 @List.push(i64 %feats23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !93
  %feats25 = load i64, ptr %feats, align 8, !dbg !93
  %call26 = call i64 @List.push(i64 %feats25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !93
  %feats27 = load i64, ptr %feats, align 8, !dbg !93
  %call28 = call i64 @List.push(i64 %feats27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !93
  %feats29 = load i64, ptr %feats, align 8, !dbg !93
  %call30 = call i64 @List.push(i64 %feats29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !93
  br label %merge18, !dbg !93

else17:                                           ; preds = %merge
  br label %merge18, !dbg !93

merge18:                                          ; preds = %else17, %then16
  %ifval31 = phi i64 [ %call30, %then16 ], [ 0, %else17 ], !dbg !93
  %eq32 = icmp eq i64 %call2, 2, !dbg !93
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !93
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !93
  br i1 %cond34, label %then35, label %else36, !dbg !93

then35:                                           ; preds = %merge18
  %feats38 = load i64, ptr %feats, align 8, !dbg !93
  %call39 = call i64 @List.push(i64 %feats38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !93
  %feats40 = load i64, ptr %feats, align 8, !dbg !93
  %call41 = call i64 @List.push(i64 %feats40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !93
  %feats42 = load i64, ptr %feats, align 8, !dbg !93
  %call43 = call i64 @List.push(i64 %feats42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !93
  %feats44 = load i64, ptr %feats, align 8, !dbg !93
  %call45 = call i64 @List.push(i64 %feats44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !93
  %feats46 = load i64, ptr %feats, align 8, !dbg !93
  %call47 = call i64 @List.push(i64 %feats46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !93
  br label %merge37, !dbg !93

else36:                                           ; preds = %merge18
  br label %merge37, !dbg !93

merge37:                                          ; preds = %else36, %then35
  %ifval48 = phi i64 [ %call47, %then35 ], [ 0, %else36 ], !dbg !93
  %eq49 = icmp eq i64 %call2, 3, !dbg !93
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !93
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !93
  br i1 %cond51, label %then52, label %else53, !dbg !93

then52:                                           ; preds = %merge37
  %feats55 = load i64, ptr %feats, align 8, !dbg !93
  %call56 = call i64 @List.push(i64 %feats55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !93
  %feats57 = load i64, ptr %feats, align 8, !dbg !93
  %call58 = call i64 @List.push(i64 %feats57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !93
  %feats59 = load i64, ptr %feats, align 8, !dbg !93
  %call60 = call i64 @List.push(i64 %feats59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !93
  br label %merge54, !dbg !93

else53:                                           ; preds = %merge37
  br label %merge54, !dbg !93

merge54:                                          ; preds = %else53, %then52
  %ifval61 = phi i64 [ %call60, %then52 ], [ 0, %else53 ], !dbg !93
  %eq62 = icmp eq i64 %call2, 4, !dbg !93
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !93
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !93
  br i1 %cond64, label %then65, label %else66, !dbg !93

then65:                                           ; preds = %merge54
  %feats68 = load i64, ptr %feats, align 8, !dbg !93
  %call69 = call i64 @List.push(i64 %feats68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !93
  br label %merge67, !dbg !93

else66:                                           ; preds = %merge54
  br label %merge67, !dbg !93

merge67:                                          ; preds = %else66, %then65
  %ifval70 = phi i64 [ %call69, %then65 ], [ 0, %else66 ], !dbg !93
  %eq71 = icmp eq i64 %call2, 5, !dbg !93
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !93
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !93
  br i1 %cond73, label %then74, label %else75, !dbg !93

then74:                                           ; preds = %merge67
  %feats77 = load i64, ptr %feats, align 8, !dbg !93
  %call78 = call i64 @List.push(i64 %feats77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !93
  %feats79 = load i64, ptr %feats, align 8, !dbg !93
  %call80 = call i64 @List.push(i64 %feats79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !93
  %feats81 = load i64, ptr %feats, align 8, !dbg !93
  %call82 = call i64 @List.push(i64 %feats81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !93
  %feats83 = load i64, ptr %feats, align 8, !dbg !93
  %call84 = call i64 @List.push(i64 %feats83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !93
  %feats85 = load i64, ptr %feats, align 8, !dbg !93
  %call86 = call i64 @List.push(i64 %feats85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !93
  br label %merge76, !dbg !93

else75:                                           ; preds = %merge67
  br label %merge76, !dbg !93

merge76:                                          ; preds = %else75, %then74
  %ifval87 = phi i64 [ %call86, %then74 ], [ 0, %else75 ], !dbg !93
  %feats88 = load i64, ptr %feats, align 8, !dbg !95
  %ret.ptr = inttoptr i64 %feats88 to ptr, !dbg !95
  ret ptr %ret.ptr, !dbg !95
}

define ptr @avr_panic_strategy() !dbg !96 {
entry:
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), !dbg !97
}

define i32 @avr_stack_limit(i64 %0) !dbg !98 {
entry:
  %mcu = alloca i64, align 8, !dbg !97
  store i64 %0, ptr %mcu, align 8, !dbg !97
  %mcu1 = load i64, ptr %mcu, align 8, !dbg !101
  %a.ptr = inttoptr i64 %mcu1 to ptr, !dbg !101
  %call = call i64 @avr_mcu_id(ptr %a.ptr), !dbg !101
  %mid = alloca i64, align 8, !dbg !101
  store i64 %call, ptr %mid, align 8, !dbg !101
    #dbg_declare(ptr %mid, !100, !DIExpression(), !102)
  %eq = icmp eq i64 %call, 0, !dbg !101
  %eq.i64 = zext i1 %eq to i64, !dbg !101
  %cond = trunc i64 %eq.i64 to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  ret i32 1536, !dbg !103

else:                                             ; preds = %entry
  br label %merge, !dbg !103

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !103
  %eq.i643 = zext i1 %eq2 to i64, !dbg !103
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !103
  br i1 %cond4, label %then5, label %else6, !dbg !103

then5:                                            ; preds = %merge
  ret i32 6144, !dbg !104

else6:                                            ; preds = %merge
  br label %merge7, !dbg !104

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !104
  %eq.i649 = zext i1 %eq8 to i64, !dbg !104
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !104
  br i1 %cond10, label %then11, label %else12, !dbg !104

then11:                                           ; preds = %merge7
  ret i32 1920, !dbg !105

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !105

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !105
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !105
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !105
  br i1 %cond16, label %then17, label %else18, !dbg !105

then17:                                           ; preds = %merge13
  ret i32 384, !dbg !106

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !106

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !106
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !106
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !106
  br i1 %cond22, label %then23, label %else24, !dbg !106

then23:                                           ; preds = %merge19
  ret i32 48, !dbg !107

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !107

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %call, 5, !dbg !107
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !107
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !107
  br i1 %cond28, label %then29, label %else30, !dbg !107

then29:                                           ; preds = %merge25
  ret i32 4608, !dbg !108

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !108

merge31:                                          ; preds = %else30
  ret i32 0, !dbg !109
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/target/avr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "avr_mcu_id", linkageName: "avr_mcu_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 80, column: 32, scope: !2)
!6 = !DILocation(line: 82, column: 5, scope: !2)
!7 = !DILocation(line: 75, column: 32, scope: !2)
!8 = !DILocation(line: 76, column: 32, scope: !2)
!9 = !DILocation(line: 77, column: 32, scope: !2)
!10 = !DILocation(line: 78, column: 32, scope: !2)
!11 = !DILocation(line: 79, column: 32, scope: !2)
!12 = distinct !DISubprogram(name: "avr_triple", linkageName: "avr_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 88, column: 5, scope: !12)
!14 = distinct !DISubprogram(name: "avr_mcu_name", linkageName: "avr_mcu_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !15)
!15 = !{!16}
!16 = !DILocalVariable(name: "mid", scope: !14, file: !1, line: 94, type: !17)
!17 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!18 = !DILocation(line: 94, column: 5, scope: !14)
!19 = !DILocation(line: 94, scope: !14)
!20 = !DILocation(line: 95, column: 19, scope: !14)
!21 = !DILocation(line: 96, column: 19, scope: !14)
!22 = !DILocation(line: 97, column: 19, scope: !14)
!23 = !DILocation(line: 98, column: 19, scope: !14)
!24 = !DILocation(line: 99, column: 19, scope: !14)
!25 = !DILocation(line: 100, column: 19, scope: !14)
!26 = !DILocation(line: 101, column: 5, scope: !14)
!27 = distinct !DISubprogram(name: "make_mega328p_caps", linkageName: "make_mega328p_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = !DILocation(line: 107, column: 5, scope: !27)
!29 = distinct !DISubprogram(name: "make_mega2560_caps", linkageName: "make_mega2560_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!30 = !DILocation(line: 117, column: 5, scope: !29)
!31 = distinct !DISubprogram(name: "make_mega32u4_caps", linkageName: "make_mega32u4_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 127, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "make_tiny85_caps", linkageName: "make_tiny85_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 137, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "make_tiny13a_caps", linkageName: "make_tiny13a_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 147, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "make_mega4809_caps", linkageName: "make_mega4809_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 157, column: 5, scope: !37)
!39 = distinct !DISubprogram(name: "avr_target_caps", linkageName: "avr_target_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !40)
!40 = !{!41}
!41 = !DILocalVariable(name: "mid", scope: !39, file: !1, line: 167, type: !17)
!42 = !DILocation(line: 167, column: 5, scope: !39)
!43 = !DILocation(line: 167, scope: !39)
!44 = !DILocation(line: 168, column: 19, scope: !39)
!45 = !DILocation(line: 169, column: 19, scope: !39)
!46 = !DILocation(line: 170, column: 19, scope: !39)
!47 = !DILocation(line: 171, column: 19, scope: !39)
!48 = !DILocation(line: 172, column: 19, scope: !39)
!49 = !DILocation(line: 173, column: 19, scope: !39)
!50 = !DILocation(line: 174, column: 5, scope: !39)
!51 = distinct !DISubprogram(name: "avr_abi_info", linkageName: "avr_abi_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!52 = !DILocation(line: 184, column: 5, scope: !51)
!53 = distinct !DISubprogram(name: "avr_data_layout", linkageName: "avr_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!54 = !DILocation(line: 200, column: 5, scope: !53)
!55 = distinct !DISubprogram(name: "avr_memory_map", linkageName: "avr_memory_map", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !56)
!56 = !{!57}
!57 = !DILocalVariable(name: "mid", scope: !55, file: !1, line: 216, type: !17)
!58 = !DILocation(line: 216, column: 5, scope: !55)
!59 = !DILocation(line: 216, scope: !55)
!60 = !DILocation(line: 219, column: 9, scope: !55)
!61 = !DILocation(line: 228, column: 9, scope: !55)
!62 = !DILocation(line: 237, column: 9, scope: !55)
!63 = !DILocation(line: 246, column: 9, scope: !55)
!64 = !DILocation(line: 255, column: 9, scope: !55)
!65 = !DILocation(line: 264, column: 5, scope: !55)
!66 = distinct !DISubprogram(name: "avr_validate_mcu", linkageName: "avr_validate_mcu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68}
!68 = !DILocalVariable(name: "mid", scope: !66, file: !1, line: 275, type: !17)
!69 = !DILocation(line: 275, column: 5, scope: !66)
!70 = !DILocation(line: 275, scope: !66)
!71 = !DILocation(line: 277, column: 32, scope: !66)
!72 = !DILocation(line: 280, column: 33, scope: !66)
!73 = !DILocation(line: 283, column: 32, scope: !66)
!74 = !DILocation(line: 286, column: 31, scope: !66)
!75 = !DILocation(line: 289, column: 31, scope: !66)
!76 = !DILocation(line: 292, column: 32, scope: !66)
!77 = !DILocation(line: 294, column: 5, scope: !66)
!78 = distinct !DISubprogram(name: "avr_linker_flags", linkageName: "avr_linker_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80, !81}
!80 = !DILocalVariable(name: "flags", scope: !78, file: !1, line: 300, type: !17)
!81 = !DILocalVariable(name: "mid", scope: !78, file: !1, line: 301, type: !17)
!82 = !DILocation(line: 300, column: 5, scope: !78)
!83 = !DILocation(line: 300, scope: !78)
!84 = !DILocation(line: 301, column: 5, scope: !78)
!85 = !DILocation(line: 301, scope: !78)
!86 = !DILocation(line: 310, column: 5, scope: !78)
!87 = distinct !DISubprogram(name: "avr_default_features", linkageName: "avr_default_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89, !90}
!89 = !DILocalVariable(name: "feats", scope: !87, file: !1, line: 316, type: !17)
!90 = !DILocalVariable(name: "mid", scope: !87, file: !1, line: 317, type: !17)
!91 = !DILocation(line: 316, column: 5, scope: !87)
!92 = !DILocation(line: 316, scope: !87)
!93 = !DILocation(line: 317, column: 5, scope: !87)
!94 = !DILocation(line: 317, scope: !87)
!95 = !DILocation(line: 355, column: 5, scope: !87)
!96 = distinct !DISubprogram(name: "avr_panic_strategy", linkageName: "avr_panic_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!97 = !DILocation(line: 361, column: 5, scope: !96)
!98 = distinct !DISubprogram(name: "avr_stack_limit", linkageName: "avr_stack_limit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !99)
!99 = !{!100}
!100 = !DILocalVariable(name: "mid", scope: !98, file: !1, line: 367, type: !17)
!101 = !DILocation(line: 367, column: 5, scope: !98)
!102 = !DILocation(line: 367, scope: !98)
!103 = !DILocation(line: 368, column: 19, scope: !98)
!104 = !DILocation(line: 369, column: 19, scope: !98)
!105 = !DILocation(line: 370, column: 19, scope: !98)
!106 = !DILocation(line: 371, column: 19, scope: !98)
!107 = !DILocation(line: 372, column: 19, scope: !98)
!108 = !DILocation(line: 373, column: 19, scope: !98)
!109 = !DILocation(line: 374, column: 5, scope: !98)

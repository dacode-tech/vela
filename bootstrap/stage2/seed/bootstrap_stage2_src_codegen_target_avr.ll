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

declare i64 @println(i64)

declare i64 @eprintln(i64)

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

define i64 @AvrTargetCaps.__field_get_pointer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @AvrTargetCaps.__field_set_pointer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_flash_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %flash_size = load i64, ptr %f.ptr, align 8
  ret i64 %flash_size
}

define i64 @AvrTargetCaps.__field_set_flash_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_sram_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %sram_size = load i64, ptr %f.ptr, align 8
  ret i64 %sram_size
}

define i64 @AvrTargetCaps.__field_set_sram_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_eeprom_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %eeprom_size = load i64, ptr %f.ptr, align 8
  ret i64 %eeprom_size
}

define i64 @AvrTargetCaps.__field_set_eeprom_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_has_multiply(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %has_multiply = load i64, ptr %f.ptr, align 8
  ret i64 %has_multiply
}

define i64 @AvrTargetCaps.__field_set_has_multiply(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_has_jmp_call(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %has_jmp_call = load i64, ptr %f.ptr, align 8
  ret i64 %has_jmp_call
}

define i64 @AvrTargetCaps.__field_set_has_jmp_call(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_has_movw(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %has_movw = load i64, ptr %f.ptr, align 8
  ret i64 %has_movw
}

define i64 @AvrTargetCaps.__field_set_has_movw(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_has_lpm_x(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %has_lpm_x = load i64, ptr %f.ptr, align 8
  ret i64 %has_lpm_x
}

define i64 @AvrTargetCaps.__field_set_has_lpm_x(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_has_elpm(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %has_elpm = load i64, ptr %f.ptr, align 8
  ret i64 %has_elpm
}

define i64 @AvrTargetCaps.__field_set_has_elpm(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_num_io_registers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %num_io_registers = load i64, ptr %f.ptr, align 8
  ret i64 %num_io_registers
}

define i64 @AvrTargetCaps.__field_set_num_io_registers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_num_gp_registers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %num_gp_registers = load i64, ptr %f.ptr, align 8
  ret i64 %num_gp_registers
}

define i64 @AvrTargetCaps.__field_set_num_gp_registers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_interrupt_vectors(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %interrupt_vectors = load i64, ptr %f.ptr, align 8
  ret i64 %interrupt_vectors
}

define i64 @AvrTargetCaps.__field_set_interrupt_vectors(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrTargetCaps.__field_get_clock_mhz(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  %clock_mhz = load i64, ptr %f.ptr, align 8
  ret i64 %clock_mhz
}

define i64 @AvrTargetCaps.__field_set_clock_mhz(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_pointer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @AvrAbiInfo.__field_set_pointer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_stack_grows_down(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %stack_grows_down = load i64, ptr %f.ptr, align 8
  ret i64 %stack_grows_down
}

define i64 @AvrAbiInfo.__field_set_stack_grows_down(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_call_arg_regs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %call_arg_regs = load i64, ptr %f.ptr, align 8
  ret i64 %call_arg_regs
}

define i64 @AvrAbiInfo.__field_set_call_arg_regs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_return_reg_pairs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %return_reg_pairs = load i64, ptr %f.ptr, align 8
  ret i64 %return_reg_pairs
}

define i64 @AvrAbiInfo.__field_set_return_reg_pairs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_callee_saved_start(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %callee_saved_start = load i64, ptr %f.ptr, align 8
  ret i64 %callee_saved_start
}

define i64 @AvrAbiInfo.__field_set_callee_saved_start(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_callee_saved_end(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %callee_saved_end = load i64, ptr %f.ptr, align 8
  ret i64 %callee_saved_end
}

define i64 @AvrAbiInfo.__field_set_callee_saved_end(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_frame_pointer_reg(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %frame_pointer_reg = load i64, ptr %f.ptr, align 8
  ret i64 %frame_pointer_reg
}

define i64 @AvrAbiInfo.__field_set_frame_pointer_reg(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_frame_pointer_callee_saved(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %frame_pointer_callee_saved = load i64, ptr %f.ptr, align 8
  ret i64 %frame_pointer_callee_saved
}

define i64 @AvrAbiInfo.__field_set_frame_pointer_callee_saved(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrAbiInfo.__field_get_stack_pointer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %stack_pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %stack_pointer_size
}

define i64 @AvrAbiInfo.__field_set_stack_pointer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_endianness(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %endianness = load i64, ptr %f.ptr, align 8
  ret i64 %endianness
}

define i64 @AvrDataLayout.__field_set_endianness(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_pointer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @AvrDataLayout.__field_set_pointer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_pointer_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pointer_align = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_align
}

define i64 @AvrDataLayout.__field_set_pointer_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_i8_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %i8_align = load i64, ptr %f.ptr, align 8
  ret i64 %i8_align
}

define i64 @AvrDataLayout.__field_set_i8_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_i16_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %i16_align = load i64, ptr %f.ptr, align 8
  ret i64 %i16_align
}

define i64 @AvrDataLayout.__field_set_i16_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_i32_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %i32_align = load i64, ptr %f.ptr, align 8
  ret i64 %i32_align
}

define i64 @AvrDataLayout.__field_set_i32_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_f32_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %f32_align = load i64, ptr %f.ptr, align 8
  ret i64 %f32_align
}

define i64 @AvrDataLayout.__field_set_f32_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_stack_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %stack_align = load i64, ptr %f.ptr, align 8
  ret i64 %stack_align
}

define i64 @AvrDataLayout.__field_set_stack_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrDataLayout.__field_get_llvm_data_layout(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %llvm_data_layout = load i64, ptr %f.ptr, align 8
  ret i64 %llvm_data_layout
}

define i64 @AvrDataLayout.__field_set_llvm_data_layout(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_flash_start(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %flash_start = load i64, ptr %f.ptr, align 8
  ret i64 %flash_start
}

define i64 @AvrMemoryMap.__field_set_flash_start(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_flash_end(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %flash_end = load i64, ptr %f.ptr, align 8
  ret i64 %flash_end
}

define i64 @AvrMemoryMap.__field_set_flash_end(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_sram_start(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %sram_start = load i64, ptr %f.ptr, align 8
  ret i64 %sram_start
}

define i64 @AvrMemoryMap.__field_set_sram_start(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_sram_end(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %sram_end = load i64, ptr %f.ptr, align 8
  ret i64 %sram_end
}

define i64 @AvrMemoryMap.__field_set_sram_end(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_io_start(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %io_start = load i64, ptr %f.ptr, align 8
  ret i64 %io_start
}

define i64 @AvrMemoryMap.__field_set_io_start(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_io_end(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %io_end = load i64, ptr %f.ptr, align 8
  ret i64 %io_end
}

define i64 @AvrMemoryMap.__field_set_io_end(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_eeprom_start(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %eeprom_start = load i64, ptr %f.ptr, align 8
  ret i64 %eeprom_start
}

define i64 @AvrMemoryMap.__field_set_eeprom_start(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AvrMemoryMap.__field_get_eeprom_end(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %eeprom_end = load i64, ptr %f.ptr, align 8
  ret i64 %eeprom_end
}

define i64 @AvrMemoryMap.__field_set_eeprom_end(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @avr_mcu_id(i64 %0) !dbg !2 {
entry:
  %mcu = alloca i64, align 8
  store i64 %0, ptr %mcu, align 8
  %mcu1 = load i64, ptr %mcu, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %mcu1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next13
  %match.val = load i64, ptr %match.res, align 8, !dbg !9
  ret i64 99, !dbg !10

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !11

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !11
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !11

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !12

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !12
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !12

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !13

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !13
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !13

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !14

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !14
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !14

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !15

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !15
  br i1 %match.cmp15, label %match.arm14, label %match.end, !dbg !15

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !9
}

define i64 @avr_triple(i64 %0) !dbg !16 {
entry:
  %mcu = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %mcu, align 8, !dbg !10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !17
}

define i64 @avr_mcu_name(i64 %0) !dbg !18 {
entry:
  %mcu = alloca i64, align 8, !dbg !17
  store i64 %0, ptr %mcu, align 8, !dbg !17
  %mcu1 = load i64, ptr %mcu, align 8, !dbg !22, !tbaa !5
  %call = call i64 @avr_mcu_id(i64 %mcu1), !dbg !22
  %mid = alloca i64, align 8, !dbg !22
  store i64 %call, ptr %mid, align 8, !dbg !22
    #dbg_declare(ptr %mid, !20, !DIExpression(), !23)
  %eq = icmp eq i64 %call, 0, !dbg !22
  %eq.i64 = zext i1 %eq to i64, !dbg !22
  %cond = trunc i64 %eq.i64 to i1, !dbg !22
  br i1 %cond, label %then, label %else, !dbg !22

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !24

else:                                             ; preds = %entry
  br label %merge, !dbg !24

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !24
  %eq.i643 = zext i1 %eq2 to i64, !dbg !24
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !24
  br i1 %cond4, label %then5, label %else6, !dbg !24

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !25

else6:                                            ; preds = %merge
  br label %merge7, !dbg !25

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !25
  %eq.i649 = zext i1 %eq8 to i64, !dbg !25
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !25
  br i1 %cond10, label %then11, label %else12, !dbg !25

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !26

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !26

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !26
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !26
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !26
  br i1 %cond16, label %then17, label %else18, !dbg !26

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !27

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !27

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !27
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !27
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !27
  br i1 %cond22, label %then23, label %else24, !dbg !27

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !28

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !28

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %call, 5, !dbg !28
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !28
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !28
  br i1 %cond28, label %then29, label %else30, !dbg !28

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !29

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !29

merge31:                                          ; preds = %else30
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !30
}

define internal i64 @make_mega328p_caps() !dbg !31 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !32
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !32
  store i64 16, ptr %field, align 8, !dbg !32
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !32
  store i64 32768, ptr %field1, align 8, !dbg !32
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !32
  store i64 2048, ptr %field2, align 8, !dbg !32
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
  store i64 26, ptr %field11, align 8, !dbg !32
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !32
  store i64 16, ptr %field12, align 8, !dbg !32
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !32
  ret i64 %struct.i64, !dbg !32
}

declare noalias ptr @malloc(i32)

define internal i64 @make_mega2560_caps() !dbg !33 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !34
  store i64 16, ptr %field, align 8, !dbg !34
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !34
  store i64 262144, ptr %field1, align 8, !dbg !34
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !34
  store i64 8192, ptr %field2, align 8, !dbg !34
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !34
  store i64 4096, ptr %field3, align 8, !dbg !34
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !34
  store i64 1, ptr %field4, align 8, !dbg !34
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !34
  store i64 1, ptr %field5, align 8, !dbg !34
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !34
  store i64 1, ptr %field6, align 8, !dbg !34
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !34
  store i64 1, ptr %field7, align 8, !dbg !34
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !34
  store i64 1, ptr %field8, align 8, !dbg !34
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !34
  store i64 64, ptr %field9, align 8, !dbg !34
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !34
  store i64 32, ptr %field10, align 8, !dbg !34
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !34
  store i64 57, ptr %field11, align 8, !dbg !34
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !34
  store i64 16, ptr %field12, align 8, !dbg !34
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !34
  ret i64 %struct.i64, !dbg !34
}

define internal i64 @make_mega32u4_caps() !dbg !35 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !36
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !36
  store i64 16, ptr %field, align 8, !dbg !36
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !36
  store i64 32768, ptr %field1, align 8, !dbg !36
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !36
  store i64 2560, ptr %field2, align 8, !dbg !36
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !36
  store i64 1024, ptr %field3, align 8, !dbg !36
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !36
  store i64 1, ptr %field4, align 8, !dbg !36
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !36
  store i64 1, ptr %field5, align 8, !dbg !36
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !36
  store i64 1, ptr %field6, align 8, !dbg !36
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !36
  store i64 1, ptr %field7, align 8, !dbg !36
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !36
  store i64 0, ptr %field8, align 8, !dbg !36
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !36
  store i64 64, ptr %field9, align 8, !dbg !36
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !36
  store i64 32, ptr %field10, align 8, !dbg !36
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !36
  store i64 43, ptr %field11, align 8, !dbg !36
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !36
  store i64 16, ptr %field12, align 8, !dbg !36
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !36
  ret i64 %struct.i64, !dbg !36
}

define internal i64 @make_tiny85_caps() !dbg !37 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !38
  store i64 16, ptr %field, align 8, !dbg !38
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !38
  store i64 8192, ptr %field1, align 8, !dbg !38
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !38
  store i64 512, ptr %field2, align 8, !dbg !38
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !38
  store i64 512, ptr %field3, align 8, !dbg !38
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !38
  store i64 0, ptr %field4, align 8, !dbg !38
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !38
  store i64 0, ptr %field5, align 8, !dbg !38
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
  store i64 15, ptr %field11, align 8, !dbg !38
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !38
  store i64 8, ptr %field12, align 8, !dbg !38
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !38
  ret i64 %struct.i64, !dbg !38
}

define internal i64 @make_tiny13a_caps() !dbg !39 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !40
  store i64 16, ptr %field, align 8, !dbg !40
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !40
  store i64 1024, ptr %field1, align 8, !dbg !40
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !40
  store i64 64, ptr %field2, align 8, !dbg !40
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !40
  store i64 64, ptr %field3, align 8, !dbg !40
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !40
  store i64 0, ptr %field4, align 8, !dbg !40
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !40
  store i64 0, ptr %field5, align 8, !dbg !40
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !40
  store i64 0, ptr %field6, align 8, !dbg !40
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !40
  store i64 0, ptr %field7, align 8, !dbg !40
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !40
  store i64 0, ptr %field8, align 8, !dbg !40
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !40
  store i64 64, ptr %field9, align 8, !dbg !40
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !40
  store i64 32, ptr %field10, align 8, !dbg !40
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !40
  store i64 10, ptr %field11, align 8, !dbg !40
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !40
  store i64 1, ptr %field12, align 8, !dbg !40
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !40
  ret i64 %struct.i64, !dbg !40
}

define internal i64 @make_mega4809_caps() !dbg !41 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !42
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !42
  store i64 16, ptr %field, align 8, !dbg !42
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !42
  store i64 49152, ptr %field1, align 8, !dbg !42
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !42
  store i64 6144, ptr %field2, align 8, !dbg !42
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !42
  store i64 256, ptr %field3, align 8, !dbg !42
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !42
  store i64 1, ptr %field4, align 8, !dbg !42
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !42
  store i64 1, ptr %field5, align 8, !dbg !42
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !42
  store i64 1, ptr %field6, align 8, !dbg !42
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !42
  store i64 1, ptr %field7, align 8, !dbg !42
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !42
  store i64 0, ptr %field8, align 8, !dbg !42
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !42
  store i64 64, ptr %field9, align 8, !dbg !42
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !42
  store i64 32, ptr %field10, align 8, !dbg !42
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !42
  store i64 40, ptr %field11, align 8, !dbg !42
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !42
  store i64 20, ptr %field12, align 8, !dbg !42
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !42
  ret i64 %struct.i64, !dbg !42
}

define i64 @avr_target_caps(i64 %0) !dbg !43 {
entry:
  %mcu = alloca i64, align 8, !dbg !42
  store i64 %0, ptr %mcu, align 8, !dbg !42
  %mcu1 = load i64, ptr %mcu, align 8, !dbg !46, !tbaa !5
  %call = call i64 @avr_mcu_id(i64 %mcu1), !dbg !46
  %mid = alloca i64, align 8, !dbg !46
  store i64 %call, ptr %mid, align 8, !dbg !46
    #dbg_declare(ptr %mid, !45, !DIExpression(), !47)
  %eq = icmp eq i64 %call, 0, !dbg !46
  %eq.i64 = zext i1 %eq to i64, !dbg !46
  %cond = trunc i64 %eq.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  %call2 = call i64 @make_mega328p_caps(), !dbg !48
  ret i64 %call2, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %eq3 = icmp eq i64 %call, 1, !dbg !48
  %eq.i644 = zext i1 %eq3 to i64, !dbg !48
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !48
  br i1 %cond5, label %then6, label %else7, !dbg !48

then6:                                            ; preds = %merge
  %call9 = call i64 @make_mega2560_caps(), !dbg !49
  ret i64 %call9, !dbg !49

else7:                                            ; preds = %merge
  br label %merge8, !dbg !49

merge8:                                           ; preds = %else7
  %eq10 = icmp eq i64 %call, 2, !dbg !49
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !49
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !49
  br i1 %cond12, label %then13, label %else14, !dbg !49

then13:                                           ; preds = %merge8
  %call16 = call i64 @make_mega32u4_caps(), !dbg !50
  ret i64 %call16, !dbg !50

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !50

merge15:                                          ; preds = %else14
  %eq17 = icmp eq i64 %call, 3, !dbg !50
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !50
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !50
  br i1 %cond19, label %then20, label %else21, !dbg !50

then20:                                           ; preds = %merge15
  %call23 = call i64 @make_tiny85_caps(), !dbg !51
  ret i64 %call23, !dbg !51

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !51

merge22:                                          ; preds = %else21
  %eq24 = icmp eq i64 %call, 4, !dbg !51
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !51
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !51
  br i1 %cond26, label %then27, label %else28, !dbg !51

then27:                                           ; preds = %merge22
  %call30 = call i64 @make_tiny13a_caps(), !dbg !52
  ret i64 %call30, !dbg !52

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !52

merge29:                                          ; preds = %else28
  %eq31 = icmp eq i64 %call, 5, !dbg !52
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !52
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !52
  br i1 %cond33, label %then34, label %else35, !dbg !52

then34:                                           ; preds = %merge29
  %call37 = call i64 @make_mega4809_caps(), !dbg !53
  ret i64 %call37, !dbg !53

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !53

merge36:                                          ; preds = %else35
  %call38 = call i64 @make_mega328p_caps(), !dbg !54
  ret i64 %call38, !dbg !54
}

define i64 @avr_abi_info() !dbg !55 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !56
  store i64 16, ptr %field, align 8, !dbg !56
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !56
  store i64 1, ptr %field1, align 8, !dbg !56
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !56
  store i64 9, ptr %field2, align 8, !dbg !56
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !56
  store i64 4, ptr %field3, align 8, !dbg !56
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !56
  store i64 2, ptr %field4, align 8, !dbg !56
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !56
  store i64 17, ptr %field5, align 8, !dbg !56
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !56
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !56
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !56
  store i64 1, ptr %field7, align 8, !dbg !56
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !56
  store i64 16, ptr %field8, align 8, !dbg !56
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !56
  ret i64 %struct.i64, !dbg !56
}

define i64 @avr_data_layout() !dbg !57 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !58
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !58
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !58
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !58
  store i64 16, ptr %field1, align 8, !dbg !58
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !58
  store i64 1, ptr %field2, align 8, !dbg !58
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !58
  store i64 1, ptr %field3, align 8, !dbg !58
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !58
  store i64 1, ptr %field4, align 8, !dbg !58
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !58
  store i64 1, ptr %field5, align 8, !dbg !58
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !58
  store i64 1, ptr %field6, align 8, !dbg !58
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !58
  store i64 1, ptr %field7, align 8, !dbg !58
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !58
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !58
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !58
  ret i64 %struct.i64, !dbg !58
}

define i64 @avr_memory_map(i64 %0) !dbg !59 {
entry:
  %mcu = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %mcu, align 8, !dbg !58
  %mcu1 = load i64, ptr %mcu, align 8, !dbg !62, !tbaa !5
  %call = call i64 @avr_mcu_id(i64 %mcu1), !dbg !62
  %mid = alloca i64, align 8, !dbg !62
  store i64 %call, ptr %mid, align 8, !dbg !62
    #dbg_declare(ptr %mid, !61, !DIExpression(), !63)
  %eq = icmp eq i64 %call, 0, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !64
  store i64 0, ptr %field, align 8, !dbg !64
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !64
  store i64 32767, ptr %field2, align 8, !dbg !64
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !64
  store i64 256, ptr %field3, align 8, !dbg !64
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !64
  store i64 2303, ptr %field4, align 8, !dbg !64
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !64
  store i64 32, ptr %field5, align 8, !dbg !64
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !64
  store i64 95, ptr %field6, align 8, !dbg !64
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !64
  store i64 0, ptr %field7, align 8, !dbg !64
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !64
  store i64 1023, ptr %field8, align 8, !dbg !64
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !64
  ret i64 %struct.i64, !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %eq9 = icmp eq i64 %call, 1, !dbg !64
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !64
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !64
  br i1 %cond11, label %then12, label %else13, !dbg !64

then12:                                           ; preds = %merge
  %struct15 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !65
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 0, !dbg !65
  store i64 0, ptr %field16, align 8, !dbg !65
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 1, !dbg !65
  store i64 262143, ptr %field17, align 8, !dbg !65
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 2, !dbg !65
  store i64 512, ptr %field18, align 8, !dbg !65
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 3, !dbg !65
  store i64 8703, ptr %field19, align 8, !dbg !65
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 4, !dbg !65
  store i64 32, ptr %field20, align 8, !dbg !65
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 5, !dbg !65
  store i64 95, ptr %field21, align 8, !dbg !65
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 6, !dbg !65
  store i64 0, ptr %field22, align 8, !dbg !65
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct15, i32 0, i32 7, !dbg !65
  store i64 4095, ptr %field23, align 8, !dbg !65
  %struct.i6424 = ptrtoint ptr %struct15 to i64, !dbg !65
  ret i64 %struct.i6424, !dbg !65

else13:                                           ; preds = %merge
  br label %merge14, !dbg !65

merge14:                                          ; preds = %else13
  %eq25 = icmp eq i64 %call, 2, !dbg !65
  %eq.i6426 = zext i1 %eq25 to i64, !dbg !65
  %cond27 = trunc i64 %eq.i6426 to i1, !dbg !65
  br i1 %cond27, label %then28, label %else29, !dbg !65

then28:                                           ; preds = %merge14
  %struct31 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 0, !dbg !66
  store i64 0, ptr %field32, align 8, !dbg !66
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 1, !dbg !66
  store i64 32767, ptr %field33, align 8, !dbg !66
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 2, !dbg !66
  store i64 256, ptr %field34, align 8, !dbg !66
  %field35 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 3, !dbg !66
  store i64 2815, ptr %field35, align 8, !dbg !66
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 4, !dbg !66
  store i64 32, ptr %field36, align 8, !dbg !66
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 5, !dbg !66
  store i64 95, ptr %field37, align 8, !dbg !66
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 6, !dbg !66
  store i64 0, ptr %field38, align 8, !dbg !66
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct31, i32 0, i32 7, !dbg !66
  store i64 1023, ptr %field39, align 8, !dbg !66
  %struct.i6440 = ptrtoint ptr %struct31 to i64, !dbg !66
  ret i64 %struct.i6440, !dbg !66

else29:                                           ; preds = %merge14
  br label %merge30, !dbg !66

merge30:                                          ; preds = %else29
  %eq41 = icmp eq i64 %call, 3, !dbg !66
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !66
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !66
  br i1 %cond43, label %then44, label %else45, !dbg !66

then44:                                           ; preds = %merge30
  %struct47 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !67
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 0, !dbg !67
  store i64 0, ptr %field48, align 8, !dbg !67
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 1, !dbg !67
  store i64 8191, ptr %field49, align 8, !dbg !67
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 2, !dbg !67
  store i64 96, ptr %field50, align 8, !dbg !67
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 3, !dbg !67
  store i64 607, ptr %field51, align 8, !dbg !67
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 4, !dbg !67
  store i64 32, ptr %field52, align 8, !dbg !67
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 5, !dbg !67
  store i64 95, ptr %field53, align 8, !dbg !67
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 6, !dbg !67
  store i64 0, ptr %field54, align 8, !dbg !67
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct47, i32 0, i32 7, !dbg !67
  store i64 511, ptr %field55, align 8, !dbg !67
  %struct.i6456 = ptrtoint ptr %struct47 to i64, !dbg !67
  ret i64 %struct.i6456, !dbg !67

else45:                                           ; preds = %merge30
  br label %merge46, !dbg !67

merge46:                                          ; preds = %else45
  %eq57 = icmp eq i64 %call, 4, !dbg !67
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !67
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !67
  br i1 %cond59, label %then60, label %else61, !dbg !67

then60:                                           ; preds = %merge46
  %struct63 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !68
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 0, !dbg !68
  store i64 0, ptr %field64, align 8, !dbg !68
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 1, !dbg !68
  store i64 1023, ptr %field65, align 8, !dbg !68
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 2, !dbg !68
  store i64 96, ptr %field66, align 8, !dbg !68
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 3, !dbg !68
  store i64 159, ptr %field67, align 8, !dbg !68
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 4, !dbg !68
  store i64 32, ptr %field68, align 8, !dbg !68
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 5, !dbg !68
  store i64 95, ptr %field69, align 8, !dbg !68
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 6, !dbg !68
  store i64 0, ptr %field70, align 8, !dbg !68
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct63, i32 0, i32 7, !dbg !68
  store i64 63, ptr %field71, align 8, !dbg !68
  %struct.i6472 = ptrtoint ptr %struct63 to i64, !dbg !68
  ret i64 %struct.i6472, !dbg !68

else61:                                           ; preds = %merge46
  br label %merge62, !dbg !68

merge62:                                          ; preds = %else61
  %struct73 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !69
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct73, i32 0, i32 0, !dbg !69
  store i64 0, ptr %field74, align 8, !dbg !69
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct73, i32 0, i32 1, !dbg !69
  store i64 49151, ptr %field75, align 8, !dbg !69
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct73, i32 0, i32 2, !dbg !69
  store i64 10240, ptr %field76, align 8, !dbg !69
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct73, i32 0, i32 3, !dbg !69
  store i64 16383, ptr %field77, align 8, !dbg !69
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct73, i32 0, i32 4, !dbg !69
  store i64 0, ptr %field78, align 8, !dbg !69
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct73, i32 0, i32 5, !dbg !69
  store i64 63, ptr %field79, align 8, !dbg !69
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct73, i32 0, i32 6, !dbg !69
  store i64 0, ptr %field80, align 8, !dbg !69
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct73, i32 0, i32 7, !dbg !69
  store i64 255, ptr %field81, align 8, !dbg !69
  %struct.i6482 = ptrtoint ptr %struct73 to i64, !dbg !69
  ret i64 %struct.i6482, !dbg !69
}

define i64 @avr_validate_mcu(i64 %0, i64 %1) !dbg !70 {
entry:
  %mcu = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %mcu, align 8, !dbg !69
  %code_size = alloca i64, align 8, !dbg !69
  store i64 %1, ptr %code_size, align 8, !dbg !69
  %mcu1 = load i64, ptr %mcu, align 8, !dbg !73, !tbaa !5
  %call = call i64 @avr_mcu_id(i64 %mcu1), !dbg !73
  %mid = alloca i64, align 8, !dbg !73
  store i64 %call, ptr %mid, align 8, !dbg !73
    #dbg_declare(ptr %mid, !72, !DIExpression(), !74)
  %eq = icmp eq i64 %call, 0, !dbg !73
  %eq.i64 = zext i1 %eq to i64, !dbg !73
  %cond = trunc i64 %eq.i64 to i1, !dbg !73
  br i1 %cond, label %then, label %else, !dbg !73

then:                                             ; preds = %entry
  %code_size2 = load i64, ptr %code_size, align 8, !dbg !73, !tbaa !5
  %gt = icmp sgt i64 %code_size2, 32768, !dbg !73
  %gt.i64 = zext i1 %gt to i64, !dbg !73
  %cond3 = trunc i64 %gt.i64 to i1, !dbg !73
  br i1 %cond3, label %then4, label %else5, !dbg !73

else:                                             ; preds = %entry
  br label %merge, !dbg !75

merge:                                            ; preds = %else, %merge6
  %ifval = phi i64 [ 0, %merge6 ], [ 0, %else ], !dbg !75
  %eq7 = icmp eq i64 %call, 1, !dbg !75
  %eq.i648 = zext i1 %eq7 to i64, !dbg !75
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !75
  br i1 %cond9, label %then10, label %else11, !dbg !75

then4:                                            ; preds = %then
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !75

else5:                                            ; preds = %then
  br label %merge6, !dbg !75

merge6:                                           ; preds = %else5
  br label %merge, !dbg !75

then10:                                           ; preds = %merge
  %code_size13 = load i64, ptr %code_size, align 8, !dbg !75, !tbaa !5
  %gt14 = icmp sgt i64 %code_size13, 262144, !dbg !75
  %gt.i6415 = zext i1 %gt14 to i64, !dbg !75
  %cond16 = trunc i64 %gt.i6415 to i1, !dbg !75
  br i1 %cond16, label %then17, label %else18, !dbg !75

else11:                                           ; preds = %merge
  br label %merge12, !dbg !76

merge12:                                          ; preds = %else11, %merge19
  %ifval20 = phi i64 [ 0, %merge19 ], [ 0, %else11 ], !dbg !76
  %eq21 = icmp eq i64 %call, 2, !dbg !76
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !76
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !76
  br i1 %cond23, label %then24, label %else25, !dbg !76

then17:                                           ; preds = %then10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !76

else18:                                           ; preds = %then10
  br label %merge19, !dbg !76

merge19:                                          ; preds = %else18
  br label %merge12, !dbg !76

then24:                                           ; preds = %merge12
  %code_size27 = load i64, ptr %code_size, align 8, !dbg !76, !tbaa !5
  %gt28 = icmp sgt i64 %code_size27, 32768, !dbg !76
  %gt.i6429 = zext i1 %gt28 to i64, !dbg !76
  %cond30 = trunc i64 %gt.i6429 to i1, !dbg !76
  br i1 %cond30, label %then31, label %else32, !dbg !76

else25:                                           ; preds = %merge12
  br label %merge26, !dbg !77

merge26:                                          ; preds = %else25, %merge33
  %ifval34 = phi i64 [ 0, %merge33 ], [ 0, %else25 ], !dbg !77
  %eq35 = icmp eq i64 %call, 3, !dbg !77
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !77
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !77
  br i1 %cond37, label %then38, label %else39, !dbg !77

then31:                                           ; preds = %then24
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !77

else32:                                           ; preds = %then24
  br label %merge33, !dbg !77

merge33:                                          ; preds = %else32
  br label %merge26, !dbg !77

then38:                                           ; preds = %merge26
  %code_size41 = load i64, ptr %code_size, align 8, !dbg !77, !tbaa !5
  %gt42 = icmp sgt i64 %code_size41, 8192, !dbg !77
  %gt.i6443 = zext i1 %gt42 to i64, !dbg !77
  %cond44 = trunc i64 %gt.i6443 to i1, !dbg !77
  br i1 %cond44, label %then45, label %else46, !dbg !77

else39:                                           ; preds = %merge26
  br label %merge40, !dbg !78

merge40:                                          ; preds = %else39, %merge47
  %ifval48 = phi i64 [ 0, %merge47 ], [ 0, %else39 ], !dbg !78
  %eq49 = icmp eq i64 %call, 4, !dbg !78
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !78
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !78
  br i1 %cond51, label %then52, label %else53, !dbg !78

then45:                                           ; preds = %then38
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !78

else46:                                           ; preds = %then38
  br label %merge47, !dbg !78

merge47:                                          ; preds = %else46
  br label %merge40, !dbg !78

then52:                                           ; preds = %merge40
  %code_size55 = load i64, ptr %code_size, align 8, !dbg !78, !tbaa !5
  %gt56 = icmp sgt i64 %code_size55, 1024, !dbg !78
  %gt.i6457 = zext i1 %gt56 to i64, !dbg !78
  %cond58 = trunc i64 %gt.i6457 to i1, !dbg !78
  br i1 %cond58, label %then59, label %else60, !dbg !78

else53:                                           ; preds = %merge40
  br label %merge54, !dbg !79

merge54:                                          ; preds = %else53, %merge61
  %ifval62 = phi i64 [ 0, %merge61 ], [ 0, %else53 ], !dbg !79
  %eq63 = icmp eq i64 %call, 5, !dbg !79
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !79
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !79
  br i1 %cond65, label %then66, label %else67, !dbg !79

then59:                                           ; preds = %then52
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !79

else60:                                           ; preds = %then52
  br label %merge61, !dbg !79

merge61:                                          ; preds = %else60
  br label %merge54, !dbg !79

then66:                                           ; preds = %merge54
  %code_size69 = load i64, ptr %code_size, align 8, !dbg !79, !tbaa !5
  %gt70 = icmp sgt i64 %code_size69, 49152, !dbg !79
  %gt.i6471 = zext i1 %gt70 to i64, !dbg !79
  %cond72 = trunc i64 %gt.i6471 to i1, !dbg !79
  br i1 %cond72, label %then73, label %else74, !dbg !79

else67:                                           ; preds = %merge54
  br label %merge68, !dbg !80

merge68:                                          ; preds = %else67, %merge75
  %ifval76 = phi i64 [ 0, %merge75 ], [ 0, %else67 ], !dbg !80
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !81

then73:                                           ; preds = %then66
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !80

else74:                                           ; preds = %then66
  br label %merge75, !dbg !80

merge75:                                          ; preds = %else74
  br label %merge68, !dbg !80
}

define i64 @avr_linker_flags(i64 %0) !dbg !82 {
entry:
  %mcu = alloca i64, align 8, !dbg !81
  store i64 %0, ptr %mcu, align 8, !dbg !81
  %flags = alloca i64, align 8, !dbg !86
  %call = call i64 @List.new(), !dbg !86
  store i64 %call, ptr %flags, align 8, !dbg !86, !tbaa !5
    #dbg_declare(ptr %flags, !84, !DIExpression(), !87)
  %mcu1 = load i64, ptr %mcu, align 8, !dbg !88, !tbaa !5
  %call2 = call i64 @avr_mcu_id(i64 %mcu1), !dbg !88
  %mid = alloca i64, align 8, !dbg !88
  store i64 %call2, ptr %mid, align 8, !dbg !88
    #dbg_declare(ptr %mid, !85, !DIExpression(), !89)
  %eq = icmp eq i64 %call2, 0, !dbg !88
  %eq.i64 = zext i1 %eq to i64, !dbg !88
  %cond = trunc i64 %eq.i64 to i1, !dbg !88
  br i1 %cond, label %then, label %else, !dbg !88

then:                                             ; preds = %entry
  %flags3 = load i64, ptr %flags, align 8, !dbg !88, !tbaa !5
  %call4 = call i64 @List.push(i64 %flags3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !88
  br label %merge, !dbg !88

else:                                             ; preds = %entry
  br label %merge, !dbg !88

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !88
  %eq5 = icmp eq i64 %call2, 1, !dbg !88
  %eq.i646 = zext i1 %eq5 to i64, !dbg !88
  %cond7 = trunc i64 %eq.i646 to i1, !dbg !88
  br i1 %cond7, label %then8, label %else9, !dbg !88

then8:                                            ; preds = %merge
  %flags11 = load i64, ptr %flags, align 8, !dbg !88, !tbaa !5
  %call12 = call i64 @List.push(i64 %flags11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !88
  br label %merge10, !dbg !88

else9:                                            ; preds = %merge
  br label %merge10, !dbg !88

merge10:                                          ; preds = %else9, %then8
  %ifval13 = phi i64 [ %call12, %then8 ], [ 0, %else9 ], !dbg !88
  %eq14 = icmp eq i64 %call2, 2, !dbg !88
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !88
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !88
  br i1 %cond16, label %then17, label %else18, !dbg !88

then17:                                           ; preds = %merge10
  %flags20 = load i64, ptr %flags, align 8, !dbg !88, !tbaa !5
  %call21 = call i64 @List.push(i64 %flags20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !88
  br label %merge19, !dbg !88

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !88

merge19:                                          ; preds = %else18, %then17
  %ifval22 = phi i64 [ %call21, %then17 ], [ 0, %else18 ], !dbg !88
  %eq23 = icmp eq i64 %call2, 3, !dbg !88
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !88
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !88
  br i1 %cond25, label %then26, label %else27, !dbg !88

then26:                                           ; preds = %merge19
  %flags29 = load i64, ptr %flags, align 8, !dbg !88, !tbaa !5
  %call30 = call i64 @List.push(i64 %flags29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !88
  br label %merge28, !dbg !88

else27:                                           ; preds = %merge19
  br label %merge28, !dbg !88

merge28:                                          ; preds = %else27, %then26
  %ifval31 = phi i64 [ %call30, %then26 ], [ 0, %else27 ], !dbg !88
  %eq32 = icmp eq i64 %call2, 4, !dbg !88
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !88
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !88
  br i1 %cond34, label %then35, label %else36, !dbg !88

then35:                                           ; preds = %merge28
  %flags38 = load i64, ptr %flags, align 8, !dbg !88, !tbaa !5
  %call39 = call i64 @List.push(i64 %flags38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !88
  br label %merge37, !dbg !88

else36:                                           ; preds = %merge28
  br label %merge37, !dbg !88

merge37:                                          ; preds = %else36, %then35
  %ifval40 = phi i64 [ %call39, %then35 ], [ 0, %else36 ], !dbg !88
  %eq41 = icmp eq i64 %call2, 5, !dbg !88
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !88
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !88
  br i1 %cond43, label %then44, label %else45, !dbg !88

then44:                                           ; preds = %merge37
  %flags47 = load i64, ptr %flags, align 8, !dbg !88, !tbaa !5
  %call48 = call i64 @List.push(i64 %flags47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !88
  br label %merge46, !dbg !88

else45:                                           ; preds = %merge37
  br label %merge46, !dbg !88

merge46:                                          ; preds = %else45, %then44
  %ifval49 = phi i64 [ %call48, %then44 ], [ 0, %else45 ], !dbg !88
  %flags50 = load i64, ptr %flags, align 8, !dbg !88, !tbaa !5
  %call51 = call i64 @List.push(i64 %flags50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !88
  %flags52 = load i64, ptr %flags, align 8, !dbg !88, !tbaa !5
  %call53 = call i64 @List.push(i64 %flags52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !88
  %flags54 = load i64, ptr %flags, align 8, !dbg !90, !tbaa !5
  ret i64 %flags54, !dbg !90
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define i64 @avr_default_features(i64 %0) !dbg !91 {
entry:
  %mcu = alloca i64, align 8, !dbg !90
  store i64 %0, ptr %mcu, align 8, !dbg !90
  %feats = alloca i64, align 8, !dbg !95
  %call = call i64 @List.new(), !dbg !95
  store i64 %call, ptr %feats, align 8, !dbg !95, !tbaa !5
    #dbg_declare(ptr %feats, !93, !DIExpression(), !96)
  %mcu1 = load i64, ptr %mcu, align 8, !dbg !97, !tbaa !5
  %call2 = call i64 @avr_mcu_id(i64 %mcu1), !dbg !97
  %mid = alloca i64, align 8, !dbg !97
  store i64 %call2, ptr %mid, align 8, !dbg !97
    #dbg_declare(ptr %mid, !94, !DIExpression(), !98)
  %eq = icmp eq i64 %call2, 0, !dbg !97
  %eq.i64 = zext i1 %eq to i64, !dbg !97
  %cond = trunc i64 %eq.i64 to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

then:                                             ; preds = %entry
  %feats3 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call4 = call i64 @List.push(i64 %feats3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !97
  %feats5 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call6 = call i64 @List.push(i64 %feats5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !97
  %feats7 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call8 = call i64 @List.push(i64 %feats7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !97
  %feats9 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call10 = call i64 @List.push(i64 %feats9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !97
  %feats11 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call12 = call i64 @List.push(i64 %feats11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !97
  br label %merge, !dbg !97

else:                                             ; preds = %entry
  br label %merge, !dbg !97

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ], !dbg !97
  %eq13 = icmp eq i64 %call2, 1, !dbg !97
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !97
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !97
  br i1 %cond15, label %then16, label %else17, !dbg !97

then16:                                           ; preds = %merge
  %feats19 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call20 = call i64 @List.push(i64 %feats19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !97
  %feats21 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call22 = call i64 @List.push(i64 %feats21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !97
  %feats23 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call24 = call i64 @List.push(i64 %feats23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !97
  %feats25 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call26 = call i64 @List.push(i64 %feats25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !97
  %feats27 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call28 = call i64 @List.push(i64 %feats27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !97
  %feats29 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call30 = call i64 @List.push(i64 %feats29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !97
  br label %merge18, !dbg !97

else17:                                           ; preds = %merge
  br label %merge18, !dbg !97

merge18:                                          ; preds = %else17, %then16
  %ifval31 = phi i64 [ %call30, %then16 ], [ 0, %else17 ], !dbg !97
  %eq32 = icmp eq i64 %call2, 2, !dbg !97
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !97
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !97
  br i1 %cond34, label %then35, label %else36, !dbg !97

then35:                                           ; preds = %merge18
  %feats38 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call39 = call i64 @List.push(i64 %feats38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !97
  %feats40 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call41 = call i64 @List.push(i64 %feats40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !97
  %feats42 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call43 = call i64 @List.push(i64 %feats42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !97
  %feats44 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call45 = call i64 @List.push(i64 %feats44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !97
  %feats46 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call47 = call i64 @List.push(i64 %feats46, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !97
  br label %merge37, !dbg !97

else36:                                           ; preds = %merge18
  br label %merge37, !dbg !97

merge37:                                          ; preds = %else36, %then35
  %ifval48 = phi i64 [ %call47, %then35 ], [ 0, %else36 ], !dbg !97
  %eq49 = icmp eq i64 %call2, 3, !dbg !97
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !97
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !97
  br i1 %cond51, label %then52, label %else53, !dbg !97

then52:                                           ; preds = %merge37
  %feats55 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call56 = call i64 @List.push(i64 %feats55, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !97
  %feats57 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call58 = call i64 @List.push(i64 %feats57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !97
  %feats59 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call60 = call i64 @List.push(i64 %feats59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !97
  br label %merge54, !dbg !97

else53:                                           ; preds = %merge37
  br label %merge54, !dbg !97

merge54:                                          ; preds = %else53, %then52
  %ifval61 = phi i64 [ %call60, %then52 ], [ 0, %else53 ], !dbg !97
  %eq62 = icmp eq i64 %call2, 4, !dbg !97
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !97
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !97
  br i1 %cond64, label %then65, label %else66, !dbg !97

then65:                                           ; preds = %merge54
  %feats68 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call69 = call i64 @List.push(i64 %feats68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !97
  br label %merge67, !dbg !97

else66:                                           ; preds = %merge54
  br label %merge67, !dbg !97

merge67:                                          ; preds = %else66, %then65
  %ifval70 = phi i64 [ %call69, %then65 ], [ 0, %else66 ], !dbg !97
  %eq71 = icmp eq i64 %call2, 5, !dbg !97
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !97
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !97
  br i1 %cond73, label %then74, label %else75, !dbg !97

then74:                                           ; preds = %merge67
  %feats77 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call78 = call i64 @List.push(i64 %feats77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !97
  %feats79 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call80 = call i64 @List.push(i64 %feats79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !97
  %feats81 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call82 = call i64 @List.push(i64 %feats81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !97
  %feats83 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call84 = call i64 @List.push(i64 %feats83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !97
  %feats85 = load i64, ptr %feats, align 8, !dbg !97, !tbaa !5
  %call86 = call i64 @List.push(i64 %feats85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !97
  br label %merge76, !dbg !97

else75:                                           ; preds = %merge67
  br label %merge76, !dbg !97

merge76:                                          ; preds = %else75, %then74
  %ifval87 = phi i64 [ %call86, %then74 ], [ 0, %else75 ], !dbg !97
  %feats88 = load i64, ptr %feats, align 8, !dbg !99, !tbaa !5
  ret i64 %feats88, !dbg !99
}

define i64 @avr_panic_strategy() !dbg !100 {
entry:
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), !dbg !101
}

define i64 @avr_stack_limit(i64 %0) !dbg !102 {
entry:
  %mcu = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %mcu, align 8, !dbg !101
  %mcu1 = load i64, ptr %mcu, align 8, !dbg !105, !tbaa !5
  %call = call i64 @avr_mcu_id(i64 %mcu1), !dbg !105
  %mid = alloca i64, align 8, !dbg !105
  store i64 %call, ptr %mid, align 8, !dbg !105
    #dbg_declare(ptr %mid, !104, !DIExpression(), !106)
  %eq = icmp eq i64 %call, 0, !dbg !105
  %eq.i64 = zext i1 %eq to i64, !dbg !105
  %cond = trunc i64 %eq.i64 to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  ret i64 1536, !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !107
  %eq.i643 = zext i1 %eq2 to i64, !dbg !107
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !107
  br i1 %cond4, label %then5, label %else6, !dbg !107

then5:                                            ; preds = %merge
  ret i64 6144, !dbg !108

else6:                                            ; preds = %merge
  br label %merge7, !dbg !108

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !108
  %eq.i649 = zext i1 %eq8 to i64, !dbg !108
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !108
  br i1 %cond10, label %then11, label %else12, !dbg !108

then11:                                           ; preds = %merge7
  ret i64 1920, !dbg !109

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !109

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !109
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !109
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !109
  br i1 %cond16, label %then17, label %else18, !dbg !109

then17:                                           ; preds = %merge13
  ret i64 384, !dbg !110

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !110

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !110
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !110
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !110
  br i1 %cond22, label %then23, label %else24, !dbg !110

then23:                                           ; preds = %merge19
  ret i64 48, !dbg !111

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !111

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %call, 5, !dbg !111
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !111
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !111
  br i1 %cond28, label %then29, label %else30, !dbg !111

then29:                                           ; preds = %merge25
  ret i64 4608, !dbg !112

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !112

merge31:                                          ; preds = %else30
  ret i64 0, !dbg !113
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/target/avr.vl", directory: ".")
!2 = distinct !DISubprogram(name: "avr_mcu_id", linkageName: "avr_mcu_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 80, column: 32, scope: !2)
!10 = !DILocation(line: 82, column: 5, scope: !2)
!11 = !DILocation(line: 75, column: 32, scope: !2)
!12 = !DILocation(line: 76, column: 32, scope: !2)
!13 = !DILocation(line: 77, column: 32, scope: !2)
!14 = !DILocation(line: 78, column: 32, scope: !2)
!15 = !DILocation(line: 79, column: 32, scope: !2)
!16 = distinct !DISubprogram(name: "avr_triple", linkageName: "avr_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 88, column: 5, scope: !16)
!18 = distinct !DISubprogram(name: "avr_mcu_name", linkageName: "avr_mcu_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!19 = !{!20}
!20 = !DILocalVariable(name: "mid", scope: !18, file: !1, line: 94, type: !21)
!21 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!22 = !DILocation(line: 94, column: 5, scope: !18)
!23 = !DILocation(line: 94, scope: !18)
!24 = !DILocation(line: 95, column: 19, scope: !18)
!25 = !DILocation(line: 96, column: 19, scope: !18)
!26 = !DILocation(line: 97, column: 19, scope: !18)
!27 = !DILocation(line: 98, column: 19, scope: !18)
!28 = !DILocation(line: 99, column: 19, scope: !18)
!29 = !DILocation(line: 100, column: 19, scope: !18)
!30 = !DILocation(line: 101, column: 5, scope: !18)
!31 = distinct !DISubprogram(name: "make_mega328p_caps", linkageName: "make_mega328p_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!32 = !DILocation(line: 107, column: 5, scope: !31)
!33 = distinct !DISubprogram(name: "make_mega2560_caps", linkageName: "make_mega2560_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!34 = !DILocation(line: 117, column: 5, scope: !33)
!35 = distinct !DISubprogram(name: "make_mega32u4_caps", linkageName: "make_mega32u4_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 127, column: 5, scope: !35)
!37 = distinct !DISubprogram(name: "make_tiny85_caps", linkageName: "make_tiny85_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!38 = !DILocation(line: 137, column: 5, scope: !37)
!39 = distinct !DISubprogram(name: "make_tiny13a_caps", linkageName: "make_tiny13a_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 147, column: 5, scope: !39)
!41 = distinct !DISubprogram(name: "make_mega4809_caps", linkageName: "make_mega4809_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!42 = !DILocation(line: 157, column: 5, scope: !41)
!43 = distinct !DISubprogram(name: "avr_target_caps", linkageName: "avr_target_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !44)
!44 = !{!45}
!45 = !DILocalVariable(name: "mid", scope: !43, file: !1, line: 167, type: !21)
!46 = !DILocation(line: 167, column: 5, scope: !43)
!47 = !DILocation(line: 167, scope: !43)
!48 = !DILocation(line: 168, column: 19, scope: !43)
!49 = !DILocation(line: 169, column: 19, scope: !43)
!50 = !DILocation(line: 170, column: 19, scope: !43)
!51 = !DILocation(line: 171, column: 19, scope: !43)
!52 = !DILocation(line: 172, column: 19, scope: !43)
!53 = !DILocation(line: 173, column: 19, scope: !43)
!54 = !DILocation(line: 174, column: 5, scope: !43)
!55 = distinct !DISubprogram(name: "avr_abi_info", linkageName: "avr_abi_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 184, column: 5, scope: !55)
!57 = distinct !DISubprogram(name: "avr_data_layout", linkageName: "avr_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 200, column: 5, scope: !57)
!59 = distinct !DISubprogram(name: "avr_memory_map", linkageName: "avr_memory_map", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61}
!61 = !DILocalVariable(name: "mid", scope: !59, file: !1, line: 216, type: !21)
!62 = !DILocation(line: 216, column: 5, scope: !59)
!63 = !DILocation(line: 216, scope: !59)
!64 = !DILocation(line: 219, column: 9, scope: !59)
!65 = !DILocation(line: 228, column: 9, scope: !59)
!66 = !DILocation(line: 237, column: 9, scope: !59)
!67 = !DILocation(line: 246, column: 9, scope: !59)
!68 = !DILocation(line: 255, column: 9, scope: !59)
!69 = !DILocation(line: 264, column: 5, scope: !59)
!70 = distinct !DISubprogram(name: "avr_validate_mcu", linkageName: "avr_validate_mcu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72}
!72 = !DILocalVariable(name: "mid", scope: !70, file: !1, line: 275, type: !21)
!73 = !DILocation(line: 275, column: 5, scope: !70)
!74 = !DILocation(line: 275, scope: !70)
!75 = !DILocation(line: 277, column: 32, scope: !70)
!76 = !DILocation(line: 280, column: 33, scope: !70)
!77 = !DILocation(line: 283, column: 32, scope: !70)
!78 = !DILocation(line: 286, column: 31, scope: !70)
!79 = !DILocation(line: 289, column: 31, scope: !70)
!80 = !DILocation(line: 292, column: 32, scope: !70)
!81 = !DILocation(line: 294, column: 5, scope: !70)
!82 = distinct !DISubprogram(name: "avr_linker_flags", linkageName: "avr_linker_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84, !85}
!84 = !DILocalVariable(name: "flags", scope: !82, file: !1, line: 300, type: !21)
!85 = !DILocalVariable(name: "mid", scope: !82, file: !1, line: 301, type: !21)
!86 = !DILocation(line: 300, column: 5, scope: !82)
!87 = !DILocation(line: 300, scope: !82)
!88 = !DILocation(line: 301, column: 5, scope: !82)
!89 = !DILocation(line: 301, scope: !82)
!90 = !DILocation(line: 310, column: 5, scope: !82)
!91 = distinct !DISubprogram(name: "avr_default_features", linkageName: "avr_default_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94}
!93 = !DILocalVariable(name: "feats", scope: !91, file: !1, line: 316, type: !21)
!94 = !DILocalVariable(name: "mid", scope: !91, file: !1, line: 317, type: !21)
!95 = !DILocation(line: 316, column: 5, scope: !91)
!96 = !DILocation(line: 316, scope: !91)
!97 = !DILocation(line: 317, column: 5, scope: !91)
!98 = !DILocation(line: 317, scope: !91)
!99 = !DILocation(line: 355, column: 5, scope: !91)
!100 = distinct !DISubprogram(name: "avr_panic_strategy", linkageName: "avr_panic_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!101 = !DILocation(line: 361, column: 5, scope: !100)
!102 = distinct !DISubprogram(name: "avr_stack_limit", linkageName: "avr_stack_limit", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104}
!104 = !DILocalVariable(name: "mid", scope: !102, file: !1, line: 367, type: !21)
!105 = !DILocation(line: 367, column: 5, scope: !102)
!106 = !DILocation(line: 367, scope: !102)
!107 = !DILocation(line: 368, column: 19, scope: !102)
!108 = !DILocation(line: 369, column: 19, scope: !102)
!109 = !DILocation(line: 370, column: 19, scope: !102)
!110 = !DILocation(line: 371, column: 19, scope: !102)
!111 = !DILocation(line: 372, column: 19, scope: !102)
!112 = !DILocation(line: 373, column: 19, scope: !102)
!113 = !DILocation(line: 374, column: 5, scope: !102)

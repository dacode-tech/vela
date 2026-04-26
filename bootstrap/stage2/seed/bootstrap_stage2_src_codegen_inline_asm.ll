; ModuleID = 'bootstrap/stage2/src/codegen/inline_asm.vl'
source_filename = "bootstrap/stage2/src/codegen/inline_asm.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.1 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.2 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"arm32\00" }>
@.vstr.3 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"riscv\00" }>
@.vstr.4 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.5 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"wasm\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"any\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.8 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"input\00" }>
@.vstr.9 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"output\00" }>
@.vstr.10 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"inout\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"register\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"memory\00" }>
@.vstr.14 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"flags\00" }>
@.vstr.15 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.16 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"reg\00" }>
@.vstr.17 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"gpr\00" }>
@.vstr.18 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"freg\00" }>
@.vstr.19 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fpr\00" }>
@.vstr.20 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"vreg\00" }>
@.vstr.21 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"xmm\00" }>
@.vstr.22 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ymm\00" }>
@.vstr.23 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"zmm\00" }>
@.vstr.24 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sp\00" }>
@.vstr.25 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"lr\00" }>
@.vstr.26 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"pc\00" }>
@.vstr.27 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"local\00" }>
@.vstr.28 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"eflags\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.30 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"xmm\00" }>
@.vstr.31 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ymm\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"x\00" }>
@.vstr.33 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"w\00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"v\00" }>
@.vstr.35 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"d\00" }>
@.vstr.36 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.37 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sp\00" }>
@.vstr.38 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"lr\00" }>
@.vstr.39 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"xzr\00" }>
@.vstr.40 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"wzr\00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.42 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"a\00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"t\00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"s\00" }>
@.vstr.45 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fa\00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ft\00" }>
@.vstr.47 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"fs\00" }>
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sp\00" }>
@.vstr.49 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ra\00" }>
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"gp\00" }>
@.vstr.51 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"tp\00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"XL\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"XH\00" }>
@.vstr.55 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"YL\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"YH\00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ZL\00" }>
@.vstr.58 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ZH\00" }>
@.vstr.59 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"SPL\00" }>
@.vstr.60 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"SPH\00" }>
@.vstr.61 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"local\00" }>
@.vstr.62 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"eax\00" }>
@.vstr.63 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ebx\00" }>
@.vstr.64 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ecx\00" }>
@.vstr.65 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"edx\00" }>
@.vstr.66 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"xmm0\00" }>
@.vstr.67 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"w0\00" }>
@.vstr.68 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"w1\00" }>
@.vstr.69 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"v0\00" }>
@.vstr.70 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.71 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"operand register class must not be empty\00" }>
@.vstr.72 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"operand type_width must be positive\00" }>
@.vstr.73 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"invalid register class for \00" }>
@.vstr.74 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"operand type_width exceeds register capacity\00" }>
@.vstr.75 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.76 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"XL\00" }>
@.vstr.77 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"r26\00" }>
@.vstr.78 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"XH\00" }>
@.vstr.79 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"r27\00" }>
@.vstr.80 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"YL\00" }>
@.vstr.81 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"r28\00" }>
@.vstr.82 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"YH\00" }>
@.vstr.83 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"r29\00" }>
@.vstr.84 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ZL\00" }>
@.vstr.85 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"r30\00" }>
@.vstr.86 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ZH\00" }>
@.vstr.87 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"r31\00" }>
@.vstr.88 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.89 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.90 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"output operand must have a binding name\00" }>
@.vstr.91 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.92 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"inout operand must have a binding name\00" }>
@.vstr.93 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.94 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"duplicate operand binding: \00" }>
@.vstr.95 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"clobber conflicts with operand register: \00" }>
@.vstr.96 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.97 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.98 = internal constant <{ i64, [54 x i8] }> <{ i64 53, [54 x i8] c"asm match not exhaustive: missing architecture branch\00" }>
@.vstr.99 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.100 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.101 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.102 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.103 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"=\00" }>
@.vstr.104 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"+\00" }>
@.vstr.105 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"freg\00" }>
@.vstr.106 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fpr\00" }>
@.vstr.107 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"f\00" }>
@.vstr.108 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"w\00" }>
@.vstr.109 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"x\00" }>
@.vstr.110 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.111 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"vreg\00" }>
@.vstr.112 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"v\00" }>
@.vstr.113 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"x\00" }>
@.vstr.114 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.115 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"r\00" }>
@.vstr.116 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.117 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.118 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"~\00" }>
@.vstr.119 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"~\00" }>
@.vstr.120 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"memory\00" }>
@.vstr.121 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"~\00" }>
@.vstr.122 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"cc\00" }>
@.vstr.123 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.124 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.125 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"; \00" }>
@.vstr.126 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.127 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.128 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.129 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.130 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.131 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.132 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"i\00" }>
@.vstr.133 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.134 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c",\00" }>
@.vstr.135 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"void\00" }>
@.vstr.136 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"i\00" }>
@.vstr.137 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"call \00" }>
@.vstr.138 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c" asm \00" }>
@.vstr.139 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"sideeffect \00" }>
@.vstr.140 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>
@.vstr.141 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"\22, \22\00" }>
@.vstr.142 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\22\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

define i64 @AsmArchitecture.AsmX86_64() {
entry:
  ret i64 0
}

define i64 @AsmArchitecture.AsmAArch64() {
entry:
  ret i64 1
}

define i64 @AsmArchitecture.AsmArm32() {
entry:
  ret i64 2
}

define i64 @AsmArchitecture.AsmRiscV() {
entry:
  ret i64 3
}

define i64 @AsmArchitecture.AsmAvr() {
entry:
  ret i64 4
}

define i64 @AsmArchitecture.AsmWasm() {
entry:
  ret i64 5
}

define i64 @AsmArchitecture.AsmAny() {
entry:
  ret i64 6
}

define i64 @AsmOperandKind.AsmInput() {
entry:
  ret i64 0
}

define i64 @AsmOperandKind.AsmOutput() {
entry:
  ret i64 1
}

define i64 @AsmOperandKind.AsmInputOutput() {
entry:
  ret i64 2
}

define i64 @AsmClobberKind.ClobberReg() {
entry:
  ret i64 0
}

define i64 @AsmClobberKind.ClobberMemory() {
entry:
  ret i64 1
}

define i64 @AsmClobberKind.ClobberFlags() {
entry:
  ret i64 2
}

define i64 @AsmOperand.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @AsmOperand.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmOperand.__field_get_register_class(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %register_class = load i64, ptr %f.ptr, align 8
  ret i64 %register_class
}

define i64 @AsmOperand.__field_set_register_class(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmOperand.__field_get_vela_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %vela_name = load i64, ptr %f.ptr, align 8
  ret i64 %vela_name
}

define i64 @AsmOperand.__field_set_vela_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmOperand.__field_get_type_width(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %type_width = load i64, ptr %f.ptr, align 8
  ret i64 %type_width
}

define i64 @AsmOperand.__field_set_type_width(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmClobber.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @AsmClobber.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmClobber.__field_get_register_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %register_name = load i64, ptr %f.ptr, align 8
  ret i64 %register_name
}

define i64 @AsmClobber.__field_set_register_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmBlock.__field_get_architecture(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %architecture = load i64, ptr %f.ptr, align 8
  ret i64 %architecture
}

define i64 @AsmBlock.__field_set_architecture(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmBlock.__field_get_instructions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %instructions = load i64, ptr %f.ptr, align 8
  ret i64 %instructions
}

define i64 @AsmBlock.__field_set_instructions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmBlock.__field_get_operands(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %operands = load i64, ptr %f.ptr, align 8
  ret i64 %operands
}

define i64 @AsmBlock.__field_set_operands(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmBlock.__field_get_clobbers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %clobbers = load i64, ptr %f.ptr, align 8
  ret i64 %clobbers
}

define i64 @AsmBlock.__field_set_clobbers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmBlock.__field_get_is_volatile(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %is_volatile = load i64, ptr %f.ptr, align 8
  ret i64 %is_volatile
}

define i64 @AsmBlock.__field_set_is_volatile(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmBlock.__field_get_trust_level(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %trust_level = load i64, ptr %f.ptr, align 8
  ret i64 %trust_level
}

define i64 @AsmBlock.__field_set_trust_level(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmMatchBranch.__field_get_architecture(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %architecture = load i64, ptr %f.ptr, align 8
  ret i64 %architecture
}

define i64 @AsmMatchBranch.__field_set_architecture(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmMatchBranch.__field_get_block(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %block = load i64, ptr %f.ptr, align 8
  ret i64 %block
}

define i64 @AsmMatchBranch.__field_set_block(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmMatchBlock.__field_get_branches(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  %branches = load i64, ptr %f.ptr, align 8
  ret i64 %branches
}

define i64 @AsmMatchBlock.__field_set_branches(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmMatchBlock.__field_get_has_wildcard(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  %has_wildcard = load i64, ptr %f.ptr, align 8
  ret i64 %has_wildcard
}

define i64 @AsmMatchBlock.__field_set_has_wildcard(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i32 @asm_arch_id(i64 %0) !dbg !2 {
entry:
  %arch = alloca i64, align 8
  store i64 %0, ptr %arch, align 8
  %arch1 = load i64, ptr %arch, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %arch1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next16
  %match.val = load i64, ptr %match.res, align 8, !dbg !5
  ret i32 99, !dbg !6

match.arm:                                        ; preds = %entry
  ret i32 0, !dbg !7

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !7
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !7

match.arm2:                                       ; preds = %match.next
  ret i32 1, !dbg !8

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !8
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !8

match.arm5:                                       ; preds = %match.next4
  ret i32 2, !dbg !9

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !9
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !9

match.arm8:                                       ; preds = %match.next7
  ret i32 3, !dbg !10

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !10
  br i1 %match.cmp12, label %match.arm11, label %match.next13, !dbg !10

match.arm11:                                      ; preds = %match.next10
  ret i32 4, !dbg !11

match.next13:                                     ; preds = %match.next10
  %match.cmp15 = icmp eq i64 %tag, 5, !dbg !11
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !11

match.arm14:                                      ; preds = %match.next13
  ret i32 5, !dbg !12

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !12
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !12

match.arm17:                                      ; preds = %match.next16
  ret i32 6, !dbg !5
}

define i32 @asm_operand_kind_id(i64 %0) !dbg !13 {
entry:
  %kind = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %kind, align 8, !dbg !6
  %kind1 = load i64, ptr %kind, align 8, !dbg !6
  %match.res = alloca i64, align 8, !dbg !6
  store i64 0, ptr %match.res, align 8, !dbg !6
  %tag = and i64 %kind1, 255, !dbg !6
  %match.cmp = icmp eq i64 %tag, 0, !dbg !6
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !6

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !14
  ret i32 99, !dbg !15

match.arm:                                        ; preds = %entry
  ret i32 0, !dbg !16

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !16
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !16

match.arm2:                                       ; preds = %match.next
  ret i32 1, !dbg !17

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !17
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !17

match.arm5:                                       ; preds = %match.next4
  ret i32 2, !dbg !14
}

define i32 @asm_clobber_kind_id(i64 %0) !dbg !18 {
entry:
  %kind = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %kind, align 8, !dbg !15
  %kind1 = load i64, ptr %kind, align 8, !dbg !15
  %match.res = alloca i64, align 8, !dbg !15
  store i64 0, ptr %match.res, align 8, !dbg !15
  %tag = and i64 %kind1, 255, !dbg !15
  %match.cmp = icmp eq i64 %tag, 0, !dbg !15
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !15

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !19
  ret i32 99, !dbg !20

match.arm:                                        ; preds = %entry
  ret i32 0, !dbg !21

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !21
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !21

match.arm2:                                       ; preds = %match.next
  ret i32 1, !dbg !22

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !22
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !22

match.arm5:                                       ; preds = %match.next4
  ret i32 2, !dbg !19
}

define ptr @asm_arch_name(i64 %0) !dbg !23 {
entry:
  %arch = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %arch, align 8, !dbg !20
  %arch1 = load i64, ptr %arch, align 8, !dbg !27
  %a.ptr = inttoptr i64 %arch1 to ptr, !dbg !27
  %call = call i32 @asm_arch_id(ptr %a.ptr), !dbg !27
  %p.nat = sext i32 %call to i64, !dbg !27
  %aid = alloca i64, align 8, !dbg !27
  store i64 %p.nat, ptr %aid, align 8, !dbg !27
    #dbg_declare(ptr %aid, !25, !DIExpression(), !28)
  %eq = icmp eq i64 %p.nat, 0, !dbg !27
  %eq.i64 = zext i1 %eq to i64, !dbg !27
  %cond = trunc i64 %eq.i64 to i1, !dbg !27
  br i1 %cond, label %then, label %else, !dbg !27

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %p.nat, 1, !dbg !29
  %eq.i643 = zext i1 %eq2 to i64, !dbg !29
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !29
  br i1 %cond4, label %then5, label %else6, !dbg !29

then5:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !30

else6:                                            ; preds = %merge
  br label %merge7, !dbg !30

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %p.nat, 2, !dbg !30
  %eq.i649 = zext i1 %eq8 to i64, !dbg !30
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !30
  br i1 %cond10, label %then11, label %else12, !dbg !30

then11:                                           ; preds = %merge7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !31

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !31

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %p.nat, 3, !dbg !31
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !31
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !31
  br i1 %cond16, label %then17, label %else18, !dbg !31

then17:                                           ; preds = %merge13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !32

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !32

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %p.nat, 4, !dbg !32
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !32
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !32
  br i1 %cond22, label %then23, label %else24, !dbg !32

then23:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !33

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !33

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %p.nat, 5, !dbg !33
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !33
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !33
  br i1 %cond28, label %then29, label %else30, !dbg !33

then29:                                           ; preds = %merge25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !34

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !34

merge31:                                          ; preds = %else30
  %eq32 = icmp eq i64 %p.nat, 6, !dbg !34
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !34
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !34
  br i1 %cond34, label %then35, label %else36, !dbg !34

then35:                                           ; preds = %merge31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !35

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !35

merge37:                                          ; preds = %else36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !36
}

define ptr @asm_operand_kind_name(i64 %0) !dbg !37 {
entry:
  %kind = alloca i64, align 8, !dbg !36
  store i64 %0, ptr %kind, align 8, !dbg !36
  %kind1 = load i64, ptr %kind, align 8, !dbg !40
  %a.ptr = inttoptr i64 %kind1 to ptr, !dbg !40
  %call = call i32 @asm_operand_kind_id(ptr %a.ptr), !dbg !40
  %p.nat = sext i32 %call to i64, !dbg !40
  %kid = alloca i64, align 8, !dbg !40
  store i64 %p.nat, ptr %kid, align 8, !dbg !40
    #dbg_declare(ptr %kid, !39, !DIExpression(), !41)
  %eq = icmp eq i64 %p.nat, 0, !dbg !40
  %eq.i64 = zext i1 %eq to i64, !dbg !40
  %cond = trunc i64 %eq.i64 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !42

else:                                             ; preds = %entry
  br label %merge, !dbg !42

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %p.nat, 1, !dbg !42
  %eq.i643 = zext i1 %eq2 to i64, !dbg !42
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !42
  br i1 %cond4, label %then5, label %else6, !dbg !42

then5:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !43

else6:                                            ; preds = %merge
  br label %merge7, !dbg !43

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %p.nat, 2, !dbg !43
  %eq.i649 = zext i1 %eq8 to i64, !dbg !43
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !43
  br i1 %cond10, label %then11, label %else12, !dbg !43

then11:                                           ; preds = %merge7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !44

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !44

merge13:                                          ; preds = %else12
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !45
}

define ptr @asm_clobber_kind_name(i64 %0) !dbg !46 {
entry:
  %kind = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %kind, align 8, !dbg !45
  %kind1 = load i64, ptr %kind, align 8, !dbg !49
  %a.ptr = inttoptr i64 %kind1 to ptr, !dbg !49
  %call = call i32 @asm_clobber_kind_id(ptr %a.ptr), !dbg !49
  %p.nat = sext i32 %call to i64, !dbg !49
  %kid = alloca i64, align 8, !dbg !49
  store i64 %p.nat, ptr %kid, align 8, !dbg !49
    #dbg_declare(ptr %kid, !48, !DIExpression(), !50)
  %eq = icmp eq i64 %p.nat, 0, !dbg !49
  %eq.i64 = zext i1 %eq to i64, !dbg !49
  %cond = trunc i64 %eq.i64 to i1, !dbg !49
  br i1 %cond, label %then, label %else, !dbg !49

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !51

else:                                             ; preds = %entry
  br label %merge, !dbg !51

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %p.nat, 1, !dbg !51
  %eq.i643 = zext i1 %eq2 to i64, !dbg !51
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !51
  br i1 %cond4, label %then5, label %else6, !dbg !51

then5:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !52

else6:                                            ; preds = %merge
  br label %merge7, !dbg !52

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %p.nat, 2, !dbg !52
  %eq.i649 = zext i1 %eq8 to i64, !dbg !52
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !52
  br i1 %cond10, label %then11, label %else12, !dbg !52

then11:                                           ; preds = %merge7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !53

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !53

merge13:                                          ; preds = %else12
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !54
}

define ptr @new_asm_operand(i64 %0, ptr %1, ptr %2, i32 %3) !dbg !55 {
entry:
  %kind = alloca i64, align 8, !dbg !54
  store i64 %0, ptr %kind, align 8, !dbg !54
  %register_class = alloca ptr, align 8, !dbg !54
  store ptr %1, ptr %register_class, align 8, !dbg !54
  %vela_name = alloca ptr, align 8, !dbg !54
  store ptr %2, ptr %vela_name, align 8, !dbg !54
  %type_width = alloca i64, align 8, !dbg !54
  %p.nat = sext i32 %3 to i64, !dbg !54
  store i64 %p.nat, ptr %type_width, align 8, !dbg !54
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !56
  %kind1 = load i64, ptr %kind, align 8, !dbg !56
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !56
  store i64 %kind1, ptr %field, align 8, !dbg !56
  %register_class2 = load ptr, ptr %register_class, align 8, !dbg !56
  %v.i64 = ptrtoint ptr %register_class2 to i64, !dbg !56
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !56
  store i64 %v.i64, ptr %field3, align 8, !dbg !56
  %vela_name4 = load ptr, ptr %vela_name, align 8, !dbg !56
  %v.i645 = ptrtoint ptr %vela_name4 to i64, !dbg !56
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !56
  store i64 %v.i645, ptr %field6, align 8, !dbg !56
  %type_width7 = load i64, ptr %type_width, align 8, !dbg !56
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !56
  store i64 %type_width7, ptr %field8, align 8, !dbg !56
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !56
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !56
  ret ptr %ret.ptr, !dbg !56
}

declare noalias ptr @malloc(i32)

define ptr @new_asm_clobber(i64 %0, ptr %1) !dbg !57 {
entry:
  %kind = alloca i64, align 8, !dbg !56
  store i64 %0, ptr %kind, align 8, !dbg !56
  %register_name = alloca ptr, align 8, !dbg !56
  store ptr %1, ptr %register_name, align 8, !dbg !56
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !58
  %kind1 = load i64, ptr %kind, align 8, !dbg !58
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !58
  store i64 %kind1, ptr %field, align 8, !dbg !58
  %register_name2 = load ptr, ptr %register_name, align 8, !dbg !58
  %v.i64 = ptrtoint ptr %register_name2 to i64, !dbg !58
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !58
  store i64 %v.i64, ptr %field3, align 8, !dbg !58
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !58
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !58
  ret ptr %ret.ptr, !dbg !58
}

define ptr @new_asm_block(i64 %0) !dbg !59 {
entry:
  %arch = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %arch, align 8, !dbg !58
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %arch1 = load i64, ptr %arch, align 8, !dbg !60
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !60
  store i64 %arch1, ptr %field, align 8, !dbg !60
  %call = call i64 @List.new(), !dbg !60
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !60
  store i64 %call, ptr %field2, align 8, !dbg !60
  %call3 = call i64 @List.new(), !dbg !60
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !60
  store i64 %call3, ptr %field4, align 8, !dbg !60
  %call5 = call i64 @List.new(), !dbg !60
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !60
  store i64 %call5, ptr %field6, align 8, !dbg !60
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !60
  store i64 0, ptr %field7, align 8, !dbg !60
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !60
  store i64 0, ptr %field8, align 8, !dbg !60
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !60
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !60
  ret ptr %ret.ptr, !dbg !60
}

declare i64 @List.new()

define ptr @new_asm_match_branch(i64 %0, ptr %1) !dbg !61 {
entry:
  %arch = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %arch, align 8, !dbg !60
  %block = alloca ptr, align 8, !dbg !60
  store ptr %1, ptr %block, align 8, !dbg !60
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !62
  %arch1 = load i64, ptr %arch, align 8, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !62
  store i64 %arch1, ptr %field, align 8, !dbg !62
  %block2 = load ptr, ptr %block, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %block2 to i64, !dbg !62
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !62
  store i64 %v.i64, ptr %field3, align 8, !dbg !62
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !62
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !62
  ret ptr %ret.ptr, !dbg !62
}

define ptr @new_asm_match_block() !dbg !63 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %call = call i64 @List.new(), !dbg !64
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !64
  store i64 %call, ptr %field, align 8, !dbg !64
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !64
  store i64 0, ptr %field1, align 8, !dbg !64
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !64
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !64
  ret ptr %ret.ptr, !dbg !64
}

define internal i32 @suffix_num(ptr %0, i64 %1) !dbg !65 {
entry:
  %s = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %s, align 8, !dbg !64
  %plen = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %plen, align 8, !dbg !64
  %s1 = load ptr, ptr %s, align 8, !dbg !64
  %v.i64 = ptrtoint ptr %s1 to i64, !dbg !64
  %call = call i64 @len(i64 %v.i64), !dbg !64
  %plen2 = load i64, ptr %plen, align 8, !dbg !64
  %le = icmp sle i64 %call, %plen2, !dbg !64
  %le.i64 = zext i1 %le to i64, !dbg !64
  %cond = trunc i64 %le.i64 to i1, !dbg !64
  br i1 %cond, label %then, label %else, !dbg !64

then:                                             ; preds = %entry
  ret i32 -1, !dbg !70

else:                                             ; preds = %entry
  br label %merge, !dbg !70

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !71
  store i64 0, ptr %n, align 8, !dbg !71
    #dbg_declare(ptr %n, !67, !DIExpression(), !72)
  %i = alloca i64, align 8, !dbg !73
  %plen3 = load i64, ptr %plen, align 8, !dbg !73
  store i64 %plen3, ptr %i, align 8, !dbg !73
    #dbg_declare(ptr %i, !68, !DIExpression(), !74)
  br label %while.cond, !dbg !75

while.cond:                                       ; preds = %merge17, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !75
  %s5 = load ptr, ptr %s, align 8, !dbg !75
  %v.i646 = ptrtoint ptr %s5 to i64, !dbg !75
  %call7 = call i64 @len(i64 %v.i646), !dbg !75
  %lt = icmp slt i64 %i4, %call7, !dbg !75
  %lt.i64 = zext i1 %lt to i64, !dbg !75
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !75
  br i1 %cond8, label %while.body, label %while.end, !dbg !75

while.body:                                       ; preds = %while.cond
  %s9 = load ptr, ptr %s, align 8, !dbg !76
  %v.i6410 = ptrtoint ptr %s9 to i64, !dbg !76
  %i11 = load i64, ptr %i, align 8, !dbg !76
  %chr = call i64 @byte_at(i64 %v.i6410, i64 %i11), !dbg !76
  %b = alloca i64, align 8, !dbg !76
  store i64 %chr, ptr %b, align 8, !dbg !76
    #dbg_declare(ptr %b, !69, !DIExpression(), !77)
  %lt12 = icmp slt i64 %chr, 48, !dbg !76
  %lt.i6413 = zext i1 %lt12 to i64, !dbg !76
  %or.l = trunc i64 %lt.i6413 to i1, !dbg !76
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !76

while.end:                                        ; preds = %while.cond
  %n21 = load i64, ptr %n, align 8, !dbg !78
  %r.i32 = trunc i64 %n21 to i32, !dbg !78
  ret i32 %r.i32, !dbg !78

or.rhs:                                           ; preds = %while.body
  %gt = icmp sgt i64 %chr, 57, !dbg !76
  %gt.i64 = zext i1 %gt to i64, !dbg !76
  br label %or.merge, !dbg !76

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %gt.i64, %or.rhs ], !dbg !76
  %cond14 = trunc i64 %or to i1, !dbg !76
  br i1 %cond14, label %then15, label %else16, !dbg !76

then15:                                           ; preds = %or.merge
  ret i32 -1, !dbg !79

else16:                                           ; preds = %or.merge
  br label %merge17, !dbg !79

merge17:                                          ; preds = %else16
  %n18 = load i64, ptr %n, align 8, !dbg !80
  %mul = mul i64 %n18, 10, !dbg !80
  %add = add i64 %mul, %chr, !dbg !80
  %sub = sub i64 %add, 48, !dbg !80
  store i64 %sub, ptr %n, align 8, !dbg !80
  %i19 = load i64, ptr %i, align 8, !dbg !81
  %add20 = add i64 %i19, 1, !dbg !81
  store i64 %add20, ptr %i, align 8, !dbg !81
  br label %while.cond, !dbg !81
}

declare i64 @len(ptr)

declare i64 @byte_at(ptr, i64)

define internal i1 @in_reg_range(ptr %0, ptr %1, i32 %2, i32 %3) !dbg !82 {
entry:
  %s = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %s, align 8, !dbg !78
  %p = alloca ptr, align 8, !dbg !78
  store ptr %1, ptr %p, align 8, !dbg !78
  %lo = alloca i64, align 8, !dbg !78
  %p.nat = sext i32 %2 to i64, !dbg !78
  store i64 %p.nat, ptr %lo, align 8, !dbg !78
  %hi = alloca i64, align 8, !dbg !78
  %p.nat1 = sext i32 %3 to i64, !dbg !78
  store i64 %p.nat1, ptr %hi, align 8, !dbg !78
  %s2 = load ptr, ptr %s, align 8, !dbg !78
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !78
  %p3 = load ptr, ptr %p, align 8, !dbg !78
  %v.i644 = ptrtoint ptr %p3 to i64, !dbg !78
  %call = call i64 @starts_with(i64 %v.i64, i64 %v.i644), !dbg !78
  %not.cmp = icmp eq i64 %call, 0, !dbg !78
  %not = zext i1 %not.cmp to i64, !dbg !78
  %cond = trunc i64 %not to i1, !dbg !78
  br i1 %cond, label %then, label %else, !dbg !78

then:                                             ; preds = %entry
  ret i1 false, !dbg !85

else:                                             ; preds = %entry
  br label %merge, !dbg !85

merge:                                            ; preds = %else
  %s5 = load ptr, ptr %s, align 8, !dbg !86
  %v.i646 = ptrtoint ptr %s5 to i64, !dbg !86
  %p7 = load ptr, ptr %p, align 8, !dbg !86
  %v.i648 = ptrtoint ptr %p7 to i64, !dbg !86
  %call9 = call i64 @len(i64 %v.i648), !dbg !86
  %a.ptr = inttoptr i64 %v.i646 to ptr, !dbg !86
  %call10 = call i32 @suffix_num(ptr %a.ptr, i64 %call9), !dbg !86
  %p.nat11 = sext i32 %call10 to i64, !dbg !86
  %n = alloca i64, align 8, !dbg !86
  store i64 %p.nat11, ptr %n, align 8, !dbg !86
    #dbg_declare(ptr %n, !84, !DIExpression(), !87)
  %lo12 = load i64, ptr %lo, align 8, !dbg !86
  %lt = icmp slt i64 %p.nat11, %lo12, !dbg !86
  %lt.i64 = zext i1 %lt to i64, !dbg !86
  %cond13 = trunc i64 %lt.i64 to i1, !dbg !86
  br i1 %cond13, label %then14, label %else15, !dbg !86

then14:                                           ; preds = %merge
  ret i1 false, !dbg !88

else15:                                           ; preds = %merge
  br label %merge16, !dbg !88

merge16:                                          ; preds = %else15
  %hi17 = load i64, ptr %hi, align 8, !dbg !88
  %gt = icmp sgt i64 %p.nat11, %hi17, !dbg !88
  %gt.i64 = zext i1 %gt to i64, !dbg !88
  %cond18 = trunc i64 %gt.i64 to i1, !dbg !88
  br i1 %cond18, label %then19, label %else20, !dbg !88

then19:                                           ; preds = %merge16
  ret i1 false, !dbg !89

else20:                                           ; preds = %merge16
  br label %merge21, !dbg !89

merge21:                                          ; preds = %else20
  ret i1 true, !dbg !90
}

declare i64 @starts_with(i64, i64)

define internal i1 @is_generic_class(ptr %0) !dbg !91 {
entry:
  %reg = alloca ptr, align 8, !dbg !90
  store ptr %0, ptr %reg, align 8, !dbg !90
  %reg1 = load ptr, ptr %reg, align 8, !dbg !90
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !90
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !90
  %or.l = trunc i64 %streq to i1, !dbg !90
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !90

or.rhs:                                           ; preds = %entry
  %reg2 = load ptr, ptr %reg, align 8, !dbg !90
  %v.i643 = ptrtoint ptr %reg2 to i64, !dbg !90
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !90
  br label %or.merge, !dbg !90

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %streq4, %or.rhs ], !dbg !90
  %cond = trunc i64 %or to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %or.merge
  ret i1 true, !dbg !92

else:                                             ; preds = %or.merge
  br label %merge, !dbg !92

merge:                                            ; preds = %else
  %reg5 = load ptr, ptr %reg, align 8, !dbg !92
  %v.i646 = ptrtoint ptr %reg5 to i64, !dbg !92
  %streq7 = call i64 @str_eq(i64 %v.i646, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !92
  %or.l8 = trunc i64 %streq7 to i1, !dbg !92
  br i1 %or.l8, label %or.merge10, label %or.rhs9, !dbg !92

or.rhs9:                                          ; preds = %merge
  %reg11 = load ptr, ptr %reg, align 8, !dbg !92
  %v.i6412 = ptrtoint ptr %reg11 to i64, !dbg !92
  %streq13 = call i64 @str_eq(i64 %v.i6412, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !92
  br label %or.merge10, !dbg !92

or.merge10:                                       ; preds = %or.rhs9, %merge
  %or14 = phi i64 [ 1, %merge ], [ %streq13, %or.rhs9 ], !dbg !92
  %cond15 = trunc i64 %or14 to i1, !dbg !92
  br i1 %cond15, label %then16, label %else17, !dbg !92

then16:                                           ; preds = %or.merge10
  ret i1 true, !dbg !93

else17:                                           ; preds = %or.merge10
  br label %merge18, !dbg !93

merge18:                                          ; preds = %else17
  %reg19 = load ptr, ptr %reg, align 8, !dbg !93
  %v.i6420 = ptrtoint ptr %reg19 to i64, !dbg !93
  %streq21 = call i64 @str_eq(i64 %v.i6420, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !93
  %cond22 = trunc i64 %streq21 to i1, !dbg !93
  br i1 %cond22, label %then23, label %else24, !dbg !93

then23:                                           ; preds = %merge18
  ret i1 true, !dbg !94

else24:                                           ; preds = %merge18
  br label %merge25, !dbg !94

merge25:                                          ; preds = %else24
  %reg26 = load ptr, ptr %reg, align 8, !dbg !94
  %v.i6427 = ptrtoint ptr %reg26 to i64, !dbg !94
  %streq28 = call i64 @str_eq(i64 %v.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !94
  %or.l29 = trunc i64 %streq28 to i1, !dbg !94
  br i1 %or.l29, label %or.merge31, label %or.rhs30, !dbg !94

or.rhs30:                                         ; preds = %merge25
  %reg32 = load ptr, ptr %reg, align 8, !dbg !94
  %v.i6433 = ptrtoint ptr %reg32 to i64, !dbg !94
  %streq34 = call i64 @str_eq(i64 %v.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !94
  br label %or.merge31, !dbg !94

or.merge31:                                       ; preds = %or.rhs30, %merge25
  %or35 = phi i64 [ 1, %merge25 ], [ %streq34, %or.rhs30 ], !dbg !94
  %or.l36 = trunc i64 %or35 to i1, !dbg !94
  br i1 %or.l36, label %or.merge38, label %or.rhs37, !dbg !94

or.rhs37:                                         ; preds = %or.merge31
  %reg39 = load ptr, ptr %reg, align 8, !dbg !94
  %v.i6440 = ptrtoint ptr %reg39 to i64, !dbg !94
  %streq41 = call i64 @str_eq(i64 %v.i6440, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !94
  br label %or.merge38, !dbg !94

or.merge38:                                       ; preds = %or.rhs37, %or.merge31
  %or42 = phi i64 [ 1, %or.merge31 ], [ %streq41, %or.rhs37 ], !dbg !94
  %cond43 = trunc i64 %or42 to i1, !dbg !94
  br i1 %cond43, label %then44, label %else45, !dbg !94

then44:                                           ; preds = %or.merge38
  ret i1 true, !dbg !95

else45:                                           ; preds = %or.merge38
  br label %merge46, !dbg !95

merge46:                                          ; preds = %else45
  %reg47 = load ptr, ptr %reg, align 8, !dbg !95
  %v.i6448 = ptrtoint ptr %reg47 to i64, !dbg !95
  %streq49 = call i64 @str_eq(i64 %v.i6448, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !95
  %or.l50 = trunc i64 %streq49 to i1, !dbg !95
  br i1 %or.l50, label %or.merge52, label %or.rhs51, !dbg !95

or.rhs51:                                         ; preds = %merge46
  %reg53 = load ptr, ptr %reg, align 8, !dbg !95
  %v.i6454 = ptrtoint ptr %reg53 to i64, !dbg !95
  %streq55 = call i64 @str_eq(i64 %v.i6454, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !95
  br label %or.merge52, !dbg !95

or.merge52:                                       ; preds = %or.rhs51, %merge46
  %or56 = phi i64 [ 1, %merge46 ], [ %streq55, %or.rhs51 ], !dbg !95
  %or.l57 = trunc i64 %or56 to i1, !dbg !95
  br i1 %or.l57, label %or.merge59, label %or.rhs58, !dbg !95

or.rhs58:                                         ; preds = %or.merge52
  %reg60 = load ptr, ptr %reg, align 8, !dbg !95
  %v.i6461 = ptrtoint ptr %reg60 to i64, !dbg !95
  %streq62 = call i64 @str_eq(i64 %v.i6461, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !95
  br label %or.merge59, !dbg !95

or.merge59:                                       ; preds = %or.rhs58, %or.merge52
  %or63 = phi i64 [ 1, %or.merge52 ], [ %streq62, %or.rhs58 ], !dbg !95
  %cond64 = trunc i64 %or63 to i1, !dbg !95
  br i1 %cond64, label %then65, label %else66, !dbg !95

then65:                                           ; preds = %or.merge59
  ret i1 true, !dbg !96

else66:                                           ; preds = %or.merge59
  br label %merge67, !dbg !96

merge67:                                          ; preds = %else66
  ret i1 false, !dbg !97
}

declare i64 @str_eq(ptr, ptr)

define internal i1 @is_specific_register(ptr %0) !dbg !98 {
entry:
  %reg = alloca ptr, align 8, !dbg !97
  store ptr %0, ptr %reg, align 8, !dbg !97
  %reg1 = load ptr, ptr %reg, align 8, !dbg !97
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !97
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !97
  %call = call i1 @is_generic_class(ptr %a.ptr), !dbg !97
  %p.nat = zext i1 %call to i64, !dbg !97
  %cond = trunc i64 %p.nat to i1, !dbg !97
  br i1 %cond, label %then, label %else, !dbg !97

then:                                             ; preds = %entry
  ret i1 false, !dbg !99

else:                                             ; preds = %entry
  br label %merge, !dbg !99

merge:                                            ; preds = %else
  %reg2 = load ptr, ptr %reg, align 8, !dbg !99
  %v.i643 = ptrtoint ptr %reg2 to i64, !dbg !99
  %streq = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !99
  %cond4 = trunc i64 %streq to i1, !dbg !99
  br i1 %cond4, label %then5, label %else6, !dbg !99

then5:                                            ; preds = %merge
  ret i1 false, !dbg !100

else6:                                            ; preds = %merge
  br label %merge7, !dbg !100

merge7:                                           ; preds = %else6
  ret i1 true, !dbg !101
}

define i1 @is_valid_reg_for_arch(ptr %0, i64 %1) !dbg !102 {
entry:
  %reg = alloca ptr, align 8, !dbg !101
  store ptr %0, ptr %reg, align 8, !dbg !101
  %arch = alloca i64, align 8, !dbg !101
  store i64 %1, ptr %arch, align 8, !dbg !101
  %arch1 = load i64, ptr %arch, align 8, !dbg !105
  %a.ptr = inttoptr i64 %arch1 to ptr, !dbg !105
  %call = call i32 @asm_arch_id(ptr %a.ptr), !dbg !105
  %p.nat = sext i32 %call to i64, !dbg !105
  %aid = alloca i64, align 8, !dbg !105
  store i64 %p.nat, ptr %aid, align 8, !dbg !105
    #dbg_declare(ptr %aid, !104, !DIExpression(), !106)
  %eq = icmp eq i64 %p.nat, 6, !dbg !105
  %eq.i64 = zext i1 %eq to i64, !dbg !105
  %cond = trunc i64 %eq.i64 to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  ret i1 true, !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else
  %reg2 = load ptr, ptr %reg, align 8, !dbg !107
  %v.i64 = ptrtoint ptr %reg2 to i64, !dbg !107
  %a.ptr3 = inttoptr i64 %v.i64 to ptr, !dbg !107
  %call4 = call i1 @is_generic_class(ptr %a.ptr3), !dbg !107
  %p.nat5 = zext i1 %call4 to i64, !dbg !107
  %cond6 = trunc i64 %p.nat5 to i1, !dbg !107
  br i1 %cond6, label %then7, label %else8, !dbg !107

then7:                                            ; preds = %merge
  ret i1 true, !dbg !108

else8:                                            ; preds = %merge
  br label %merge9, !dbg !108

merge9:                                           ; preds = %else8
  %eq10 = icmp eq i64 %p.nat, 0, !dbg !108
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !108
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !108
  br i1 %cond12, label %then13, label %else14, !dbg !108

then13:                                           ; preds = %merge9
  %reg16 = load ptr, ptr %reg, align 8, !dbg !108
  %v.i6417 = ptrtoint ptr %reg16 to i64, !dbg !108
  %call18 = call i64 @len(i64 %v.i6417), !dbg !108
  %eq19 = icmp eq i64 %call18, 3, !dbg !108
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !108
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !108
  br i1 %cond21, label %then22, label %else23, !dbg !108

else14:                                           ; preds = %merge9
  br label %merge15, !dbg !109

merge15:                                          ; preds = %else14
  %eq75 = icmp eq i64 %p.nat, 1, !dbg !109
  %eq.i6476 = zext i1 %eq75 to i64, !dbg !109
  %cond77 = trunc i64 %eq.i6476 to i1, !dbg !109
  br i1 %cond77, label %then78, label %else79, !dbg !109

then22:                                           ; preds = %then13
  %reg25 = load ptr, ptr %reg, align 8, !dbg !108
  %v.i6426 = ptrtoint ptr %reg25 to i64, !dbg !108
  %chr = call i64 @byte_at(i64 %v.i6426, i64 0), !dbg !108
  %eq27 = icmp eq i64 %chr, 114, !dbg !108
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !108
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !108
  br i1 %cond29, label %then30, label %else31, !dbg !108

else23:                                           ; preds = %then13
  br label %merge24, !dbg !110

merge24:                                          ; preds = %else23, %merge41
  %ifval = phi i64 [ 0, %merge41 ], [ 0, %else23 ], !dbg !110
  %reg42 = load ptr, ptr %reg, align 8, !dbg !110
  %v.i6443 = ptrtoint ptr %reg42 to i64, !dbg !110
  %streq = call i64 @str_eq(i64 %v.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !110
  %cond44 = trunc i64 %streq to i1, !dbg !110
  br i1 %cond44, label %then45, label %else46, !dbg !110

then30:                                           ; preds = %then22
  ret i1 true, !dbg !111

else31:                                           ; preds = %then22
  br label %merge32, !dbg !111

merge32:                                          ; preds = %else31
  %reg33 = load ptr, ptr %reg, align 8, !dbg !111
  %v.i6434 = ptrtoint ptr %reg33 to i64, !dbg !111
  %chr35 = call i64 @byte_at(i64 %v.i6434, i64 0), !dbg !111
  %eq36 = icmp eq i64 %chr35, 101, !dbg !111
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !111
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !111
  br i1 %cond38, label %then39, label %else40, !dbg !111

then39:                                           ; preds = %merge32
  ret i1 true, !dbg !110

else40:                                           ; preds = %merge32
  br label %merge41, !dbg !110

merge41:                                          ; preds = %else40
  br label %merge24, !dbg !110

then45:                                           ; preds = %merge24
  ret i1 true, !dbg !112

else46:                                           ; preds = %merge24
  br label %merge47, !dbg !112

merge47:                                          ; preds = %else46
  %reg48 = load ptr, ptr %reg, align 8, !dbg !112
  %v.i6449 = ptrtoint ptr %reg48 to i64, !dbg !112
  %a.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !112
  %call51 = call i1 @in_reg_range(ptr %a.ptr50, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), i32 8, i32 15), !dbg !112
  %p.nat52 = zext i1 %call51 to i64, !dbg !112
  %cond53 = trunc i64 %p.nat52 to i1, !dbg !112
  br i1 %cond53, label %then54, label %else55, !dbg !112

then54:                                           ; preds = %merge47
  ret i1 true, !dbg !113

else55:                                           ; preds = %merge47
  br label %merge56, !dbg !113

merge56:                                          ; preds = %else55
  %reg57 = load ptr, ptr %reg, align 8, !dbg !113
  %v.i6458 = ptrtoint ptr %reg57 to i64, !dbg !113
  %a.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !113
  %call60 = call i1 @in_reg_range(ptr %a.ptr59, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64) to ptr), i32 0, i32 15), !dbg !113
  %p.nat61 = zext i1 %call60 to i64, !dbg !113
  %cond62 = trunc i64 %p.nat61 to i1, !dbg !113
  br i1 %cond62, label %then63, label %else64, !dbg !113

then63:                                           ; preds = %merge56
  ret i1 true, !dbg !114

else64:                                           ; preds = %merge56
  br label %merge65, !dbg !114

merge65:                                          ; preds = %else64
  %reg66 = load ptr, ptr %reg, align 8, !dbg !114
  %v.i6467 = ptrtoint ptr %reg66 to i64, !dbg !114
  %a.ptr68 = inttoptr i64 %v.i6467 to ptr, !dbg !114
  %call69 = call i1 @in_reg_range(ptr %a.ptr68, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), i32 0, i32 15), !dbg !114
  %p.nat70 = zext i1 %call69 to i64, !dbg !114
  %cond71 = trunc i64 %p.nat70 to i1, !dbg !114
  br i1 %cond71, label %then72, label %else73, !dbg !114

then72:                                           ; preds = %merge65
  ret i1 true, !dbg !115

else73:                                           ; preds = %merge65
  br label %merge74, !dbg !115

merge74:                                          ; preds = %else73
  ret i1 false, !dbg !109

then78:                                           ; preds = %merge15
  %reg81 = load ptr, ptr %reg, align 8, !dbg !109
  %v.i6482 = ptrtoint ptr %reg81 to i64, !dbg !109
  %a.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !109
  %call84 = call i1 @in_reg_range(ptr %a.ptr83, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr), i32 0, i32 30), !dbg !109
  %p.nat85 = zext i1 %call84 to i64, !dbg !109
  %cond86 = trunc i64 %p.nat85 to i1, !dbg !109
  br i1 %cond86, label %then87, label %else88, !dbg !109

else79:                                           ; preds = %merge15
  br label %merge80, !dbg !116

merge80:                                          ; preds = %else79
  %eq150 = icmp eq i64 %p.nat, 2, !dbg !116
  %eq.i64151 = zext i1 %eq150 to i64, !dbg !116
  %cond152 = trunc i64 %eq.i64151 to i1, !dbg !116
  br i1 %cond152, label %then153, label %else154, !dbg !116

then87:                                           ; preds = %then78
  ret i1 true, !dbg !117

else88:                                           ; preds = %then78
  br label %merge89, !dbg !117

merge89:                                          ; preds = %else88
  %reg90 = load ptr, ptr %reg, align 8, !dbg !117
  %v.i6491 = ptrtoint ptr %reg90 to i64, !dbg !117
  %a.ptr92 = inttoptr i64 %v.i6491 to ptr, !dbg !117
  %call93 = call i1 @in_reg_range(ptr %a.ptr92, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), i32 0, i32 30), !dbg !117
  %p.nat94 = zext i1 %call93 to i64, !dbg !117
  %cond95 = trunc i64 %p.nat94 to i1, !dbg !117
  br i1 %cond95, label %then96, label %else97, !dbg !117

then96:                                           ; preds = %merge89
  ret i1 true, !dbg !118

else97:                                           ; preds = %merge89
  br label %merge98, !dbg !118

merge98:                                          ; preds = %else97
  %reg99 = load ptr, ptr %reg, align 8, !dbg !118
  %v.i64100 = ptrtoint ptr %reg99 to i64, !dbg !118
  %a.ptr101 = inttoptr i64 %v.i64100 to ptr, !dbg !118
  %call102 = call i1 @in_reg_range(ptr %a.ptr101, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr), i32 0, i32 31), !dbg !118
  %p.nat103 = zext i1 %call102 to i64, !dbg !118
  %cond104 = trunc i64 %p.nat103 to i1, !dbg !118
  br i1 %cond104, label %then105, label %else106, !dbg !118

then105:                                          ; preds = %merge98
  ret i1 true, !dbg !119

else106:                                          ; preds = %merge98
  br label %merge107, !dbg !119

merge107:                                         ; preds = %else106
  %reg108 = load ptr, ptr %reg, align 8, !dbg !119
  %v.i64109 = ptrtoint ptr %reg108 to i64, !dbg !119
  %a.ptr110 = inttoptr i64 %v.i64109 to ptr, !dbg !119
  %call111 = call i1 @in_reg_range(ptr %a.ptr110, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), i32 0, i32 31), !dbg !119
  %p.nat112 = zext i1 %call111 to i64, !dbg !119
  %cond113 = trunc i64 %p.nat112 to i1, !dbg !119
  br i1 %cond113, label %then114, label %else115, !dbg !119

then114:                                          ; preds = %merge107
  ret i1 true, !dbg !120

else115:                                          ; preds = %merge107
  br label %merge116, !dbg !120

merge116:                                         ; preds = %else115
  %reg117 = load ptr, ptr %reg, align 8, !dbg !120
  %v.i64118 = ptrtoint ptr %reg117 to i64, !dbg !120
  %a.ptr119 = inttoptr i64 %v.i64118 to ptr, !dbg !120
  %call120 = call i1 @in_reg_range(ptr %a.ptr119, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), i32 0, i32 31), !dbg !120
  %p.nat121 = zext i1 %call120 to i64, !dbg !120
  %cond122 = trunc i64 %p.nat121 to i1, !dbg !120
  br i1 %cond122, label %then123, label %else124, !dbg !120

then123:                                          ; preds = %merge116
  ret i1 true, !dbg !121

else124:                                          ; preds = %merge116
  br label %merge125, !dbg !121

merge125:                                         ; preds = %else124
  %reg126 = load ptr, ptr %reg, align 8, !dbg !121
  %v.i64127 = ptrtoint ptr %reg126 to i64, !dbg !121
  %streq128 = call i64 @str_eq(i64 %v.i64127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !121
  %or.l = trunc i64 %streq128 to i1, !dbg !121
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !121

or.rhs:                                           ; preds = %merge125
  %reg129 = load ptr, ptr %reg, align 8, !dbg !121
  %v.i64130 = ptrtoint ptr %reg129 to i64, !dbg !121
  %streq131 = call i64 @str_eq(i64 %v.i64130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !121
  br label %or.merge, !dbg !121

or.merge:                                         ; preds = %or.rhs, %merge125
  %or = phi i64 [ 1, %merge125 ], [ %streq131, %or.rhs ], !dbg !121
  %cond132 = trunc i64 %or to i1, !dbg !121
  br i1 %cond132, label %then133, label %else134, !dbg !121

then133:                                          ; preds = %or.merge
  ret i1 true, !dbg !122

else134:                                          ; preds = %or.merge
  br label %merge135, !dbg !122

merge135:                                         ; preds = %else134
  %reg136 = load ptr, ptr %reg, align 8, !dbg !122
  %v.i64137 = ptrtoint ptr %reg136 to i64, !dbg !122
  %streq138 = call i64 @str_eq(i64 %v.i64137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !122
  %or.l139 = trunc i64 %streq138 to i1, !dbg !122
  br i1 %or.l139, label %or.merge141, label %or.rhs140, !dbg !122

or.rhs140:                                        ; preds = %merge135
  %reg142 = load ptr, ptr %reg, align 8, !dbg !122
  %v.i64143 = ptrtoint ptr %reg142 to i64, !dbg !122
  %streq144 = call i64 @str_eq(i64 %v.i64143, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !122
  br label %or.merge141, !dbg !122

or.merge141:                                      ; preds = %or.rhs140, %merge135
  %or145 = phi i64 [ 1, %merge135 ], [ %streq144, %or.rhs140 ], !dbg !122
  %cond146 = trunc i64 %or145 to i1, !dbg !122
  br i1 %cond146, label %then147, label %else148, !dbg !122

then147:                                          ; preds = %or.merge141
  ret i1 true, !dbg !123

else148:                                          ; preds = %or.merge141
  br label %merge149, !dbg !123

merge149:                                         ; preds = %else148
  ret i1 false, !dbg !116

then153:                                          ; preds = %merge80
  %reg156 = load ptr, ptr %reg, align 8, !dbg !116
  %v.i64157 = ptrtoint ptr %reg156 to i64, !dbg !116
  %a.ptr158 = inttoptr i64 %v.i64157 to ptr, !dbg !116
  %call159 = call i1 @in_reg_range(ptr %a.ptr158, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), i32 0, i32 15), !dbg !116
  %p.nat160 = zext i1 %call159 to i64, !dbg !116
  %cond161 = trunc i64 %p.nat160 to i1, !dbg !116
  br i1 %cond161, label %then162, label %else163, !dbg !116

else154:                                          ; preds = %merge80
  br label %merge155, !dbg !124

merge155:                                         ; preds = %else154
  %eq165 = icmp eq i64 %p.nat, 3, !dbg !124
  %eq.i64166 = zext i1 %eq165 to i64, !dbg !124
  %cond167 = trunc i64 %eq.i64166 to i1, !dbg !124
  br i1 %cond167, label %then168, label %else169, !dbg !124

then162:                                          ; preds = %then153
  ret i1 true, !dbg !125

else163:                                          ; preds = %then153
  br label %merge164, !dbg !125

merge164:                                         ; preds = %else163
  ret i1 false, !dbg !124

then168:                                          ; preds = %merge155
  %reg171 = load ptr, ptr %reg, align 8, !dbg !124
  %v.i64172 = ptrtoint ptr %reg171 to i64, !dbg !124
  %a.ptr173 = inttoptr i64 %v.i64172 to ptr, !dbg !124
  %call174 = call i1 @in_reg_range(ptr %a.ptr173, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), i32 0, i32 7), !dbg !124
  %p.nat175 = zext i1 %call174 to i64, !dbg !124
  %cond176 = trunc i64 %p.nat175 to i1, !dbg !124
  br i1 %cond176, label %then177, label %else178, !dbg !124

else169:                                          ; preds = %merge155
  br label %merge170, !dbg !126

merge170:                                         ; preds = %else169
  %eq253 = icmp eq i64 %p.nat, 4, !dbg !126
  %eq.i64254 = zext i1 %eq253 to i64, !dbg !126
  %cond255 = trunc i64 %eq.i64254 to i1, !dbg !126
  br i1 %cond255, label %then256, label %else257, !dbg !126

then177:                                          ; preds = %then168
  ret i1 true, !dbg !127

else178:                                          ; preds = %then168
  br label %merge179, !dbg !127

merge179:                                         ; preds = %else178
  %reg180 = load ptr, ptr %reg, align 8, !dbg !127
  %v.i64181 = ptrtoint ptr %reg180 to i64, !dbg !127
  %a.ptr182 = inttoptr i64 %v.i64181 to ptr, !dbg !127
  %call183 = call i1 @in_reg_range(ptr %a.ptr182, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), i32 0, i32 6), !dbg !127
  %p.nat184 = zext i1 %call183 to i64, !dbg !127
  %cond185 = trunc i64 %p.nat184 to i1, !dbg !127
  br i1 %cond185, label %then186, label %else187, !dbg !127

then186:                                          ; preds = %merge179
  ret i1 true, !dbg !128

else187:                                          ; preds = %merge179
  br label %merge188, !dbg !128

merge188:                                         ; preds = %else187
  %reg189 = load ptr, ptr %reg, align 8, !dbg !128
  %v.i64190 = ptrtoint ptr %reg189 to i64, !dbg !128
  %a.ptr191 = inttoptr i64 %v.i64190 to ptr, !dbg !128
  %call192 = call i1 @in_reg_range(ptr %a.ptr191, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), i32 0, i32 11), !dbg !128
  %p.nat193 = zext i1 %call192 to i64, !dbg !128
  %cond194 = trunc i64 %p.nat193 to i1, !dbg !128
  br i1 %cond194, label %then195, label %else196, !dbg !128

then195:                                          ; preds = %merge188
  ret i1 true, !dbg !129

else196:                                          ; preds = %merge188
  br label %merge197, !dbg !129

merge197:                                         ; preds = %else196
  %reg198 = load ptr, ptr %reg, align 8, !dbg !129
  %v.i64199 = ptrtoint ptr %reg198 to i64, !dbg !129
  %a.ptr200 = inttoptr i64 %v.i64199 to ptr, !dbg !129
  %call201 = call i1 @in_reg_range(ptr %a.ptr200, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), i32 0, i32 7), !dbg !129
  %p.nat202 = zext i1 %call201 to i64, !dbg !129
  %cond203 = trunc i64 %p.nat202 to i1, !dbg !129
  br i1 %cond203, label %then204, label %else205, !dbg !129

then204:                                          ; preds = %merge197
  ret i1 true, !dbg !130

else205:                                          ; preds = %merge197
  br label %merge206, !dbg !130

merge206:                                         ; preds = %else205
  %reg207 = load ptr, ptr %reg, align 8, !dbg !130
  %v.i64208 = ptrtoint ptr %reg207 to i64, !dbg !130
  %a.ptr209 = inttoptr i64 %v.i64208 to ptr, !dbg !130
  %call210 = call i1 @in_reg_range(ptr %a.ptr209, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), i32 0, i32 11), !dbg !130
  %p.nat211 = zext i1 %call210 to i64, !dbg !130
  %cond212 = trunc i64 %p.nat211 to i1, !dbg !130
  br i1 %cond212, label %then213, label %else214, !dbg !130

then213:                                          ; preds = %merge206
  ret i1 true, !dbg !131

else214:                                          ; preds = %merge206
  br label %merge215, !dbg !131

merge215:                                         ; preds = %else214
  %reg216 = load ptr, ptr %reg, align 8, !dbg !131
  %v.i64217 = ptrtoint ptr %reg216 to i64, !dbg !131
  %a.ptr218 = inttoptr i64 %v.i64217 to ptr, !dbg !131
  %call219 = call i1 @in_reg_range(ptr %a.ptr218, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), i32 0, i32 11), !dbg !131
  %p.nat220 = zext i1 %call219 to i64, !dbg !131
  %cond221 = trunc i64 %p.nat220 to i1, !dbg !131
  br i1 %cond221, label %then222, label %else223, !dbg !131

then222:                                          ; preds = %merge215
  ret i1 true, !dbg !132

else223:                                          ; preds = %merge215
  br label %merge224, !dbg !132

merge224:                                         ; preds = %else223
  %reg225 = load ptr, ptr %reg, align 8, !dbg !132
  %v.i64226 = ptrtoint ptr %reg225 to i64, !dbg !132
  %streq227 = call i64 @str_eq(i64 %v.i64226, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !132
  %or.l228 = trunc i64 %streq227 to i1, !dbg !132
  br i1 %or.l228, label %or.merge230, label %or.rhs229, !dbg !132

or.rhs229:                                        ; preds = %merge224
  %reg231 = load ptr, ptr %reg, align 8, !dbg !132
  %v.i64232 = ptrtoint ptr %reg231 to i64, !dbg !132
  %streq233 = call i64 @str_eq(i64 %v.i64232, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !132
  br label %or.merge230, !dbg !132

or.merge230:                                      ; preds = %or.rhs229, %merge224
  %or234 = phi i64 [ 1, %merge224 ], [ %streq233, %or.rhs229 ], !dbg !132
  %cond235 = trunc i64 %or234 to i1, !dbg !132
  br i1 %cond235, label %then236, label %else237, !dbg !132

then236:                                          ; preds = %or.merge230
  ret i1 true, !dbg !133

else237:                                          ; preds = %or.merge230
  br label %merge238, !dbg !133

merge238:                                         ; preds = %else237
  %reg239 = load ptr, ptr %reg, align 8, !dbg !133
  %v.i64240 = ptrtoint ptr %reg239 to i64, !dbg !133
  %streq241 = call i64 @str_eq(i64 %v.i64240, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !133
  %or.l242 = trunc i64 %streq241 to i1, !dbg !133
  br i1 %or.l242, label %or.merge244, label %or.rhs243, !dbg !133

or.rhs243:                                        ; preds = %merge238
  %reg245 = load ptr, ptr %reg, align 8, !dbg !133
  %v.i64246 = ptrtoint ptr %reg245 to i64, !dbg !133
  %streq247 = call i64 @str_eq(i64 %v.i64246, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !133
  br label %or.merge244, !dbg !133

or.merge244:                                      ; preds = %or.rhs243, %merge238
  %or248 = phi i64 [ 1, %merge238 ], [ %streq247, %or.rhs243 ], !dbg !133
  %cond249 = trunc i64 %or248 to i1, !dbg !133
  br i1 %cond249, label %then250, label %else251, !dbg !133

then250:                                          ; preds = %or.merge244
  ret i1 true, !dbg !134

else251:                                          ; preds = %or.merge244
  br label %merge252, !dbg !134

merge252:                                         ; preds = %else251
  ret i1 false, !dbg !126

then256:                                          ; preds = %merge170
  %reg259 = load ptr, ptr %reg, align 8, !dbg !126
  %v.i64260 = ptrtoint ptr %reg259 to i64, !dbg !126
  %a.ptr261 = inttoptr i64 %v.i64260 to ptr, !dbg !126
  %call262 = call i1 @in_reg_range(ptr %a.ptr261, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), i32 0, i32 31), !dbg !126
  %p.nat263 = zext i1 %call262 to i64, !dbg !126
  %cond264 = trunc i64 %p.nat263 to i1, !dbg !126
  br i1 %cond264, label %then265, label %else266, !dbg !126

else257:                                          ; preds = %merge170
  br label %merge258, !dbg !135

merge258:                                         ; preds = %else257
  %eq324 = icmp eq i64 %p.nat, 5, !dbg !135
  %eq.i64325 = zext i1 %eq324 to i64, !dbg !135
  %cond326 = trunc i64 %eq.i64325 to i1, !dbg !135
  br i1 %cond326, label %then327, label %else328, !dbg !135

then265:                                          ; preds = %then256
  ret i1 true, !dbg !136

else266:                                          ; preds = %then256
  br label %merge267, !dbg !136

merge267:                                         ; preds = %else266
  %reg268 = load ptr, ptr %reg, align 8, !dbg !136
  %v.i64269 = ptrtoint ptr %reg268 to i64, !dbg !136
  %streq270 = call i64 @str_eq(i64 %v.i64269, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !136
  %or.l271 = trunc i64 %streq270 to i1, !dbg !136
  br i1 %or.l271, label %or.merge273, label %or.rhs272, !dbg !136

or.rhs272:                                        ; preds = %merge267
  %reg274 = load ptr, ptr %reg, align 8, !dbg !136
  %v.i64275 = ptrtoint ptr %reg274 to i64, !dbg !136
  %streq276 = call i64 @str_eq(i64 %v.i64275, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !136
  br label %or.merge273, !dbg !136

or.merge273:                                      ; preds = %or.rhs272, %merge267
  %or277 = phi i64 [ 1, %merge267 ], [ %streq276, %or.rhs272 ], !dbg !136
  %cond278 = trunc i64 %or277 to i1, !dbg !136
  br i1 %cond278, label %then279, label %else280, !dbg !136

then279:                                          ; preds = %or.merge273
  ret i1 true, !dbg !137

else280:                                          ; preds = %or.merge273
  br label %merge281, !dbg !137

merge281:                                         ; preds = %else280
  %reg282 = load ptr, ptr %reg, align 8, !dbg !137
  %v.i64283 = ptrtoint ptr %reg282 to i64, !dbg !137
  %streq284 = call i64 @str_eq(i64 %v.i64283, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !137
  %or.l285 = trunc i64 %streq284 to i1, !dbg !137
  br i1 %or.l285, label %or.merge287, label %or.rhs286, !dbg !137

or.rhs286:                                        ; preds = %merge281
  %reg288 = load ptr, ptr %reg, align 8, !dbg !137
  %v.i64289 = ptrtoint ptr %reg288 to i64, !dbg !137
  %streq290 = call i64 @str_eq(i64 %v.i64289, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !137
  br label %or.merge287, !dbg !137

or.merge287:                                      ; preds = %or.rhs286, %merge281
  %or291 = phi i64 [ 1, %merge281 ], [ %streq290, %or.rhs286 ], !dbg !137
  %cond292 = trunc i64 %or291 to i1, !dbg !137
  br i1 %cond292, label %then293, label %else294, !dbg !137

then293:                                          ; preds = %or.merge287
  ret i1 true, !dbg !138

else294:                                          ; preds = %or.merge287
  br label %merge295, !dbg !138

merge295:                                         ; preds = %else294
  %reg296 = load ptr, ptr %reg, align 8, !dbg !138
  %v.i64297 = ptrtoint ptr %reg296 to i64, !dbg !138
  %streq298 = call i64 @str_eq(i64 %v.i64297, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !138
  %or.l299 = trunc i64 %streq298 to i1, !dbg !138
  br i1 %or.l299, label %or.merge301, label %or.rhs300, !dbg !138

or.rhs300:                                        ; preds = %merge295
  %reg302 = load ptr, ptr %reg, align 8, !dbg !138
  %v.i64303 = ptrtoint ptr %reg302 to i64, !dbg !138
  %streq304 = call i64 @str_eq(i64 %v.i64303, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !138
  br label %or.merge301, !dbg !138

or.merge301:                                      ; preds = %or.rhs300, %merge295
  %or305 = phi i64 [ 1, %merge295 ], [ %streq304, %or.rhs300 ], !dbg !138
  %cond306 = trunc i64 %or305 to i1, !dbg !138
  br i1 %cond306, label %then307, label %else308, !dbg !138

then307:                                          ; preds = %or.merge301
  ret i1 true, !dbg !139

else308:                                          ; preds = %or.merge301
  br label %merge309, !dbg !139

merge309:                                         ; preds = %else308
  %reg310 = load ptr, ptr %reg, align 8, !dbg !139
  %v.i64311 = ptrtoint ptr %reg310 to i64, !dbg !139
  %streq312 = call i64 @str_eq(i64 %v.i64311, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !139
  %or.l313 = trunc i64 %streq312 to i1, !dbg !139
  br i1 %or.l313, label %or.merge315, label %or.rhs314, !dbg !139

or.rhs314:                                        ; preds = %merge309
  %reg316 = load ptr, ptr %reg, align 8, !dbg !139
  %v.i64317 = ptrtoint ptr %reg316 to i64, !dbg !139
  %streq318 = call i64 @str_eq(i64 %v.i64317, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !139
  br label %or.merge315, !dbg !139

or.merge315:                                      ; preds = %or.rhs314, %merge309
  %or319 = phi i64 [ 1, %merge309 ], [ %streq318, %or.rhs314 ], !dbg !139
  %cond320 = trunc i64 %or319 to i1, !dbg !139
  br i1 %cond320, label %then321, label %else322, !dbg !139

then321:                                          ; preds = %or.merge315
  ret i1 true, !dbg !140

else322:                                          ; preds = %or.merge315
  br label %merge323, !dbg !140

merge323:                                         ; preds = %else322
  ret i1 false, !dbg !135

then327:                                          ; preds = %merge258
  %reg330 = load ptr, ptr %reg, align 8, !dbg !135
  %v.i64331 = ptrtoint ptr %reg330 to i64, !dbg !135
  %streq332 = call i64 @str_eq(i64 %v.i64331, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !135
  %cond333 = trunc i64 %streq332 to i1, !dbg !135
  br i1 %cond333, label %then334, label %else335, !dbg !135

else328:                                          ; preds = %merge258
  br label %merge329, !dbg !141

merge329:                                         ; preds = %else328
  ret i1 false, !dbg !142

then334:                                          ; preds = %then327
  ret i1 true, !dbg !143

else335:                                          ; preds = %then327
  br label %merge336, !dbg !143

merge336:                                         ; preds = %else335
  ret i1 false, !dbg !141
}

define i32 @max_reg_width(ptr %0, i64 %1) !dbg !144 {
entry:
  %reg = alloca ptr, align 8, !dbg !142
  store ptr %0, ptr %reg, align 8, !dbg !142
  %arch = alloca i64, align 8, !dbg !142
  store i64 %1, ptr %arch, align 8, !dbg !142
  %arch1 = load i64, ptr %arch, align 8, !dbg !147
  %a.ptr = inttoptr i64 %arch1 to ptr, !dbg !147
  %call = call i32 @asm_arch_id(ptr %a.ptr), !dbg !147
  %p.nat = sext i32 %call to i64, !dbg !147
  %aid = alloca i64, align 8, !dbg !147
  store i64 %p.nat, ptr %aid, align 8, !dbg !147
    #dbg_declare(ptr %aid, !146, !DIExpression(), !148)
  %eq = icmp eq i64 %p.nat, 0, !dbg !147
  %eq.i64 = zext i1 %eq to i64, !dbg !147
  %cond = trunc i64 %eq.i64 to i1, !dbg !147
  br i1 %cond, label %then, label %else, !dbg !147

then:                                             ; preds = %entry
  %reg2 = load ptr, ptr %reg, align 8, !dbg !147
  %v.i64 = ptrtoint ptr %reg2 to i64, !dbg !147
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !147
  %cond3 = trunc i64 %streq to i1, !dbg !147
  br i1 %cond3, label %then4, label %else5, !dbg !147

else:                                             ; preds = %entry
  br label %merge, !dbg !149

merge:                                            ; preds = %else
  %eq35 = icmp eq i64 %p.nat, 1, !dbg !149
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !149
  %cond37 = trunc i64 %eq.i6436 to i1, !dbg !149
  br i1 %cond37, label %then38, label %else39, !dbg !149

then4:                                            ; preds = %then
  ret i32 32, !dbg !150

else5:                                            ; preds = %then
  br label %merge6, !dbg !150

merge6:                                           ; preds = %else5
  %reg7 = load ptr, ptr %reg, align 8, !dbg !150
  %v.i648 = ptrtoint ptr %reg7 to i64, !dbg !150
  %streq9 = call i64 @str_eq(i64 %v.i648, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !150
  %cond10 = trunc i64 %streq9 to i1, !dbg !150
  br i1 %cond10, label %then11, label %else12, !dbg !150

then11:                                           ; preds = %merge6
  ret i32 32, !dbg !151

else12:                                           ; preds = %merge6
  br label %merge13, !dbg !151

merge13:                                          ; preds = %else12
  %reg14 = load ptr, ptr %reg, align 8, !dbg !151
  %v.i6415 = ptrtoint ptr %reg14 to i64, !dbg !151
  %streq16 = call i64 @str_eq(i64 %v.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !151
  %cond17 = trunc i64 %streq16 to i1, !dbg !151
  br i1 %cond17, label %then18, label %else19, !dbg !151

then18:                                           ; preds = %merge13
  ret i32 32, !dbg !152

else19:                                           ; preds = %merge13
  br label %merge20, !dbg !152

merge20:                                          ; preds = %else19
  %reg21 = load ptr, ptr %reg, align 8, !dbg !152
  %v.i6422 = ptrtoint ptr %reg21 to i64, !dbg !152
  %streq23 = call i64 @str_eq(i64 %v.i6422, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !152
  %cond24 = trunc i64 %streq23 to i1, !dbg !152
  br i1 %cond24, label %then25, label %else26, !dbg !152

then25:                                           ; preds = %merge20
  ret i32 32, !dbg !153

else26:                                           ; preds = %merge20
  br label %merge27, !dbg !153

merge27:                                          ; preds = %else26
  %reg28 = load ptr, ptr %reg, align 8, !dbg !153
  %v.i6429 = ptrtoint ptr %reg28 to i64, !dbg !153
  %streq30 = call i64 @str_eq(i64 %v.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !153
  %cond31 = trunc i64 %streq30 to i1, !dbg !153
  br i1 %cond31, label %then32, label %else33, !dbg !153

then32:                                           ; preds = %merge27
  ret i32 128, !dbg !154

else33:                                           ; preds = %merge27
  br label %merge34, !dbg !154

merge34:                                          ; preds = %else33
  ret i32 64, !dbg !149

then38:                                           ; preds = %merge
  %reg41 = load ptr, ptr %reg, align 8, !dbg !149
  %v.i6442 = ptrtoint ptr %reg41 to i64, !dbg !149
  %streq43 = call i64 @str_eq(i64 %v.i6442, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !149
  %cond44 = trunc i64 %streq43 to i1, !dbg !149
  br i1 %cond44, label %then45, label %else46, !dbg !149

else39:                                           ; preds = %merge
  br label %merge40, !dbg !155

merge40:                                          ; preds = %else39
  %eq62 = icmp eq i64 %p.nat, 2, !dbg !155
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !155
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !155
  br i1 %cond64, label %then65, label %else66, !dbg !155

then45:                                           ; preds = %then38
  ret i32 32, !dbg !156

else46:                                           ; preds = %then38
  br label %merge47, !dbg !156

merge47:                                          ; preds = %else46
  %reg48 = load ptr, ptr %reg, align 8, !dbg !156
  %v.i6449 = ptrtoint ptr %reg48 to i64, !dbg !156
  %streq50 = call i64 @str_eq(i64 %v.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !156
  %cond51 = trunc i64 %streq50 to i1, !dbg !156
  br i1 %cond51, label %then52, label %else53, !dbg !156

then52:                                           ; preds = %merge47
  ret i32 32, !dbg !157

else53:                                           ; preds = %merge47
  br label %merge54, !dbg !157

merge54:                                          ; preds = %else53
  %reg55 = load ptr, ptr %reg, align 8, !dbg !157
  %v.i6456 = ptrtoint ptr %reg55 to i64, !dbg !157
  %streq57 = call i64 @str_eq(i64 %v.i6456, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !157
  %cond58 = trunc i64 %streq57 to i1, !dbg !157
  br i1 %cond58, label %then59, label %else60, !dbg !157

then59:                                           ; preds = %merge54
  ret i32 128, !dbg !158

else60:                                           ; preds = %merge54
  br label %merge61, !dbg !158

merge61:                                          ; preds = %else60
  ret i32 64, !dbg !155

then65:                                           ; preds = %merge40
  ret i32 32, !dbg !159

else66:                                           ; preds = %merge40
  br label %merge67, !dbg !159

merge67:                                          ; preds = %else66
  %eq68 = icmp eq i64 %p.nat, 3, !dbg !159
  %eq.i6469 = zext i1 %eq68 to i64, !dbg !159
  %cond70 = trunc i64 %eq.i6469 to i1, !dbg !159
  br i1 %cond70, label %then71, label %else72, !dbg !159

then71:                                           ; preds = %merge67
  ret i32 64, !dbg !160

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !160

merge73:                                          ; preds = %else72
  %eq74 = icmp eq i64 %p.nat, 4, !dbg !160
  %eq.i6475 = zext i1 %eq74 to i64, !dbg !160
  %cond76 = trunc i64 %eq.i6475 to i1, !dbg !160
  br i1 %cond76, label %then77, label %else78, !dbg !160

then77:                                           ; preds = %merge73
  ret i32 8, !dbg !161

else78:                                           ; preds = %merge73
  br label %merge79, !dbg !161

merge79:                                          ; preds = %else78
  %eq80 = icmp eq i64 %p.nat, 5, !dbg !161
  %eq.i6481 = zext i1 %eq80 to i64, !dbg !161
  %cond82 = trunc i64 %eq.i6481 to i1, !dbg !161
  br i1 %cond82, label %then83, label %else84, !dbg !161

then83:                                           ; preds = %merge79
  ret i32 64, !dbg !162

else84:                                           ; preds = %merge79
  br label %merge85, !dbg !162

merge85:                                          ; preds = %else84
  ret i32 64, !dbg !163
}

define ptr @validate_asm_operand(ptr %0, i64 %1) !dbg !164 {
entry:
  %op = alloca ptr, align 8, !dbg !163
  store ptr %0, ptr %op, align 8, !dbg !163
  %arch = alloca i64, align 8, !dbg !163
  store i64 %1, ptr %arch, align 8, !dbg !163
  %op1 = load ptr, ptr %op, align 8, !dbg !163
  %v.i64 = ptrtoint ptr %op1 to i64, !dbg !163
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !163
  %register_class = load i64, ptr %field, align 8, !dbg !163
  %streq = call i64 @str_eq(i64 %register_class, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !163
  %cond = trunc i64 %streq to i1, !dbg !163
  br i1 %cond, label %then, label %else, !dbg !163

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), !dbg !168

else:                                             ; preds = %entry
  br label %merge, !dbg !168

merge:                                            ; preds = %else
  %op2 = load ptr, ptr %op, align 8, !dbg !168
  %v.i643 = ptrtoint ptr %op2 to i64, !dbg !168
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !168
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !168
  %type_width = load i64, ptr %field5, align 8, !dbg !168
  %le = icmp sle i64 %type_width, 0, !dbg !168
  %le.i64 = zext i1 %le to i64, !dbg !168
  %cond6 = trunc i64 %le.i64 to i1, !dbg !168
  br i1 %cond6, label %then7, label %else8, !dbg !168

then7:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), !dbg !169

else8:                                            ; preds = %merge
  br label %merge9, !dbg !169

merge9:                                           ; preds = %else8
  %op10 = load ptr, ptr %op, align 8, !dbg !169
  %v.i6411 = ptrtoint ptr %op10 to i64, !dbg !169
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !169
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 1, !dbg !169
  %register_class14 = load i64, ptr %field13, align 8, !dbg !169
  %arch15 = load i64, ptr %arch, align 8, !dbg !169
  %a.ptr = inttoptr i64 %register_class14 to ptr, !dbg !169
  %a.ptr16 = inttoptr i64 %arch15 to ptr, !dbg !169
  %call = call i1 @is_valid_reg_for_arch(ptr %a.ptr, ptr %a.ptr16), !dbg !169
  %p.nat = zext i1 %call to i64, !dbg !169
  %not.cmp = icmp eq i64 %p.nat, 0, !dbg !169
  %not = zext i1 %not.cmp to i64, !dbg !169
  %cond17 = trunc i64 %not to i1, !dbg !169
  br i1 %cond17, label %then18, label %else19, !dbg !169

then18:                                           ; preds = %merge9
  %arch21 = load i64, ptr %arch, align 8, !dbg !170
  %a.ptr22 = inttoptr i64 %arch21 to ptr, !dbg !170
  %call23 = call ptr @asm_arch_name(ptr %a.ptr22), !dbg !170
  %r.nat = ptrtoint ptr %call23 to i64, !dbg !170
  %aname = alloca i64, align 8, !dbg !170
  store i64 %r.nat, ptr %aname, align 8, !dbg !170
    #dbg_declare(ptr %aname, !166, !DIExpression(), !171)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), i64 %r.nat), !dbg !172
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !172
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !172
  ret ptr %ret.ptr, !dbg !172

else19:                                           ; preds = %merge9
  br label %merge20, !dbg !172

merge20:                                          ; preds = %else19
  %op24 = load ptr, ptr %op, align 8, !dbg !173
  %v.i6425 = ptrtoint ptr %op24 to i64, !dbg !173
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !173
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !173
  %register_class28 = load i64, ptr %field27, align 8, !dbg !173
  %arch29 = load i64, ptr %arch, align 8, !dbg !173
  %a.ptr30 = inttoptr i64 %register_class28 to ptr, !dbg !173
  %a.ptr31 = inttoptr i64 %arch29 to ptr, !dbg !173
  %call32 = call i32 @max_reg_width(ptr %a.ptr30, ptr %a.ptr31), !dbg !173
  %p.nat33 = sext i32 %call32 to i64, !dbg !173
  %max_w = alloca i64, align 8, !dbg !173
  store i64 %p.nat33, ptr %max_w, align 8, !dbg !173
    #dbg_declare(ptr %max_w, !167, !DIExpression(), !174)
  %op34 = load ptr, ptr %op, align 8, !dbg !173
  %v.i6435 = ptrtoint ptr %op34 to i64, !dbg !173
  %s.ptr36 = inttoptr i64 %v.i6435 to ptr, !dbg !173
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 3, !dbg !173
  %type_width38 = load i64, ptr %field37, align 8, !dbg !173
  %gt = icmp sgt i64 %type_width38, %p.nat33, !dbg !173
  %gt.i64 = zext i1 %gt to i64, !dbg !173
  %cond39 = trunc i64 %gt.i64 to i1, !dbg !173
  br i1 %cond39, label %then40, label %else41, !dbg !173

then40:                                           ; preds = %merge20
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), !dbg !175

else41:                                           ; preds = %merge20
  br label %merge42, !dbg !175

merge42:                                          ; preds = %else41
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), !dbg !176
}

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @strip_x86_prefix(ptr %0) !dbg !177 {
entry:
  %reg = alloca ptr, align 8, !dbg !176
  store ptr %0, ptr %reg, align 8, !dbg !176
  %reg1 = load ptr, ptr %reg, align 8, !dbg !176
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !176
  %call = call i64 @len(i64 %v.i64), !dbg !176
  %lt = icmp slt i64 %call, 2, !dbg !176
  %lt.i64 = zext i1 %lt to i64, !dbg !176
  %cond = trunc i64 %lt.i64 to i1, !dbg !176
  br i1 %cond, label %then, label %else, !dbg !176

then:                                             ; preds = %entry
  %reg2 = load ptr, ptr %reg, align 8, !dbg !180
  %v.i643 = ptrtoint ptr %reg2 to i64, !dbg !180
  %ret.ptr = inttoptr i64 %v.i643 to ptr, !dbg !180
  ret ptr %ret.ptr, !dbg !180

else:                                             ; preds = %entry
  br label %merge, !dbg !180

merge:                                            ; preds = %else
  %reg4 = load ptr, ptr %reg, align 8, !dbg !181
  %v.i645 = ptrtoint ptr %reg4 to i64, !dbg !181
  %chr = call i64 @byte_at(i64 %v.i645, i64 0), !dbg !181
  %b = alloca i64, align 8, !dbg !181
  store i64 %chr, ptr %b, align 8, !dbg !181
    #dbg_declare(ptr %b, !179, !DIExpression(), !182)
  %eq = icmp eq i64 %chr, 114, !dbg !181
  %eq.i64 = zext i1 %eq to i64, !dbg !181
  %or.l = trunc i64 %eq.i64 to i1, !dbg !181
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !181

or.rhs:                                           ; preds = %merge
  %eq6 = icmp eq i64 %chr, 101, !dbg !181
  %eq.i647 = zext i1 %eq6 to i64, !dbg !181
  br label %or.merge, !dbg !181

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i647, %or.rhs ], !dbg !181
  %cond8 = trunc i64 %or to i1, !dbg !181
  br i1 %cond8, label %then9, label %else10, !dbg !181

then9:                                            ; preds = %or.merge
  %reg12 = load ptr, ptr %reg, align 8, !dbg !183
  %v.i6413 = ptrtoint ptr %reg12 to i64, !dbg !183
  %reg14 = load ptr, ptr %reg, align 8, !dbg !183
  %v.i6415 = ptrtoint ptr %reg14 to i64, !dbg !183
  %call16 = call i64 @len(i64 %v.i6415), !dbg !183
  %call17 = call ptr @slice(i64 %v.i6413, i64 1, i64 %call16), !dbg !183
  %r.nat = ptrtoint ptr %call17 to i64, !dbg !183
  %ret.ptr18 = inttoptr i64 %r.nat to ptr, !dbg !183
  ret ptr %ret.ptr18, !dbg !183

else10:                                           ; preds = %or.merge
  br label %merge11, !dbg !183

merge11:                                          ; preds = %else10
  %reg19 = load ptr, ptr %reg, align 8, !dbg !184
  %v.i6420 = ptrtoint ptr %reg19 to i64, !dbg !184
  %ret.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !184
  ret ptr %ret.ptr21, !dbg !184
}

declare ptr @slice(ptr, i64, i64)

define internal ptr @strip_aarch64_prefix(ptr %0) !dbg !185 {
entry:
  %reg = alloca ptr, align 8, !dbg !184
  store ptr %0, ptr %reg, align 8, !dbg !184
  %reg1 = load ptr, ptr %reg, align 8, !dbg !184
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !184
  %call = call i64 @len(i64 %v.i64), !dbg !184
  %lt = icmp slt i64 %call, 2, !dbg !184
  %lt.i64 = zext i1 %lt to i64, !dbg !184
  %cond = trunc i64 %lt.i64 to i1, !dbg !184
  br i1 %cond, label %then, label %else, !dbg !184

then:                                             ; preds = %entry
  %reg2 = load ptr, ptr %reg, align 8, !dbg !188
  %v.i643 = ptrtoint ptr %reg2 to i64, !dbg !188
  %ret.ptr = inttoptr i64 %v.i643 to ptr, !dbg !188
  ret ptr %ret.ptr, !dbg !188

else:                                             ; preds = %entry
  br label %merge, !dbg !188

merge:                                            ; preds = %else
  %reg4 = load ptr, ptr %reg, align 8, !dbg !189
  %v.i645 = ptrtoint ptr %reg4 to i64, !dbg !189
  %chr = call i64 @byte_at(i64 %v.i645, i64 0), !dbg !189
  %b = alloca i64, align 8, !dbg !189
  store i64 %chr, ptr %b, align 8, !dbg !189
    #dbg_declare(ptr %b, !187, !DIExpression(), !190)
  %eq = icmp eq i64 %chr, 120, !dbg !189
  %eq.i64 = zext i1 %eq to i64, !dbg !189
  %or.l = trunc i64 %eq.i64 to i1, !dbg !189
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !189

or.rhs:                                           ; preds = %merge
  %eq6 = icmp eq i64 %chr, 119, !dbg !189
  %eq.i647 = zext i1 %eq6 to i64, !dbg !189
  br label %or.merge, !dbg !189

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i647, %or.rhs ], !dbg !189
  %or.l8 = trunc i64 %or to i1, !dbg !189
  br i1 %or.l8, label %or.merge10, label %or.rhs9, !dbg !189

or.rhs9:                                          ; preds = %or.merge
  %eq11 = icmp eq i64 %chr, 118, !dbg !189
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !189
  br label %or.merge10, !dbg !189

or.merge10:                                       ; preds = %or.rhs9, %or.merge
  %or13 = phi i64 [ 1, %or.merge ], [ %eq.i6412, %or.rhs9 ], !dbg !189
  %or.l14 = trunc i64 %or13 to i1, !dbg !189
  br i1 %or.l14, label %or.merge16, label %or.rhs15, !dbg !189

or.rhs15:                                         ; preds = %or.merge10
  %eq17 = icmp eq i64 %chr, 100, !dbg !189
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !189
  br label %or.merge16, !dbg !189

or.merge16:                                       ; preds = %or.rhs15, %or.merge10
  %or19 = phi i64 [ 1, %or.merge10 ], [ %eq.i6418, %or.rhs15 ], !dbg !189
  %or.l20 = trunc i64 %or19 to i1, !dbg !189
  br i1 %or.l20, label %or.merge22, label %or.rhs21, !dbg !189

or.rhs21:                                         ; preds = %or.merge16
  %eq23 = icmp eq i64 %chr, 115, !dbg !189
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !189
  br label %or.merge22, !dbg !189

or.merge22:                                       ; preds = %or.rhs21, %or.merge16
  %or25 = phi i64 [ 1, %or.merge16 ], [ %eq.i6424, %or.rhs21 ], !dbg !189
  %or.l26 = trunc i64 %or25 to i1, !dbg !189
  br i1 %or.l26, label %or.merge28, label %or.rhs27, !dbg !189

or.rhs27:                                         ; preds = %or.merge22
  %eq29 = icmp eq i64 %chr, 104, !dbg !189
  %eq.i6430 = zext i1 %eq29 to i64, !dbg !189
  br label %or.merge28, !dbg !189

or.merge28:                                       ; preds = %or.rhs27, %or.merge22
  %or31 = phi i64 [ 1, %or.merge22 ], [ %eq.i6430, %or.rhs27 ], !dbg !189
  %or.l32 = trunc i64 %or31 to i1, !dbg !189
  br i1 %or.l32, label %or.merge34, label %or.rhs33, !dbg !189

or.rhs33:                                         ; preds = %or.merge28
  %eq35 = icmp eq i64 %chr, 98, !dbg !189
  %eq.i6436 = zext i1 %eq35 to i64, !dbg !189
  br label %or.merge34, !dbg !189

or.merge34:                                       ; preds = %or.rhs33, %or.merge28
  %or37 = phi i64 [ 1, %or.merge28 ], [ %eq.i6436, %or.rhs33 ], !dbg !189
  %cond38 = trunc i64 %or37 to i1, !dbg !189
  br i1 %cond38, label %then39, label %else40, !dbg !189

then39:                                           ; preds = %or.merge34
  %reg42 = load ptr, ptr %reg, align 8, !dbg !191
  %v.i6443 = ptrtoint ptr %reg42 to i64, !dbg !191
  %reg44 = load ptr, ptr %reg, align 8, !dbg !191
  %v.i6445 = ptrtoint ptr %reg44 to i64, !dbg !191
  %call46 = call i64 @len(i64 %v.i6445), !dbg !191
  %call47 = call ptr @slice(i64 %v.i6443, i64 1, i64 %call46), !dbg !191
  %r.nat = ptrtoint ptr %call47 to i64, !dbg !191
  %ret.ptr48 = inttoptr i64 %r.nat to ptr, !dbg !191
  ret ptr %ret.ptr48, !dbg !191

else40:                                           ; preds = %or.merge34
  br label %merge41, !dbg !191

merge41:                                          ; preds = %else40
  %reg49 = load ptr, ptr %reg, align 8, !dbg !192
  %v.i6450 = ptrtoint ptr %reg49 to i64, !dbg !192
  %ret.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !192
  ret ptr %ret.ptr51, !dbg !192
}

define internal ptr @avr_canon(ptr %0) !dbg !193 {
entry:
  %reg = alloca ptr, align 8, !dbg !192
  store ptr %0, ptr %reg, align 8, !dbg !192
  %reg1 = load ptr, ptr %reg, align 8, !dbg !192
  %v.i64 = ptrtoint ptr %reg1 to i64, !dbg !192
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !192
  %cond = trunc i64 %streq to i1, !dbg !192
  br i1 %cond, label %then, label %else, !dbg !192

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), !dbg !194

else:                                             ; preds = %entry
  br label %merge, !dbg !194

merge:                                            ; preds = %else
  %reg2 = load ptr, ptr %reg, align 8, !dbg !194
  %v.i643 = ptrtoint ptr %reg2 to i64, !dbg !194
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !194
  %cond5 = trunc i64 %streq4 to i1, !dbg !194
  br i1 %cond5, label %then6, label %else7, !dbg !194

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), !dbg !195

else7:                                            ; preds = %merge
  br label %merge8, !dbg !195

merge8:                                           ; preds = %else7
  %reg9 = load ptr, ptr %reg, align 8, !dbg !195
  %v.i6410 = ptrtoint ptr %reg9 to i64, !dbg !195
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !195
  %cond12 = trunc i64 %streq11 to i1, !dbg !195
  br i1 %cond12, label %then13, label %else14, !dbg !195

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), !dbg !196

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !196

merge15:                                          ; preds = %else14
  %reg16 = load ptr, ptr %reg, align 8, !dbg !196
  %v.i6417 = ptrtoint ptr %reg16 to i64, !dbg !196
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !196
  %cond19 = trunc i64 %streq18 to i1, !dbg !196
  br i1 %cond19, label %then20, label %else21, !dbg !196

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), !dbg !197

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !197

merge22:                                          ; preds = %else21
  %reg23 = load ptr, ptr %reg, align 8, !dbg !197
  %v.i6424 = ptrtoint ptr %reg23 to i64, !dbg !197
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !197
  %cond26 = trunc i64 %streq25 to i1, !dbg !197
  br i1 %cond26, label %then27, label %else28, !dbg !197

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr), !dbg !198

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !198

merge29:                                          ; preds = %else28
  %reg30 = load ptr, ptr %reg, align 8, !dbg !198
  %v.i6431 = ptrtoint ptr %reg30 to i64, !dbg !198
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !198
  %cond33 = trunc i64 %streq32 to i1, !dbg !198
  br i1 %cond33, label %then34, label %else35, !dbg !198

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), !dbg !199

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !199

merge36:                                          ; preds = %else35
  %reg37 = load ptr, ptr %reg, align 8, !dbg !200
  %v.i6438 = ptrtoint ptr %reg37 to i64, !dbg !200
  %ret.ptr = inttoptr i64 %v.i6438 to ptr, !dbg !200
  ret ptr %ret.ptr, !dbg !200
}

define internal i1 @regs_alias(ptr %0, ptr %1, i64 %2) !dbg !201 {
entry:
  %a = alloca ptr, align 8, !dbg !200
  store ptr %0, ptr %a, align 8, !dbg !200
  %b = alloca ptr, align 8, !dbg !200
  store ptr %1, ptr %b, align 8, !dbg !200
  %arch = alloca i64, align 8, !dbg !200
  store i64 %2, ptr %arch, align 8, !dbg !200
  %a1 = load ptr, ptr %a, align 8, !dbg !200
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !200
  %b2 = load ptr, ptr %b, align 8, !dbg !200
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !200
  %streq = call i64 @str_eq(i64 %v.i64, i64 %v.i643), !dbg !200
  %cond = trunc i64 %streq to i1, !dbg !200
  br i1 %cond, label %then, label %else, !dbg !200

then:                                             ; preds = %entry
  ret i1 true, !dbg !204

else:                                             ; preds = %entry
  br label %merge, !dbg !204

merge:                                            ; preds = %else
  %arch4 = load i64, ptr %arch, align 8, !dbg !205
  %a.ptr = inttoptr i64 %arch4 to ptr, !dbg !205
  %call = call i32 @asm_arch_id(ptr %a.ptr), !dbg !205
  %p.nat = sext i32 %call to i64, !dbg !205
  %aid = alloca i64, align 8, !dbg !205
  store i64 %p.nat, ptr %aid, align 8, !dbg !205
    #dbg_declare(ptr %aid, !203, !DIExpression(), !206)
  %eq = icmp eq i64 %p.nat, 0, !dbg !205
  %eq.i64 = zext i1 %eq to i64, !dbg !205
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !205
  br i1 %cond5, label %then6, label %else7, !dbg !205

then6:                                            ; preds = %merge
  %a9 = load ptr, ptr %a, align 8, !dbg !207
  %v.i6410 = ptrtoint ptr %a9 to i64, !dbg !207
  %a.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !207
  %call12 = call ptr @strip_x86_prefix(ptr %a.ptr11), !dbg !207
  %r.nat = ptrtoint ptr %call12 to i64, !dbg !207
  %b13 = load ptr, ptr %b, align 8, !dbg !207
  %v.i6414 = ptrtoint ptr %b13 to i64, !dbg !207
  %a.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !207
  %call16 = call ptr @strip_x86_prefix(ptr %a.ptr15), !dbg !207
  %r.nat17 = ptrtoint ptr %call16 to i64, !dbg !207
  %streq18 = call i64 @str_eq(i64 %r.nat, i64 %r.nat17), !dbg !207
  %r.i1 = trunc i64 %streq18 to i1, !dbg !207
  ret i1 %r.i1, !dbg !207

else7:                                            ; preds = %merge
  br label %merge8, !dbg !207

merge8:                                           ; preds = %else7
  %eq19 = icmp eq i64 %p.nat, 1, !dbg !207
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !207
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !207
  br i1 %cond21, label %then22, label %else23, !dbg !207

then22:                                           ; preds = %merge8
  %a25 = load ptr, ptr %a, align 8, !dbg !208
  %v.i6426 = ptrtoint ptr %a25 to i64, !dbg !208
  %a.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !208
  %call28 = call ptr @strip_aarch64_prefix(ptr %a.ptr27), !dbg !208
  %r.nat29 = ptrtoint ptr %call28 to i64, !dbg !208
  %b30 = load ptr, ptr %b, align 8, !dbg !208
  %v.i6431 = ptrtoint ptr %b30 to i64, !dbg !208
  %a.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !208
  %call33 = call ptr @strip_aarch64_prefix(ptr %a.ptr32), !dbg !208
  %r.nat34 = ptrtoint ptr %call33 to i64, !dbg !208
  %streq35 = call i64 @str_eq(i64 %r.nat29, i64 %r.nat34), !dbg !208
  %r.i136 = trunc i64 %streq35 to i1, !dbg !208
  ret i1 %r.i136, !dbg !208

else23:                                           ; preds = %merge8
  br label %merge24, !dbg !208

merge24:                                          ; preds = %else23
  %eq37 = icmp eq i64 %p.nat, 4, !dbg !208
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !208
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !208
  br i1 %cond39, label %then40, label %else41, !dbg !208

then40:                                           ; preds = %merge24
  %a43 = load ptr, ptr %a, align 8, !dbg !209
  %v.i6444 = ptrtoint ptr %a43 to i64, !dbg !209
  %a.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !209
  %call46 = call ptr @avr_canon(ptr %a.ptr45), !dbg !209
  %r.nat47 = ptrtoint ptr %call46 to i64, !dbg !209
  %b48 = load ptr, ptr %b, align 8, !dbg !209
  %v.i6449 = ptrtoint ptr %b48 to i64, !dbg !209
  %a.ptr50 = inttoptr i64 %v.i6449 to ptr, !dbg !209
  %call51 = call ptr @avr_canon(ptr %a.ptr50), !dbg !209
  %r.nat52 = ptrtoint ptr %call51 to i64, !dbg !209
  %streq53 = call i64 @str_eq(i64 %r.nat47, i64 %r.nat52), !dbg !209
  %r.i154 = trunc i64 %streq53 to i1, !dbg !209
  ret i1 %r.i154, !dbg !209

else41:                                           ; preds = %merge24
  br label %merge42, !dbg !209

merge42:                                          ; preds = %else41
  ret i1 false, !dbg !210
}

define ptr @validate_asm_block(ptr %0) !dbg !211 {
entry:
  %block = alloca ptr, align 8, !dbg !210
  store ptr %0, ptr %block, align 8, !dbg !210
  %block1 = load ptr, ptr %block, align 8, !dbg !222
  %v.i64 = ptrtoint ptr %block1 to i64, !dbg !222
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !222
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !222
  %operands = load i64, ptr %field, align 8, !dbg !222
  %call = call i64 @List.len(i64 %operands), !dbg !222
  %i = alloca i64, align 8, !dbg !222
  store i64 0, ptr %i, align 8, !dbg !222
  br label %for.cond, !dbg !222

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !222
  %cmp = icmp slt i64 %i2, %call, !dbg !222
  br i1 %cmp, label %for.body, label %for.end, !dbg !222

for.body:                                         ; preds = %for.cond
  %block3 = load ptr, ptr %block, align 8, !dbg !223
  %v.i644 = ptrtoint ptr %block3 to i64, !dbg !223
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !223
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 2, !dbg !223
  %operands7 = load i64, ptr %field6, align 8, !dbg !223
  %i8 = load i64, ptr %i, align 8, !dbg !223
  %idx = call i64 @List.__index(i64 %operands7, i64 %i8), !dbg !223
  %op = alloca i64, align 8, !dbg !223
  store i64 %idx, ptr %op, align 8, !dbg !223
    #dbg_declare(ptr %op, !213, !DIExpression(), !224)
  %block9 = load ptr, ptr %block, align 8, !dbg !225
  %v.i6410 = ptrtoint ptr %block9 to i64, !dbg !225
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !225
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !225
  %architecture = load i64, ptr %field12, align 8, !dbg !225
  %a.ptr = inttoptr i64 %idx to ptr, !dbg !225
  %a.ptr13 = inttoptr i64 %architecture to ptr, !dbg !225
  %call14 = call ptr @validate_asm_operand(ptr %a.ptr, ptr %a.ptr13), !dbg !225
  %r.nat = ptrtoint ptr %call14 to i64, !dbg !225
  %err = alloca i64, align 8, !dbg !225
  store i64 %r.nat, ptr %err, align 8, !dbg !225
    #dbg_declare(ptr %err, !214, !DIExpression(), !226)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !225
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !225
  %strne = zext i1 %strne.cmp to i64, !dbg !225
  %cond = trunc i64 %strne to i1, !dbg !225
  br i1 %cond, label %then, label %else, !dbg !225

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !227
  %i.next = add i64 %i.cur, 1, !dbg !227
  store i64 %i.next, ptr %i, align 8, !dbg !227
  br label %for.cond, !dbg !227

for.end:                                          ; preds = %for.cond
  %block15 = load ptr, ptr %block, align 8, !dbg !228
  %v.i6416 = ptrtoint ptr %block15 to i64, !dbg !228
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !228
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !228
  %operands19 = load i64, ptr %field18, align 8, !dbg !228
  %call20 = call i64 @List.len(i64 %operands19), !dbg !228
  %i21 = alloca i64, align 8, !dbg !228
  store i64 0, ptr %i21, align 8, !dbg !228
  br label %for.cond22, !dbg !228

then:                                             ; preds = %for.body
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !227
  ret ptr %ret.ptr, !dbg !227

else:                                             ; preds = %for.body
  br label %merge, !dbg !227

merge:                                            ; preds = %else
  br label %for.inc, !dbg !227

for.cond22:                                       ; preds = %for.inc24, %for.end
  %i26 = load i64, ptr %i21, align 8, !dbg !228
  %cmp27 = icmp slt i64 %i26, %call20, !dbg !228
  br i1 %cmp27, label %for.body23, label %for.end25, !dbg !228

for.body23:                                       ; preds = %for.cond22
  %block28 = load ptr, ptr %block, align 8, !dbg !229
  %v.i6429 = ptrtoint ptr %block28 to i64, !dbg !229
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !229
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !229
  %operands32 = load i64, ptr %field31, align 8, !dbg !229
  %i33 = load i64, ptr %i21, align 8, !dbg !229
  %idx34 = call i64 @List.__index(i64 %operands32, i64 %i33), !dbg !229
  %op35 = alloca i64, align 8, !dbg !229
  store i64 %idx34, ptr %op35, align 8, !dbg !229
    #dbg_declare(ptr %op35, !215, !DIExpression(), !230)
  %s.ptr36 = inttoptr i64 %idx34 to ptr, !dbg !231
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 0, !dbg !231
  %kind = load i64, ptr %field37, align 8, !dbg !231
  %a.ptr38 = inttoptr i64 %kind to ptr, !dbg !231
  %call39 = call i32 @asm_operand_kind_id(ptr %a.ptr38), !dbg !231
  %p.nat = sext i32 %call39 to i64, !dbg !231
  %kid = alloca i64, align 8, !dbg !231
  store i64 %p.nat, ptr %kid, align 8, !dbg !231
    #dbg_declare(ptr %kid, !216, !DIExpression(), !232)
  %eq = icmp eq i64 %p.nat, 1, !dbg !231
  %eq.i64 = zext i1 %eq to i64, !dbg !231
  %cond40 = trunc i64 %eq.i64 to i1, !dbg !231
  br i1 %cond40, label %then41, label %else42, !dbg !231

for.inc24:                                        ; preds = %merge56
  %i.cur66 = load i64, ptr %i21, align 8, !dbg !233
  %i.next67 = add i64 %i.cur66, 1, !dbg !233
  store i64 %i.next67, ptr %i21, align 8, !dbg !233
  br label %for.cond22, !dbg !233

for.end25:                                        ; preds = %for.cond22
  %block68 = load ptr, ptr %block, align 8, !dbg !234
  %v.i6469 = ptrtoint ptr %block68 to i64, !dbg !234
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !234
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 2, !dbg !234
  %operands72 = load i64, ptr %field71, align 8, !dbg !234
  %call73 = call i64 @List.len(i64 %operands72), !dbg !234
  %i74 = alloca i64, align 8, !dbg !234
  store i64 0, ptr %i74, align 8, !dbg !234
  br label %for.cond75, !dbg !234

then41:                                           ; preds = %for.body23
  %s.ptr44 = inttoptr i64 %idx34 to ptr, !dbg !231
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 2, !dbg !231
  %vela_name = load i64, ptr %field45, align 8, !dbg !231
  %streq46 = call i64 @str_eq(i64 %vela_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !231
  %cond47 = trunc i64 %streq46 to i1, !dbg !231
  br i1 %cond47, label %then48, label %else49, !dbg !231

else42:                                           ; preds = %for.body23
  br label %merge43, !dbg !235

merge43:                                          ; preds = %else42, %merge50
  %ifval = phi i64 [ 0, %merge50 ], [ 0, %else42 ], !dbg !235
  %eq51 = icmp eq i64 %p.nat, 2, !dbg !235
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !235
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !235
  br i1 %cond53, label %then54, label %else55, !dbg !235

then48:                                           ; preds = %then41
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), !dbg !235

else49:                                           ; preds = %then41
  br label %merge50, !dbg !235

merge50:                                          ; preds = %else49
  br label %merge43, !dbg !235

then54:                                           ; preds = %merge43
  %s.ptr57 = inttoptr i64 %idx34 to ptr, !dbg !235
  %field58 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr57, i32 0, i32 2, !dbg !235
  %vela_name59 = load i64, ptr %field58, align 8, !dbg !235
  %streq60 = call i64 @str_eq(i64 %vela_name59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !235
  %cond61 = trunc i64 %streq60 to i1, !dbg !235
  br i1 %cond61, label %then62, label %else63, !dbg !235

else55:                                           ; preds = %merge43
  br label %merge56, !dbg !233

merge56:                                          ; preds = %else55, %merge64
  %ifval65 = phi i64 [ 0, %merge64 ], [ 0, %else55 ], !dbg !233
  br label %for.inc24, !dbg !233

then62:                                           ; preds = %then54
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr), !dbg !233

else63:                                           ; preds = %then54
  br label %merge64, !dbg !233

merge64:                                          ; preds = %else63
  br label %merge56, !dbg !233

for.cond75:                                       ; preds = %for.inc77, %for.end25
  %i79 = load i64, ptr %i74, align 8, !dbg !234
  %cmp80 = icmp slt i64 %i79, %call73, !dbg !234
  br i1 %cmp80, label %for.body76, label %for.end78, !dbg !234

for.body76:                                       ; preds = %for.cond75
  %block81 = load ptr, ptr %block, align 8, !dbg !236
  %v.i6482 = ptrtoint ptr %block81 to i64, !dbg !236
  %s.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !236
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 2, !dbg !236
  %operands85 = load i64, ptr %field84, align 8, !dbg !236
  %i86 = load i64, ptr %i74, align 8, !dbg !236
  %idx87 = call i64 @List.__index(i64 %operands85, i64 %i86), !dbg !236
  %a = alloca i64, align 8, !dbg !236
  store i64 %idx87, ptr %a, align 8, !dbg !236
    #dbg_declare(ptr %a, !217, !DIExpression(), !237)
  %s.ptr88 = inttoptr i64 %idx87 to ptr, !dbg !236
  %field89 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 2, !dbg !236
  %vela_name90 = load i64, ptr %field89, align 8, !dbg !236
  %streq91 = call i64 @str_eq(i64 %vela_name90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !236
  %strne.cmp92 = icmp eq i64 %streq91, 0, !dbg !236
  %strne93 = zext i1 %strne.cmp92 to i64, !dbg !236
  %cond94 = trunc i64 %strne93 to i1, !dbg !236
  br i1 %cond94, label %then95, label %else96, !dbg !236

for.inc77:                                        ; preds = %merge97
  %i.cur140 = load i64, ptr %i74, align 8, !dbg !238
  %i.next141 = add i64 %i.cur140, 1, !dbg !238
  store i64 %i.next141, ptr %i74, align 8, !dbg !238
  br label %for.cond75, !dbg !238

for.end78:                                        ; preds = %for.cond75
  %block142 = load ptr, ptr %block, align 8, !dbg !239
  %v.i64143 = ptrtoint ptr %block142 to i64, !dbg !239
  %s.ptr144 = inttoptr i64 %v.i64143 to ptr, !dbg !239
  %field145 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr144, i32 0, i32 3, !dbg !239
  %clobbers = load i64, ptr %field145, align 8, !dbg !239
  %call146 = call i64 @List.len(i64 %clobbers), !dbg !239
  %i147 = alloca i64, align 8, !dbg !239
  store i64 0, ptr %i147, align 8, !dbg !239
  br label %for.cond148, !dbg !239

then95:                                           ; preds = %for.body76
  %block98 = load ptr, ptr %block, align 8, !dbg !240
  %v.i6499 = ptrtoint ptr %block98 to i64, !dbg !240
  %s.ptr100 = inttoptr i64 %v.i6499 to ptr, !dbg !240
  %field101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr100, i32 0, i32 2, !dbg !240
  %operands102 = load i64, ptr %field101, align 8, !dbg !240
  %call103 = call i64 @List.len(i64 %operands102), !dbg !240
  %j = alloca i64, align 8, !dbg !240
  store i64 0, ptr %j, align 8, !dbg !240
  br label %for.cond104, !dbg !240

else96:                                           ; preds = %for.body76
  br label %merge97, !dbg !238

merge97:                                          ; preds = %else96, %for.end107
  %ifval139 = phi i64 [ 0, %for.end107 ], [ 0, %else96 ], !dbg !238
  br label %for.inc77, !dbg !238

for.cond104:                                      ; preds = %for.inc106, %then95
  %i108 = load i64, ptr %j, align 8, !dbg !240
  %cmp109 = icmp slt i64 %i108, %call103, !dbg !240
  br i1 %cmp109, label %for.body105, label %for.end107, !dbg !240

for.body105:                                      ; preds = %for.cond104
  %j110 = load i64, ptr %j, align 8, !dbg !240
  %i111 = load i64, ptr %i74, align 8, !dbg !240
  %gt = icmp sgt i64 %j110, %i111, !dbg !240
  %gt.i64 = zext i1 %gt to i64, !dbg !240
  %cond112 = trunc i64 %gt.i64 to i1, !dbg !240
  br i1 %cond112, label %then113, label %else114, !dbg !240

for.inc106:                                       ; preds = %merge115
  %i.cur137 = load i64, ptr %j, align 8, !dbg !238
  %i.next138 = add i64 %i.cur137, 1, !dbg !238
  store i64 %i.next138, ptr %j, align 8, !dbg !238
  br label %for.cond104, !dbg !238

for.end107:                                       ; preds = %for.cond104
  br label %merge97, !dbg !238

then113:                                          ; preds = %for.body105
  %block116 = load ptr, ptr %block, align 8, !dbg !241
  %v.i64117 = ptrtoint ptr %block116 to i64, !dbg !241
  %s.ptr118 = inttoptr i64 %v.i64117 to ptr, !dbg !241
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 2, !dbg !241
  %operands120 = load i64, ptr %field119, align 8, !dbg !241
  %j121 = load i64, ptr %j, align 8, !dbg !241
  %idx122 = call i64 @List.__index(i64 %operands120, i64 %j121), !dbg !241
  %b = alloca i64, align 8, !dbg !241
  store i64 %idx122, ptr %b, align 8, !dbg !241
    #dbg_declare(ptr %b, !218, !DIExpression(), !242)
  %s.ptr123 = inttoptr i64 %idx87 to ptr, !dbg !241
  %field124 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr123, i32 0, i32 2, !dbg !241
  %vela_name125 = load i64, ptr %field124, align 8, !dbg !241
  %s.ptr126 = inttoptr i64 %idx122 to ptr, !dbg !241
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr126, i32 0, i32 2, !dbg !241
  %vela_name128 = load i64, ptr %field127, align 8, !dbg !241
  %streq129 = call i64 @str_eq(i64 %vela_name125, i64 %vela_name128), !dbg !241
  %cond130 = trunc i64 %streq129 to i1, !dbg !241
  br i1 %cond130, label %then131, label %else132, !dbg !241

else114:                                          ; preds = %for.body105
  br label %merge115, !dbg !238

merge115:                                         ; preds = %else114, %merge133
  %ifval136 = phi i64 [ 0, %merge133 ], [ 0, %else114 ], !dbg !238
  br label %for.inc106, !dbg !238

then131:                                          ; preds = %then113
  %field134 = call i64 @AsmOperand.__field_get_vela_name(i64 %idx87), !dbg !238
  %istr = call ptr @__vela_i64_to_string(i64 %field134), !dbg !238
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !238
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !238
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !238
  %ret.ptr135 = inttoptr i64 %concat.i64 to ptr, !dbg !238
  ret ptr %ret.ptr135, !dbg !238

else132:                                          ; preds = %then113
  br label %merge133, !dbg !238

merge133:                                         ; preds = %else132
  br label %merge115, !dbg !238

for.cond148:                                      ; preds = %for.inc150, %for.end78
  %i152 = load i64, ptr %i147, align 8, !dbg !239
  %cmp153 = icmp slt i64 %i152, %call146, !dbg !239
  br i1 %cmp153, label %for.body149, label %for.end151, !dbg !239

for.body149:                                      ; preds = %for.cond148
  %block154 = load ptr, ptr %block, align 8, !dbg !243
  %v.i64155 = ptrtoint ptr %block154 to i64, !dbg !243
  %s.ptr156 = inttoptr i64 %v.i64155 to ptr, !dbg !243
  %field157 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr156, i32 0, i32 3, !dbg !243
  %clobbers158 = load i64, ptr %field157, align 8, !dbg !243
  %i159 = load i64, ptr %i147, align 8, !dbg !243
  %idx160 = call i64 @List.__index(i64 %clobbers158, i64 %i159), !dbg !243
  %clob = alloca i64, align 8, !dbg !243
  store i64 %idx160, ptr %clob, align 8, !dbg !243
    #dbg_declare(ptr %clob, !219, !DIExpression(), !244)
  %s.ptr161 = inttoptr i64 %idx160 to ptr, !dbg !245
  %field162 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr161, i32 0, i32 0, !dbg !245
  %kind163 = load i64, ptr %field162, align 8, !dbg !245
  %a.ptr164 = inttoptr i64 %kind163 to ptr, !dbg !245
  %call165 = call i32 @asm_clobber_kind_id(ptr %a.ptr164), !dbg !245
  %p.nat166 = sext i32 %call165 to i64, !dbg !245
  %ckid = alloca i64, align 8, !dbg !245
  store i64 %p.nat166, ptr %ckid, align 8, !dbg !245
    #dbg_declare(ptr %ckid, !220, !DIExpression(), !246)
  %eq167 = icmp eq i64 %p.nat166, 0, !dbg !245
  %eq.i64168 = zext i1 %eq167 to i64, !dbg !245
  %cond169 = trunc i64 %eq.i64168 to i1, !dbg !245
  br i1 %cond169, label %then170, label %else171, !dbg !245

for.inc150:                                       ; preds = %merge172
  %i.cur221 = load i64, ptr %i147, align 8, !dbg !247
  %i.next222 = add i64 %i.cur221, 1, !dbg !247
  store i64 %i.next222, ptr %i147, align 8, !dbg !247
  br label %for.cond148, !dbg !247

for.end151:                                       ; preds = %for.cond148
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), !dbg !248

then170:                                          ; preds = %for.body149
  %block173 = load ptr, ptr %block, align 8, !dbg !249
  %v.i64174 = ptrtoint ptr %block173 to i64, !dbg !249
  %s.ptr175 = inttoptr i64 %v.i64174 to ptr, !dbg !249
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 2, !dbg !249
  %operands177 = load i64, ptr %field176, align 8, !dbg !249
  %call178 = call i64 @List.len(i64 %operands177), !dbg !249
  %j179 = alloca i64, align 8, !dbg !249
  store i64 0, ptr %j179, align 8, !dbg !249
  br label %for.cond180, !dbg !249

else171:                                          ; preds = %for.body149
  br label %merge172, !dbg !247

merge172:                                         ; preds = %else171, %for.end183
  %ifval220 = phi i64 [ 0, %for.end183 ], [ 0, %else171 ], !dbg !247
  br label %for.inc150, !dbg !247

for.cond180:                                      ; preds = %for.inc182, %then170
  %i184 = load i64, ptr %j179, align 8, !dbg !249
  %cmp185 = icmp slt i64 %i184, %call178, !dbg !249
  br i1 %cmp185, label %for.body181, label %for.end183, !dbg !249

for.body181:                                      ; preds = %for.cond180
  %block186 = load ptr, ptr %block, align 8, !dbg !250
  %v.i64187 = ptrtoint ptr %block186 to i64, !dbg !250
  %s.ptr188 = inttoptr i64 %v.i64187 to ptr, !dbg !250
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr188, i32 0, i32 2, !dbg !250
  %operands190 = load i64, ptr %field189, align 8, !dbg !250
  %j191 = load i64, ptr %j179, align 8, !dbg !250
  %idx192 = call i64 @List.__index(i64 %operands190, i64 %j191), !dbg !250
  %op193 = alloca i64, align 8, !dbg !250
  store i64 %idx192, ptr %op193, align 8, !dbg !250
    #dbg_declare(ptr %op193, !221, !DIExpression(), !251)
  %s.ptr194 = inttoptr i64 %idx160 to ptr, !dbg !250
  %field195 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr194, i32 0, i32 1, !dbg !250
  %register_name = load i64, ptr %field195, align 8, !dbg !250
  %s.ptr196 = inttoptr i64 %idx192 to ptr, !dbg !250
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr196, i32 0, i32 1, !dbg !250
  %register_class = load i64, ptr %field197, align 8, !dbg !250
  %block198 = load ptr, ptr %block, align 8, !dbg !250
  %v.i64199 = ptrtoint ptr %block198 to i64, !dbg !250
  %s.ptr200 = inttoptr i64 %v.i64199 to ptr, !dbg !250
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr200, i32 0, i32 0, !dbg !250
  %architecture202 = load i64, ptr %field201, align 8, !dbg !250
  %a.ptr203 = inttoptr i64 %register_name to ptr, !dbg !250
  %a.ptr204 = inttoptr i64 %register_class to ptr, !dbg !250
  %a.ptr205 = inttoptr i64 %architecture202 to ptr, !dbg !250
  %call206 = call i1 @regs_alias(ptr %a.ptr203, ptr %a.ptr204, ptr %a.ptr205), !dbg !250
  %p.nat207 = zext i1 %call206 to i64, !dbg !250
  %cond208 = trunc i64 %p.nat207 to i1, !dbg !250
  br i1 %cond208, label %then209, label %else210, !dbg !250

for.inc182:                                       ; preds = %merge211
  %i.cur218 = load i64, ptr %j179, align 8, !dbg !247
  %i.next219 = add i64 %i.cur218, 1, !dbg !247
  store i64 %i.next219, ptr %j179, align 8, !dbg !247
  br label %for.cond180, !dbg !247

for.end183:                                       ; preds = %for.cond180
  br label %merge172, !dbg !247

then209:                                          ; preds = %for.body181
  %field212 = call i64 @AsmClobber.__field_get_register_name(i64 %idx160), !dbg !247
  %istr213 = call ptr @__vela_i64_to_string(i64 %field212), !dbg !247
  %istr.i64214 = ptrtoint ptr %istr213 to i64, !dbg !247
  %concat215 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), i64 %istr.i64214), !dbg !247
  %concat.i64216 = ptrtoint ptr %concat215 to i64, !dbg !247
  %ret.ptr217 = inttoptr i64 %concat.i64216 to ptr, !dbg !247
  ret ptr %ret.ptr217, !dbg !247

else210:                                          ; preds = %for.body181
  br label %merge211, !dbg !247

merge211:                                         ; preds = %else210
  br label %for.inc182, !dbg !247
}

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare ptr @__vela_i64_to_string(i64)

define ptr @validate_asm_match(ptr %0, i64 %1) !dbg !252 {
entry:
  %match_block = alloca ptr, align 8, !dbg !248
  store ptr %0, ptr %match_block, align 8, !dbg !248
  %target = alloca i64, align 8, !dbg !248
  store i64 %1, ptr %target, align 8, !dbg !248
  %match_block1 = load ptr, ptr %match_block, align 8, !dbg !248
  %v.i64 = ptrtoint ptr %match_block1 to i64, !dbg !248
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !248
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !248
  %has_wildcard = load i64, ptr %field, align 8, !dbg !248
  %cond = trunc i64 %has_wildcard to i1, !dbg !248
  br i1 %cond, label %then, label %else, !dbg !248

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr), !dbg !258

else:                                             ; preds = %entry
  br label %merge, !dbg !258

merge:                                            ; preds = %else
  %aid = alloca i64, align 8, !dbg !259
  store i64 0, ptr %aid, align 8, !dbg !259
    #dbg_declare(ptr %aid, !254, !DIExpression(), !260)
  br label %while.cond, !dbg !261

while.cond:                                       ; preds = %merge34, %merge
  %aid2 = load i64, ptr %aid, align 8, !dbg !261
  %lt = icmp slt i64 %aid2, 6, !dbg !261
  %lt.i64 = zext i1 %lt to i64, !dbg !261
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !261
  br i1 %cond3, label %while.body, label %while.end, !dbg !261

while.body:                                       ; preds = %while.cond
  %found = alloca i64, align 8, !dbg !262
  store i64 0, ptr %found, align 8, !dbg !262
    #dbg_declare(ptr %found, !255, !DIExpression(), !263)
  %match_block4 = load ptr, ptr %match_block, align 8, !dbg !264
  %v.i645 = ptrtoint ptr %match_block4 to i64, !dbg !264
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !264
  %field7 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !264
  %branches = load i64, ptr %field7, align 8, !dbg !264
  %call = call i64 @List.len(i64 %branches), !dbg !264
  %i = alloca i64, align 8, !dbg !264
  store i64 0, ptr %i, align 8, !dbg !264
  br label %for.cond, !dbg !264

while.end:                                        ; preds = %while.cond
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr), !dbg !265

for.cond:                                         ; preds = %for.inc, %while.body
  %i8 = load i64, ptr %i, align 8, !dbg !264
  %cmp = icmp slt i64 %i8, %call, !dbg !264
  br i1 %cmp, label %for.body, label %for.end, !dbg !264

for.body:                                         ; preds = %for.cond
  %match_block9 = load ptr, ptr %match_block, align 8, !dbg !266
  %v.i6410 = ptrtoint ptr %match_block9 to i64, !dbg !266
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !266
  %field12 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !266
  %branches13 = load i64, ptr %field12, align 8, !dbg !266
  %i14 = load i64, ptr %i, align 8, !dbg !266
  %idx = call i64 @List.__index(i64 %branches13, i64 %i14), !dbg !266
  %branch = alloca i64, align 8, !dbg !266
  store i64 %idx, ptr %branch, align 8, !dbg !266
    #dbg_declare(ptr %branch, !256, !DIExpression(), !267)
  %s.ptr15 = inttoptr i64 %idx to ptr, !dbg !268
  %field16 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !268
  %architecture = load i64, ptr %field16, align 8, !dbg !268
  %a.ptr = inttoptr i64 %architecture to ptr, !dbg !268
  %call17 = call i32 @asm_arch_id(ptr %a.ptr), !dbg !268
  %p.nat = sext i32 %call17 to i64, !dbg !268
  %bid = alloca i64, align 8, !dbg !268
  store i64 %p.nat, ptr %bid, align 8, !dbg !268
    #dbg_declare(ptr %bid, !257, !DIExpression(), !269)
  %aid18 = load i64, ptr %aid, align 8, !dbg !268
  %eq = icmp eq i64 %p.nat, %aid18, !dbg !268
  %eq.i64 = zext i1 %eq to i64, !dbg !268
  %cond19 = trunc i64 %eq.i64 to i1, !dbg !268
  br i1 %cond19, label %then20, label %else21, !dbg !268

for.inc:                                          ; preds = %merge28
  %i.cur = load i64, ptr %i, align 8, !dbg !270
  %i.next = add i64 %i.cur, 1, !dbg !270
  store i64 %i.next, ptr %i, align 8, !dbg !270
  br label %for.cond, !dbg !270

for.end:                                          ; preds = %for.cond
  %found30 = load i64, ptr %found, align 8, !dbg !270
  %not.cmp = icmp eq i64 %found30, 0, !dbg !270
  %not = zext i1 %not.cmp to i64, !dbg !270
  %cond31 = trunc i64 %not to i1, !dbg !270
  br i1 %cond31, label %then32, label %else33, !dbg !270

then20:                                           ; preds = %for.body
  store i64 1, ptr %found, align 8, !dbg !271
  br label %merge22, !dbg !271

else21:                                           ; preds = %for.body
  br label %merge22, !dbg !271

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ 1, %then20 ], [ 0, %else21 ], !dbg !271
  %eq23 = icmp eq i64 %p.nat, 6, !dbg !271
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !271
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !271
  br i1 %cond25, label %then26, label %else27, !dbg !271

then26:                                           ; preds = %merge22
  store i64 1, ptr %found, align 8, !dbg !270
  br label %merge28, !dbg !270

else27:                                           ; preds = %merge22
  br label %merge28, !dbg !270

merge28:                                          ; preds = %else27, %then26
  %ifval29 = phi i64 [ 1, %then26 ], [ 0, %else27 ], !dbg !270
  br label %for.inc, !dbg !270

then32:                                           ; preds = %for.end
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr), !dbg !272

else33:                                           ; preds = %for.end
  br label %merge34, !dbg !272

merge34:                                          ; preds = %else33
  %aid35 = load i64, ptr %aid, align 8, !dbg !273
  %add = add i64 %aid35, 1, !dbg !273
  store i64 %add, ptr %aid, align 8, !dbg !273
  br label %while.cond, !dbg !273
}

define i32 @asm_trust_level(i64 %0, i1 %1) !dbg !274 {
entry:
  %arch = alloca i64, align 8, !dbg !265
  store i64 %0, ptr %arch, align 8, !dbg !265
  %has_raw_bytes = alloca i64, align 8, !dbg !265
  %p.nat = zext i1 %1 to i64, !dbg !265
  store i64 %p.nat, ptr %has_raw_bytes, align 8, !dbg !265
  %has_raw_bytes1 = load i64, ptr %has_raw_bytes, align 8, !dbg !265
  %cond = trunc i64 %has_raw_bytes1 to i1, !dbg !265
  br i1 %cond, label %then, label %else, !dbg !265

then:                                             ; preds = %entry
  ret i32 3, !dbg !277

else:                                             ; preds = %entry
  br label %merge, !dbg !277

merge:                                            ; preds = %else
  %arch2 = load i64, ptr %arch, align 8, !dbg !278
  %a.ptr = inttoptr i64 %arch2 to ptr, !dbg !278
  %call = call i32 @asm_arch_id(ptr %a.ptr), !dbg !278
  %p.nat3 = sext i32 %call to i64, !dbg !278
  %aid = alloca i64, align 8, !dbg !278
  store i64 %p.nat3, ptr %aid, align 8, !dbg !278
    #dbg_declare(ptr %aid, !276, !DIExpression(), !279)
  %eq = icmp eq i64 %p.nat3, 6, !dbg !278
  %eq.i64 = zext i1 %eq to i64, !dbg !278
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !278
  br i1 %cond4, label %then5, label %else6, !dbg !278

then5:                                            ; preds = %merge
  ret i32 1, !dbg !280

else6:                                            ; preds = %merge
  br label %merge7, !dbg !280

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %p.nat3, 5, !dbg !280
  %eq.i649 = zext i1 %eq8 to i64, !dbg !280
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !280
  br i1 %cond10, label %then11, label %else12, !dbg !280

then11:                                           ; preds = %merge7
  ret i32 1, !dbg !281

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !281

merge13:                                          ; preds = %else12
  ret i32 2, !dbg !282
}

define ptr @format_llvm_constraint(ptr %0, i64 %1) !dbg !283 {
entry:
  %op = alloca ptr, align 8, !dbg !282
  store ptr %0, ptr %op, align 8, !dbg !282
  %arch = alloca i64, align 8, !dbg !282
  store i64 %1, ptr %arch, align 8, !dbg !282
  %lb = alloca i64, align 8, !dbg !290
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !290
    #dbg_declare(ptr %lb, !285, !DIExpression(), !291)
  %rb = alloca i64, align 8, !dbg !292
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !292
    #dbg_declare(ptr %rb, !286, !DIExpression(), !293)
  %op1 = load ptr, ptr %op, align 8, !dbg !294
  %v.i64 = ptrtoint ptr %op1 to i64, !dbg !294
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !294
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !294
  %kind = load i64, ptr %field, align 8, !dbg !294
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !294
  %call = call i32 @asm_operand_kind_id(ptr %a.ptr), !dbg !294
  %p.nat = sext i32 %call to i64, !dbg !294
  %kid = alloca i64, align 8, !dbg !294
  store i64 %p.nat, ptr %kid, align 8, !dbg !294
    #dbg_declare(ptr %kid, !287, !DIExpression(), !295)
  %prefix = alloca ptr, align 8, !dbg !296
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !296
    #dbg_declare(ptr %prefix, !288, !DIExpression(), !297)
  %eq = icmp eq i64 %p.nat, 1, !dbg !296
  %eq.i64 = zext i1 %eq to i64, !dbg !296
  %cond = trunc i64 %eq.i64 to i1, !dbg !296
  br i1 %cond, label %then, label %else, !dbg !296

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !298
  br label %merge, !dbg !298

else:                                             ; preds = %entry
  br label %merge, !dbg !298

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !298
  %eq2 = icmp eq i64 %p.nat, 2, !dbg !298
  %eq.i643 = zext i1 %eq2 to i64, !dbg !298
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !298
  br i1 %cond4, label %then5, label %else6, !dbg !298

then5:                                            ; preds = %merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !299
  br label %merge7, !dbg !299

else6:                                            ; preds = %merge
  br label %merge7, !dbg !299

merge7:                                           ; preds = %else6, %then5
  %ifval8 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64), %then5 ], [ 0, %else6 ], !dbg !299
  %op9 = load ptr, ptr %op, align 8, !dbg !299
  %v.i6410 = ptrtoint ptr %op9 to i64, !dbg !299
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !299
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !299
  %register_class = load i64, ptr %field12, align 8, !dbg !299
  %a.ptr13 = inttoptr i64 %register_class to ptr, !dbg !299
  %call14 = call i1 @is_specific_register(ptr %a.ptr13), !dbg !299
  %p.nat15 = zext i1 %call14 to i64, !dbg !299
  %cond16 = trunc i64 %p.nat15 to i1, !dbg !299
  br i1 %cond16, label %then17, label %else18, !dbg !299

then17:                                           ; preds = %merge7
  %prefix20 = load ptr, ptr %prefix, align 8, !dbg !300
  %concat = call ptr @__vela_string_concat(ptr %prefix20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !300
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !300
  %op21 = load ptr, ptr %op, align 8, !dbg !300
  %field22 = call i64 @AsmOperand.__field_get_register_class(ptr %op21), !dbg !300
  %istr = call ptr @__vela_i64_to_string(i64 %field22), !dbg !300
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !300
  %concat23 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !300
  %concat.i6424 = ptrtoint ptr %concat23 to i64, !dbg !300
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !300
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !300
  %ret.ptr = inttoptr i64 %concat.i6426 to ptr, !dbg !300
  ret ptr %ret.ptr, !dbg !300

else18:                                           ; preds = %merge7
  br label %merge19, !dbg !300

merge19:                                          ; preds = %else18
  %arch27 = load i64, ptr %arch, align 8, !dbg !301
  %a.ptr28 = inttoptr i64 %arch27 to ptr, !dbg !301
  %call29 = call i32 @asm_arch_id(ptr %a.ptr28), !dbg !301
  %p.nat30 = sext i32 %call29 to i64, !dbg !301
  %aid = alloca i64, align 8, !dbg !301
  store i64 %p.nat30, ptr %aid, align 8, !dbg !301
    #dbg_declare(ptr %aid, !289, !DIExpression(), !302)
  %op31 = load ptr, ptr %op, align 8, !dbg !301
  %v.i6432 = ptrtoint ptr %op31 to i64, !dbg !301
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !301
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 1, !dbg !301
  %register_class35 = load i64, ptr %field34, align 8, !dbg !301
  %streq = call i64 @str_eq(i64 %register_class35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !301
  %or.l = trunc i64 %streq to i1, !dbg !301
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !301

or.rhs:                                           ; preds = %merge19
  %op36 = load ptr, ptr %op, align 8, !dbg !301
  %v.i6437 = ptrtoint ptr %op36 to i64, !dbg !301
  %s.ptr38 = inttoptr i64 %v.i6437 to ptr, !dbg !301
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !301
  %register_class40 = load i64, ptr %field39, align 8, !dbg !301
  %streq41 = call i64 @str_eq(i64 %register_class40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !301
  br label %or.merge, !dbg !301

or.merge:                                         ; preds = %or.rhs, %merge19
  %or = phi i64 [ 1, %merge19 ], [ %streq41, %or.rhs ], !dbg !301
  %cond42 = trunc i64 %or to i1, !dbg !301
  br i1 %cond42, label %then43, label %else44, !dbg !301

then43:                                           ; preds = %or.merge
  %eq46 = icmp eq i64 %p.nat30, 3, !dbg !301
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !301
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !301
  br i1 %cond48, label %then49, label %else50, !dbg !301

else44:                                           ; preds = %or.merge
  br label %merge45, !dbg !303

merge45:                                          ; preds = %else44
  %op80 = load ptr, ptr %op, align 8, !dbg !303
  %v.i6481 = ptrtoint ptr %op80 to i64, !dbg !303
  %s.ptr82 = inttoptr i64 %v.i6481 to ptr, !dbg !303
  %field83 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr82, i32 0, i32 1, !dbg !303
  %register_class84 = load i64, ptr %field83, align 8, !dbg !303
  %streq85 = call i64 @str_eq(i64 %register_class84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !303
  %cond86 = trunc i64 %streq85 to i1, !dbg !303
  br i1 %cond86, label %then87, label %else88, !dbg !303

then49:                                           ; preds = %then43
  %prefix52 = load ptr, ptr %prefix, align 8, !dbg !304
  %concat53 = call ptr @__vela_string_concat(ptr %prefix52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !304
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !304
  %ret.ptr55 = inttoptr i64 %concat.i6454 to ptr, !dbg !304
  ret ptr %ret.ptr55, !dbg !304

else50:                                           ; preds = %then43
  br label %merge51, !dbg !304

merge51:                                          ; preds = %else50
  %eq56 = icmp eq i64 %p.nat30, 1, !dbg !304
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !304
  %cond58 = trunc i64 %eq.i6457 to i1, !dbg !304
  br i1 %cond58, label %then59, label %else60, !dbg !304

then59:                                           ; preds = %merge51
  %prefix62 = load ptr, ptr %prefix, align 8, !dbg !305
  %concat63 = call ptr @__vela_string_concat(ptr %prefix62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !305
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !305
  %ret.ptr65 = inttoptr i64 %concat.i6464 to ptr, !dbg !305
  ret ptr %ret.ptr65, !dbg !305

else60:                                           ; preds = %merge51
  br label %merge61, !dbg !305

merge61:                                          ; preds = %else60
  %eq66 = icmp eq i64 %p.nat30, 0, !dbg !305
  %eq.i6467 = zext i1 %eq66 to i64, !dbg !305
  %cond68 = trunc i64 %eq.i6467 to i1, !dbg !305
  br i1 %cond68, label %then69, label %else70, !dbg !305

then69:                                           ; preds = %merge61
  %prefix72 = load ptr, ptr %prefix, align 8, !dbg !306
  %concat73 = call ptr @__vela_string_concat(ptr %prefix72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !306
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !306
  %ret.ptr75 = inttoptr i64 %concat.i6474 to ptr, !dbg !306
  ret ptr %ret.ptr75, !dbg !306

else70:                                           ; preds = %merge61
  br label %merge71, !dbg !306

merge71:                                          ; preds = %else70
  %prefix76 = load ptr, ptr %prefix, align 8, !dbg !303
  %concat77 = call ptr @__vela_string_concat(ptr %prefix76, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !303
  %concat.i6478 = ptrtoint ptr %concat77 to i64, !dbg !303
  %ret.ptr79 = inttoptr i64 %concat.i6478 to ptr, !dbg !303
  ret ptr %ret.ptr79, !dbg !303

then87:                                           ; preds = %merge45
  %eq90 = icmp eq i64 %p.nat30, 1, !dbg !303
  %eq.i6491 = zext i1 %eq90 to i64, !dbg !303
  %cond92 = trunc i64 %eq.i6491 to i1, !dbg !303
  br i1 %cond92, label %then93, label %else94, !dbg !303

else88:                                           ; preds = %merge45
  br label %merge89, !dbg !307

merge89:                                          ; preds = %else88
  %prefix114 = load ptr, ptr %prefix, align 8, !dbg !308
  %concat115 = call ptr @__vela_string_concat(ptr %prefix114, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !308
  %concat.i64116 = ptrtoint ptr %concat115 to i64, !dbg !308
  %ret.ptr117 = inttoptr i64 %concat.i64116 to ptr, !dbg !308
  ret ptr %ret.ptr117, !dbg !308

then93:                                           ; preds = %then87
  %prefix96 = load ptr, ptr %prefix, align 8, !dbg !309
  %concat97 = call ptr @__vela_string_concat(ptr %prefix96, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !309
  %concat.i6498 = ptrtoint ptr %concat97 to i64, !dbg !309
  %ret.ptr99 = inttoptr i64 %concat.i6498 to ptr, !dbg !309
  ret ptr %ret.ptr99, !dbg !309

else94:                                           ; preds = %then87
  br label %merge95, !dbg !309

merge95:                                          ; preds = %else94
  %eq100 = icmp eq i64 %p.nat30, 0, !dbg !309
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !309
  %cond102 = trunc i64 %eq.i64101 to i1, !dbg !309
  br i1 %cond102, label %then103, label %else104, !dbg !309

then103:                                          ; preds = %merge95
  %prefix106 = load ptr, ptr %prefix, align 8, !dbg !310
  %concat107 = call ptr @__vela_string_concat(ptr %prefix106, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !310
  %concat.i64108 = ptrtoint ptr %concat107 to i64, !dbg !310
  %ret.ptr109 = inttoptr i64 %concat.i64108 to ptr, !dbg !310
  ret ptr %ret.ptr109, !dbg !310

else104:                                          ; preds = %merge95
  br label %merge105, !dbg !310

merge105:                                         ; preds = %else104
  %prefix110 = load ptr, ptr %prefix, align 8, !dbg !307
  %concat111 = call ptr @__vela_string_concat(ptr %prefix110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !307
  %concat.i64112 = ptrtoint ptr %concat111 to i64, !dbg !307
  %ret.ptr113 = inttoptr i64 %concat.i64112 to ptr, !dbg !307
  ret ptr %ret.ptr113, !dbg !307
}

define ptr @format_llvm_clobber(ptr %0) !dbg !311 {
entry:
  %clob = alloca ptr, align 8, !dbg !308
  store ptr %0, ptr %clob, align 8, !dbg !308
  %lb = alloca i64, align 8, !dbg !316
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !316
    #dbg_declare(ptr %lb, !313, !DIExpression(), !317)
  %rb = alloca i64, align 8, !dbg !318
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !318
    #dbg_declare(ptr %rb, !314, !DIExpression(), !319)
  %clob1 = load ptr, ptr %clob, align 8, !dbg !320
  %v.i64 = ptrtoint ptr %clob1 to i64, !dbg !320
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !320
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !320
  %kind = load i64, ptr %field, align 8, !dbg !320
  %a.ptr = inttoptr i64 %kind to ptr, !dbg !320
  %call = call i32 @asm_clobber_kind_id(ptr %a.ptr), !dbg !320
  %p.nat = sext i32 %call to i64, !dbg !320
  %ckid = alloca i64, align 8, !dbg !320
  store i64 %p.nat, ptr %ckid, align 8, !dbg !320
    #dbg_declare(ptr %ckid, !315, !DIExpression(), !321)
  %eq = icmp eq i64 %p.nat, 0, !dbg !320
  %eq.i64 = zext i1 %eq to i64, !dbg !320
  %cond = trunc i64 %eq.i64 to i1, !dbg !320
  br i1 %cond, label %then, label %else, !dbg !320

then:                                             ; preds = %entry
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !322
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !322
  %clob2 = load ptr, ptr %clob, align 8, !dbg !322
  %field3 = call i64 @AsmClobber.__field_get_register_name(ptr %clob2), !dbg !322
  %istr = call ptr @__vela_i64_to_string(i64 %field3), !dbg !322
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !322
  %concat4 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i64), !dbg !322
  %concat.i645 = ptrtoint ptr %concat4 to i64, !dbg !322
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i645, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !322
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !322
  %ret.ptr = inttoptr i64 %concat.i647 to ptr, !dbg !322
  ret ptr %ret.ptr, !dbg !322

else:                                             ; preds = %entry
  br label %merge, !dbg !322

merge:                                            ; preds = %else
  %eq8 = icmp eq i64 %p.nat, 1, !dbg !322
  %eq.i649 = zext i1 %eq8 to i64, !dbg !322
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !322
  br i1 %cond10, label %then11, label %else12, !dbg !322

then11:                                           ; preds = %merge
  %concat14 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !323
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !323
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !323
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !323
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !323
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !323
  %ret.ptr20 = inttoptr i64 %concat.i6419 to ptr, !dbg !323
  ret ptr %ret.ptr20, !dbg !323

else12:                                           ; preds = %merge
  br label %merge13, !dbg !323

merge13:                                          ; preds = %else12
  %eq21 = icmp eq i64 %p.nat, 2, !dbg !323
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !323
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !323
  br i1 %cond23, label %then24, label %else25, !dbg !323

then24:                                           ; preds = %merge13
  %concat27 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !324
  %concat.i6428 = ptrtoint ptr %concat27 to i64, !dbg !324
  %concat29 = call ptr @__vela_string_concat(i64 %concat.i6428, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !324
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !324
  %concat31 = call ptr @__vela_string_concat(i64 %concat.i6430, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !324
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !324
  %ret.ptr33 = inttoptr i64 %concat.i6432 to ptr, !dbg !324
  ret ptr %ret.ptr33, !dbg !324

else25:                                           ; preds = %merge13
  br label %merge26, !dbg !324

merge26:                                          ; preds = %else25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64) to ptr), !dbg !325
}

define ptr @format_llvm_asm(ptr %0) !dbg !326 {
entry:
  %block = alloca ptr, align 8, !dbg !325
  store ptr %0, ptr %block, align 8, !dbg !325
  %asm_str = alloca ptr, align 8, !dbg !343
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64), ptr %asm_str, align 8, !dbg !343
    #dbg_declare(ptr %asm_str, !328, !DIExpression(), !344)
  %block1 = load ptr, ptr %block, align 8, !dbg !345
  %v.i64 = ptrtoint ptr %block1 to i64, !dbg !345
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !345
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !345
  %instructions = load i64, ptr %field, align 8, !dbg !345
  %call = call i64 @List.len(i64 %instructions), !dbg !345
  %i = alloca i64, align 8, !dbg !345
  store i64 0, ptr %i, align 8, !dbg !345
  br label %for.cond, !dbg !345

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !345
  %cmp = icmp slt i64 %i2, %call, !dbg !345
  br i1 %cmp, label %for.body, label %for.end, !dbg !345

for.body:                                         ; preds = %for.cond
  %block3 = load ptr, ptr %block, align 8, !dbg !346
  %v.i644 = ptrtoint ptr %block3 to i64, !dbg !346
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !346
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 1, !dbg !346
  %instructions7 = load i64, ptr %field6, align 8, !dbg !346
  %i8 = load i64, ptr %i, align 8, !dbg !346
  %idx = call i64 @List.__index(i64 %instructions7, i64 %i8), !dbg !346
  %instr = alloca i64, align 8, !dbg !346
  store i64 %idx, ptr %instr, align 8, !dbg !346
    #dbg_declare(ptr %instr, !329, !DIExpression(), !347)
  %i9 = load i64, ptr %i, align 8, !dbg !346
  %gt = icmp sgt i64 %i9, 0, !dbg !346
  %gt.i64 = zext i1 %gt to i64, !dbg !346
  %cond = trunc i64 %gt.i64 to i1, !dbg !346
  br i1 %cond, label %then, label %else, !dbg !346

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !348
  %i.next = add i64 %i.cur, 1, !dbg !348
  store i64 %i.next, ptr %i, align 8, !dbg !348
  br label %for.cond, !dbg !348

for.end:                                          ; preds = %for.cond
  %constraints = alloca ptr, align 8, !dbg !349
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64), ptr %constraints, align 8, !dbg !349
    #dbg_declare(ptr %constraints, !330, !DIExpression(), !350)
  %out_count = alloca i64, align 8, !dbg !351
  store i64 0, ptr %out_count, align 8, !dbg !351
    #dbg_declare(ptr %out_count, !331, !DIExpression(), !352)
  %last_width = alloca i64, align 8, !dbg !353
  store i64 0, ptr %last_width, align 8, !dbg !353
    #dbg_declare(ptr %last_width, !332, !DIExpression(), !354)
  %lb = alloca i64, align 8, !dbg !355
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !355
    #dbg_declare(ptr %lb, !333, !DIExpression(), !356)
  %rb = alloca i64, align 8, !dbg !357
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !357
    #dbg_declare(ptr %rb, !334, !DIExpression(), !358)
  %struct_parts = alloca ptr, align 8, !dbg !359
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64), ptr %struct_parts, align 8, !dbg !359
    #dbg_declare(ptr %struct_parts, !335, !DIExpression(), !360)
  %block14 = load ptr, ptr %block, align 8, !dbg !361
  %v.i6415 = ptrtoint ptr %block14 to i64, !dbg !361
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !361
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !361
  %operands = load i64, ptr %field17, align 8, !dbg !361
  %call18 = call i64 @List.len(i64 %operands), !dbg !361
  %i19 = alloca i64, align 8, !dbg !361
  store i64 0, ptr %i19, align 8, !dbg !361
  br label %for.cond20, !dbg !361

then:                                             ; preds = %for.body
  %asm_str10 = load ptr, ptr %asm_str, align 8, !dbg !362
  %concat = call ptr @__vela_string_concat(ptr %asm_str10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !362
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !362
  store i64 %concat.i64, ptr %asm_str, align 8, !dbg !362
  br label %merge, !dbg !362

else:                                             ; preds = %for.body
  br label %merge, !dbg !362

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i64, %then ], [ 0, %else ], !dbg !362
  %asm_str11 = load ptr, ptr %asm_str, align 8, !dbg !348
  %concat12 = call ptr @__vela_string_concat(ptr %asm_str11, i64 %idx), !dbg !348
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !348
  store i64 %concat.i6413, ptr %asm_str, align 8, !dbg !348
  br label %for.inc, !dbg !348

for.cond20:                                       ; preds = %for.inc22, %for.end
  %i24 = load i64, ptr %i19, align 8, !dbg !361
  %cmp25 = icmp slt i64 %i24, %call18, !dbg !361
  br i1 %cmp25, label %for.body21, label %for.end23, !dbg !361

for.body21:                                       ; preds = %for.cond20
  %block26 = load ptr, ptr %block, align 8, !dbg !363
  %v.i6427 = ptrtoint ptr %block26 to i64, !dbg !363
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !363
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 2, !dbg !363
  %operands30 = load i64, ptr %field29, align 8, !dbg !363
  %i31 = load i64, ptr %i19, align 8, !dbg !363
  %idx32 = call i64 @List.__index(i64 %operands30, i64 %i31), !dbg !363
  %op = alloca i64, align 8, !dbg !363
  store i64 %idx32, ptr %op, align 8, !dbg !363
    #dbg_declare(ptr %op, !336, !DIExpression(), !364)
  %i33 = load i64, ptr %i19, align 8, !dbg !363
  %gt34 = icmp sgt i64 %i33, 0, !dbg !363
  %gt.i6435 = zext i1 %gt34 to i64, !dbg !363
  %cond36 = trunc i64 %gt.i6435 to i1, !dbg !363
  br i1 %cond36, label %then37, label %else38, !dbg !363

for.inc22:                                        ; preds = %merge60
  %i.cur82 = load i64, ptr %i19, align 8, !dbg !365
  %i.next83 = add i64 %i.cur82, 1, !dbg !365
  store i64 %i.next83, ptr %i19, align 8, !dbg !365
  br label %for.cond20, !dbg !365

for.end23:                                        ; preds = %for.cond20
  %block84 = load ptr, ptr %block, align 8, !dbg !366
  %v.i6485 = ptrtoint ptr %block84 to i64, !dbg !366
  %s.ptr86 = inttoptr i64 %v.i6485 to ptr, !dbg !366
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 3, !dbg !366
  %clobbers = load i64, ptr %field87, align 8, !dbg !366
  %call88 = call i64 @List.len(i64 %clobbers), !dbg !366
  %i89 = alloca i64, align 8, !dbg !366
  store i64 0, ptr %i89, align 8, !dbg !366
  br label %for.cond90, !dbg !366

then37:                                           ; preds = %for.body21
  %constraints40 = load ptr, ptr %constraints, align 8, !dbg !367
  %concat41 = call ptr @__vela_string_concat(ptr %constraints40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !367
  %concat.i6442 = ptrtoint ptr %concat41 to i64, !dbg !367
  store i64 %concat.i6442, ptr %constraints, align 8, !dbg !367
  br label %merge39, !dbg !367

else38:                                           ; preds = %for.body21
  br label %merge39, !dbg !367

merge39:                                          ; preds = %else38, %then37
  %ifval43 = phi i64 [ %concat.i6442, %then37 ], [ 0, %else38 ], !dbg !367
  %block44 = load ptr, ptr %block, align 8, !dbg !368
  %v.i6445 = ptrtoint ptr %block44 to i64, !dbg !368
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !368
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !368
  %architecture = load i64, ptr %field47, align 8, !dbg !368
  %a.ptr = inttoptr i64 %idx32 to ptr, !dbg !368
  %a.ptr48 = inttoptr i64 %architecture to ptr, !dbg !368
  %call49 = call ptr @format_llvm_constraint(ptr %a.ptr, ptr %a.ptr48), !dbg !368
  %r.nat = ptrtoint ptr %call49 to i64, !dbg !368
  %c = alloca i64, align 8, !dbg !368
  store i64 %r.nat, ptr %c, align 8, !dbg !368
    #dbg_declare(ptr %c, !337, !DIExpression(), !369)
  %constraints50 = load ptr, ptr %constraints, align 8, !dbg !370
  %concat51 = call ptr @__vela_string_concat(ptr %constraints50, i64 %r.nat), !dbg !370
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !370
  store i64 %concat.i6452, ptr %constraints, align 8, !dbg !370
  %s.ptr53 = inttoptr i64 %idx32 to ptr, !dbg !371
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 0, !dbg !371
  %kind = load i64, ptr %field54, align 8, !dbg !371
  %a.ptr55 = inttoptr i64 %kind to ptr, !dbg !371
  %call56 = call i32 @asm_operand_kind_id(ptr %a.ptr55), !dbg !371
  %p.nat = sext i32 %call56 to i64, !dbg !371
  %kid = alloca i64, align 8, !dbg !371
  store i64 %p.nat, ptr %kid, align 8, !dbg !371
    #dbg_declare(ptr %kid, !338, !DIExpression(), !372)
  %ge = icmp sge i64 %p.nat, 1, !dbg !371
  %ge.i64 = zext i1 %ge to i64, !dbg !371
  %cond57 = trunc i64 %ge.i64 to i1, !dbg !371
  br i1 %cond57, label %then58, label %else59, !dbg !371

then58:                                           ; preds = %merge39
  %out_count61 = load i64, ptr %out_count, align 8, !dbg !371
  %gt62 = icmp sgt i64 %out_count61, 0, !dbg !371
  %gt.i6463 = zext i1 %gt62 to i64, !dbg !371
  %cond64 = trunc i64 %gt.i6463 to i1, !dbg !371
  br i1 %cond64, label %then65, label %else66, !dbg !371

else59:                                           ; preds = %merge39
  br label %merge60, !dbg !365

merge60:                                          ; preds = %else59, %merge67
  %ifval81 = phi i64 [ %type_width, %merge67 ], [ 0, %else59 ], !dbg !365
  br label %for.inc22, !dbg !365

then65:                                           ; preds = %then58
  %struct_parts68 = load ptr, ptr %struct_parts, align 8, !dbg !373
  %concat69 = call ptr @__vela_string_concat(ptr %struct_parts68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !373
  %concat.i6470 = ptrtoint ptr %concat69 to i64, !dbg !373
  store i64 %concat.i6470, ptr %struct_parts, align 8, !dbg !373
  br label %merge67, !dbg !373

else66:                                           ; preds = %then58
  br label %merge67, !dbg !373

merge67:                                          ; preds = %else66, %then65
  %ifval71 = phi i64 [ %concat.i6470, %then65 ], [ 0, %else66 ], !dbg !373
  %struct_parts72 = load ptr, ptr %struct_parts, align 8, !dbg !374
  %concat73 = call ptr @__vela_string_concat(ptr %struct_parts72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !374
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !374
  %field75 = call i64 @AsmOperand.__field_get_type_width(i64 %idx32), !dbg !374
  %istr = call ptr @__vela_i64_to_string(i64 %field75), !dbg !374
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !374
  %concat76 = call ptr @__vela_string_concat(i64 %concat.i6474, i64 %istr.i64), !dbg !374
  %concat.i6477 = ptrtoint ptr %concat76 to i64, !dbg !374
  store i64 %concat.i6477, ptr %struct_parts, align 8, !dbg !374
  %out_count78 = load i64, ptr %out_count, align 8, !dbg !375
  %add = add i64 %out_count78, 1, !dbg !375
  store i64 %add, ptr %out_count, align 8, !dbg !375
  %s.ptr79 = inttoptr i64 %idx32 to ptr, !dbg !365
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 3, !dbg !365
  %type_width = load i64, ptr %field80, align 8, !dbg !365
  store i64 %type_width, ptr %last_width, align 8, !dbg !365
  br label %merge60, !dbg !365

for.cond90:                                       ; preds = %for.inc92, %for.end23
  %i94 = load i64, ptr %i89, align 8, !dbg !366
  %cmp95 = icmp slt i64 %i94, %call88, !dbg !366
  br i1 %cmp95, label %for.body91, label %for.end93, !dbg !366

for.body91:                                       ; preds = %for.cond90
  %block96 = load ptr, ptr %block, align 8, !dbg !376
  %v.i6497 = ptrtoint ptr %block96 to i64, !dbg !376
  %s.ptr98 = inttoptr i64 %v.i6497 to ptr, !dbg !376
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 3, !dbg !376
  %clobbers100 = load i64, ptr %field99, align 8, !dbg !376
  %i101 = load i64, ptr %i89, align 8, !dbg !376
  %idx102 = call i64 @List.__index(i64 %clobbers100, i64 %i101), !dbg !376
  %clob = alloca i64, align 8, !dbg !376
  store i64 %idx102, ptr %clob, align 8, !dbg !376
    #dbg_declare(ptr %clob, !339, !DIExpression(), !377)
  %constraints103 = load ptr, ptr %constraints, align 8, !dbg !376
  %v.i64104 = ptrtoint ptr %constraints103 to i64, !dbg !376
  %streq = call i64 @str_eq(i64 %v.i64104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !376
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !376
  %strne = zext i1 %strne.cmp to i64, !dbg !376
  %cond105 = trunc i64 %strne to i1, !dbg !376
  br i1 %cond105, label %then106, label %else107, !dbg !376

for.inc92:                                        ; preds = %merge108
  %i.cur119 = load i64, ptr %i89, align 8, !dbg !378
  %i.next120 = add i64 %i.cur119, 1, !dbg !378
  store i64 %i.next120, ptr %i89, align 8, !dbg !378
  br label %for.cond90, !dbg !378

for.end93:                                        ; preds = %for.cond90
  %ret_type = alloca ptr, align 8, !dbg !379
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64), ptr %ret_type, align 8, !dbg !379
    #dbg_declare(ptr %ret_type, !341, !DIExpression(), !380)
  %out_count121 = load i64, ptr %out_count, align 8, !dbg !379
  %eq = icmp eq i64 %out_count121, 1, !dbg !379
  %eq.i64 = zext i1 %eq to i64, !dbg !379
  %cond122 = trunc i64 %eq.i64 to i1, !dbg !379
  br i1 %cond122, label %then123, label %else124, !dbg !379

then106:                                          ; preds = %for.body91
  %constraints109 = load ptr, ptr %constraints, align 8, !dbg !381
  %concat110 = call ptr @__vela_string_concat(ptr %constraints109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !381
  %concat.i64111 = ptrtoint ptr %concat110 to i64, !dbg !381
  store i64 %concat.i64111, ptr %constraints, align 8, !dbg !381
  br label %merge108, !dbg !381

else107:                                          ; preds = %for.body91
  br label %merge108, !dbg !381

merge108:                                         ; preds = %else107, %then106
  %ifval112 = phi i64 [ %concat.i64111, %then106 ], [ 0, %else107 ], !dbg !381
  %a.ptr113 = inttoptr i64 %idx102 to ptr, !dbg !382
  %call114 = call ptr @format_llvm_clobber(ptr %a.ptr113), !dbg !382
  %r.nat115 = ptrtoint ptr %call114 to i64, !dbg !382
  %cc = alloca i64, align 8, !dbg !382
  store i64 %r.nat115, ptr %cc, align 8, !dbg !382
    #dbg_declare(ptr %cc, !340, !DIExpression(), !383)
  %constraints116 = load ptr, ptr %constraints, align 8, !dbg !378
  %concat117 = call ptr @__vela_string_concat(ptr %constraints116, i64 %r.nat115), !dbg !378
  %concat.i64118 = ptrtoint ptr %concat117 to i64, !dbg !378
  store i64 %concat.i64118, ptr %constraints, align 8, !dbg !378
  br label %for.inc92, !dbg !378

then123:                                          ; preds = %for.end93
  %last_width126 = load i64, ptr %last_width, align 8, !dbg !384
  %istr127 = call ptr @__vela_i64_to_string(i64 %last_width126), !dbg !384
  %istr.i64128 = ptrtoint ptr %istr127 to i64, !dbg !384
  %concat129 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64), i64 %istr.i64128), !dbg !384
  %concat.i64130 = ptrtoint ptr %concat129 to i64, !dbg !384
  store i64 %concat.i64130, ptr %ret_type, align 8, !dbg !384
  br label %merge125, !dbg !384

else124:                                          ; preds = %for.end93
  br label %merge125, !dbg !384

merge125:                                         ; preds = %else124, %then123
  %ifval131 = phi i64 [ %concat.i64130, %then123 ], [ 0, %else124 ], !dbg !384
  %out_count132 = load i64, ptr %out_count, align 8, !dbg !384
  %gt133 = icmp sgt i64 %out_count132, 1, !dbg !384
  %gt.i64134 = zext i1 %gt133 to i64, !dbg !384
  %cond135 = trunc i64 %gt.i64134 to i1, !dbg !384
  br i1 %cond135, label %then136, label %else137, !dbg !384

then136:                                          ; preds = %merge125
  %struct_parts139 = load ptr, ptr %struct_parts, align 8, !dbg !385
  %concat140 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64), ptr %struct_parts139), !dbg !385
  %concat.i64141 = ptrtoint ptr %concat140 to i64, !dbg !385
  %concat142 = call ptr @__vela_string_concat(i64 %concat.i64141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !385
  %concat.i64143 = ptrtoint ptr %concat142 to i64, !dbg !385
  store i64 %concat.i64143, ptr %ret_type, align 8, !dbg !385
  br label %merge138, !dbg !385

else137:                                          ; preds = %merge125
  br label %merge138, !dbg !385

merge138:                                         ; preds = %else137, %then136
  %ifval144 = phi i64 [ %concat.i64143, %then136 ], [ 0, %else137 ], !dbg !385
  %result = alloca ptr, align 8, !dbg !386
  %ret_type145 = load ptr, ptr %ret_type, align 8, !dbg !386
  %concat146 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64), ptr %ret_type145), !dbg !386
  %concat.i64147 = ptrtoint ptr %concat146 to i64, !dbg !386
  %concat148 = call ptr @__vela_string_concat(i64 %concat.i64147, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64)), !dbg !386
  %concat.i64149 = ptrtoint ptr %concat148 to i64, !dbg !386
  store i64 %concat.i64149, ptr %result, align 8, !dbg !386
    #dbg_declare(ptr %result, !342, !DIExpression(), !387)
  %block150 = load ptr, ptr %block, align 8, !dbg !386
  %v.i64151 = ptrtoint ptr %block150 to i64, !dbg !386
  %s.ptr152 = inttoptr i64 %v.i64151 to ptr, !dbg !386
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 4, !dbg !386
  %is_volatile = load i64, ptr %field153, align 8, !dbg !386
  %cond154 = trunc i64 %is_volatile to i1, !dbg !386
  br i1 %cond154, label %then155, label %else156, !dbg !386

then155:                                          ; preds = %merge138
  %result158 = load ptr, ptr %result, align 8, !dbg !388
  %concat159 = call ptr @__vela_string_concat(ptr %result158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !388
  %concat.i64160 = ptrtoint ptr %concat159 to i64, !dbg !388
  store i64 %concat.i64160, ptr %result, align 8, !dbg !388
  br label %merge157, !dbg !388

else156:                                          ; preds = %merge138
  br label %merge157, !dbg !388

merge157:                                         ; preds = %else156, %then155
  %ifval161 = phi i64 [ %concat.i64160, %then155 ], [ 0, %else156 ], !dbg !388
  %result162 = load ptr, ptr %result, align 8, !dbg !389
  %concat163 = call ptr @__vela_string_concat(ptr %result162, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64)), !dbg !389
  %concat.i64164 = ptrtoint ptr %concat163 to i64, !dbg !389
  %asm_str165 = load ptr, ptr %asm_str, align 8, !dbg !389
  %concat166 = call ptr @__vela_string_concat(i64 %concat.i64164, ptr %asm_str165), !dbg !389
  %concat.i64167 = ptrtoint ptr %concat166 to i64, !dbg !389
  %concat168 = call ptr @__vela_string_concat(i64 %concat.i64167, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64)), !dbg !389
  %concat.i64169 = ptrtoint ptr %concat168 to i64, !dbg !389
  %constraints170 = load ptr, ptr %constraints, align 8, !dbg !389
  %concat171 = call ptr @__vela_string_concat(i64 %concat.i64169, ptr %constraints170), !dbg !389
  %concat.i64172 = ptrtoint ptr %concat171 to i64, !dbg !389
  %concat173 = call ptr @__vela_string_concat(i64 %concat.i64172, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64)), !dbg !389
  %concat.i64174 = ptrtoint ptr %concat173 to i64, !dbg !389
  store i64 %concat.i64174, ptr %result, align 8, !dbg !389
  %result175 = load ptr, ptr %result, align 8, !dbg !390
  %v.i64176 = ptrtoint ptr %result175 to i64, !dbg !390
  %ret.ptr = inttoptr i64 %v.i64176 to ptr, !dbg !390
  ret ptr %ret.ptr, !dbg !390
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/inline_asm.vl", directory: ".")
!2 = distinct !DISubprogram(name: "asm_arch_id", linkageName: "asm_arch_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 63, column: 37, scope: !2)
!6 = !DILocation(line: 65, column: 5, scope: !2)
!7 = !DILocation(line: 57, column: 40, scope: !2)
!8 = !DILocation(line: 58, column: 41, scope: !2)
!9 = !DILocation(line: 59, column: 39, scope: !2)
!10 = !DILocation(line: 60, column: 39, scope: !2)
!11 = !DILocation(line: 61, column: 37, scope: !2)
!12 = !DILocation(line: 62, column: 38, scope: !2)
!13 = distinct !DISubprogram(name: "asm_operand_kind_id", linkageName: "asm_operand_kind_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 71, column: 44, scope: !13)
!15 = !DILocation(line: 73, column: 5, scope: !13)
!16 = !DILocation(line: 69, column: 38, scope: !13)
!17 = !DILocation(line: 70, column: 39, scope: !13)
!18 = distinct !DISubprogram(name: "asm_clobber_kind_id", linkageName: "asm_clobber_kind_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 79, column: 42, scope: !18)
!20 = !DILocation(line: 81, column: 5, scope: !18)
!21 = !DILocation(line: 77, column: 40, scope: !18)
!22 = !DILocation(line: 78, column: 43, scope: !18)
!23 = distinct !DISubprogram(name: "asm_arch_name", linkageName: "asm_arch_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !24)
!24 = !{!25}
!25 = !DILocalVariable(name: "aid", scope: !23, file: !1, line: 84, type: !26)
!26 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!27 = !DILocation(line: 84, column: 5, scope: !23)
!28 = !DILocation(line: 84, scope: !23)
!29 = !DILocation(line: 85, column: 19, scope: !23)
!30 = !DILocation(line: 86, column: 19, scope: !23)
!31 = !DILocation(line: 87, column: 19, scope: !23)
!32 = !DILocation(line: 88, column: 19, scope: !23)
!33 = !DILocation(line: 89, column: 19, scope: !23)
!34 = !DILocation(line: 90, column: 19, scope: !23)
!35 = !DILocation(line: 91, column: 19, scope: !23)
!36 = !DILocation(line: 92, column: 5, scope: !23)
!37 = distinct !DISubprogram(name: "asm_operand_kind_name", linkageName: "asm_operand_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !38)
!38 = !{!39}
!39 = !DILocalVariable(name: "kid", scope: !37, file: !1, line: 95, type: !26)
!40 = !DILocation(line: 95, column: 5, scope: !37)
!41 = !DILocation(line: 95, scope: !37)
!42 = !DILocation(line: 96, column: 19, scope: !37)
!43 = !DILocation(line: 97, column: 19, scope: !37)
!44 = !DILocation(line: 98, column: 19, scope: !37)
!45 = !DILocation(line: 99, column: 5, scope: !37)
!46 = distinct !DISubprogram(name: "asm_clobber_kind_name", linkageName: "asm_clobber_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !47)
!47 = !{!48}
!48 = !DILocalVariable(name: "kid", scope: !46, file: !1, line: 102, type: !26)
!49 = !DILocation(line: 102, column: 5, scope: !46)
!50 = !DILocation(line: 102, scope: !46)
!51 = !DILocation(line: 103, column: 19, scope: !46)
!52 = !DILocation(line: 104, column: 19, scope: !46)
!53 = !DILocation(line: 105, column: 19, scope: !46)
!54 = !DILocation(line: 106, column: 5, scope: !46)
!55 = distinct !DISubprogram(name: "new_asm_operand", linkageName: "new_asm_operand", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!56 = !DILocation(line: 110, column: 5, scope: !55)
!57 = distinct !DISubprogram(name: "new_asm_clobber", linkageName: "new_asm_clobber", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!58 = !DILocation(line: 118, column: 5, scope: !57)
!59 = distinct !DISubprogram(name: "new_asm_block", linkageName: "new_asm_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 124, column: 5, scope: !59)
!61 = distinct !DISubprogram(name: "new_asm_match_branch", linkageName: "new_asm_match_branch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 134, column: 5, scope: !61)
!63 = distinct !DISubprogram(name: "new_asm_match_block", linkageName: "new_asm_match_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 140, column: 5, scope: !63)
!65 = distinct !DISubprogram(name: "suffix_num", linkageName: "suffix_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !66)
!66 = !{!67, !68, !69}
!67 = !DILocalVariable(name: "n", scope: !65, file: !1, line: 147, type: !26)
!68 = !DILocalVariable(name: "i", scope: !65, file: !1, line: 148, type: !26)
!69 = !DILocalVariable(name: "b", scope: !65, file: !1, line: 150, type: !26)
!70 = !DILocation(line: 146, column: 26, scope: !65)
!71 = !DILocation(line: 147, column: 5, scope: !65)
!72 = !DILocation(line: 147, scope: !65)
!73 = !DILocation(line: 148, column: 5, scope: !65)
!74 = !DILocation(line: 148, scope: !65)
!75 = !DILocation(line: 149, column: 5, scope: !65)
!76 = !DILocation(line: 150, column: 9, scope: !65)
!77 = !DILocation(line: 150, scope: !65)
!78 = !DILocation(line: 155, column: 5, scope: !65)
!79 = !DILocation(line: 151, column: 31, scope: !65)
!80 = !DILocation(line: 152, column: 11, scope: !65)
!81 = !DILocation(line: 153, column: 11, scope: !65)
!82 = distinct !DISubprogram(name: "in_reg_range", linkageName: "in_reg_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !83)
!83 = !{!84}
!84 = !DILocalVariable(name: "n", scope: !82, file: !1, line: 159, type: !26)
!85 = !DILocation(line: 158, column: 32, scope: !82)
!86 = !DILocation(line: 159, column: 5, scope: !82)
!87 = !DILocation(line: 159, scope: !82)
!88 = !DILocation(line: 160, column: 17, scope: !82)
!89 = !DILocation(line: 161, column: 17, scope: !82)
!90 = !DILocation(line: 162, column: 5, scope: !82)
!91 = distinct !DISubprogram(name: "is_generic_class", linkageName: "is_generic_class", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!92 = !DILocation(line: 165, column: 39, scope: !91)
!93 = !DILocation(line: 166, column: 40, scope: !91)
!94 = !DILocation(line: 167, column: 24, scope: !91)
!95 = !DILocation(line: 168, column: 55, scope: !91)
!96 = !DILocation(line: 169, column: 52, scope: !91)
!97 = !DILocation(line: 170, column: 5, scope: !91)
!98 = distinct !DISubprogram(name: "is_specific_register", linkageName: "is_specific_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!99 = !DILocation(line: 173, column: 32, scope: !98)
!100 = !DILocation(line: 174, column: 25, scope: !98)
!101 = !DILocation(line: 175, column: 5, scope: !98)
!102 = distinct !DISubprogram(name: "is_valid_reg_for_arch", linkageName: "is_valid_reg_for_arch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104}
!104 = !DILocalVariable(name: "aid", scope: !102, file: !1, line: 178, type: !26)
!105 = !DILocation(line: 178, column: 5, scope: !102)
!106 = !DILocation(line: 178, scope: !102)
!107 = !DILocation(line: 179, column: 19, scope: !102)
!108 = !DILocation(line: 180, column: 32, scope: !102)
!109 = !DILocation(line: 190, column: 9, scope: !102)
!110 = !DILocation(line: 184, column: 32, scope: !102)
!111 = !DILocation(line: 183, column: 32, scope: !102)
!112 = !DILocation(line: 186, column: 30, scope: !102)
!113 = !DILocation(line: 187, column: 44, scope: !102)
!114 = !DILocation(line: 188, column: 46, scope: !102)
!115 = !DILocation(line: 189, column: 46, scope: !102)
!116 = !DILocation(line: 200, column: 9, scope: !102)
!117 = !DILocation(line: 193, column: 44, scope: !102)
!118 = !DILocation(line: 194, column: 44, scope: !102)
!119 = !DILocation(line: 195, column: 44, scope: !102)
!120 = !DILocation(line: 196, column: 44, scope: !102)
!121 = !DILocation(line: 197, column: 44, scope: !102)
!122 = !DILocation(line: 198, column: 41, scope: !102)
!123 = !DILocation(line: 199, column: 43, scope: !102)
!124 = !DILocation(line: 204, column: 9, scope: !102)
!125 = !DILocation(line: 203, column: 44, scope: !102)
!126 = !DILocation(line: 215, column: 9, scope: !102)
!127 = !DILocation(line: 207, column: 43, scope: !102)
!128 = !DILocation(line: 208, column: 43, scope: !102)
!129 = !DILocation(line: 209, column: 44, scope: !102)
!130 = !DILocation(line: 210, column: 44, scope: !102)
!131 = !DILocation(line: 211, column: 45, scope: !102)
!132 = !DILocation(line: 212, column: 45, scope: !102)
!133 = !DILocation(line: 213, column: 41, scope: !102)
!134 = !DILocation(line: 214, column: 41, scope: !102)
!135 = !DILocation(line: 223, column: 9, scope: !102)
!136 = !DILocation(line: 218, column: 44, scope: !102)
!137 = !DILocation(line: 219, column: 41, scope: !102)
!138 = !DILocation(line: 220, column: 41, scope: !102)
!139 = !DILocation(line: 221, column: 41, scope: !102)
!140 = !DILocation(line: 222, column: 43, scope: !102)
!141 = !DILocation(line: 227, column: 9, scope: !102)
!142 = !DILocation(line: 229, column: 5, scope: !102)
!143 = !DILocation(line: 226, column: 29, scope: !102)
!144 = distinct !DISubprogram(name: "max_reg_width", linkageName: "max_reg_width", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !145)
!145 = !{!146}
!146 = !DILocalVariable(name: "aid", scope: !144, file: !1, line: 232, type: !26)
!147 = !DILocation(line: 232, column: 5, scope: !144)
!148 = !DILocation(line: 232, scope: !144)
!149 = !DILocation(line: 239, column: 9, scope: !144)
!150 = !DILocation(line: 234, column: 27, scope: !144)
!151 = !DILocation(line: 235, column: 27, scope: !144)
!152 = !DILocation(line: 236, column: 27, scope: !144)
!153 = !DILocation(line: 237, column: 27, scope: !144)
!154 = !DILocation(line: 238, column: 28, scope: !144)
!155 = !DILocation(line: 245, column: 9, scope: !144)
!156 = !DILocation(line: 242, column: 26, scope: !144)
!157 = !DILocation(line: 243, column: 26, scope: !144)
!158 = !DILocation(line: 244, column: 26, scope: !144)
!159 = !DILocation(line: 247, column: 19, scope: !144)
!160 = !DILocation(line: 248, column: 19, scope: !144)
!161 = !DILocation(line: 249, column: 19, scope: !144)
!162 = !DILocation(line: 250, column: 19, scope: !144)
!163 = !DILocation(line: 251, column: 5, scope: !144)
!164 = distinct !DISubprogram(name: "validate_asm_operand", linkageName: "validate_asm_operand", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !165)
!165 = !{!166, !167}
!166 = !DILocalVariable(name: "aname", scope: !164, file: !1, line: 261, type: !26)
!167 = !DILocalVariable(name: "max_w", scope: !164, file: !1, line: 264, type: !26)
!168 = !DILocation(line: 255, column: 9, scope: !164)
!169 = !DILocation(line: 258, column: 9, scope: !164)
!170 = !DILocation(line: 261, column: 9, scope: !164)
!171 = !DILocation(line: 261, scope: !164)
!172 = !DILocation(line: 262, column: 9, scope: !164)
!173 = !DILocation(line: 264, column: 5, scope: !164)
!174 = !DILocation(line: 264, scope: !164)
!175 = !DILocation(line: 266, column: 9, scope: !164)
!176 = !DILocation(line: 268, column: 5, scope: !164)
!177 = distinct !DISubprogram(name: "strip_x86_prefix", linkageName: "strip_x86_prefix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !178)
!178 = !{!179}
!179 = !DILocalVariable(name: "b", scope: !177, file: !1, line: 272, type: !26)
!180 = !DILocation(line: 271, column: 24, scope: !177)
!181 = !DILocation(line: 272, column: 5, scope: !177)
!182 = !DILocation(line: 272, scope: !177)
!183 = !DILocation(line: 273, column: 31, scope: !177)
!184 = !DILocation(line: 274, column: 5, scope: !177)
!185 = distinct !DISubprogram(name: "strip_aarch64_prefix", linkageName: "strip_aarch64_prefix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !186)
!186 = !{!187}
!187 = !DILocalVariable(name: "b", scope: !185, file: !1, line: 278, type: !26)
!188 = !DILocation(line: 277, column: 24, scope: !185)
!189 = !DILocation(line: 278, column: 5, scope: !185)
!190 = !DILocation(line: 278, scope: !185)
!191 = !DILocation(line: 280, column: 9, scope: !185)
!192 = !DILocation(line: 282, column: 5, scope: !185)
!193 = distinct !DISubprogram(name: "avr_canon", linkageName: "avr_canon", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!194 = !DILocation(line: 285, column: 22, scope: !193)
!195 = !DILocation(line: 286, column: 22, scope: !193)
!196 = !DILocation(line: 287, column: 22, scope: !193)
!197 = !DILocation(line: 288, column: 22, scope: !193)
!198 = !DILocation(line: 289, column: 22, scope: !193)
!199 = !DILocation(line: 290, column: 22, scope: !193)
!200 = !DILocation(line: 291, column: 5, scope: !193)
!201 = distinct !DISubprogram(name: "regs_alias", linkageName: "regs_alias", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !202)
!202 = !{!203}
!203 = !DILocalVariable(name: "aid", scope: !201, file: !1, line: 295, type: !26)
!204 = !DILocation(line: 294, column: 17, scope: !201)
!205 = !DILocation(line: 295, column: 5, scope: !201)
!206 = !DILocation(line: 295, scope: !201)
!207 = !DILocation(line: 296, column: 19, scope: !201)
!208 = !DILocation(line: 297, column: 19, scope: !201)
!209 = !DILocation(line: 298, column: 19, scope: !201)
!210 = !DILocation(line: 299, column: 5, scope: !201)
!211 = distinct !DISubprogram(name: "validate_asm_block", linkageName: "validate_asm_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !212)
!212 = !{!213, !214, !215, !216, !217, !218, !219, !220, !221}
!213 = !DILocalVariable(name: "op", scope: !211, file: !1, line: 303, type: !26)
!214 = !DILocalVariable(name: "err", scope: !211, file: !1, line: 304, type: !26)
!215 = !DILocalVariable(name: "op", scope: !211, file: !1, line: 308, type: !26)
!216 = !DILocalVariable(name: "kid", scope: !211, file: !1, line: 309, type: !26)
!217 = !DILocalVariable(name: "a", scope: !211, file: !1, line: 322, type: !26)
!218 = !DILocalVariable(name: "b", scope: !211, file: !1, line: 326, type: !26)
!219 = !DILocalVariable(name: "clob", scope: !211, file: !1, line: 335, type: !26)
!220 = !DILocalVariable(name: "ckid", scope: !211, file: !1, line: 336, type: !26)
!221 = !DILocalVariable(name: "op", scope: !211, file: !1, line: 339, type: !26)
!222 = !DILocation(line: 302, column: 5, scope: !211)
!223 = !DILocation(line: 303, column: 9, scope: !211)
!224 = !DILocation(line: 303, scope: !211)
!225 = !DILocation(line: 304, column: 9, scope: !211)
!226 = !DILocation(line: 304, scope: !211)
!227 = !DILocation(line: 305, column: 24, scope: !211)
!228 = !DILocation(line: 307, column: 5, scope: !211)
!229 = !DILocation(line: 308, column: 9, scope: !211)
!230 = !DILocation(line: 308, scope: !211)
!231 = !DILocation(line: 309, column: 9, scope: !211)
!232 = !DILocation(line: 309, scope: !211)
!233 = !DILocation(line: 317, column: 17, scope: !211)
!234 = !DILocation(line: 321, column: 5, scope: !211)
!235 = !DILocation(line: 312, column: 17, scope: !211)
!236 = !DILocation(line: 322, column: 9, scope: !211)
!237 = !DILocation(line: 322, scope: !211)
!238 = !DILocation(line: 328, column: 25, scope: !211)
!239 = !DILocation(line: 334, column: 5, scope: !211)
!240 = !DILocation(line: 324, column: 13, scope: !211)
!241 = !DILocation(line: 326, column: 21, scope: !211)
!242 = !DILocation(line: 326, scope: !211)
!243 = !DILocation(line: 335, column: 9, scope: !211)
!244 = !DILocation(line: 335, scope: !211)
!245 = !DILocation(line: 336, column: 9, scope: !211)
!246 = !DILocation(line: 336, scope: !211)
!247 = !DILocation(line: 341, column: 21, scope: !211)
!248 = !DILocation(line: 346, column: 5, scope: !211)
!249 = !DILocation(line: 338, column: 13, scope: !211)
!250 = !DILocation(line: 339, column: 17, scope: !211)
!251 = !DILocation(line: 339, scope: !211)
!252 = distinct !DISubprogram(name: "validate_asm_match", linkageName: "validate_asm_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !253)
!253 = !{!254, !255, !256, !257}
!254 = !DILocalVariable(name: "aid", scope: !252, file: !1, line: 351, type: !26)
!255 = !DILocalVariable(name: "found", scope: !252, file: !1, line: 353, type: !26)
!256 = !DILocalVariable(name: "branch", scope: !252, file: !1, line: 355, type: !26)
!257 = !DILocalVariable(name: "bid", scope: !252, file: !1, line: 356, type: !26)
!258 = !DILocation(line: 350, column: 35, scope: !252)
!259 = !DILocation(line: 351, column: 5, scope: !252)
!260 = !DILocation(line: 351, scope: !252)
!261 = !DILocation(line: 352, column: 5, scope: !252)
!262 = !DILocation(line: 353, column: 9, scope: !252)
!263 = !DILocation(line: 353, scope: !252)
!264 = !DILocation(line: 354, column: 9, scope: !252)
!265 = !DILocation(line: 365, column: 5, scope: !252)
!266 = !DILocation(line: 355, column: 13, scope: !252)
!267 = !DILocation(line: 355, scope: !252)
!268 = !DILocation(line: 356, column: 13, scope: !252)
!269 = !DILocation(line: 356, scope: !252)
!270 = !DILocation(line: 358, column: 33, scope: !252)
!271 = !DILocation(line: 357, column: 35, scope: !252)
!272 = !DILocation(line: 361, column: 13, scope: !252)
!273 = !DILocation(line: 363, column: 13, scope: !252)
!274 = distinct !DISubprogram(name: "asm_trust_level", linkageName: "asm_trust_level", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !275)
!275 = !{!276}
!276 = !DILocalVariable(name: "aid", scope: !274, file: !1, line: 369, type: !26)
!277 = !DILocation(line: 368, column: 24, scope: !274)
!278 = !DILocation(line: 369, column: 5, scope: !274)
!279 = !DILocation(line: 369, scope: !274)
!280 = !DILocation(line: 370, column: 19, scope: !274)
!281 = !DILocation(line: 371, column: 19, scope: !274)
!282 = !DILocation(line: 372, column: 5, scope: !274)
!283 = distinct !DISubprogram(name: "format_llvm_constraint", linkageName: "format_llvm_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !284)
!284 = !{!285, !286, !287, !288, !289}
!285 = !DILocalVariable(name: "lb", scope: !283, file: !1, line: 375, type: !26)
!286 = !DILocalVariable(name: "rb", scope: !283, file: !1, line: 376, type: !26)
!287 = !DILocalVariable(name: "kid", scope: !283, file: !1, line: 377, type: !26)
!288 = !DILocalVariable(name: "prefix", scope: !283, file: !1, line: 378, type: !26)
!289 = !DILocalVariable(name: "aid", scope: !283, file: !1, line: 384, type: !26)
!290 = !DILocation(line: 375, column: 5, scope: !283)
!291 = !DILocation(line: 375, scope: !283)
!292 = !DILocation(line: 376, column: 5, scope: !283)
!293 = !DILocation(line: 376, scope: !283)
!294 = !DILocation(line: 377, column: 5, scope: !283)
!295 = !DILocation(line: 377, scope: !283)
!296 = !DILocation(line: 378, column: 5, scope: !283)
!297 = !DILocation(line: 378, scope: !283)
!298 = !DILocation(line: 379, column: 26, scope: !283)
!299 = !DILocation(line: 380, column: 26, scope: !283)
!300 = !DILocation(line: 382, column: 9, scope: !283)
!301 = !DILocation(line: 384, column: 5, scope: !283)
!302 = !DILocation(line: 384, scope: !283)
!303 = !DILocation(line: 389, column: 9, scope: !283)
!304 = !DILocation(line: 386, column: 23, scope: !283)
!305 = !DILocation(line: 387, column: 23, scope: !283)
!306 = !DILocation(line: 388, column: 23, scope: !283)
!307 = !DILocation(line: 394, column: 9, scope: !283)
!308 = !DILocation(line: 396, column: 5, scope: !283)
!309 = !DILocation(line: 392, column: 23, scope: !283)
!310 = !DILocation(line: 393, column: 23, scope: !283)
!311 = distinct !DISubprogram(name: "format_llvm_clobber", linkageName: "format_llvm_clobber", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !312)
!312 = !{!313, !314, !315}
!313 = !DILocalVariable(name: "lb", scope: !311, file: !1, line: 399, type: !26)
!314 = !DILocalVariable(name: "rb", scope: !311, file: !1, line: 400, type: !26)
!315 = !DILocalVariable(name: "ckid", scope: !311, file: !1, line: 401, type: !26)
!316 = !DILocation(line: 399, column: 5, scope: !311)
!317 = !DILocation(line: 399, scope: !311)
!318 = !DILocation(line: 400, column: 5, scope: !311)
!319 = !DILocation(line: 400, scope: !311)
!320 = !DILocation(line: 401, column: 5, scope: !311)
!321 = !DILocation(line: 401, scope: !311)
!322 = !DILocation(line: 402, column: 20, scope: !311)
!323 = !DILocation(line: 403, column: 20, scope: !311)
!324 = !DILocation(line: 404, column: 20, scope: !311)
!325 = !DILocation(line: 405, column: 5, scope: !311)
!326 = distinct !DISubprogram(name: "format_llvm_asm", linkageName: "format_llvm_asm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !327)
!327 = !{!328, !329, !330, !331, !332, !333, !334, !335, !336, !337, !338, !339, !340, !341, !342}
!328 = !DILocalVariable(name: "asm_str", scope: !326, file: !1, line: 408, type: !26)
!329 = !DILocalVariable(name: "instr", scope: !326, file: !1, line: 410, type: !26)
!330 = !DILocalVariable(name: "constraints", scope: !326, file: !1, line: 414, type: !26)
!331 = !DILocalVariable(name: "out_count", scope: !326, file: !1, line: 415, type: !26)
!332 = !DILocalVariable(name: "last_width", scope: !326, file: !1, line: 416, type: !26)
!333 = !DILocalVariable(name: "lb", scope: !326, file: !1, line: 417, type: !26)
!334 = !DILocalVariable(name: "rb", scope: !326, file: !1, line: 418, type: !26)
!335 = !DILocalVariable(name: "struct_parts", scope: !326, file: !1, line: 419, type: !26)
!336 = !DILocalVariable(name: "op", scope: !326, file: !1, line: 421, type: !26)
!337 = !DILocalVariable(name: "c", scope: !326, file: !1, line: 423, type: !26)
!338 = !DILocalVariable(name: "kid", scope: !326, file: !1, line: 425, type: !26)
!339 = !DILocalVariable(name: "clob", scope: !326, file: !1, line: 434, type: !26)
!340 = !DILocalVariable(name: "cc", scope: !326, file: !1, line: 436, type: !26)
!341 = !DILocalVariable(name: "ret_type", scope: !326, file: !1, line: 439, type: !26)
!342 = !DILocalVariable(name: "result", scope: !326, file: !1, line: 442, type: !26)
!343 = !DILocation(line: 408, column: 5, scope: !326)
!344 = !DILocation(line: 408, scope: !326)
!345 = !DILocation(line: 409, column: 5, scope: !326)
!346 = !DILocation(line: 410, column: 9, scope: !326)
!347 = !DILocation(line: 410, scope: !326)
!348 = !DILocation(line: 412, column: 17, scope: !326)
!349 = !DILocation(line: 414, column: 5, scope: !326)
!350 = !DILocation(line: 414, scope: !326)
!351 = !DILocation(line: 415, column: 5, scope: !326)
!352 = !DILocation(line: 415, scope: !326)
!353 = !DILocation(line: 416, column: 5, scope: !326)
!354 = !DILocation(line: 416, scope: !326)
!355 = !DILocation(line: 417, column: 5, scope: !326)
!356 = !DILocation(line: 417, scope: !326)
!357 = !DILocation(line: 418, column: 5, scope: !326)
!358 = !DILocation(line: 418, scope: !326)
!359 = !DILocation(line: 419, column: 5, scope: !326)
!360 = !DILocation(line: 419, scope: !326)
!361 = !DILocation(line: 420, column: 5, scope: !326)
!362 = !DILocation(line: 411, column: 28, scope: !326)
!363 = !DILocation(line: 421, column: 9, scope: !326)
!364 = !DILocation(line: 421, scope: !326)
!365 = !DILocation(line: 430, column: 24, scope: !326)
!366 = !DILocation(line: 433, column: 5, scope: !326)
!367 = !DILocation(line: 422, column: 32, scope: !326)
!368 = !DILocation(line: 423, column: 9, scope: !326)
!369 = !DILocation(line: 423, scope: !326)
!370 = !DILocation(line: 424, column: 21, scope: !326)
!371 = !DILocation(line: 425, column: 9, scope: !326)
!372 = !DILocation(line: 425, scope: !326)
!373 = !DILocation(line: 427, column: 45, scope: !326)
!374 = !DILocation(line: 428, column: 26, scope: !326)
!375 = !DILocation(line: 429, column: 23, scope: !326)
!376 = !DILocation(line: 434, column: 9, scope: !326)
!377 = !DILocation(line: 434, scope: !326)
!378 = !DILocation(line: 437, column: 21, scope: !326)
!379 = !DILocation(line: 439, column: 5, scope: !326)
!380 = !DILocation(line: 439, scope: !326)
!381 = !DILocation(line: 435, column: 44, scope: !326)
!382 = !DILocation(line: 436, column: 9, scope: !326)
!383 = !DILocation(line: 436, scope: !326)
!384 = !DILocation(line: 440, column: 34, scope: !326)
!385 = !DILocation(line: 441, column: 33, scope: !326)
!386 = !DILocation(line: 442, column: 5, scope: !326)
!387 = !DILocation(line: 442, scope: !326)
!388 = !DILocation(line: 443, column: 35, scope: !326)
!389 = !DILocation(line: 444, column: 12, scope: !326)
!390 = !DILocation(line: 445, column: 5, scope: !326)

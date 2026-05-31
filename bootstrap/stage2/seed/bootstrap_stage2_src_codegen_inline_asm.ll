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

declare i64 @println(i64)

declare i64 @eprintln(i64)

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

define i64 @AsmOperand.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @AsmOperand.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmOperand.__field_get_register_class(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %register_class = load i64, ptr %f.ptr, align 8
  ret i64 %register_class
}

define i64 @AsmOperand.__field_set_register_class(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmOperand.__field_get_vela_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %vela_name = load i64, ptr %f.ptr, align 8
  ret i64 %vela_name
}

define i64 @AsmOperand.__field_set_vela_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmOperand.__field_get_type_width(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %type_width = load i64, ptr %f.ptr, align 8
  ret i64 %type_width
}

define i64 @AsmOperand.__field_set_type_width(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmClobber.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @AsmClobber.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmClobber.__field_get_register_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %register_name = load i64, ptr %f.ptr, align 8
  ret i64 %register_name
}

define i64 @AsmClobber.__field_set_register_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmBlock.__field_get_architecture(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %architecture = load i64, ptr %f.ptr, align 8
  ret i64 %architecture
}

define i64 @AsmBlock.__field_set_architecture(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmBlock.__field_get_instructions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %instructions = load i64, ptr %f.ptr, align 8
  ret i64 %instructions
}

define i64 @AsmBlock.__field_set_instructions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmBlock.__field_get_operands(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %operands = load i64, ptr %f.ptr, align 8
  ret i64 %operands
}

define i64 @AsmBlock.__field_set_operands(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmBlock.__field_get_clobbers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %clobbers = load i64, ptr %f.ptr, align 8
  ret i64 %clobbers
}

define i64 @AsmBlock.__field_set_clobbers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmBlock.__field_get_is_volatile(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %is_volatile = load i64, ptr %f.ptr, align 8
  ret i64 %is_volatile
}

define i64 @AsmBlock.__field_set_is_volatile(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmBlock.__field_get_trust_level(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %trust_level = load i64, ptr %f.ptr, align 8
  ret i64 %trust_level
}

define i64 @AsmBlock.__field_set_trust_level(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmMatchBranch.__field_get_architecture(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %architecture = load i64, ptr %f.ptr, align 8
  ret i64 %architecture
}

define i64 @AsmMatchBranch.__field_set_architecture(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmMatchBranch.__field_get_block(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %block = load i64, ptr %f.ptr, align 8
  ret i64 %block
}

define i64 @AsmMatchBranch.__field_set_block(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmMatchBlock.__field_get_branches(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %branches = load i64, ptr %f.ptr, align 8
  ret i64 %branches
}

define i64 @AsmMatchBlock.__field_set_branches(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @AsmMatchBlock.__field_get_has_wildcard(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %has_wildcard = load i64, ptr %f.ptr, align 8
  ret i64 %has_wildcard
}

define i64 @AsmMatchBlock.__field_set_has_wildcard(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @asm_arch_id(i64 %0) !dbg !2 {
entry:
  %arch = alloca i64, align 8
  store i64 %0, ptr %arch, align 8
  %arch1 = load i64, ptr %arch, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %arch1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next16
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
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !15

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !16

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !16
  br i1 %match.cmp18, label %match.arm17, label %match.end, !dbg !16

match.arm17:                                      ; preds = %match.next16
  ret i64 6, !dbg !9
}

define i64 @asm_operand_kind_id(i64 %0) !dbg !17 {
entry:
  %kind = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %kind, align 8, !dbg !10
  %kind1 = load i64, ptr %kind, align 8, !dbg !10, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %kind1, 255, !dbg !10
  %match.cmp = icmp eq i64 %tag, 0, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !18
  ret i64 99, !dbg !19

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !20

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !20
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !20

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !21

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !21
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !21

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !18
}

define i64 @asm_clobber_kind_id(i64 %0) !dbg !22 {
entry:
  %kind = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %kind, align 8, !dbg !19
  %kind1 = load i64, ptr %kind, align 8, !dbg !19, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !19
  store i64 0, ptr %match.res, align 8, !dbg !19
  %tag = and i64 %kind1, 255, !dbg !19
  %match.cmp = icmp eq i64 %tag, 0, !dbg !19
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !19

match.end:                                        ; preds = %match.next4
  %match.val = load i64, ptr %match.res, align 8, !dbg !23
  ret i64 99, !dbg !24

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !25

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !25
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !25

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !26

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !26
  br i1 %match.cmp6, label %match.arm5, label %match.end, !dbg !26

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !23
}

define i64 @asm_arch_name(i64 %0) !dbg !27 {
entry:
  %arch = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %arch, align 8, !dbg !24
  %arch1 = load i64, ptr %arch, align 8, !dbg !31, !tbaa !5
  %call = call i64 @asm_arch_id(i64 %arch1), !dbg !31
  %aid = alloca i64, align 8, !dbg !31
  store i64 %call, ptr %aid, align 8, !dbg !31
    #dbg_declare(ptr %aid, !29, !DIExpression(), !32)
  %eq = icmp eq i64 %call, 0, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !33
  %eq.i643 = zext i1 %eq2 to i64, !dbg !33
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !33
  br i1 %cond4, label %then5, label %else6, !dbg !33

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !34

else6:                                            ; preds = %merge
  br label %merge7, !dbg !34

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !34
  %eq.i649 = zext i1 %eq8 to i64, !dbg !34
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !34
  br i1 %cond10, label %then11, label %else12, !dbg !34

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !35

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !35

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !35
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !35
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !35
  br i1 %cond16, label %then17, label %else18, !dbg !35

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !36

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !36

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !36
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !36
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !36
  br i1 %cond22, label %then23, label %else24, !dbg !36

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !37

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !37

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %call, 5, !dbg !37
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !37
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !37
  br i1 %cond28, label %then29, label %else30, !dbg !37

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !38

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !38

merge31:                                          ; preds = %else30
  %eq32 = icmp eq i64 %call, 6, !dbg !38
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !38
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !38
  br i1 %cond34, label %then35, label %else36, !dbg !38

then35:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !39

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !39

merge37:                                          ; preds = %else36
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !40
}

define i64 @asm_operand_kind_name(i64 %0) !dbg !41 {
entry:
  %kind = alloca i64, align 8, !dbg !40
  store i64 %0, ptr %kind, align 8, !dbg !40
  %kind1 = load i64, ptr %kind, align 8, !dbg !44, !tbaa !5
  %call = call i64 @asm_operand_kind_id(i64 %kind1), !dbg !44
  %kid = alloca i64, align 8, !dbg !44
  store i64 %call, ptr %kid, align 8, !dbg !44
    #dbg_declare(ptr %kid, !43, !DIExpression(), !45)
  %eq = icmp eq i64 %call, 0, !dbg !44
  %eq.i64 = zext i1 %eq to i64, !dbg !44
  %cond = trunc i64 %eq.i64 to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !46

else:                                             ; preds = %entry
  br label %merge, !dbg !46

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !46
  %eq.i643 = zext i1 %eq2 to i64, !dbg !46
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !46
  br i1 %cond4, label %then5, label %else6, !dbg !46

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !47

else6:                                            ; preds = %merge
  br label %merge7, !dbg !47

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !47
  %eq.i649 = zext i1 %eq8 to i64, !dbg !47
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !47
  br i1 %cond10, label %then11, label %else12, !dbg !47

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !48

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !48

merge13:                                          ; preds = %else12
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !49
}

define i64 @asm_clobber_kind_name(i64 %0) !dbg !50 {
entry:
  %kind = alloca i64, align 8, !dbg !49
  store i64 %0, ptr %kind, align 8, !dbg !49
  %kind1 = load i64, ptr %kind, align 8, !dbg !53, !tbaa !5
  %call = call i64 @asm_clobber_kind_id(i64 %kind1), !dbg !53
  %kid = alloca i64, align 8, !dbg !53
  store i64 %call, ptr %kid, align 8, !dbg !53
    #dbg_declare(ptr %kid, !52, !DIExpression(), !54)
  %eq = icmp eq i64 %call, 0, !dbg !53
  %eq.i64 = zext i1 %eq to i64, !dbg !53
  %cond = trunc i64 %eq.i64 to i1, !dbg !53
  br i1 %cond, label %then, label %else, !dbg !53

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !55

else:                                             ; preds = %entry
  br label %merge, !dbg !55

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !55
  %eq.i643 = zext i1 %eq2 to i64, !dbg !55
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !55
  br i1 %cond4, label %then5, label %else6, !dbg !55

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !56

else6:                                            ; preds = %merge
  br label %merge7, !dbg !56

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !56
  %eq.i649 = zext i1 %eq8 to i64, !dbg !56
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !56
  br i1 %cond10, label %then11, label %else12, !dbg !56

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !57

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !57

merge13:                                          ; preds = %else12
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !58
}

define i64 @new_asm_operand(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !59 {
entry:
  %kind = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %kind, align 8, !dbg !58
  %register_class = alloca i64, align 8, !dbg !58
  store i64 %1, ptr %register_class, align 8, !dbg !58
  %vela_name = alloca i64, align 8, !dbg !58
  store i64 %2, ptr %vela_name, align 8, !dbg !58
  %type_width = alloca i64, align 8, !dbg !58
  store i64 %3, ptr %type_width, align 8, !dbg !58
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !60
  %kind1 = load i64, ptr %kind, align 8, !dbg !60, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !60
  store i64 %kind1, ptr %field, align 8, !dbg !60
  %register_class2 = load i64, ptr %register_class, align 8, !dbg !60, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !60
  store i64 %register_class2, ptr %field3, align 8, !dbg !60
  %vela_name4 = load i64, ptr %vela_name, align 8, !dbg !60, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !60
  store i64 %vela_name4, ptr %field5, align 8, !dbg !60
  %type_width6 = load i64, ptr %type_width, align 8, !dbg !60, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !60
  store i64 %type_width6, ptr %field7, align 8, !dbg !60
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !60
  ret i64 %struct.i64, !dbg !60
}

declare noalias ptr @malloc(i32)

define i64 @new_asm_clobber(i64 %0, i64 %1) !dbg !61 {
entry:
  %kind = alloca i64, align 8, !dbg !60
  store i64 %0, ptr %kind, align 8, !dbg !60
  %register_name = alloca i64, align 8, !dbg !60
  store i64 %1, ptr %register_name, align 8, !dbg !60
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !62
  %kind1 = load i64, ptr %kind, align 8, !dbg !62, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !62
  store i64 %kind1, ptr %field, align 8, !dbg !62
  %register_name2 = load i64, ptr %register_name, align 8, !dbg !62, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !62
  store i64 %register_name2, ptr %field3, align 8, !dbg !62
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !62
  ret i64 %struct.i64, !dbg !62
}

define i64 @new_asm_block(i64 %0) !dbg !63 {
entry:
  %arch = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %arch, align 8, !dbg !62
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !64
  %arch1 = load i64, ptr %arch, align 8, !dbg !64, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !64
  store i64 %arch1, ptr %field, align 8, !dbg !64
  %call = call i64 @List.new(), !dbg !64
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !64
  store i64 %call, ptr %field2, align 8, !dbg !64
  %call3 = call i64 @List.new(), !dbg !64
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !64
  store i64 %call3, ptr %field4, align 8, !dbg !64
  %call5 = call i64 @List.new(), !dbg !64
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !64
  store i64 %call5, ptr %field6, align 8, !dbg !64
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !64
  store i64 0, ptr %field7, align 8, !dbg !64
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !64
  store i64 0, ptr %field8, align 8, !dbg !64
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !64
  ret i64 %struct.i64, !dbg !64
}

declare i64 @List.new()

define i64 @new_asm_match_branch(i64 %0, i64 %1) !dbg !65 {
entry:
  %arch = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %arch, align 8, !dbg !64
  %block = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %block, align 8, !dbg !64
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !66
  %arch1 = load i64, ptr %arch, align 8, !dbg !66, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !66
  store i64 %arch1, ptr %field, align 8, !dbg !66
  %block2 = load i64, ptr %block, align 8, !dbg !66, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !66
  store i64 %block2, ptr %field3, align 8, !dbg !66
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !66
  ret i64 %struct.i64, !dbg !66
}

define i64 @new_asm_match_block() !dbg !67 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !68
  %call = call i64 @List.new(), !dbg !68
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !68
  store i64 %call, ptr %field, align 8, !dbg !68
  %field1 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !68
  store i64 0, ptr %field1, align 8, !dbg !68
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !68
  ret i64 %struct.i64, !dbg !68
}

define internal i64 @suffix_num(i64 %0, i64 %1) !dbg !69 {
entry:
  %s = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %s, align 8, !dbg !68
  %plen = alloca i64, align 8, !dbg !68
  store i64 %1, ptr %plen, align 8, !dbg !68
  %s1 = load i64, ptr %s, align 8, !dbg !68, !tbaa !5
  %call = call i64 @len(i64 %s1), !dbg !68
  %plen2 = load i64, ptr %plen, align 8, !dbg !68, !tbaa !5
  %le = icmp sle i64 %call, %plen2, !dbg !68
  %le.i64 = zext i1 %le to i64, !dbg !68
  %cond = trunc i64 %le.i64 to i1, !dbg !68
  br i1 %cond, label %then, label %else, !dbg !68

then:                                             ; preds = %entry
  ret i64 -1, !dbg !74

else:                                             ; preds = %entry
  br label %merge, !dbg !74

merge:                                            ; preds = %else
  %n = alloca i64, align 8, !dbg !75
  store i64 0, ptr %n, align 8, !dbg !75, !tbaa !5
    #dbg_declare(ptr %n, !71, !DIExpression(), !76)
  %i = alloca i64, align 8, !dbg !77
  %plen3 = load i64, ptr %plen, align 8, !dbg !77, !tbaa !5
  store i64 %plen3, ptr %i, align 8, !dbg !77, !tbaa !5
    #dbg_declare(ptr %i, !72, !DIExpression(), !78)
  br label %while.cond, !dbg !79

while.cond:                                       ; preds = %merge15, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !79, !tbaa !5
  %s5 = load i64, ptr %s, align 8, !dbg !79, !tbaa !5
  %call6 = call i64 @len(i64 %s5), !dbg !79
  %lt = icmp slt i64 %i4, %call6, !dbg !79
  %lt.i64 = zext i1 %lt to i64, !dbg !79
  %cond7 = trunc i64 %lt.i64 to i1, !dbg !79
  br i1 %cond7, label %while.body, label %while.end, !dbg !79

while.body:                                       ; preds = %while.cond
  %s8 = load i64, ptr %s, align 8, !dbg !80, !tbaa !5
  %i9 = load i64, ptr %i, align 8, !dbg !80, !tbaa !5
  %chr = call i64 @byte_at(i64 %s8, i64 %i9), !dbg !80
  %b = alloca i64, align 8, !dbg !80
  store i64 %chr, ptr %b, align 8, !dbg !80
    #dbg_declare(ptr %b, !73, !DIExpression(), !81)
  %lt10 = icmp slt i64 %chr, 48, !dbg !80
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !80
  %or.l = trunc i64 %lt.i6411 to i1, !dbg !80
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !80

while.end:                                        ; preds = %while.cond
  %n19 = load i64, ptr %n, align 8, !dbg !82, !tbaa !5
  ret i64 %n19, !dbg !82

or.rhs:                                           ; preds = %while.body
  %gt = icmp sgt i64 %chr, 57, !dbg !80
  %gt.i64 = zext i1 %gt to i64, !dbg !80
  br label %or.merge, !dbg !80

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %gt.i64, %or.rhs ], !dbg !80
  %cond12 = trunc i64 %or to i1, !dbg !80
  br i1 %cond12, label %then13, label %else14, !dbg !80

then13:                                           ; preds = %or.merge
  ret i64 -1, !dbg !83

else14:                                           ; preds = %or.merge
  br label %merge15, !dbg !83

merge15:                                          ; preds = %else14
  %n16 = load i64, ptr %n, align 8, !dbg !84, !tbaa !5
  %mul = mul i64 %n16, 10, !dbg !84
  %add = add i64 %mul, %chr, !dbg !84
  %sub = sub i64 %add, 48, !dbg !84
  store i64 %sub, ptr %n, align 8, !dbg !84, !tbaa !5
  %i17 = load i64, ptr %i, align 8, !dbg !85, !tbaa !5
  %add18 = add i64 %i17, 1, !dbg !85
  store i64 %add18, ptr %i, align 8, !dbg !85, !tbaa !5
  br label %while.cond, !dbg !85
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

define internal i64 @in_reg_range(i64 %0, i64 %1, i64 %2, i64 %3) !dbg !86 {
entry:
  %s = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %s, align 8, !dbg !82
  %p = alloca i64, align 8, !dbg !82
  store i64 %1, ptr %p, align 8, !dbg !82
  %lo = alloca i64, align 8, !dbg !82
  store i64 %2, ptr %lo, align 8, !dbg !82
  %hi = alloca i64, align 8, !dbg !82
  store i64 %3, ptr %hi, align 8, !dbg !82
  %s1 = load i64, ptr %s, align 8, !dbg !82, !tbaa !5
  %p2 = load i64, ptr %p, align 8, !dbg !82, !tbaa !5
  %call = call i64 @starts_with(i64 %s1, i64 %p2), !dbg !82
  %not.cmp = icmp eq i64 %call, 0, !dbg !82
  %not = zext i1 %not.cmp to i64, !dbg !82
  %cond = trunc i64 %not to i1, !dbg !82
  br i1 %cond, label %then, label %else, !dbg !82

then:                                             ; preds = %entry
  ret i64 0, !dbg !89

else:                                             ; preds = %entry
  br label %merge, !dbg !89

merge:                                            ; preds = %else
  %s3 = load i64, ptr %s, align 8, !dbg !90, !tbaa !5
  %p4 = load i64, ptr %p, align 8, !dbg !90, !tbaa !5
  %call5 = call i64 @len(i64 %p4), !dbg !90
  %call6 = call i64 @suffix_num(i64 %s3, i64 %call5), !dbg !90
  %n = alloca i64, align 8, !dbg !90
  store i64 %call6, ptr %n, align 8, !dbg !90
    #dbg_declare(ptr %n, !88, !DIExpression(), !91)
  %lo7 = load i64, ptr %lo, align 8, !dbg !90, !tbaa !5
  %lt = icmp slt i64 %call6, %lo7, !dbg !90
  %lt.i64 = zext i1 %lt to i64, !dbg !90
  %cond8 = trunc i64 %lt.i64 to i1, !dbg !90
  br i1 %cond8, label %then9, label %else10, !dbg !90

then9:                                            ; preds = %merge
  ret i64 0, !dbg !92

else10:                                           ; preds = %merge
  br label %merge11, !dbg !92

merge11:                                          ; preds = %else10
  %hi12 = load i64, ptr %hi, align 8, !dbg !92, !tbaa !5
  %gt = icmp sgt i64 %call6, %hi12, !dbg !92
  %gt.i64 = zext i1 %gt to i64, !dbg !92
  %cond13 = trunc i64 %gt.i64 to i1, !dbg !92
  br i1 %cond13, label %then14, label %else15, !dbg !92

then14:                                           ; preds = %merge11
  ret i64 0, !dbg !93

else15:                                           ; preds = %merge11
  br label %merge16, !dbg !93

merge16:                                          ; preds = %else15
  ret i64 1, !dbg !94
}

declare i64 @starts_with(i64, i64)

define internal i64 @is_generic_class(i64 %0) !dbg !95 {
entry:
  %reg = alloca i64, align 8, !dbg !94
  store i64 %0, ptr %reg, align 8, !dbg !94
  %reg1 = load i64, ptr %reg, align 8, !dbg !94, !tbaa !5
  %streq = call i64 @str_eq(i64 %reg1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !94
  %or.l = trunc i64 %streq to i1, !dbg !94
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !94

or.rhs:                                           ; preds = %entry
  %reg2 = load i64, ptr %reg, align 8, !dbg !94, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %reg2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !94
  br label %or.merge, !dbg !94

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %streq3, %or.rhs ], !dbg !94
  %cond = trunc i64 %or to i1, !dbg !94
  br i1 %cond, label %then, label %else, !dbg !94

then:                                             ; preds = %or.merge
  ret i64 1, !dbg !96

else:                                             ; preds = %or.merge
  br label %merge, !dbg !96

merge:                                            ; preds = %else
  %reg4 = load i64, ptr %reg, align 8, !dbg !96, !tbaa !5
  %streq5 = call i64 @str_eq(i64 %reg4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !96
  %or.l6 = trunc i64 %streq5 to i1, !dbg !96
  br i1 %or.l6, label %or.merge8, label %or.rhs7, !dbg !96

or.rhs7:                                          ; preds = %merge
  %reg9 = load i64, ptr %reg, align 8, !dbg !96, !tbaa !5
  %streq10 = call i64 @str_eq(i64 %reg9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !96
  br label %or.merge8, !dbg !96

or.merge8:                                        ; preds = %or.rhs7, %merge
  %or11 = phi i64 [ 1, %merge ], [ %streq10, %or.rhs7 ], !dbg !96
  %cond12 = trunc i64 %or11 to i1, !dbg !96
  br i1 %cond12, label %then13, label %else14, !dbg !96

then13:                                           ; preds = %or.merge8
  ret i64 1, !dbg !97

else14:                                           ; preds = %or.merge8
  br label %merge15, !dbg !97

merge15:                                          ; preds = %else14
  %reg16 = load i64, ptr %reg, align 8, !dbg !97, !tbaa !5
  %streq17 = call i64 @str_eq(i64 %reg16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !97
  %cond18 = trunc i64 %streq17 to i1, !dbg !97
  br i1 %cond18, label %then19, label %else20, !dbg !97

then19:                                           ; preds = %merge15
  ret i64 1, !dbg !98

else20:                                           ; preds = %merge15
  br label %merge21, !dbg !98

merge21:                                          ; preds = %else20
  %reg22 = load i64, ptr %reg, align 8, !dbg !98, !tbaa !5
  %streq23 = call i64 @str_eq(i64 %reg22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !98
  %or.l24 = trunc i64 %streq23 to i1, !dbg !98
  br i1 %or.l24, label %or.merge26, label %or.rhs25, !dbg !98

or.rhs25:                                         ; preds = %merge21
  %reg27 = load i64, ptr %reg, align 8, !dbg !98, !tbaa !5
  %streq28 = call i64 @str_eq(i64 %reg27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !98
  br label %or.merge26, !dbg !98

or.merge26:                                       ; preds = %or.rhs25, %merge21
  %or29 = phi i64 [ 1, %merge21 ], [ %streq28, %or.rhs25 ], !dbg !98
  %or.l30 = trunc i64 %or29 to i1, !dbg !98
  br i1 %or.l30, label %or.merge32, label %or.rhs31, !dbg !98

or.rhs31:                                         ; preds = %or.merge26
  %reg33 = load i64, ptr %reg, align 8, !dbg !98, !tbaa !5
  %streq34 = call i64 @str_eq(i64 %reg33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !98
  br label %or.merge32, !dbg !98

or.merge32:                                       ; preds = %or.rhs31, %or.merge26
  %or35 = phi i64 [ 1, %or.merge26 ], [ %streq34, %or.rhs31 ], !dbg !98
  %cond36 = trunc i64 %or35 to i1, !dbg !98
  br i1 %cond36, label %then37, label %else38, !dbg !98

then37:                                           ; preds = %or.merge32
  ret i64 1, !dbg !99

else38:                                           ; preds = %or.merge32
  br label %merge39, !dbg !99

merge39:                                          ; preds = %else38
  %reg40 = load i64, ptr %reg, align 8, !dbg !99, !tbaa !5
  %streq41 = call i64 @str_eq(i64 %reg40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !99
  %or.l42 = trunc i64 %streq41 to i1, !dbg !99
  br i1 %or.l42, label %or.merge44, label %or.rhs43, !dbg !99

or.rhs43:                                         ; preds = %merge39
  %reg45 = load i64, ptr %reg, align 8, !dbg !99, !tbaa !5
  %streq46 = call i64 @str_eq(i64 %reg45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !99
  br label %or.merge44, !dbg !99

or.merge44:                                       ; preds = %or.rhs43, %merge39
  %or47 = phi i64 [ 1, %merge39 ], [ %streq46, %or.rhs43 ], !dbg !99
  %or.l48 = trunc i64 %or47 to i1, !dbg !99
  br i1 %or.l48, label %or.merge50, label %or.rhs49, !dbg !99

or.rhs49:                                         ; preds = %or.merge44
  %reg51 = load i64, ptr %reg, align 8, !dbg !99, !tbaa !5
  %streq52 = call i64 @str_eq(i64 %reg51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !99
  br label %or.merge50, !dbg !99

or.merge50:                                       ; preds = %or.rhs49, %or.merge44
  %or53 = phi i64 [ 1, %or.merge44 ], [ %streq52, %or.rhs49 ], !dbg !99
  %cond54 = trunc i64 %or53 to i1, !dbg !99
  br i1 %cond54, label %then55, label %else56, !dbg !99

then55:                                           ; preds = %or.merge50
  ret i64 1, !dbg !100

else56:                                           ; preds = %or.merge50
  br label %merge57, !dbg !100

merge57:                                          ; preds = %else56
  ret i64 0, !dbg !101
}

declare i64 @str_eq(i64, i64)

define internal i64 @is_specific_register(i64 %0) !dbg !102 {
entry:
  %reg = alloca i64, align 8, !dbg !101
  store i64 %0, ptr %reg, align 8, !dbg !101
  %reg1 = load i64, ptr %reg, align 8, !dbg !101, !tbaa !5
  %call = call i64 @is_generic_class(i64 %reg1), !dbg !101
  %cond = trunc i64 %call to i1, !dbg !101
  br i1 %cond, label %then, label %else, !dbg !101

then:                                             ; preds = %entry
  ret i64 0, !dbg !103

else:                                             ; preds = %entry
  br label %merge, !dbg !103

merge:                                            ; preds = %else
  %reg2 = load i64, ptr %reg, align 8, !dbg !103, !tbaa !5
  %streq = call i64 @str_eq(i64 %reg2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !103
  %cond3 = trunc i64 %streq to i1, !dbg !103
  br i1 %cond3, label %then4, label %else5, !dbg !103

then4:                                            ; preds = %merge
  ret i64 0, !dbg !104

else5:                                            ; preds = %merge
  br label %merge6, !dbg !104

merge6:                                           ; preds = %else5
  ret i64 1, !dbg !105
}

define i64 @is_valid_reg_for_arch(i64 %0, i64 %1) !dbg !106 {
entry:
  %reg = alloca i64, align 8, !dbg !105
  store i64 %0, ptr %reg, align 8, !dbg !105
  %arch = alloca i64, align 8, !dbg !105
  store i64 %1, ptr %arch, align 8, !dbg !105
  %arch1 = load i64, ptr %arch, align 8, !dbg !109, !tbaa !5
  %call = call i64 @asm_arch_id(i64 %arch1), !dbg !109
  %aid = alloca i64, align 8, !dbg !109
  store i64 %call, ptr %aid, align 8, !dbg !109
    #dbg_declare(ptr %aid, !108, !DIExpression(), !110)
  %eq = icmp eq i64 %call, 6, !dbg !109
  %eq.i64 = zext i1 %eq to i64, !dbg !109
  %cond = trunc i64 %eq.i64 to i1, !dbg !109
  br i1 %cond, label %then, label %else, !dbg !109

then:                                             ; preds = %entry
  ret i64 1, !dbg !111

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else
  %reg2 = load i64, ptr %reg, align 8, !dbg !111, !tbaa !5
  %call3 = call i64 @is_generic_class(i64 %reg2), !dbg !111
  %cond4 = trunc i64 %call3 to i1, !dbg !111
  br i1 %cond4, label %then5, label %else6, !dbg !111

then5:                                            ; preds = %merge
  ret i64 1, !dbg !112

else6:                                            ; preds = %merge
  br label %merge7, !dbg !112

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 0, !dbg !112
  %eq.i649 = zext i1 %eq8 to i64, !dbg !112
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !112
  br i1 %cond10, label %then11, label %else12, !dbg !112

then11:                                           ; preds = %merge7
  %reg14 = load i64, ptr %reg, align 8, !dbg !112, !tbaa !5
  %call15 = call i64 @len(i64 %reg14), !dbg !112
  %eq16 = icmp eq i64 %call15, 3, !dbg !112
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !112
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !112
  br i1 %cond18, label %then19, label %else20, !dbg !112

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !113

merge13:                                          ; preds = %else12
  %eq60 = icmp eq i64 %call, 1, !dbg !113
  %eq.i6461 = zext i1 %eq60 to i64, !dbg !113
  %cond62 = trunc i64 %eq.i6461 to i1, !dbg !113
  br i1 %cond62, label %then63, label %else64, !dbg !113

then19:                                           ; preds = %then11
  %reg22 = load i64, ptr %reg, align 8, !dbg !112, !tbaa !5
  %chr = call i64 @byte_at(i64 %reg22, i64 0), !dbg !112
  %eq23 = icmp eq i64 %chr, 114, !dbg !112
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !112
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !112
  br i1 %cond25, label %then26, label %else27, !dbg !112

else20:                                           ; preds = %then11
  br label %merge21, !dbg !114

merge21:                                          ; preds = %else20, %merge36
  %ifval = phi i64 [ 0, %merge36 ], [ 0, %else20 ], !dbg !114
  %reg37 = load i64, ptr %reg, align 8, !dbg !114, !tbaa !5
  %streq = call i64 @str_eq(i64 %reg37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !114
  %cond38 = trunc i64 %streq to i1, !dbg !114
  br i1 %cond38, label %then39, label %else40, !dbg !114

then26:                                           ; preds = %then19
  ret i64 1, !dbg !115

else27:                                           ; preds = %then19
  br label %merge28, !dbg !115

merge28:                                          ; preds = %else27
  %reg29 = load i64, ptr %reg, align 8, !dbg !115, !tbaa !5
  %chr30 = call i64 @byte_at(i64 %reg29, i64 0), !dbg !115
  %eq31 = icmp eq i64 %chr30, 101, !dbg !115
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !115
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !115
  br i1 %cond33, label %then34, label %else35, !dbg !115

then34:                                           ; preds = %merge28
  ret i64 1, !dbg !114

else35:                                           ; preds = %merge28
  br label %merge36, !dbg !114

merge36:                                          ; preds = %else35
  br label %merge21, !dbg !114

then39:                                           ; preds = %merge21
  ret i64 1, !dbg !116

else40:                                           ; preds = %merge21
  br label %merge41, !dbg !116

merge41:                                          ; preds = %else40
  %reg42 = load i64, ptr %reg, align 8, !dbg !116, !tbaa !5
  %call43 = call i64 @in_reg_range(i64 %reg42, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), i64 8, i64 15), !dbg !116
  %cond44 = trunc i64 %call43 to i1, !dbg !116
  br i1 %cond44, label %then45, label %else46, !dbg !116

then45:                                           ; preds = %merge41
  ret i64 1, !dbg !117

else46:                                           ; preds = %merge41
  br label %merge47, !dbg !117

merge47:                                          ; preds = %else46
  %reg48 = load i64, ptr %reg, align 8, !dbg !117, !tbaa !5
  %call49 = call i64 @in_reg_range(i64 %reg48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), i64 0, i64 15), !dbg !117
  %cond50 = trunc i64 %call49 to i1, !dbg !117
  br i1 %cond50, label %then51, label %else52, !dbg !117

then51:                                           ; preds = %merge47
  ret i64 1, !dbg !118

else52:                                           ; preds = %merge47
  br label %merge53, !dbg !118

merge53:                                          ; preds = %else52
  %reg54 = load i64, ptr %reg, align 8, !dbg !118, !tbaa !5
  %call55 = call i64 @in_reg_range(i64 %reg54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), i64 0, i64 15), !dbg !118
  %cond56 = trunc i64 %call55 to i1, !dbg !118
  br i1 %cond56, label %then57, label %else58, !dbg !118

then57:                                           ; preds = %merge53
  ret i64 1, !dbg !119

else58:                                           ; preds = %merge53
  br label %merge59, !dbg !119

merge59:                                          ; preds = %else58
  ret i64 0, !dbg !113

then63:                                           ; preds = %merge13
  %reg66 = load i64, ptr %reg, align 8, !dbg !113, !tbaa !5
  %call67 = call i64 @in_reg_range(i64 %reg66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 0, i64 30), !dbg !113
  %cond68 = trunc i64 %call67 to i1, !dbg !113
  br i1 %cond68, label %then69, label %else70, !dbg !113

else64:                                           ; preds = %merge13
  br label %merge65, !dbg !120

merge65:                                          ; preds = %else64
  %eq116 = icmp eq i64 %call, 2, !dbg !120
  %eq.i64117 = zext i1 %eq116 to i64, !dbg !120
  %cond118 = trunc i64 %eq.i64117 to i1, !dbg !120
  br i1 %cond118, label %then119, label %else120, !dbg !120

then69:                                           ; preds = %then63
  ret i64 1, !dbg !121

else70:                                           ; preds = %then63
  br label %merge71, !dbg !121

merge71:                                          ; preds = %else70
  %reg72 = load i64, ptr %reg, align 8, !dbg !121, !tbaa !5
  %call73 = call i64 @in_reg_range(i64 %reg72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), i64 0, i64 30), !dbg !121
  %cond74 = trunc i64 %call73 to i1, !dbg !121
  br i1 %cond74, label %then75, label %else76, !dbg !121

then75:                                           ; preds = %merge71
  ret i64 1, !dbg !122

else76:                                           ; preds = %merge71
  br label %merge77, !dbg !122

merge77:                                          ; preds = %else76
  %reg78 = load i64, ptr %reg, align 8, !dbg !122, !tbaa !5
  %call79 = call i64 @in_reg_range(i64 %reg78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 0, i64 31), !dbg !122
  %cond80 = trunc i64 %call79 to i1, !dbg !122
  br i1 %cond80, label %then81, label %else82, !dbg !122

then81:                                           ; preds = %merge77
  ret i64 1, !dbg !123

else82:                                           ; preds = %merge77
  br label %merge83, !dbg !123

merge83:                                          ; preds = %else82
  %reg84 = load i64, ptr %reg, align 8, !dbg !123, !tbaa !5
  %call85 = call i64 @in_reg_range(i64 %reg84, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 0, i64 31), !dbg !123
  %cond86 = trunc i64 %call85 to i1, !dbg !123
  br i1 %cond86, label %then87, label %else88, !dbg !123

then87:                                           ; preds = %merge83
  ret i64 1, !dbg !124

else88:                                           ; preds = %merge83
  br label %merge89, !dbg !124

merge89:                                          ; preds = %else88
  %reg90 = load i64, ptr %reg, align 8, !dbg !124, !tbaa !5
  %call91 = call i64 @in_reg_range(i64 %reg90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 0, i64 31), !dbg !124
  %cond92 = trunc i64 %call91 to i1, !dbg !124
  br i1 %cond92, label %then93, label %else94, !dbg !124

then93:                                           ; preds = %merge89
  ret i64 1, !dbg !125

else94:                                           ; preds = %merge89
  br label %merge95, !dbg !125

merge95:                                          ; preds = %else94
  %reg96 = load i64, ptr %reg, align 8, !dbg !125, !tbaa !5
  %streq97 = call i64 @str_eq(i64 %reg96, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !125
  %or.l = trunc i64 %streq97 to i1, !dbg !125
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !125

or.rhs:                                           ; preds = %merge95
  %reg98 = load i64, ptr %reg, align 8, !dbg !125, !tbaa !5
  %streq99 = call i64 @str_eq(i64 %reg98, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !125
  br label %or.merge, !dbg !125

or.merge:                                         ; preds = %or.rhs, %merge95
  %or = phi i64 [ 1, %merge95 ], [ %streq99, %or.rhs ], !dbg !125
  %cond100 = trunc i64 %or to i1, !dbg !125
  br i1 %cond100, label %then101, label %else102, !dbg !125

then101:                                          ; preds = %or.merge
  ret i64 1, !dbg !126

else102:                                          ; preds = %or.merge
  br label %merge103, !dbg !126

merge103:                                         ; preds = %else102
  %reg104 = load i64, ptr %reg, align 8, !dbg !126, !tbaa !5
  %streq105 = call i64 @str_eq(i64 %reg104, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !126
  %or.l106 = trunc i64 %streq105 to i1, !dbg !126
  br i1 %or.l106, label %or.merge108, label %or.rhs107, !dbg !126

or.rhs107:                                        ; preds = %merge103
  %reg109 = load i64, ptr %reg, align 8, !dbg !126, !tbaa !5
  %streq110 = call i64 @str_eq(i64 %reg109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !126
  br label %or.merge108, !dbg !126

or.merge108:                                      ; preds = %or.rhs107, %merge103
  %or111 = phi i64 [ 1, %merge103 ], [ %streq110, %or.rhs107 ], !dbg !126
  %cond112 = trunc i64 %or111 to i1, !dbg !126
  br i1 %cond112, label %then113, label %else114, !dbg !126

then113:                                          ; preds = %or.merge108
  ret i64 1, !dbg !127

else114:                                          ; preds = %or.merge108
  br label %merge115, !dbg !127

merge115:                                         ; preds = %else114
  ret i64 0, !dbg !120

then119:                                          ; preds = %merge65
  %reg122 = load i64, ptr %reg, align 8, !dbg !120, !tbaa !5
  %call123 = call i64 @in_reg_range(i64 %reg122, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 0, i64 15), !dbg !120
  %cond124 = trunc i64 %call123 to i1, !dbg !120
  br i1 %cond124, label %then125, label %else126, !dbg !120

else120:                                          ; preds = %merge65
  br label %merge121, !dbg !128

merge121:                                         ; preds = %else120
  %eq128 = icmp eq i64 %call, 3, !dbg !128
  %eq.i64129 = zext i1 %eq128 to i64, !dbg !128
  %cond130 = trunc i64 %eq.i64129 to i1, !dbg !128
  br i1 %cond130, label %then131, label %else132, !dbg !128

then125:                                          ; preds = %then119
  ret i64 1, !dbg !129

else126:                                          ; preds = %then119
  br label %merge127, !dbg !129

merge127:                                         ; preds = %else126
  ret i64 0, !dbg !128

then131:                                          ; preds = %merge121
  %reg134 = load i64, ptr %reg, align 8, !dbg !128, !tbaa !5
  %call135 = call i64 @in_reg_range(i64 %reg134, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 0, i64 7), !dbg !128
  %cond136 = trunc i64 %call135 to i1, !dbg !128
  br i1 %cond136, label %then137, label %else138, !dbg !128

else132:                                          ; preds = %merge121
  br label %merge133, !dbg !130

merge133:                                         ; preds = %else132
  %eq194 = icmp eq i64 %call, 4, !dbg !130
  %eq.i64195 = zext i1 %eq194 to i64, !dbg !130
  %cond196 = trunc i64 %eq.i64195 to i1, !dbg !130
  br i1 %cond196, label %then197, label %else198, !dbg !130

then137:                                          ; preds = %then131
  ret i64 1, !dbg !131

else138:                                          ; preds = %then131
  br label %merge139, !dbg !131

merge139:                                         ; preds = %else138
  %reg140 = load i64, ptr %reg, align 8, !dbg !131, !tbaa !5
  %call141 = call i64 @in_reg_range(i64 %reg140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 0, i64 6), !dbg !131
  %cond142 = trunc i64 %call141 to i1, !dbg !131
  br i1 %cond142, label %then143, label %else144, !dbg !131

then143:                                          ; preds = %merge139
  ret i64 1, !dbg !132

else144:                                          ; preds = %merge139
  br label %merge145, !dbg !132

merge145:                                         ; preds = %else144
  %reg146 = load i64, ptr %reg, align 8, !dbg !132, !tbaa !5
  %call147 = call i64 @in_reg_range(i64 %reg146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 0, i64 11), !dbg !132
  %cond148 = trunc i64 %call147 to i1, !dbg !132
  br i1 %cond148, label %then149, label %else150, !dbg !132

then149:                                          ; preds = %merge145
  ret i64 1, !dbg !133

else150:                                          ; preds = %merge145
  br label %merge151, !dbg !133

merge151:                                         ; preds = %else150
  %reg152 = load i64, ptr %reg, align 8, !dbg !133, !tbaa !5
  %call153 = call i64 @in_reg_range(i64 %reg152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 0, i64 7), !dbg !133
  %cond154 = trunc i64 %call153 to i1, !dbg !133
  br i1 %cond154, label %then155, label %else156, !dbg !133

then155:                                          ; preds = %merge151
  ret i64 1, !dbg !134

else156:                                          ; preds = %merge151
  br label %merge157, !dbg !134

merge157:                                         ; preds = %else156
  %reg158 = load i64, ptr %reg, align 8, !dbg !134, !tbaa !5
  %call159 = call i64 @in_reg_range(i64 %reg158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 0, i64 11), !dbg !134
  %cond160 = trunc i64 %call159 to i1, !dbg !134
  br i1 %cond160, label %then161, label %else162, !dbg !134

then161:                                          ; preds = %merge157
  ret i64 1, !dbg !135

else162:                                          ; preds = %merge157
  br label %merge163, !dbg !135

merge163:                                         ; preds = %else162
  %reg164 = load i64, ptr %reg, align 8, !dbg !135, !tbaa !5
  %call165 = call i64 @in_reg_range(i64 %reg164, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 0, i64 11), !dbg !135
  %cond166 = trunc i64 %call165 to i1, !dbg !135
  br i1 %cond166, label %then167, label %else168, !dbg !135

then167:                                          ; preds = %merge163
  ret i64 1, !dbg !136

else168:                                          ; preds = %merge163
  br label %merge169, !dbg !136

merge169:                                         ; preds = %else168
  %reg170 = load i64, ptr %reg, align 8, !dbg !136, !tbaa !5
  %streq171 = call i64 @str_eq(i64 %reg170, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !136
  %or.l172 = trunc i64 %streq171 to i1, !dbg !136
  br i1 %or.l172, label %or.merge174, label %or.rhs173, !dbg !136

or.rhs173:                                        ; preds = %merge169
  %reg175 = load i64, ptr %reg, align 8, !dbg !136, !tbaa !5
  %streq176 = call i64 @str_eq(i64 %reg175, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !136
  br label %or.merge174, !dbg !136

or.merge174:                                      ; preds = %or.rhs173, %merge169
  %or177 = phi i64 [ 1, %merge169 ], [ %streq176, %or.rhs173 ], !dbg !136
  %cond178 = trunc i64 %or177 to i1, !dbg !136
  br i1 %cond178, label %then179, label %else180, !dbg !136

then179:                                          ; preds = %or.merge174
  ret i64 1, !dbg !137

else180:                                          ; preds = %or.merge174
  br label %merge181, !dbg !137

merge181:                                         ; preds = %else180
  %reg182 = load i64, ptr %reg, align 8, !dbg !137, !tbaa !5
  %streq183 = call i64 @str_eq(i64 %reg182, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !137
  %or.l184 = trunc i64 %streq183 to i1, !dbg !137
  br i1 %or.l184, label %or.merge186, label %or.rhs185, !dbg !137

or.rhs185:                                        ; preds = %merge181
  %reg187 = load i64, ptr %reg, align 8, !dbg !137, !tbaa !5
  %streq188 = call i64 @str_eq(i64 %reg187, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !137
  br label %or.merge186, !dbg !137

or.merge186:                                      ; preds = %or.rhs185, %merge181
  %or189 = phi i64 [ 1, %merge181 ], [ %streq188, %or.rhs185 ], !dbg !137
  %cond190 = trunc i64 %or189 to i1, !dbg !137
  br i1 %cond190, label %then191, label %else192, !dbg !137

then191:                                          ; preds = %or.merge186
  ret i64 1, !dbg !138

else192:                                          ; preds = %or.merge186
  br label %merge193, !dbg !138

merge193:                                         ; preds = %else192
  ret i64 0, !dbg !130

then197:                                          ; preds = %merge133
  %reg200 = load i64, ptr %reg, align 8, !dbg !130, !tbaa !5
  %call201 = call i64 @in_reg_range(i64 %reg200, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 0, i64 31), !dbg !130
  %cond202 = trunc i64 %call201 to i1, !dbg !130
  br i1 %cond202, label %then203, label %else204, !dbg !130

else198:                                          ; preds = %merge133
  br label %merge199, !dbg !139

merge199:                                         ; preds = %else198
  %eq254 = icmp eq i64 %call, 5, !dbg !139
  %eq.i64255 = zext i1 %eq254 to i64, !dbg !139
  %cond256 = trunc i64 %eq.i64255 to i1, !dbg !139
  br i1 %cond256, label %then257, label %else258, !dbg !139

then203:                                          ; preds = %then197
  ret i64 1, !dbg !140

else204:                                          ; preds = %then197
  br label %merge205, !dbg !140

merge205:                                         ; preds = %else204
  %reg206 = load i64, ptr %reg, align 8, !dbg !140, !tbaa !5
  %streq207 = call i64 @str_eq(i64 %reg206, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !140
  %or.l208 = trunc i64 %streq207 to i1, !dbg !140
  br i1 %or.l208, label %or.merge210, label %or.rhs209, !dbg !140

or.rhs209:                                        ; preds = %merge205
  %reg211 = load i64, ptr %reg, align 8, !dbg !140, !tbaa !5
  %streq212 = call i64 @str_eq(i64 %reg211, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !140
  br label %or.merge210, !dbg !140

or.merge210:                                      ; preds = %or.rhs209, %merge205
  %or213 = phi i64 [ 1, %merge205 ], [ %streq212, %or.rhs209 ], !dbg !140
  %cond214 = trunc i64 %or213 to i1, !dbg !140
  br i1 %cond214, label %then215, label %else216, !dbg !140

then215:                                          ; preds = %or.merge210
  ret i64 1, !dbg !141

else216:                                          ; preds = %or.merge210
  br label %merge217, !dbg !141

merge217:                                         ; preds = %else216
  %reg218 = load i64, ptr %reg, align 8, !dbg !141, !tbaa !5
  %streq219 = call i64 @str_eq(i64 %reg218, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !141
  %or.l220 = trunc i64 %streq219 to i1, !dbg !141
  br i1 %or.l220, label %or.merge222, label %or.rhs221, !dbg !141

or.rhs221:                                        ; preds = %merge217
  %reg223 = load i64, ptr %reg, align 8, !dbg !141, !tbaa !5
  %streq224 = call i64 @str_eq(i64 %reg223, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !141
  br label %or.merge222, !dbg !141

or.merge222:                                      ; preds = %or.rhs221, %merge217
  %or225 = phi i64 [ 1, %merge217 ], [ %streq224, %or.rhs221 ], !dbg !141
  %cond226 = trunc i64 %or225 to i1, !dbg !141
  br i1 %cond226, label %then227, label %else228, !dbg !141

then227:                                          ; preds = %or.merge222
  ret i64 1, !dbg !142

else228:                                          ; preds = %or.merge222
  br label %merge229, !dbg !142

merge229:                                         ; preds = %else228
  %reg230 = load i64, ptr %reg, align 8, !dbg !142, !tbaa !5
  %streq231 = call i64 @str_eq(i64 %reg230, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !142
  %or.l232 = trunc i64 %streq231 to i1, !dbg !142
  br i1 %or.l232, label %or.merge234, label %or.rhs233, !dbg !142

or.rhs233:                                        ; preds = %merge229
  %reg235 = load i64, ptr %reg, align 8, !dbg !142, !tbaa !5
  %streq236 = call i64 @str_eq(i64 %reg235, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !142
  br label %or.merge234, !dbg !142

or.merge234:                                      ; preds = %or.rhs233, %merge229
  %or237 = phi i64 [ 1, %merge229 ], [ %streq236, %or.rhs233 ], !dbg !142
  %cond238 = trunc i64 %or237 to i1, !dbg !142
  br i1 %cond238, label %then239, label %else240, !dbg !142

then239:                                          ; preds = %or.merge234
  ret i64 1, !dbg !143

else240:                                          ; preds = %or.merge234
  br label %merge241, !dbg !143

merge241:                                         ; preds = %else240
  %reg242 = load i64, ptr %reg, align 8, !dbg !143, !tbaa !5
  %streq243 = call i64 @str_eq(i64 %reg242, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !143
  %or.l244 = trunc i64 %streq243 to i1, !dbg !143
  br i1 %or.l244, label %or.merge246, label %or.rhs245, !dbg !143

or.rhs245:                                        ; preds = %merge241
  %reg247 = load i64, ptr %reg, align 8, !dbg !143, !tbaa !5
  %streq248 = call i64 @str_eq(i64 %reg247, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !143
  br label %or.merge246, !dbg !143

or.merge246:                                      ; preds = %or.rhs245, %merge241
  %or249 = phi i64 [ 1, %merge241 ], [ %streq248, %or.rhs245 ], !dbg !143
  %cond250 = trunc i64 %or249 to i1, !dbg !143
  br i1 %cond250, label %then251, label %else252, !dbg !143

then251:                                          ; preds = %or.merge246
  ret i64 1, !dbg !144

else252:                                          ; preds = %or.merge246
  br label %merge253, !dbg !144

merge253:                                         ; preds = %else252
  ret i64 0, !dbg !139

then257:                                          ; preds = %merge199
  %reg260 = load i64, ptr %reg, align 8, !dbg !139, !tbaa !5
  %streq261 = call i64 @str_eq(i64 %reg260, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !139
  %cond262 = trunc i64 %streq261 to i1, !dbg !139
  br i1 %cond262, label %then263, label %else264, !dbg !139

else258:                                          ; preds = %merge199
  br label %merge259, !dbg !145

merge259:                                         ; preds = %else258
  ret i64 0, !dbg !146

then263:                                          ; preds = %then257
  ret i64 1, !dbg !147

else264:                                          ; preds = %then257
  br label %merge265, !dbg !147

merge265:                                         ; preds = %else264
  ret i64 0, !dbg !145
}

define i64 @max_reg_width(i64 %0, i64 %1) !dbg !148 {
entry:
  %reg = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %reg, align 8, !dbg !146
  %arch = alloca i64, align 8, !dbg !146
  store i64 %1, ptr %arch, align 8, !dbg !146
  %arch1 = load i64, ptr %arch, align 8, !dbg !151, !tbaa !5
  %call = call i64 @asm_arch_id(i64 %arch1), !dbg !151
  %aid = alloca i64, align 8, !dbg !151
  store i64 %call, ptr %aid, align 8, !dbg !151
    #dbg_declare(ptr %aid, !150, !DIExpression(), !152)
  %eq = icmp eq i64 %call, 0, !dbg !151
  %eq.i64 = zext i1 %eq to i64, !dbg !151
  %cond = trunc i64 %eq.i64 to i1, !dbg !151
  br i1 %cond, label %then, label %else, !dbg !151

then:                                             ; preds = %entry
  %reg2 = load i64, ptr %reg, align 8, !dbg !151, !tbaa !5
  %streq = call i64 @str_eq(i64 %reg2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !151
  %cond3 = trunc i64 %streq to i1, !dbg !151
  br i1 %cond3, label %then4, label %else5, !dbg !151

else:                                             ; preds = %entry
  br label %merge, !dbg !153

merge:                                            ; preds = %else
  %eq31 = icmp eq i64 %call, 1, !dbg !153
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !153
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !153
  br i1 %cond33, label %then34, label %else35, !dbg !153

then4:                                            ; preds = %then
  ret i64 32, !dbg !154

else5:                                            ; preds = %then
  br label %merge6, !dbg !154

merge6:                                           ; preds = %else5
  %reg7 = load i64, ptr %reg, align 8, !dbg !154, !tbaa !5
  %streq8 = call i64 @str_eq(i64 %reg7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !154
  %cond9 = trunc i64 %streq8 to i1, !dbg !154
  br i1 %cond9, label %then10, label %else11, !dbg !154

then10:                                           ; preds = %merge6
  ret i64 32, !dbg !155

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !155

merge12:                                          ; preds = %else11
  %reg13 = load i64, ptr %reg, align 8, !dbg !155, !tbaa !5
  %streq14 = call i64 @str_eq(i64 %reg13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !155
  %cond15 = trunc i64 %streq14 to i1, !dbg !155
  br i1 %cond15, label %then16, label %else17, !dbg !155

then16:                                           ; preds = %merge12
  ret i64 32, !dbg !156

else17:                                           ; preds = %merge12
  br label %merge18, !dbg !156

merge18:                                          ; preds = %else17
  %reg19 = load i64, ptr %reg, align 8, !dbg !156, !tbaa !5
  %streq20 = call i64 @str_eq(i64 %reg19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !156
  %cond21 = trunc i64 %streq20 to i1, !dbg !156
  br i1 %cond21, label %then22, label %else23, !dbg !156

then22:                                           ; preds = %merge18
  ret i64 32, !dbg !157

else23:                                           ; preds = %merge18
  br label %merge24, !dbg !157

merge24:                                          ; preds = %else23
  %reg25 = load i64, ptr %reg, align 8, !dbg !157, !tbaa !5
  %streq26 = call i64 @str_eq(i64 %reg25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !157
  %cond27 = trunc i64 %streq26 to i1, !dbg !157
  br i1 %cond27, label %then28, label %else29, !dbg !157

then28:                                           ; preds = %merge24
  ret i64 128, !dbg !158

else29:                                           ; preds = %merge24
  br label %merge30, !dbg !158

merge30:                                          ; preds = %else29
  ret i64 64, !dbg !153

then34:                                           ; preds = %merge
  %reg37 = load i64, ptr %reg, align 8, !dbg !153, !tbaa !5
  %streq38 = call i64 @str_eq(i64 %reg37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !153
  %cond39 = trunc i64 %streq38 to i1, !dbg !153
  br i1 %cond39, label %then40, label %else41, !dbg !153

else35:                                           ; preds = %merge
  br label %merge36, !dbg !159

merge36:                                          ; preds = %else35
  %eq55 = icmp eq i64 %call, 2, !dbg !159
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !159
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !159
  br i1 %cond57, label %then58, label %else59, !dbg !159

then40:                                           ; preds = %then34
  ret i64 32, !dbg !160

else41:                                           ; preds = %then34
  br label %merge42, !dbg !160

merge42:                                          ; preds = %else41
  %reg43 = load i64, ptr %reg, align 8, !dbg !160, !tbaa !5
  %streq44 = call i64 @str_eq(i64 %reg43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !160
  %cond45 = trunc i64 %streq44 to i1, !dbg !160
  br i1 %cond45, label %then46, label %else47, !dbg !160

then46:                                           ; preds = %merge42
  ret i64 32, !dbg !161

else47:                                           ; preds = %merge42
  br label %merge48, !dbg !161

merge48:                                          ; preds = %else47
  %reg49 = load i64, ptr %reg, align 8, !dbg !161, !tbaa !5
  %streq50 = call i64 @str_eq(i64 %reg49, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !161
  %cond51 = trunc i64 %streq50 to i1, !dbg !161
  br i1 %cond51, label %then52, label %else53, !dbg !161

then52:                                           ; preds = %merge48
  ret i64 128, !dbg !162

else53:                                           ; preds = %merge48
  br label %merge54, !dbg !162

merge54:                                          ; preds = %else53
  ret i64 64, !dbg !159

then58:                                           ; preds = %merge36
  ret i64 32, !dbg !163

else59:                                           ; preds = %merge36
  br label %merge60, !dbg !163

merge60:                                          ; preds = %else59
  %eq61 = icmp eq i64 %call, 3, !dbg !163
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !163
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !163
  br i1 %cond63, label %then64, label %else65, !dbg !163

then64:                                           ; preds = %merge60
  ret i64 64, !dbg !164

else65:                                           ; preds = %merge60
  br label %merge66, !dbg !164

merge66:                                          ; preds = %else65
  %eq67 = icmp eq i64 %call, 4, !dbg !164
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !164
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !164
  br i1 %cond69, label %then70, label %else71, !dbg !164

then70:                                           ; preds = %merge66
  ret i64 8, !dbg !165

else71:                                           ; preds = %merge66
  br label %merge72, !dbg !165

merge72:                                          ; preds = %else71
  %eq73 = icmp eq i64 %call, 5, !dbg !165
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !165
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !165
  br i1 %cond75, label %then76, label %else77, !dbg !165

then76:                                           ; preds = %merge72
  ret i64 64, !dbg !166

else77:                                           ; preds = %merge72
  br label %merge78, !dbg !166

merge78:                                          ; preds = %else77
  ret i64 64, !dbg !167
}

define i64 @validate_asm_operand(i64 %0, i64 %1) !dbg !168 {
entry:
  %op = alloca i64, align 8, !dbg !167
  store i64 %0, ptr %op, align 8, !dbg !167
  %arch = alloca i64, align 8, !dbg !167
  store i64 %1, ptr %arch, align 8, !dbg !167
  %op1 = load i64, ptr %op, align 8, !dbg !167, !tbaa !5
  %s.ptr = inttoptr i64 %op1 to ptr, !dbg !167
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !167
  %register_class = load i64, ptr %field, align 8, !dbg !167
  %streq = call i64 @str_eq(i64 %register_class, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !167
  %cond = trunc i64 %streq to i1, !dbg !167
  br i1 %cond, label %then, label %else, !dbg !167

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), !dbg !172

else:                                             ; preds = %entry
  br label %merge, !dbg !172

merge:                                            ; preds = %else
  %op2 = load i64, ptr %op, align 8, !dbg !172, !tbaa !5
  %s.ptr3 = inttoptr i64 %op2 to ptr, !dbg !172
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !172
  %type_width = load i64, ptr %field4, align 8, !dbg !172
  %le = icmp sle i64 %type_width, 0, !dbg !172
  %le.i64 = zext i1 %le to i64, !dbg !172
  %cond5 = trunc i64 %le.i64 to i1, !dbg !172
  br i1 %cond5, label %then6, label %else7, !dbg !172

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), !dbg !173

else7:                                            ; preds = %merge
  br label %merge8, !dbg !173

merge8:                                           ; preds = %else7
  %op9 = load i64, ptr %op, align 8, !dbg !173, !tbaa !5
  %s.ptr10 = inttoptr i64 %op9 to ptr, !dbg !173
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !173
  %register_class12 = load i64, ptr %field11, align 8, !dbg !173
  %arch13 = load i64, ptr %arch, align 8, !dbg !173, !tbaa !5
  %call = call i64 @is_valid_reg_for_arch(i64 %register_class12, i64 %arch13), !dbg !173
  %not.cmp = icmp eq i64 %call, 0, !dbg !173
  %not = zext i1 %not.cmp to i64, !dbg !173
  %cond14 = trunc i64 %not to i1, !dbg !173
  br i1 %cond14, label %then15, label %else16, !dbg !173

then15:                                           ; preds = %merge8
  %arch18 = load i64, ptr %arch, align 8, !dbg !174, !tbaa !5
  %call19 = call i64 @asm_arch_name(i64 %arch18), !dbg !174
  %aname = alloca i64, align 8, !dbg !174
  store i64 %call19, ptr %aname, align 8, !dbg !174
    #dbg_declare(ptr %aname, !170, !DIExpression(), !175)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), i64 %call19), !dbg !176
  ret i64 %concat, !dbg !176

else16:                                           ; preds = %merge8
  br label %merge17, !dbg !176

merge17:                                          ; preds = %else16
  %op20 = load i64, ptr %op, align 8, !dbg !177, !tbaa !5
  %s.ptr21 = inttoptr i64 %op20 to ptr, !dbg !177
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !177
  %register_class23 = load i64, ptr %field22, align 8, !dbg !177
  %arch24 = load i64, ptr %arch, align 8, !dbg !177, !tbaa !5
  %call25 = call i64 @max_reg_width(i64 %register_class23, i64 %arch24), !dbg !177
  %max_w = alloca i64, align 8, !dbg !177
  store i64 %call25, ptr %max_w, align 8, !dbg !177
    #dbg_declare(ptr %max_w, !171, !DIExpression(), !178)
  %op26 = load i64, ptr %op, align 8, !dbg !177, !tbaa !5
  %s.ptr27 = inttoptr i64 %op26 to ptr, !dbg !177
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 3, !dbg !177
  %type_width29 = load i64, ptr %field28, align 8, !dbg !177
  %gt = icmp sgt i64 %type_width29, %call25, !dbg !177
  %gt.i64 = zext i1 %gt to i64, !dbg !177
  %cond30 = trunc i64 %gt.i64 to i1, !dbg !177
  br i1 %cond30, label %then31, label %else32, !dbg !177

then31:                                           ; preds = %merge17
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), !dbg !179

else32:                                           ; preds = %merge17
  br label %merge33, !dbg !179

merge33:                                          ; preds = %else32
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), !dbg !180
}

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @strip_x86_prefix(i64 %0) !dbg !181 {
entry:
  %reg = alloca i64, align 8, !dbg !180
  store i64 %0, ptr %reg, align 8, !dbg !180
  %reg1 = load i64, ptr %reg, align 8, !dbg !180, !tbaa !5
  %call = call i64 @len(i64 %reg1), !dbg !180
  %lt = icmp slt i64 %call, 2, !dbg !180
  %lt.i64 = zext i1 %lt to i64, !dbg !180
  %cond = trunc i64 %lt.i64 to i1, !dbg !180
  br i1 %cond, label %then, label %else, !dbg !180

then:                                             ; preds = %entry
  %reg2 = load i64, ptr %reg, align 8, !dbg !184, !tbaa !5
  ret i64 %reg2, !dbg !184

else:                                             ; preds = %entry
  br label %merge, !dbg !184

merge:                                            ; preds = %else
  %reg3 = load i64, ptr %reg, align 8, !dbg !185, !tbaa !5
  %chr = call i64 @byte_at(i64 %reg3, i64 0), !dbg !185
  %b = alloca i64, align 8, !dbg !185
  store i64 %chr, ptr %b, align 8, !dbg !185
    #dbg_declare(ptr %b, !183, !DIExpression(), !186)
  %eq = icmp eq i64 %chr, 114, !dbg !185
  %eq.i64 = zext i1 %eq to i64, !dbg !185
  %or.l = trunc i64 %eq.i64 to i1, !dbg !185
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !185

or.rhs:                                           ; preds = %merge
  %eq4 = icmp eq i64 %chr, 101, !dbg !185
  %eq.i645 = zext i1 %eq4 to i64, !dbg !185
  br label %or.merge, !dbg !185

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i645, %or.rhs ], !dbg !185
  %cond6 = trunc i64 %or to i1, !dbg !185
  br i1 %cond6, label %then7, label %else8, !dbg !185

then7:                                            ; preds = %or.merge
  %reg10 = load i64, ptr %reg, align 8, !dbg !187, !tbaa !5
  %reg11 = load i64, ptr %reg, align 8, !dbg !187, !tbaa !5
  %call12 = call i64 @len(i64 %reg11), !dbg !187
  %call13 = call i64 @slice(i64 %reg10, i64 1, i64 %call12), !dbg !187
  ret i64 %call13, !dbg !187

else8:                                            ; preds = %or.merge
  br label %merge9, !dbg !187

merge9:                                           ; preds = %else8
  %reg14 = load i64, ptr %reg, align 8, !dbg !188, !tbaa !5
  ret i64 %reg14, !dbg !188
}

declare i64 @slice(i64, i64, i64)

define internal i64 @strip_aarch64_prefix(i64 %0) !dbg !189 {
entry:
  %reg = alloca i64, align 8, !dbg !188
  store i64 %0, ptr %reg, align 8, !dbg !188
  %reg1 = load i64, ptr %reg, align 8, !dbg !188, !tbaa !5
  %call = call i64 @len(i64 %reg1), !dbg !188
  %lt = icmp slt i64 %call, 2, !dbg !188
  %lt.i64 = zext i1 %lt to i64, !dbg !188
  %cond = trunc i64 %lt.i64 to i1, !dbg !188
  br i1 %cond, label %then, label %else, !dbg !188

then:                                             ; preds = %entry
  %reg2 = load i64, ptr %reg, align 8, !dbg !192, !tbaa !5
  ret i64 %reg2, !dbg !192

else:                                             ; preds = %entry
  br label %merge, !dbg !192

merge:                                            ; preds = %else
  %reg3 = load i64, ptr %reg, align 8, !dbg !193, !tbaa !5
  %chr = call i64 @byte_at(i64 %reg3, i64 0), !dbg !193
  %b = alloca i64, align 8, !dbg !193
  store i64 %chr, ptr %b, align 8, !dbg !193
    #dbg_declare(ptr %b, !191, !DIExpression(), !194)
  %eq = icmp eq i64 %chr, 120, !dbg !193
  %eq.i64 = zext i1 %eq to i64, !dbg !193
  %or.l = trunc i64 %eq.i64 to i1, !dbg !193
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !193

or.rhs:                                           ; preds = %merge
  %eq4 = icmp eq i64 %chr, 119, !dbg !193
  %eq.i645 = zext i1 %eq4 to i64, !dbg !193
  br label %or.merge, !dbg !193

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %eq.i645, %or.rhs ], !dbg !193
  %or.l6 = trunc i64 %or to i1, !dbg !193
  br i1 %or.l6, label %or.merge8, label %or.rhs7, !dbg !193

or.rhs7:                                          ; preds = %or.merge
  %eq9 = icmp eq i64 %chr, 118, !dbg !193
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !193
  br label %or.merge8, !dbg !193

or.merge8:                                        ; preds = %or.rhs7, %or.merge
  %or11 = phi i64 [ 1, %or.merge ], [ %eq.i6410, %or.rhs7 ], !dbg !193
  %or.l12 = trunc i64 %or11 to i1, !dbg !193
  br i1 %or.l12, label %or.merge14, label %or.rhs13, !dbg !193

or.rhs13:                                         ; preds = %or.merge8
  %eq15 = icmp eq i64 %chr, 100, !dbg !193
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !193
  br label %or.merge14, !dbg !193

or.merge14:                                       ; preds = %or.rhs13, %or.merge8
  %or17 = phi i64 [ 1, %or.merge8 ], [ %eq.i6416, %or.rhs13 ], !dbg !193
  %or.l18 = trunc i64 %or17 to i1, !dbg !193
  br i1 %or.l18, label %or.merge20, label %or.rhs19, !dbg !193

or.rhs19:                                         ; preds = %or.merge14
  %eq21 = icmp eq i64 %chr, 115, !dbg !193
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !193
  br label %or.merge20, !dbg !193

or.merge20:                                       ; preds = %or.rhs19, %or.merge14
  %or23 = phi i64 [ 1, %or.merge14 ], [ %eq.i6422, %or.rhs19 ], !dbg !193
  %or.l24 = trunc i64 %or23 to i1, !dbg !193
  br i1 %or.l24, label %or.merge26, label %or.rhs25, !dbg !193

or.rhs25:                                         ; preds = %or.merge20
  %eq27 = icmp eq i64 %chr, 104, !dbg !193
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !193
  br label %or.merge26, !dbg !193

or.merge26:                                       ; preds = %or.rhs25, %or.merge20
  %or29 = phi i64 [ 1, %or.merge20 ], [ %eq.i6428, %or.rhs25 ], !dbg !193
  %or.l30 = trunc i64 %or29 to i1, !dbg !193
  br i1 %or.l30, label %or.merge32, label %or.rhs31, !dbg !193

or.rhs31:                                         ; preds = %or.merge26
  %eq33 = icmp eq i64 %chr, 98, !dbg !193
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !193
  br label %or.merge32, !dbg !193

or.merge32:                                       ; preds = %or.rhs31, %or.merge26
  %or35 = phi i64 [ 1, %or.merge26 ], [ %eq.i6434, %or.rhs31 ], !dbg !193
  %cond36 = trunc i64 %or35 to i1, !dbg !193
  br i1 %cond36, label %then37, label %else38, !dbg !193

then37:                                           ; preds = %or.merge32
  %reg40 = load i64, ptr %reg, align 8, !dbg !195, !tbaa !5
  %reg41 = load i64, ptr %reg, align 8, !dbg !195, !tbaa !5
  %call42 = call i64 @len(i64 %reg41), !dbg !195
  %call43 = call i64 @slice(i64 %reg40, i64 1, i64 %call42), !dbg !195
  ret i64 %call43, !dbg !195

else38:                                           ; preds = %or.merge32
  br label %merge39, !dbg !195

merge39:                                          ; preds = %else38
  %reg44 = load i64, ptr %reg, align 8, !dbg !196, !tbaa !5
  ret i64 %reg44, !dbg !196
}

define internal i64 @avr_canon(i64 %0) !dbg !197 {
entry:
  %reg = alloca i64, align 8, !dbg !196
  store i64 %0, ptr %reg, align 8, !dbg !196
  %reg1 = load i64, ptr %reg, align 8, !dbg !196, !tbaa !5
  %streq = call i64 @str_eq(i64 %reg1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !196
  %cond = trunc i64 %streq to i1, !dbg !196
  br i1 %cond, label %then, label %else, !dbg !196

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), !dbg !198

else:                                             ; preds = %entry
  br label %merge, !dbg !198

merge:                                            ; preds = %else
  %reg2 = load i64, ptr %reg, align 8, !dbg !198, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %reg2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !198
  %cond4 = trunc i64 %streq3 to i1, !dbg !198
  br i1 %cond4, label %then5, label %else6, !dbg !198

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), !dbg !199

else6:                                            ; preds = %merge
  br label %merge7, !dbg !199

merge7:                                           ; preds = %else6
  %reg8 = load i64, ptr %reg, align 8, !dbg !199, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %reg8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !199
  %cond10 = trunc i64 %streq9 to i1, !dbg !199
  br i1 %cond10, label %then11, label %else12, !dbg !199

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), !dbg !200

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !200

merge13:                                          ; preds = %else12
  %reg14 = load i64, ptr %reg, align 8, !dbg !200, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %reg14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !200
  %cond16 = trunc i64 %streq15 to i1, !dbg !200
  br i1 %cond16, label %then17, label %else18, !dbg !200

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), !dbg !201

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !201

merge19:                                          ; preds = %else18
  %reg20 = load i64, ptr %reg, align 8, !dbg !201, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %reg20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !201
  %cond22 = trunc i64 %streq21 to i1, !dbg !201
  br i1 %cond22, label %then23, label %else24, !dbg !201

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), !dbg !202

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !202

merge25:                                          ; preds = %else24
  %reg26 = load i64, ptr %reg, align 8, !dbg !202, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %reg26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !202
  %cond28 = trunc i64 %streq27 to i1, !dbg !202
  br i1 %cond28, label %then29, label %else30, !dbg !202

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), !dbg !203

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !203

merge31:                                          ; preds = %else30
  %reg32 = load i64, ptr %reg, align 8, !dbg !204, !tbaa !5
  ret i64 %reg32, !dbg !204
}

define internal i64 @regs_alias(i64 %0, i64 %1, i64 %2) !dbg !205 {
entry:
  %a = alloca i64, align 8, !dbg !204
  store i64 %0, ptr %a, align 8, !dbg !204
  %b = alloca i64, align 8, !dbg !204
  store i64 %1, ptr %b, align 8, !dbg !204
  %arch = alloca i64, align 8, !dbg !204
  store i64 %2, ptr %arch, align 8, !dbg !204
  %a1 = load i64, ptr %a, align 8, !dbg !204, !tbaa !5
  %b2 = load i64, ptr %b, align 8, !dbg !204, !tbaa !5
  %streq = call i64 @str_eq(i64 %a1, i64 %b2), !dbg !204
  %cond = trunc i64 %streq to i1, !dbg !204
  br i1 %cond, label %then, label %else, !dbg !204

then:                                             ; preds = %entry
  ret i64 1, !dbg !208

else:                                             ; preds = %entry
  br label %merge, !dbg !208

merge:                                            ; preds = %else
  %arch3 = load i64, ptr %arch, align 8, !dbg !209, !tbaa !5
  %call = call i64 @asm_arch_id(i64 %arch3), !dbg !209
  %aid = alloca i64, align 8, !dbg !209
  store i64 %call, ptr %aid, align 8, !dbg !209
    #dbg_declare(ptr %aid, !207, !DIExpression(), !210)
  %eq = icmp eq i64 %call, 0, !dbg !209
  %eq.i64 = zext i1 %eq to i64, !dbg !209
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !209
  br i1 %cond4, label %then5, label %else6, !dbg !209

then5:                                            ; preds = %merge
  %a8 = load i64, ptr %a, align 8, !dbg !211, !tbaa !5
  %call9 = call i64 @strip_x86_prefix(i64 %a8), !dbg !211
  %b10 = load i64, ptr %b, align 8, !dbg !211, !tbaa !5
  %call11 = call i64 @strip_x86_prefix(i64 %b10), !dbg !211
  %streq12 = call i64 @str_eq(i64 %call9, i64 %call11), !dbg !211
  ret i64 %streq12, !dbg !211

else6:                                            ; preds = %merge
  br label %merge7, !dbg !211

merge7:                                           ; preds = %else6
  %eq13 = icmp eq i64 %call, 1, !dbg !211
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !211
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !211
  br i1 %cond15, label %then16, label %else17, !dbg !211

then16:                                           ; preds = %merge7
  %a19 = load i64, ptr %a, align 8, !dbg !212, !tbaa !5
  %call20 = call i64 @strip_aarch64_prefix(i64 %a19), !dbg !212
  %b21 = load i64, ptr %b, align 8, !dbg !212, !tbaa !5
  %call22 = call i64 @strip_aarch64_prefix(i64 %b21), !dbg !212
  %streq23 = call i64 @str_eq(i64 %call20, i64 %call22), !dbg !212
  ret i64 %streq23, !dbg !212

else17:                                           ; preds = %merge7
  br label %merge18, !dbg !212

merge18:                                          ; preds = %else17
  %eq24 = icmp eq i64 %call, 4, !dbg !212
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !212
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !212
  br i1 %cond26, label %then27, label %else28, !dbg !212

then27:                                           ; preds = %merge18
  %a30 = load i64, ptr %a, align 8, !dbg !213, !tbaa !5
  %call31 = call i64 @avr_canon(i64 %a30), !dbg !213
  %b32 = load i64, ptr %b, align 8, !dbg !213, !tbaa !5
  %call33 = call i64 @avr_canon(i64 %b32), !dbg !213
  %streq34 = call i64 @str_eq(i64 %call31, i64 %call33), !dbg !213
  ret i64 %streq34, !dbg !213

else28:                                           ; preds = %merge18
  br label %merge29, !dbg !213

merge29:                                          ; preds = %else28
  ret i64 0, !dbg !214
}

define i64 @validate_asm_block(i64 %0) !dbg !215 {
entry:
  %block = alloca i64, align 8, !dbg !214
  store i64 %0, ptr %block, align 8, !dbg !214
  %block1 = load i64, ptr %block, align 8, !dbg !226, !tbaa !5
  %s.ptr = inttoptr i64 %block1 to ptr, !dbg !226
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !226
  %operands = load i64, ptr %field, align 8, !dbg !226
  %call = call i64 @List.len(i64 %operands), !dbg !226
  %i = alloca i64, align 8, !dbg !226
  store i64 0, ptr %i, align 8, !dbg !226
  br label %for.cond, !dbg !226

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !226
  %cmp = icmp slt i64 %i2, %call, !dbg !226
  br i1 %cmp, label %for.body, label %for.end, !dbg !226

for.body:                                         ; preds = %for.cond
  %block3 = load i64, ptr %block, align 8, !dbg !227, !tbaa !5
  %s.ptr4 = inttoptr i64 %block3 to ptr, !dbg !227
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !227
  %operands6 = load i64, ptr %field5, align 8, !dbg !227
  %i7 = load i64, ptr %i, align 8, !dbg !227, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %operands6, i64 %i7), !dbg !227
  %op = alloca i64, align 8, !dbg !227
  store i64 %tget, ptr %op, align 8, !dbg !227
    #dbg_declare(ptr %op, !217, !DIExpression(), !228)
  %block8 = load i64, ptr %block, align 8, !dbg !229, !tbaa !5
  %s.ptr9 = inttoptr i64 %block8 to ptr, !dbg !229
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !229
  %architecture = load i64, ptr %field10, align 8, !dbg !229
  %call11 = call i64 @validate_asm_operand(i64 %tget, i64 %architecture), !dbg !229
  %err = alloca i64, align 8, !dbg !229
  store i64 %call11, ptr %err, align 8, !dbg !229
    #dbg_declare(ptr %err, !218, !DIExpression(), !230)
  %streq = call i64 @str_eq(i64 %call11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !229
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !229
  %strne = zext i1 %strne.cmp to i64, !dbg !229
  %cond = trunc i64 %strne to i1, !dbg !229
  br i1 %cond, label %then, label %else, !dbg !229

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !231
  %i.next = add i64 %i.cur, 1, !dbg !231
  store i64 %i.next, ptr %i, align 8, !dbg !231
  br label %for.cond, !dbg !231

for.end:                                          ; preds = %for.cond
  %block12 = load i64, ptr %block, align 8, !dbg !232, !tbaa !5
  %s.ptr13 = inttoptr i64 %block12 to ptr, !dbg !232
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !232
  %operands15 = load i64, ptr %field14, align 8, !dbg !232
  %call16 = call i64 @List.len(i64 %operands15), !dbg !232
  %i17 = alloca i64, align 8, !dbg !232
  store i64 0, ptr %i17, align 8, !dbg !232
  br label %for.cond18, !dbg !232

then:                                             ; preds = %for.body
  ret i64 %call11, !dbg !231

else:                                             ; preds = %for.body
  br label %merge, !dbg !231

merge:                                            ; preds = %else
  br label %for.inc, !dbg !231

for.cond18:                                       ; preds = %for.inc20, %for.end
  %i22 = load i64, ptr %i17, align 8, !dbg !232
  %cmp23 = icmp slt i64 %i22, %call16, !dbg !232
  br i1 %cmp23, label %for.body19, label %for.end21, !dbg !232

for.body19:                                       ; preds = %for.cond18
  %block24 = load i64, ptr %block, align 8, !dbg !233, !tbaa !5
  %s.ptr25 = inttoptr i64 %block24 to ptr, !dbg !233
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !233
  %operands27 = load i64, ptr %field26, align 8, !dbg !233
  %i28 = load i64, ptr %i17, align 8, !dbg !233, !tbaa !5
  %tget29 = call i64 @__typed_list_get_8(i64 %operands27, i64 %i28), !dbg !233
  %op30 = alloca i64, align 8, !dbg !233
  store i64 %tget29, ptr %op30, align 8, !dbg !233
    #dbg_declare(ptr %op30, !219, !DIExpression(), !234)
  %s.ptr31 = inttoptr i64 %tget29 to ptr, !dbg !235
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !235
  %kind = load i64, ptr %field32, align 8, !dbg !235
  %call33 = call i64 @asm_operand_kind_id(i64 %kind), !dbg !235
  %kid = alloca i64, align 8, !dbg !235
  store i64 %call33, ptr %kid, align 8, !dbg !235
    #dbg_declare(ptr %kid, !220, !DIExpression(), !236)
  %eq = icmp eq i64 %call33, 1, !dbg !235
  %eq.i64 = zext i1 %eq to i64, !dbg !235
  %cond34 = trunc i64 %eq.i64 to i1, !dbg !235
  br i1 %cond34, label %then35, label %else36, !dbg !235

for.inc20:                                        ; preds = %merge50
  %i.cur60 = load i64, ptr %i17, align 8, !dbg !237
  %i.next61 = add i64 %i.cur60, 1, !dbg !237
  store i64 %i.next61, ptr %i17, align 8, !dbg !237
  br label %for.cond18, !dbg !237

for.end21:                                        ; preds = %for.cond18
  %block62 = load i64, ptr %block, align 8, !dbg !238, !tbaa !5
  %s.ptr63 = inttoptr i64 %block62 to ptr, !dbg !238
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 2, !dbg !238
  %operands65 = load i64, ptr %field64, align 8, !dbg !238
  %call66 = call i64 @List.len(i64 %operands65), !dbg !238
  %i67 = alloca i64, align 8, !dbg !238
  store i64 0, ptr %i67, align 8, !dbg !238
  br label %for.cond68, !dbg !238

then35:                                           ; preds = %for.body19
  %s.ptr38 = inttoptr i64 %tget29 to ptr, !dbg !235
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 2, !dbg !235
  %vela_name = load i64, ptr %field39, align 8, !dbg !235
  %streq40 = call i64 @str_eq(i64 %vela_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !235
  %cond41 = trunc i64 %streq40 to i1, !dbg !235
  br i1 %cond41, label %then42, label %else43, !dbg !235

else36:                                           ; preds = %for.body19
  br label %merge37, !dbg !239

merge37:                                          ; preds = %else36, %merge44
  %ifval = phi i64 [ 0, %merge44 ], [ 0, %else36 ], !dbg !239
  %eq45 = icmp eq i64 %call33, 2, !dbg !239
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !239
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !239
  br i1 %cond47, label %then48, label %else49, !dbg !239

then42:                                           ; preds = %then35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), !dbg !239

else43:                                           ; preds = %then35
  br label %merge44, !dbg !239

merge44:                                          ; preds = %else43
  br label %merge37, !dbg !239

then48:                                           ; preds = %merge37
  %s.ptr51 = inttoptr i64 %tget29 to ptr, !dbg !239
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 2, !dbg !239
  %vela_name53 = load i64, ptr %field52, align 8, !dbg !239
  %streq54 = call i64 @str_eq(i64 %vela_name53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !239
  %cond55 = trunc i64 %streq54 to i1, !dbg !239
  br i1 %cond55, label %then56, label %else57, !dbg !239

else49:                                           ; preds = %merge37
  br label %merge50, !dbg !237

merge50:                                          ; preds = %else49, %merge58
  %ifval59 = phi i64 [ 0, %merge58 ], [ 0, %else49 ], !dbg !237
  br label %for.inc20, !dbg !237

then56:                                           ; preds = %then48
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), !dbg !237

else57:                                           ; preds = %then48
  br label %merge58, !dbg !237

merge58:                                          ; preds = %else57
  br label %merge50, !dbg !237

for.cond68:                                       ; preds = %for.inc70, %for.end21
  %i72 = load i64, ptr %i67, align 8, !dbg !238
  %cmp73 = icmp slt i64 %i72, %call66, !dbg !238
  br i1 %cmp73, label %for.body69, label %for.end71, !dbg !238

for.body69:                                       ; preds = %for.cond68
  %block74 = load i64, ptr %block, align 8, !dbg !240, !tbaa !5
  %s.ptr75 = inttoptr i64 %block74 to ptr, !dbg !240
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 2, !dbg !240
  %operands77 = load i64, ptr %field76, align 8, !dbg !240
  %i78 = load i64, ptr %i67, align 8, !dbg !240, !tbaa !5
  %tget79 = call i64 @__typed_list_get_8(i64 %operands77, i64 %i78), !dbg !240
  %a = alloca i64, align 8, !dbg !240
  store i64 %tget79, ptr %a, align 8, !dbg !240
    #dbg_declare(ptr %a, !221, !DIExpression(), !241)
  %s.ptr80 = inttoptr i64 %tget79 to ptr, !dbg !240
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 2, !dbg !240
  %vela_name82 = load i64, ptr %field81, align 8, !dbg !240
  %streq83 = call i64 @str_eq(i64 %vela_name82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !240
  %strne.cmp84 = icmp eq i64 %streq83, 0, !dbg !240
  %strne85 = zext i1 %strne.cmp84 to i64, !dbg !240
  %cond86 = trunc i64 %strne85 to i1, !dbg !240
  br i1 %cond86, label %then87, label %else88, !dbg !240

for.inc70:                                        ; preds = %merge89
  %i.cur131 = load i64, ptr %i67, align 8, !dbg !242
  %i.next132 = add i64 %i.cur131, 1, !dbg !242
  store i64 %i.next132, ptr %i67, align 8, !dbg !242
  br label %for.cond68, !dbg !242

for.end71:                                        ; preds = %for.cond68
  %block133 = load i64, ptr %block, align 8, !dbg !243, !tbaa !5
  %s.ptr134 = inttoptr i64 %block133 to ptr, !dbg !243
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 3, !dbg !243
  %clobbers = load i64, ptr %field135, align 8, !dbg !243
  %call136 = call i64 @List.len(i64 %clobbers), !dbg !243
  %i137 = alloca i64, align 8, !dbg !243
  store i64 0, ptr %i137, align 8, !dbg !243
  br label %for.cond138, !dbg !243

then87:                                           ; preds = %for.body69
  %block90 = load i64, ptr %block, align 8, !dbg !244, !tbaa !5
  %s.ptr91 = inttoptr i64 %block90 to ptr, !dbg !244
  %field92 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr91, i32 0, i32 2, !dbg !244
  %operands93 = load i64, ptr %field92, align 8, !dbg !244
  %call94 = call i64 @List.len(i64 %operands93), !dbg !244
  %j = alloca i64, align 8, !dbg !244
  store i64 0, ptr %j, align 8, !dbg !244
  br label %for.cond95, !dbg !244

else88:                                           ; preds = %for.body69
  br label %merge89, !dbg !242

merge89:                                          ; preds = %else88, %for.end98
  %ifval130 = phi i64 [ 0, %for.end98 ], [ 0, %else88 ], !dbg !242
  br label %for.inc70, !dbg !242

for.cond95:                                       ; preds = %for.inc97, %then87
  %i99 = load i64, ptr %j, align 8, !dbg !244
  %cmp100 = icmp slt i64 %i99, %call94, !dbg !244
  br i1 %cmp100, label %for.body96, label %for.end98, !dbg !244

for.body96:                                       ; preds = %for.cond95
  %j101 = load i64, ptr %j, align 8, !dbg !244, !tbaa !5
  %i102 = load i64, ptr %i67, align 8, !dbg !244, !tbaa !5
  %gt = icmp sgt i64 %j101, %i102, !dbg !244
  %gt.i64 = zext i1 %gt to i64, !dbg !244
  %cond103 = trunc i64 %gt.i64 to i1, !dbg !244
  br i1 %cond103, label %then104, label %else105, !dbg !244

for.inc97:                                        ; preds = %merge106
  %i.cur128 = load i64, ptr %j, align 8, !dbg !242
  %i.next129 = add i64 %i.cur128, 1, !dbg !242
  store i64 %i.next129, ptr %j, align 8, !dbg !242
  br label %for.cond95, !dbg !242

for.end98:                                        ; preds = %for.cond95
  br label %merge89, !dbg !242

then104:                                          ; preds = %for.body96
  %block107 = load i64, ptr %block, align 8, !dbg !245, !tbaa !5
  %s.ptr108 = inttoptr i64 %block107 to ptr, !dbg !245
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 2, !dbg !245
  %operands110 = load i64, ptr %field109, align 8, !dbg !245
  %j111 = load i64, ptr %j, align 8, !dbg !245, !tbaa !5
  %tget112 = call i64 @__typed_list_get_8(i64 %operands110, i64 %j111), !dbg !245
  %b = alloca i64, align 8, !dbg !245
  store i64 %tget112, ptr %b, align 8, !dbg !245
    #dbg_declare(ptr %b, !222, !DIExpression(), !246)
  %s.ptr113 = inttoptr i64 %tget79 to ptr, !dbg !245
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 2, !dbg !245
  %vela_name115 = load i64, ptr %field114, align 8, !dbg !245
  %s.ptr116 = inttoptr i64 %tget112 to ptr, !dbg !245
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 2, !dbg !245
  %vela_name118 = load i64, ptr %field117, align 8, !dbg !245
  %streq119 = call i64 @str_eq(i64 %vela_name115, i64 %vela_name118), !dbg !245
  %cond120 = trunc i64 %streq119 to i1, !dbg !245
  br i1 %cond120, label %then121, label %else122, !dbg !245

else105:                                          ; preds = %for.body96
  br label %merge106, !dbg !242

merge106:                                         ; preds = %else105, %merge123
  %ifval127 = phi i64 [ 0, %merge123 ], [ 0, %else105 ], !dbg !242
  br label %for.inc97, !dbg !242

then121:                                          ; preds = %then104
  %s.ptr124 = inttoptr i64 %tget79 to ptr, !dbg !242
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 2, !dbg !242
  %vela_name126 = load i64, ptr %field125, align 8, !dbg !242
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), i64 %vela_name126), !dbg !242
  ret i64 %concat, !dbg !242

else122:                                          ; preds = %then104
  br label %merge123, !dbg !242

merge123:                                         ; preds = %else122
  br label %merge106, !dbg !242

for.cond138:                                      ; preds = %for.inc140, %for.end71
  %i142 = load i64, ptr %i137, align 8, !dbg !243
  %cmp143 = icmp slt i64 %i142, %call136, !dbg !243
  br i1 %cmp143, label %for.body139, label %for.end141, !dbg !243

for.body139:                                      ; preds = %for.cond138
  %block144 = load i64, ptr %block, align 8, !dbg !247, !tbaa !5
  %s.ptr145 = inttoptr i64 %block144 to ptr, !dbg !247
  %field146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr145, i32 0, i32 3, !dbg !247
  %clobbers147 = load i64, ptr %field146, align 8, !dbg !247
  %i148 = load i64, ptr %i137, align 8, !dbg !247, !tbaa !5
  %tget149 = call i64 @__typed_list_get_8(i64 %clobbers147, i64 %i148), !dbg !247
  %clob = alloca i64, align 8, !dbg !247
  store i64 %tget149, ptr %clob, align 8, !dbg !247
    #dbg_declare(ptr %clob, !223, !DIExpression(), !248)
  %s.ptr150 = inttoptr i64 %tget149 to ptr, !dbg !249
  %field151 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr150, i32 0, i32 0, !dbg !249
  %kind152 = load i64, ptr %field151, align 8, !dbg !249
  %call153 = call i64 @asm_clobber_kind_id(i64 %kind152), !dbg !249
  %ckid = alloca i64, align 8, !dbg !249
  store i64 %call153, ptr %ckid, align 8, !dbg !249
    #dbg_declare(ptr %ckid, !224, !DIExpression(), !250)
  %eq154 = icmp eq i64 %call153, 0, !dbg !249
  %eq.i64155 = zext i1 %eq154 to i64, !dbg !249
  %cond156 = trunc i64 %eq.i64155 to i1, !dbg !249
  br i1 %cond156, label %then157, label %else158, !dbg !249

for.inc140:                                       ; preds = %merge159
  %i.cur199 = load i64, ptr %i137, align 8, !dbg !251
  %i.next200 = add i64 %i.cur199, 1, !dbg !251
  store i64 %i.next200, ptr %i137, align 8, !dbg !251
  br label %for.cond138, !dbg !251

for.end141:                                       ; preds = %for.cond138
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), !dbg !252

then157:                                          ; preds = %for.body139
  %block160 = load i64, ptr %block, align 8, !dbg !253, !tbaa !5
  %s.ptr161 = inttoptr i64 %block160 to ptr, !dbg !253
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr161, i32 0, i32 2, !dbg !253
  %operands163 = load i64, ptr %field162, align 8, !dbg !253
  %call164 = call i64 @List.len(i64 %operands163), !dbg !253
  %j165 = alloca i64, align 8, !dbg !253
  store i64 0, ptr %j165, align 8, !dbg !253
  br label %for.cond166, !dbg !253

else158:                                          ; preds = %for.body139
  br label %merge159, !dbg !251

merge159:                                         ; preds = %else158, %for.end169
  %ifval198 = phi i64 [ 0, %for.end169 ], [ 0, %else158 ], !dbg !251
  br label %for.inc140, !dbg !251

for.cond166:                                      ; preds = %for.inc168, %then157
  %i170 = load i64, ptr %j165, align 8, !dbg !253
  %cmp171 = icmp slt i64 %i170, %call164, !dbg !253
  br i1 %cmp171, label %for.body167, label %for.end169, !dbg !253

for.body167:                                      ; preds = %for.cond166
  %block172 = load i64, ptr %block, align 8, !dbg !254, !tbaa !5
  %s.ptr173 = inttoptr i64 %block172 to ptr, !dbg !254
  %field174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr173, i32 0, i32 2, !dbg !254
  %operands175 = load i64, ptr %field174, align 8, !dbg !254
  %j176 = load i64, ptr %j165, align 8, !dbg !254, !tbaa !5
  %tget177 = call i64 @__typed_list_get_8(i64 %operands175, i64 %j176), !dbg !254
  %op178 = alloca i64, align 8, !dbg !254
  store i64 %tget177, ptr %op178, align 8, !dbg !254
    #dbg_declare(ptr %op178, !225, !DIExpression(), !255)
  %s.ptr179 = inttoptr i64 %tget149 to ptr, !dbg !254
  %field180 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr179, i32 0, i32 1, !dbg !254
  %register_name = load i64, ptr %field180, align 8, !dbg !254
  %s.ptr181 = inttoptr i64 %tget177 to ptr, !dbg !254
  %field182 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr181, i32 0, i32 1, !dbg !254
  %register_class = load i64, ptr %field182, align 8, !dbg !254
  %block183 = load i64, ptr %block, align 8, !dbg !254, !tbaa !5
  %s.ptr184 = inttoptr i64 %block183 to ptr, !dbg !254
  %field185 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr184, i32 0, i32 0, !dbg !254
  %architecture186 = load i64, ptr %field185, align 8, !dbg !254
  %call187 = call i64 @regs_alias(i64 %register_name, i64 %register_class, i64 %architecture186), !dbg !254
  %cond188 = trunc i64 %call187 to i1, !dbg !254
  br i1 %cond188, label %then189, label %else190, !dbg !254

for.inc168:                                       ; preds = %merge191
  %i.cur196 = load i64, ptr %j165, align 8, !dbg !251
  %i.next197 = add i64 %i.cur196, 1, !dbg !251
  store i64 %i.next197, ptr %j165, align 8, !dbg !251
  br label %for.cond166, !dbg !251

for.end169:                                       ; preds = %for.cond166
  br label %merge159, !dbg !251

then189:                                          ; preds = %for.body167
  %s.ptr192 = inttoptr i64 %tget149 to ptr, !dbg !251
  %field193 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr192, i32 0, i32 1, !dbg !251
  %register_name194 = load i64, ptr %field193, align 8, !dbg !251
  %concat195 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), i64 %register_name194), !dbg !251
  ret i64 %concat195, !dbg !251

else190:                                          ; preds = %for.body167
  br label %merge191, !dbg !251

merge191:                                         ; preds = %else190
  br label %for.inc168, !dbg !251
}

declare i64 @List.len(i64)

declare i64 @__typed_list_get_8(i64, i64)

define i64 @validate_asm_match(i64 %0, i64 %1) !dbg !256 {
entry:
  %match_block = alloca i64, align 8, !dbg !252
  store i64 %0, ptr %match_block, align 8, !dbg !252
  %target = alloca i64, align 8, !dbg !252
  store i64 %1, ptr %target, align 8, !dbg !252
  %match_block1 = load i64, ptr %match_block, align 8, !dbg !252, !tbaa !5
  %s.ptr = inttoptr i64 %match_block1 to ptr, !dbg !252
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !252
  %has_wildcard = load i64, ptr %field, align 8, !dbg !252
  %cond = trunc i64 %has_wildcard to i1, !dbg !252
  br i1 %cond, label %then, label %else, !dbg !252

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64), !dbg !262

else:                                             ; preds = %entry
  br label %merge, !dbg !262

merge:                                            ; preds = %else
  %aid = alloca i64, align 8, !dbg !263
  store i64 0, ptr %aid, align 8, !dbg !263, !tbaa !5
    #dbg_declare(ptr %aid, !258, !DIExpression(), !264)
  br label %while.cond, !dbg !265

while.cond:                                       ; preds = %merge32, %merge
  %aid2 = load i64, ptr %aid, align 8, !dbg !265, !tbaa !5
  %lt = icmp slt i64 %aid2, 6, !dbg !265
  %lt.i64 = zext i1 %lt to i64, !dbg !265
  %cond3 = trunc i64 %lt.i64 to i1, !dbg !265
  br i1 %cond3, label %while.body, label %while.end, !dbg !265

while.body:                                       ; preds = %while.cond
  %found = alloca i64, align 8, !dbg !266
  store i64 0, ptr %found, align 8, !dbg !266, !tbaa !5
    #dbg_declare(ptr %found, !259, !DIExpression(), !267)
  %match_block4 = load i64, ptr %match_block, align 8, !dbg !268, !tbaa !5
  %s.ptr5 = inttoptr i64 %match_block4 to ptr, !dbg !268
  %field6 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !268
  %branches = load i64, ptr %field6, align 8, !dbg !268
  %call = call i64 @List.len(i64 %branches), !dbg !268
  %i = alloca i64, align 8, !dbg !268
  store i64 0, ptr %i, align 8, !dbg !268
  br label %for.cond, !dbg !268

while.end:                                        ; preds = %while.cond
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64), !dbg !269

for.cond:                                         ; preds = %for.inc, %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !268
  %cmp = icmp slt i64 %i7, %call, !dbg !268
  br i1 %cmp, label %for.body, label %for.end, !dbg !268

for.body:                                         ; preds = %for.cond
  %match_block8 = load i64, ptr %match_block, align 8, !dbg !270, !tbaa !5
  %s.ptr9 = inttoptr i64 %match_block8 to ptr, !dbg !270
  %field10 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !270
  %branches11 = load i64, ptr %field10, align 8, !dbg !270
  %i12 = load i64, ptr %i, align 8, !dbg !270, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %branches11, i64 %i12), !dbg !270
  %branch = alloca i64, align 8, !dbg !270
  store i64 %tget, ptr %branch, align 8, !dbg !270
    #dbg_declare(ptr %branch, !260, !DIExpression(), !271)
  %s.ptr13 = inttoptr i64 %tget to ptr, !dbg !272
  %field14 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr13, i32 0, i32 0, !dbg !272
  %architecture = load i64, ptr %field14, align 8, !dbg !272
  %call15 = call i64 @asm_arch_id(i64 %architecture), !dbg !272
  %bid = alloca i64, align 8, !dbg !272
  store i64 %call15, ptr %bid, align 8, !dbg !272
    #dbg_declare(ptr %bid, !261, !DIExpression(), !273)
  %aid16 = load i64, ptr %aid, align 8, !dbg !272, !tbaa !5
  %eq = icmp eq i64 %call15, %aid16, !dbg !272
  %eq.i64 = zext i1 %eq to i64, !dbg !272
  %cond17 = trunc i64 %eq.i64 to i1, !dbg !272
  br i1 %cond17, label %then18, label %else19, !dbg !272

for.inc:                                          ; preds = %merge26
  %i.cur = load i64, ptr %i, align 8, !dbg !274
  %i.next = add i64 %i.cur, 1, !dbg !274
  store i64 %i.next, ptr %i, align 8, !dbg !274
  br label %for.cond, !dbg !274

for.end:                                          ; preds = %for.cond
  %found28 = load i64, ptr %found, align 8, !dbg !274, !tbaa !5
  %not.cmp = icmp eq i64 %found28, 0, !dbg !274
  %not = zext i1 %not.cmp to i64, !dbg !274
  %cond29 = trunc i64 %not to i1, !dbg !274
  br i1 %cond29, label %then30, label %else31, !dbg !274

then18:                                           ; preds = %for.body
  store i64 1, ptr %found, align 8, !dbg !275, !tbaa !5
  br label %merge20, !dbg !275

else19:                                           ; preds = %for.body
  br label %merge20, !dbg !275

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ 1, %then18 ], [ 0, %else19 ], !dbg !275
  %eq21 = icmp eq i64 %call15, 6, !dbg !275
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !275
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !275
  br i1 %cond23, label %then24, label %else25, !dbg !275

then24:                                           ; preds = %merge20
  store i64 1, ptr %found, align 8, !dbg !274, !tbaa !5
  br label %merge26, !dbg !274

else25:                                           ; preds = %merge20
  br label %merge26, !dbg !274

merge26:                                          ; preds = %else25, %then24
  %ifval27 = phi i64 [ 1, %then24 ], [ 0, %else25 ], !dbg !274
  br label %for.inc, !dbg !274

then30:                                           ; preds = %for.end
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [54 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), !dbg !276

else31:                                           ; preds = %for.end
  br label %merge32, !dbg !276

merge32:                                          ; preds = %else31
  %aid33 = load i64, ptr %aid, align 8, !dbg !277, !tbaa !5
  %add = add i64 %aid33, 1, !dbg !277
  store i64 %add, ptr %aid, align 8, !dbg !277, !tbaa !5
  br label %while.cond, !dbg !277
}

define i64 @asm_trust_level(i64 %0, i64 %1) !dbg !278 {
entry:
  %arch = alloca i64, align 8, !dbg !269
  store i64 %0, ptr %arch, align 8, !dbg !269
  %has_raw_bytes = alloca i64, align 8, !dbg !269
  store i64 %1, ptr %has_raw_bytes, align 8, !dbg !269
  %has_raw_bytes1 = load i64, ptr %has_raw_bytes, align 8, !dbg !269, !tbaa !5
  %cond = trunc i64 %has_raw_bytes1 to i1, !dbg !269
  br i1 %cond, label %then, label %else, !dbg !269

then:                                             ; preds = %entry
  ret i64 3, !dbg !281

else:                                             ; preds = %entry
  br label %merge, !dbg !281

merge:                                            ; preds = %else
  %arch2 = load i64, ptr %arch, align 8, !dbg !282, !tbaa !5
  %call = call i64 @asm_arch_id(i64 %arch2), !dbg !282
  %aid = alloca i64, align 8, !dbg !282
  store i64 %call, ptr %aid, align 8, !dbg !282
    #dbg_declare(ptr %aid, !280, !DIExpression(), !283)
  %eq = icmp eq i64 %call, 6, !dbg !282
  %eq.i64 = zext i1 %eq to i64, !dbg !282
  %cond3 = trunc i64 %eq.i64 to i1, !dbg !282
  br i1 %cond3, label %then4, label %else5, !dbg !282

then4:                                            ; preds = %merge
  ret i64 1, !dbg !284

else5:                                            ; preds = %merge
  br label %merge6, !dbg !284

merge6:                                           ; preds = %else5
  %eq7 = icmp eq i64 %call, 5, !dbg !284
  %eq.i648 = zext i1 %eq7 to i64, !dbg !284
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !284
  br i1 %cond9, label %then10, label %else11, !dbg !284

then10:                                           ; preds = %merge6
  ret i64 1, !dbg !285

else11:                                           ; preds = %merge6
  br label %merge12, !dbg !285

merge12:                                          ; preds = %else11
  ret i64 2, !dbg !286
}

define i64 @format_llvm_constraint(i64 %0, i64 %1) !dbg !287 {
entry:
  %op = alloca i64, align 8, !dbg !286
  store i64 %0, ptr %op, align 8, !dbg !286
  %arch = alloca i64, align 8, !dbg !286
  store i64 %1, ptr %arch, align 8, !dbg !286
  %lb = alloca i64, align 8, !dbg !294
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !294
    #dbg_declare(ptr %lb, !289, !DIExpression(), !295)
  %rb = alloca i64, align 8, !dbg !296
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !296
    #dbg_declare(ptr %rb, !290, !DIExpression(), !297)
  %op1 = load i64, ptr %op, align 8, !dbg !298, !tbaa !5
  %s.ptr = inttoptr i64 %op1 to ptr, !dbg !298
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !298
  %kind = load i64, ptr %field, align 8, !dbg !298
  %call = call i64 @asm_operand_kind_id(i64 %kind), !dbg !298
  %kid = alloca i64, align 8, !dbg !298
  store i64 %call, ptr %kid, align 8, !dbg !298
    #dbg_declare(ptr %kid, !291, !DIExpression(), !299)
  %prefix = alloca i64, align 8, !dbg !300
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !300, !tbaa !5
    #dbg_declare(ptr %prefix, !292, !DIExpression(), !301)
  %eq = icmp eq i64 %call, 1, !dbg !300
  %eq.i64 = zext i1 %eq to i64, !dbg !300
  %cond = trunc i64 %eq.i64 to i1, !dbg !300
  br i1 %cond, label %then, label %else, !dbg !300

then:                                             ; preds = %entry
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !302, !tbaa !5
  br label %merge, !dbg !302

else:                                             ; preds = %entry
  br label %merge, !dbg !302

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), %then ], [ 0, %else ], !dbg !302
  %eq2 = icmp eq i64 %call, 2, !dbg !302
  %eq.i643 = zext i1 %eq2 to i64, !dbg !302
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !302
  br i1 %cond4, label %then5, label %else6, !dbg !302

then5:                                            ; preds = %merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64), ptr %prefix, align 8, !dbg !303, !tbaa !5
  br label %merge7, !dbg !303

else6:                                            ; preds = %merge
  br label %merge7, !dbg !303

merge7:                                           ; preds = %else6, %then5
  %ifval8 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64), %then5 ], [ 0, %else6 ], !dbg !303
  %op9 = load i64, ptr %op, align 8, !dbg !303, !tbaa !5
  %s.ptr10 = inttoptr i64 %op9 to ptr, !dbg !303
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !303
  %register_class = load i64, ptr %field11, align 8, !dbg !303
  %call12 = call i64 @is_specific_register(i64 %register_class), !dbg !303
  %cond13 = trunc i64 %call12 to i1, !dbg !303
  br i1 %cond13, label %then14, label %else15, !dbg !303

then14:                                           ; preds = %merge7
  %prefix17 = load i64, ptr %prefix, align 8, !dbg !304, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %prefix17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !304
  %op18 = load i64, ptr %op, align 8, !dbg !304, !tbaa !5
  %s.ptr19 = inttoptr i64 %op18 to ptr, !dbg !304
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 1, !dbg !304
  %register_class21 = load i64, ptr %field20, align 8, !dbg !304
  %concat22 = call i64 @__vela_string_concat(i64 %concat, i64 %register_class21), !dbg !304
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !304
  ret i64 %concat23, !dbg !304

else15:                                           ; preds = %merge7
  br label %merge16, !dbg !304

merge16:                                          ; preds = %else15
  %arch24 = load i64, ptr %arch, align 8, !dbg !305, !tbaa !5
  %call25 = call i64 @asm_arch_id(i64 %arch24), !dbg !305
  %aid = alloca i64, align 8, !dbg !305
  store i64 %call25, ptr %aid, align 8, !dbg !305
    #dbg_declare(ptr %aid, !293, !DIExpression(), !306)
  %op26 = load i64, ptr %op, align 8, !dbg !305, !tbaa !5
  %s.ptr27 = inttoptr i64 %op26 to ptr, !dbg !305
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 1, !dbg !305
  %register_class29 = load i64, ptr %field28, align 8, !dbg !305
  %streq = call i64 @str_eq(i64 %register_class29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !305
  %or.l = trunc i64 %streq to i1, !dbg !305
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !305

or.rhs:                                           ; preds = %merge16
  %op30 = load i64, ptr %op, align 8, !dbg !305, !tbaa !5
  %s.ptr31 = inttoptr i64 %op30 to ptr, !dbg !305
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 1, !dbg !305
  %register_class33 = load i64, ptr %field32, align 8, !dbg !305
  %streq34 = call i64 @str_eq(i64 %register_class33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !305
  br label %or.merge, !dbg !305

or.merge:                                         ; preds = %or.rhs, %merge16
  %or = phi i64 [ 1, %merge16 ], [ %streq34, %or.rhs ], !dbg !305
  %cond35 = trunc i64 %or to i1, !dbg !305
  br i1 %cond35, label %then36, label %else37, !dbg !305

then36:                                           ; preds = %or.merge
  %eq39 = icmp eq i64 %call25, 3, !dbg !305
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !305
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !305
  br i1 %cond41, label %then42, label %else43, !dbg !305

else37:                                           ; preds = %or.merge
  br label %merge38, !dbg !307

merge38:                                          ; preds = %else37
  %op65 = load i64, ptr %op, align 8, !dbg !307, !tbaa !5
  %s.ptr66 = inttoptr i64 %op65 to ptr, !dbg !307
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 1, !dbg !307
  %register_class68 = load i64, ptr %field67, align 8, !dbg !307
  %streq69 = call i64 @str_eq(i64 %register_class68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !307
  %cond70 = trunc i64 %streq69 to i1, !dbg !307
  br i1 %cond70, label %then71, label %else72, !dbg !307

then42:                                           ; preds = %then36
  %prefix45 = load i64, ptr %prefix, align 8, !dbg !308, !tbaa !5
  %concat46 = call i64 @__vela_string_concat(i64 %prefix45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !308
  ret i64 %concat46, !dbg !308

else43:                                           ; preds = %then36
  br label %merge44, !dbg !308

merge44:                                          ; preds = %else43
  %eq47 = icmp eq i64 %call25, 1, !dbg !308
  %eq.i6448 = zext i1 %eq47 to i64, !dbg !308
  %cond49 = trunc i64 %eq.i6448 to i1, !dbg !308
  br i1 %cond49, label %then50, label %else51, !dbg !308

then50:                                           ; preds = %merge44
  %prefix53 = load i64, ptr %prefix, align 8, !dbg !309, !tbaa !5
  %concat54 = call i64 @__vela_string_concat(i64 %prefix53, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !309
  ret i64 %concat54, !dbg !309

else51:                                           ; preds = %merge44
  br label %merge52, !dbg !309

merge52:                                          ; preds = %else51
  %eq55 = icmp eq i64 %call25, 0, !dbg !309
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !309
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !309
  br i1 %cond57, label %then58, label %else59, !dbg !309

then58:                                           ; preds = %merge52
  %prefix61 = load i64, ptr %prefix, align 8, !dbg !310, !tbaa !5
  %concat62 = call i64 @__vela_string_concat(i64 %prefix61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !310
  ret i64 %concat62, !dbg !310

else59:                                           ; preds = %merge52
  br label %merge60, !dbg !310

merge60:                                          ; preds = %else59
  %prefix63 = load i64, ptr %prefix, align 8, !dbg !307, !tbaa !5
  %concat64 = call i64 @__vela_string_concat(i64 %prefix63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !307
  ret i64 %concat64, !dbg !307

then71:                                           ; preds = %merge38
  %eq74 = icmp eq i64 %call25, 1, !dbg !307
  %eq.i6475 = zext i1 %eq74 to i64, !dbg !307
  %cond76 = trunc i64 %eq.i6475 to i1, !dbg !307
  br i1 %cond76, label %then77, label %else78, !dbg !307

else72:                                           ; preds = %merge38
  br label %merge73, !dbg !311

merge73:                                          ; preds = %else72
  %prefix92 = load i64, ptr %prefix, align 8, !dbg !312, !tbaa !5
  %concat93 = call i64 @__vela_string_concat(i64 %prefix92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !312
  ret i64 %concat93, !dbg !312

then77:                                           ; preds = %then71
  %prefix80 = load i64, ptr %prefix, align 8, !dbg !313, !tbaa !5
  %concat81 = call i64 @__vela_string_concat(i64 %prefix80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !313
  ret i64 %concat81, !dbg !313

else78:                                           ; preds = %then71
  br label %merge79, !dbg !313

merge79:                                          ; preds = %else78
  %eq82 = icmp eq i64 %call25, 0, !dbg !313
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !313
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !313
  br i1 %cond84, label %then85, label %else86, !dbg !313

then85:                                           ; preds = %merge79
  %prefix88 = load i64, ptr %prefix, align 8, !dbg !314, !tbaa !5
  %concat89 = call i64 @__vela_string_concat(i64 %prefix88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !314
  ret i64 %concat89, !dbg !314

else86:                                           ; preds = %merge79
  br label %merge87, !dbg !314

merge87:                                          ; preds = %else86
  %prefix90 = load i64, ptr %prefix, align 8, !dbg !311, !tbaa !5
  %concat91 = call i64 @__vela_string_concat(i64 %prefix90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !311
  ret i64 %concat91, !dbg !311
}

define i64 @format_llvm_clobber(i64 %0) !dbg !315 {
entry:
  %clob = alloca i64, align 8, !dbg !312
  store i64 %0, ptr %clob, align 8, !dbg !312
  %lb = alloca i64, align 8, !dbg !320
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !320
    #dbg_declare(ptr %lb, !317, !DIExpression(), !321)
  %rb = alloca i64, align 8, !dbg !322
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !322
    #dbg_declare(ptr %rb, !318, !DIExpression(), !323)
  %clob1 = load i64, ptr %clob, align 8, !dbg !324, !tbaa !5
  %s.ptr = inttoptr i64 %clob1 to ptr, !dbg !324
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !324
  %kind = load i64, ptr %field, align 8, !dbg !324
  %call = call i64 @asm_clobber_kind_id(i64 %kind), !dbg !324
  %ckid = alloca i64, align 8, !dbg !324
  store i64 %call, ptr %ckid, align 8, !dbg !324
    #dbg_declare(ptr %ckid, !319, !DIExpression(), !325)
  %eq = icmp eq i64 %call, 0, !dbg !324
  %eq.i64 = zext i1 %eq to i64, !dbg !324
  %cond = trunc i64 %eq.i64 to i1, !dbg !324
  br i1 %cond, label %then, label %else, !dbg !324

then:                                             ; preds = %entry
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !326
  %clob2 = load i64, ptr %clob, align 8, !dbg !326, !tbaa !5
  %s.ptr3 = inttoptr i64 %clob2 to ptr, !dbg !326
  %field4 = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !326
  %register_name = load i64, ptr %field4, align 8, !dbg !326
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 %register_name), !dbg !326
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !326
  ret i64 %concat6, !dbg !326

else:                                             ; preds = %entry
  br label %merge, !dbg !326

merge:                                            ; preds = %else
  %eq7 = icmp eq i64 %call, 1, !dbg !326
  %eq.i648 = zext i1 %eq7 to i64, !dbg !326
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !326
  br i1 %cond9, label %then10, label %else11, !dbg !326

then10:                                           ; preds = %merge
  %concat13 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !327
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !327
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !327
  ret i64 %concat15, !dbg !327

else11:                                           ; preds = %merge
  br label %merge12, !dbg !327

merge12:                                          ; preds = %else11
  %eq16 = icmp eq i64 %call, 2, !dbg !327
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !327
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !327
  br i1 %cond18, label %then19, label %else20, !dbg !327

then19:                                           ; preds = %merge12
  %concat22 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !328
  %concat23 = call i64 @__vela_string_concat(i64 %concat22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !328
  %concat24 = call i64 @__vela_string_concat(i64 %concat23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !328
  ret i64 %concat24, !dbg !328

else20:                                           ; preds = %merge12
  br label %merge21, !dbg !328

merge21:                                          ; preds = %else20
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64), !dbg !329
}

define i64 @format_llvm_asm(i64 %0) !dbg !330 {
entry:
  %block = alloca i64, align 8, !dbg !329
  store i64 %0, ptr %block, align 8, !dbg !329
  %asm_str = alloca i64, align 8, !dbg !347
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64), ptr %asm_str, align 8, !dbg !347, !tbaa !5
    #dbg_declare(ptr %asm_str, !332, !DIExpression(), !348)
  %block1 = load i64, ptr %block, align 8, !dbg !349, !tbaa !5
  %s.ptr = inttoptr i64 %block1 to ptr, !dbg !349
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !349
  %instructions = load i64, ptr %field, align 8, !dbg !349
  %call = call i64 @List.len(i64 %instructions), !dbg !349
  %i = alloca i64, align 8, !dbg !349
  store i64 0, ptr %i, align 8, !dbg !349
  br label %for.cond, !dbg !349

for.cond:                                         ; preds = %for.inc, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !349
  %cmp = icmp slt i64 %i2, %call, !dbg !349
  br i1 %cmp, label %for.body, label %for.end, !dbg !349

for.body:                                         ; preds = %for.cond
  %block3 = load i64, ptr %block, align 8, !dbg !350, !tbaa !5
  %s.ptr4 = inttoptr i64 %block3 to ptr, !dbg !350
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !350
  %instructions6 = load i64, ptr %field5, align 8, !dbg !350
  %i7 = load i64, ptr %i, align 8, !dbg !350, !tbaa !5
  %tget = call i64 @__typed_list_get_8(i64 %instructions6, i64 %i7), !dbg !350
  %instr = alloca i64, align 8, !dbg !350
  store i64 %tget, ptr %instr, align 8, !dbg !350
    #dbg_declare(ptr %instr, !333, !DIExpression(), !351)
  %i8 = load i64, ptr %i, align 8, !dbg !350, !tbaa !5
  %gt = icmp sgt i64 %i8, 0, !dbg !350
  %gt.i64 = zext i1 %gt to i64, !dbg !350
  %cond = trunc i64 %gt.i64 to i1, !dbg !350
  br i1 %cond, label %then, label %else, !dbg !350

for.inc:                                          ; preds = %merge
  %i.cur = load i64, ptr %i, align 8, !dbg !352
  %i.next = add i64 %i.cur, 1, !dbg !352
  store i64 %i.next, ptr %i, align 8, !dbg !352
  br label %for.cond, !dbg !352

for.end:                                          ; preds = %for.cond
  %constraints = alloca i64, align 8, !dbg !353
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64), ptr %constraints, align 8, !dbg !353, !tbaa !5
    #dbg_declare(ptr %constraints, !334, !DIExpression(), !354)
  %out_count = alloca i64, align 8, !dbg !355
  store i64 0, ptr %out_count, align 8, !dbg !355, !tbaa !5
    #dbg_declare(ptr %out_count, !335, !DIExpression(), !356)
  %last_width = alloca i64, align 8, !dbg !357
  store i64 0, ptr %last_width, align 8, !dbg !357, !tbaa !5
    #dbg_declare(ptr %last_width, !336, !DIExpression(), !358)
  %lb = alloca i64, align 8, !dbg !359
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !359
    #dbg_declare(ptr %lb, !337, !DIExpression(), !360)
  %rb = alloca i64, align 8, !dbg !361
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !361
    #dbg_declare(ptr %rb, !338, !DIExpression(), !362)
  %struct_parts = alloca i64, align 8, !dbg !363
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64), ptr %struct_parts, align 8, !dbg !363, !tbaa !5
    #dbg_declare(ptr %struct_parts, !339, !DIExpression(), !364)
  %block12 = load i64, ptr %block, align 8, !dbg !365, !tbaa !5
  %s.ptr13 = inttoptr i64 %block12 to ptr, !dbg !365
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 2, !dbg !365
  %operands = load i64, ptr %field14, align 8, !dbg !365
  %call15 = call i64 @List.len(i64 %operands), !dbg !365
  %i16 = alloca i64, align 8, !dbg !365
  store i64 0, ptr %i16, align 8, !dbg !365
  br label %for.cond17, !dbg !365

then:                                             ; preds = %for.body
  %asm_str9 = load i64, ptr %asm_str, align 8, !dbg !366, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %asm_str9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !366
  store i64 %concat, ptr %asm_str, align 8, !dbg !366, !tbaa !5
  br label %merge, !dbg !366

else:                                             ; preds = %for.body
  br label %merge, !dbg !366

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat, %then ], [ 0, %else ], !dbg !366
  %asm_str10 = load i64, ptr %asm_str, align 8, !dbg !352, !tbaa !5
  %concat11 = call i64 @__vela_string_concat(i64 %asm_str10, i64 %tget), !dbg !352
  store i64 %concat11, ptr %asm_str, align 8, !dbg !352, !tbaa !5
  br label %for.inc, !dbg !352

for.cond17:                                       ; preds = %for.inc19, %for.end
  %i21 = load i64, ptr %i16, align 8, !dbg !365
  %cmp22 = icmp slt i64 %i21, %call15, !dbg !365
  br i1 %cmp22, label %for.body18, label %for.end20, !dbg !365

for.body18:                                       ; preds = %for.cond17
  %block23 = load i64, ptr %block, align 8, !dbg !367, !tbaa !5
  %s.ptr24 = inttoptr i64 %block23 to ptr, !dbg !367
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !367
  %operands26 = load i64, ptr %field25, align 8, !dbg !367
  %i27 = load i64, ptr %i16, align 8, !dbg !367, !tbaa !5
  %tget28 = call i64 @__typed_list_get_8(i64 %operands26, i64 %i27), !dbg !367
  %op = alloca i64, align 8, !dbg !367
  store i64 %tget28, ptr %op, align 8, !dbg !367
    #dbg_declare(ptr %op, !340, !DIExpression(), !368)
  %i29 = load i64, ptr %i16, align 8, !dbg !367, !tbaa !5
  %gt30 = icmp sgt i64 %i29, 0, !dbg !367
  %gt.i6431 = zext i1 %gt30 to i64, !dbg !367
  %cond32 = trunc i64 %gt.i6431 to i1, !dbg !367
  br i1 %cond32, label %then33, label %else34, !dbg !367

for.inc19:                                        ; preds = %merge51
  %i.cur72 = load i64, ptr %i16, align 8, !dbg !369
  %i.next73 = add i64 %i.cur72, 1, !dbg !369
  store i64 %i.next73, ptr %i16, align 8, !dbg !369
  br label %for.cond17, !dbg !369

for.end20:                                        ; preds = %for.cond17
  %block74 = load i64, ptr %block, align 8, !dbg !370, !tbaa !5
  %s.ptr75 = inttoptr i64 %block74 to ptr, !dbg !370
  %field76 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr75, i32 0, i32 3, !dbg !370
  %clobbers = load i64, ptr %field76, align 8, !dbg !370
  %call77 = call i64 @List.len(i64 %clobbers), !dbg !370
  %i78 = alloca i64, align 8, !dbg !370
  store i64 0, ptr %i78, align 8, !dbg !370
  br label %for.cond79, !dbg !370

then33:                                           ; preds = %for.body18
  %constraints36 = load i64, ptr %constraints, align 8, !dbg !371, !tbaa !5
  %concat37 = call i64 @__vela_string_concat(i64 %constraints36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !371
  store i64 %concat37, ptr %constraints, align 8, !dbg !371, !tbaa !5
  br label %merge35, !dbg !371

else34:                                           ; preds = %for.body18
  br label %merge35, !dbg !371

merge35:                                          ; preds = %else34, %then33
  %ifval38 = phi i64 [ %concat37, %then33 ], [ 0, %else34 ], !dbg !371
  %block39 = load i64, ptr %block, align 8, !dbg !372, !tbaa !5
  %s.ptr40 = inttoptr i64 %block39 to ptr, !dbg !372
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !372
  %architecture = load i64, ptr %field41, align 8, !dbg !372
  %call42 = call i64 @format_llvm_constraint(i64 %tget28, i64 %architecture), !dbg !372
  %c = alloca i64, align 8, !dbg !372
  store i64 %call42, ptr %c, align 8, !dbg !372
    #dbg_declare(ptr %c, !341, !DIExpression(), !373)
  %constraints43 = load i64, ptr %constraints, align 8, !dbg !374, !tbaa !5
  %concat44 = call i64 @__vela_string_concat(i64 %constraints43, i64 %call42), !dbg !374
  store i64 %concat44, ptr %constraints, align 8, !dbg !374, !tbaa !5
  %s.ptr45 = inttoptr i64 %tget28 to ptr, !dbg !375
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !375
  %kind = load i64, ptr %field46, align 8, !dbg !375
  %call47 = call i64 @asm_operand_kind_id(i64 %kind), !dbg !375
  %kid = alloca i64, align 8, !dbg !375
  store i64 %call47, ptr %kid, align 8, !dbg !375
    #dbg_declare(ptr %kid, !342, !DIExpression(), !376)
  %ge = icmp sge i64 %call47, 1, !dbg !375
  %ge.i64 = zext i1 %ge to i64, !dbg !375
  %cond48 = trunc i64 %ge.i64 to i1, !dbg !375
  br i1 %cond48, label %then49, label %else50, !dbg !375

then49:                                           ; preds = %merge35
  %out_count52 = load i64, ptr %out_count, align 8, !dbg !375, !tbaa !5
  %gt53 = icmp sgt i64 %out_count52, 0, !dbg !375
  %gt.i6454 = zext i1 %gt53 to i64, !dbg !375
  %cond55 = trunc i64 %gt.i6454 to i1, !dbg !375
  br i1 %cond55, label %then56, label %else57, !dbg !375

else50:                                           ; preds = %merge35
  br label %merge51, !dbg !369

merge51:                                          ; preds = %else50, %merge58
  %ifval71 = phi i64 [ %type_width70, %merge58 ], [ 0, %else50 ], !dbg !369
  br label %for.inc19, !dbg !369

then56:                                           ; preds = %then49
  %struct_parts59 = load i64, ptr %struct_parts, align 8, !dbg !377, !tbaa !5
  %concat60 = call i64 @__vela_string_concat(i64 %struct_parts59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !377
  store i64 %concat60, ptr %struct_parts, align 8, !dbg !377, !tbaa !5
  br label %merge58, !dbg !377

else57:                                           ; preds = %then49
  br label %merge58, !dbg !377

merge58:                                          ; preds = %else57, %then56
  %ifval61 = phi i64 [ %concat60, %then56 ], [ 0, %else57 ], !dbg !377
  %struct_parts62 = load i64, ptr %struct_parts, align 8, !dbg !378, !tbaa !5
  %concat63 = call i64 @__vela_string_concat(i64 %struct_parts62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !378
  %s.ptr64 = inttoptr i64 %tget28 to ptr, !dbg !378
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 3, !dbg !378
  %type_width = load i64, ptr %field65, align 8, !dbg !378
  %istr = call i64 @__vela_i64_to_string(i64 %type_width), !dbg !378
  %concat66 = call i64 @__vela_string_concat(i64 %concat63, i64 %istr), !dbg !378
  store i64 %concat66, ptr %struct_parts, align 8, !dbg !378, !tbaa !5
  %out_count67 = load i64, ptr %out_count, align 8, !dbg !379, !tbaa !5
  %add = add i64 %out_count67, 1, !dbg !379
  store i64 %add, ptr %out_count, align 8, !dbg !379, !tbaa !5
  %s.ptr68 = inttoptr i64 %tget28 to ptr, !dbg !369
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 3, !dbg !369
  %type_width70 = load i64, ptr %field69, align 8, !dbg !369
  store i64 %type_width70, ptr %last_width, align 8, !dbg !369, !tbaa !5
  br label %merge51, !dbg !369

for.cond79:                                       ; preds = %for.inc81, %for.end20
  %i83 = load i64, ptr %i78, align 8, !dbg !370
  %cmp84 = icmp slt i64 %i83, %call77, !dbg !370
  br i1 %cmp84, label %for.body80, label %for.end82, !dbg !370

for.body80:                                       ; preds = %for.cond79
  %block85 = load i64, ptr %block, align 8, !dbg !380, !tbaa !5
  %s.ptr86 = inttoptr i64 %block85 to ptr, !dbg !380
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 3, !dbg !380
  %clobbers88 = load i64, ptr %field87, align 8, !dbg !380
  %i89 = load i64, ptr %i78, align 8, !dbg !380, !tbaa !5
  %tget90 = call i64 @__typed_list_get_8(i64 %clobbers88, i64 %i89), !dbg !380
  %clob = alloca i64, align 8, !dbg !380
  store i64 %tget90, ptr %clob, align 8, !dbg !380
    #dbg_declare(ptr %clob, !343, !DIExpression(), !381)
  %constraints91 = load i64, ptr %constraints, align 8, !dbg !380, !tbaa !5
  %streq = call i64 @str_eq(i64 %constraints91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !380
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !380
  %strne = zext i1 %strne.cmp to i64, !dbg !380
  %cond92 = trunc i64 %strne to i1, !dbg !380
  br i1 %cond92, label %then93, label %else94, !dbg !380

for.inc81:                                        ; preds = %merge95
  %i.cur102 = load i64, ptr %i78, align 8, !dbg !382
  %i.next103 = add i64 %i.cur102, 1, !dbg !382
  store i64 %i.next103, ptr %i78, align 8, !dbg !382
  br label %for.cond79, !dbg !382

for.end82:                                        ; preds = %for.cond79
  %ret_type = alloca i64, align 8, !dbg !383
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64), ptr %ret_type, align 8, !dbg !383, !tbaa !5
    #dbg_declare(ptr %ret_type, !345, !DIExpression(), !384)
  %out_count104 = load i64, ptr %out_count, align 8, !dbg !383, !tbaa !5
  %eq = icmp eq i64 %out_count104, 1, !dbg !383
  %eq.i64 = zext i1 %eq to i64, !dbg !383
  %cond105 = trunc i64 %eq.i64 to i1, !dbg !383
  br i1 %cond105, label %then106, label %else107, !dbg !383

then93:                                           ; preds = %for.body80
  %constraints96 = load i64, ptr %constraints, align 8, !dbg !385, !tbaa !5
  %concat97 = call i64 @__vela_string_concat(i64 %constraints96, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !385
  store i64 %concat97, ptr %constraints, align 8, !dbg !385, !tbaa !5
  br label %merge95, !dbg !385

else94:                                           ; preds = %for.body80
  br label %merge95, !dbg !385

merge95:                                          ; preds = %else94, %then93
  %ifval98 = phi i64 [ %concat97, %then93 ], [ 0, %else94 ], !dbg !385
  %call99 = call i64 @format_llvm_clobber(i64 %tget90), !dbg !386
  %cc = alloca i64, align 8, !dbg !386
  store i64 %call99, ptr %cc, align 8, !dbg !386
    #dbg_declare(ptr %cc, !344, !DIExpression(), !387)
  %constraints100 = load i64, ptr %constraints, align 8, !dbg !382, !tbaa !5
  %concat101 = call i64 @__vela_string_concat(i64 %constraints100, i64 %call99), !dbg !382
  store i64 %concat101, ptr %constraints, align 8, !dbg !382, !tbaa !5
  br label %for.inc81, !dbg !382

then106:                                          ; preds = %for.end82
  %last_width109 = load i64, ptr %last_width, align 8, !dbg !388, !tbaa !5
  %istr110 = call i64 @__vela_i64_to_string(i64 %last_width109), !dbg !388
  %concat111 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64), i64 %istr110), !dbg !388
  store i64 %concat111, ptr %ret_type, align 8, !dbg !388, !tbaa !5
  br label %merge108, !dbg !388

else107:                                          ; preds = %for.end82
  br label %merge108, !dbg !388

merge108:                                         ; preds = %else107, %then106
  %ifval112 = phi i64 [ %concat111, %then106 ], [ 0, %else107 ], !dbg !388
  %out_count113 = load i64, ptr %out_count, align 8, !dbg !388, !tbaa !5
  %gt114 = icmp sgt i64 %out_count113, 1, !dbg !388
  %gt.i64115 = zext i1 %gt114 to i64, !dbg !388
  %cond116 = trunc i64 %gt.i64115 to i1, !dbg !388
  br i1 %cond116, label %then117, label %else118, !dbg !388

then117:                                          ; preds = %merge108
  %struct_parts120 = load i64, ptr %struct_parts, align 8, !dbg !389, !tbaa !5
  %concat121 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64), i64 %struct_parts120), !dbg !389
  %concat122 = call i64 @__vela_string_concat(i64 %concat121, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !389
  store i64 %concat122, ptr %ret_type, align 8, !dbg !389, !tbaa !5
  br label %merge119, !dbg !389

else118:                                          ; preds = %merge108
  br label %merge119, !dbg !389

merge119:                                         ; preds = %else118, %then117
  %ifval123 = phi i64 [ %concat122, %then117 ], [ 0, %else118 ], !dbg !389
  %result = alloca i64, align 8, !dbg !390
  %ret_type124 = load i64, ptr %ret_type, align 8, !dbg !390, !tbaa !5
  %concat125 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64), i64 %ret_type124), !dbg !390
  %concat126 = call i64 @__vela_string_concat(i64 %concat125, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64)), !dbg !390
  store i64 %concat126, ptr %result, align 8, !dbg !390, !tbaa !5
    #dbg_declare(ptr %result, !346, !DIExpression(), !391)
  %block127 = load i64, ptr %block, align 8, !dbg !390, !tbaa !5
  %s.ptr128 = inttoptr i64 %block127 to ptr, !dbg !390
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 4, !dbg !390
  %is_volatile = load i64, ptr %field129, align 8, !dbg !390
  %cond130 = trunc i64 %is_volatile to i1, !dbg !390
  br i1 %cond130, label %then131, label %else132, !dbg !390

then131:                                          ; preds = %merge119
  %result134 = load i64, ptr %result, align 8, !dbg !392, !tbaa !5
  %concat135 = call i64 @__vela_string_concat(i64 %result134, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !392
  store i64 %concat135, ptr %result, align 8, !dbg !392, !tbaa !5
  br label %merge133, !dbg !392

else132:                                          ; preds = %merge119
  br label %merge133, !dbg !392

merge133:                                         ; preds = %else132, %then131
  %ifval136 = phi i64 [ %concat135, %then131 ], [ 0, %else132 ], !dbg !392
  %result137 = load i64, ptr %result, align 8, !dbg !393, !tbaa !5
  %concat138 = call i64 @__vela_string_concat(i64 %result137, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64)), !dbg !393
  %asm_str139 = load i64, ptr %asm_str, align 8, !dbg !393, !tbaa !5
  %concat140 = call i64 @__vela_string_concat(i64 %concat138, i64 %asm_str139), !dbg !393
  %concat141 = call i64 @__vela_string_concat(i64 %concat140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64)), !dbg !393
  %constraints142 = load i64, ptr %constraints, align 8, !dbg !393, !tbaa !5
  %concat143 = call i64 @__vela_string_concat(i64 %concat141, i64 %constraints142), !dbg !393
  %concat144 = call i64 @__vela_string_concat(i64 %concat143, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64)), !dbg !393
  store i64 %concat144, ptr %result, align 8, !dbg !393, !tbaa !5
  %result145 = load i64, ptr %result, align 8, !dbg !394, !tbaa !5
  ret i64 %result145, !dbg !394
}

declare i64 @__vela_i64_to_string(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/inline_asm.vl", directory: ".")
!2 = distinct !DISubprogram(name: "asm_arch_id", linkageName: "asm_arch_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 63, column: 37, scope: !2)
!10 = !DILocation(line: 65, column: 5, scope: !2)
!11 = !DILocation(line: 57, column: 40, scope: !2)
!12 = !DILocation(line: 58, column: 41, scope: !2)
!13 = !DILocation(line: 59, column: 39, scope: !2)
!14 = !DILocation(line: 60, column: 39, scope: !2)
!15 = !DILocation(line: 61, column: 37, scope: !2)
!16 = !DILocation(line: 62, column: 38, scope: !2)
!17 = distinct !DISubprogram(name: "asm_operand_kind_id", linkageName: "asm_operand_kind_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 71, column: 44, scope: !17)
!19 = !DILocation(line: 73, column: 5, scope: !17)
!20 = !DILocation(line: 69, column: 38, scope: !17)
!21 = !DILocation(line: 70, column: 39, scope: !17)
!22 = distinct !DISubprogram(name: "asm_clobber_kind_id", linkageName: "asm_clobber_kind_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 79, column: 42, scope: !22)
!24 = !DILocation(line: 81, column: 5, scope: !22)
!25 = !DILocation(line: 77, column: 40, scope: !22)
!26 = !DILocation(line: 78, column: 43, scope: !22)
!27 = distinct !DISubprogram(name: "asm_arch_name", linkageName: "asm_arch_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !28)
!28 = !{!29}
!29 = !DILocalVariable(name: "aid", scope: !27, file: !1, line: 84, type: !30)
!30 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!31 = !DILocation(line: 84, column: 5, scope: !27)
!32 = !DILocation(line: 84, scope: !27)
!33 = !DILocation(line: 85, column: 19, scope: !27)
!34 = !DILocation(line: 86, column: 19, scope: !27)
!35 = !DILocation(line: 87, column: 19, scope: !27)
!36 = !DILocation(line: 88, column: 19, scope: !27)
!37 = !DILocation(line: 89, column: 19, scope: !27)
!38 = !DILocation(line: 90, column: 19, scope: !27)
!39 = !DILocation(line: 91, column: 19, scope: !27)
!40 = !DILocation(line: 92, column: 5, scope: !27)
!41 = distinct !DISubprogram(name: "asm_operand_kind_name", linkageName: "asm_operand_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43}
!43 = !DILocalVariable(name: "kid", scope: !41, file: !1, line: 95, type: !30)
!44 = !DILocation(line: 95, column: 5, scope: !41)
!45 = !DILocation(line: 95, scope: !41)
!46 = !DILocation(line: 96, column: 19, scope: !41)
!47 = !DILocation(line: 97, column: 19, scope: !41)
!48 = !DILocation(line: 98, column: 19, scope: !41)
!49 = !DILocation(line: 99, column: 5, scope: !41)
!50 = distinct !DISubprogram(name: "asm_clobber_kind_name", linkageName: "asm_clobber_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52}
!52 = !DILocalVariable(name: "kid", scope: !50, file: !1, line: 102, type: !30)
!53 = !DILocation(line: 102, column: 5, scope: !50)
!54 = !DILocation(line: 102, scope: !50)
!55 = !DILocation(line: 103, column: 19, scope: !50)
!56 = !DILocation(line: 104, column: 19, scope: !50)
!57 = !DILocation(line: 105, column: 19, scope: !50)
!58 = !DILocation(line: 106, column: 5, scope: !50)
!59 = distinct !DISubprogram(name: "new_asm_operand", linkageName: "new_asm_operand", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!60 = !DILocation(line: 110, column: 5, scope: !59)
!61 = distinct !DISubprogram(name: "new_asm_clobber", linkageName: "new_asm_clobber", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 118, column: 5, scope: !61)
!63 = distinct !DISubprogram(name: "new_asm_block", linkageName: "new_asm_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!64 = !DILocation(line: 124, column: 5, scope: !63)
!65 = distinct !DISubprogram(name: "new_asm_match_branch", linkageName: "new_asm_match_branch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 134, column: 5, scope: !65)
!67 = distinct !DISubprogram(name: "new_asm_match_block", linkageName: "new_asm_match_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!68 = !DILocation(line: 140, column: 5, scope: !67)
!69 = distinct !DISubprogram(name: "suffix_num", linkageName: "suffix_num", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !70)
!70 = !{!71, !72, !73}
!71 = !DILocalVariable(name: "n", scope: !69, file: !1, line: 147, type: !30)
!72 = !DILocalVariable(name: "i", scope: !69, file: !1, line: 148, type: !30)
!73 = !DILocalVariable(name: "b", scope: !69, file: !1, line: 150, type: !30)
!74 = !DILocation(line: 146, column: 26, scope: !69)
!75 = !DILocation(line: 147, column: 5, scope: !69)
!76 = !DILocation(line: 147, scope: !69)
!77 = !DILocation(line: 148, column: 5, scope: !69)
!78 = !DILocation(line: 148, scope: !69)
!79 = !DILocation(line: 149, column: 5, scope: !69)
!80 = !DILocation(line: 150, column: 9, scope: !69)
!81 = !DILocation(line: 150, scope: !69)
!82 = !DILocation(line: 155, column: 5, scope: !69)
!83 = !DILocation(line: 151, column: 31, scope: !69)
!84 = !DILocation(line: 152, column: 11, scope: !69)
!85 = !DILocation(line: 153, column: 11, scope: !69)
!86 = distinct !DISubprogram(name: "in_reg_range", linkageName: "in_reg_range", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !87)
!87 = !{!88}
!88 = !DILocalVariable(name: "n", scope: !86, file: !1, line: 159, type: !30)
!89 = !DILocation(line: 158, column: 32, scope: !86)
!90 = !DILocation(line: 159, column: 5, scope: !86)
!91 = !DILocation(line: 159, scope: !86)
!92 = !DILocation(line: 160, column: 17, scope: !86)
!93 = !DILocation(line: 161, column: 17, scope: !86)
!94 = !DILocation(line: 162, column: 5, scope: !86)
!95 = distinct !DISubprogram(name: "is_generic_class", linkageName: "is_generic_class", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!96 = !DILocation(line: 165, column: 39, scope: !95)
!97 = !DILocation(line: 166, column: 40, scope: !95)
!98 = !DILocation(line: 167, column: 24, scope: !95)
!99 = !DILocation(line: 168, column: 55, scope: !95)
!100 = !DILocation(line: 169, column: 52, scope: !95)
!101 = !DILocation(line: 170, column: 5, scope: !95)
!102 = distinct !DISubprogram(name: "is_specific_register", linkageName: "is_specific_register", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!103 = !DILocation(line: 173, column: 32, scope: !102)
!104 = !DILocation(line: 174, column: 25, scope: !102)
!105 = !DILocation(line: 175, column: 5, scope: !102)
!106 = distinct !DISubprogram(name: "is_valid_reg_for_arch", linkageName: "is_valid_reg_for_arch", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108}
!108 = !DILocalVariable(name: "aid", scope: !106, file: !1, line: 178, type: !30)
!109 = !DILocation(line: 178, column: 5, scope: !106)
!110 = !DILocation(line: 178, scope: !106)
!111 = !DILocation(line: 179, column: 19, scope: !106)
!112 = !DILocation(line: 180, column: 32, scope: !106)
!113 = !DILocation(line: 190, column: 9, scope: !106)
!114 = !DILocation(line: 184, column: 32, scope: !106)
!115 = !DILocation(line: 183, column: 32, scope: !106)
!116 = !DILocation(line: 186, column: 30, scope: !106)
!117 = !DILocation(line: 187, column: 44, scope: !106)
!118 = !DILocation(line: 188, column: 46, scope: !106)
!119 = !DILocation(line: 189, column: 46, scope: !106)
!120 = !DILocation(line: 200, column: 9, scope: !106)
!121 = !DILocation(line: 193, column: 44, scope: !106)
!122 = !DILocation(line: 194, column: 44, scope: !106)
!123 = !DILocation(line: 195, column: 44, scope: !106)
!124 = !DILocation(line: 196, column: 44, scope: !106)
!125 = !DILocation(line: 197, column: 44, scope: !106)
!126 = !DILocation(line: 198, column: 41, scope: !106)
!127 = !DILocation(line: 199, column: 43, scope: !106)
!128 = !DILocation(line: 204, column: 9, scope: !106)
!129 = !DILocation(line: 203, column: 44, scope: !106)
!130 = !DILocation(line: 215, column: 9, scope: !106)
!131 = !DILocation(line: 207, column: 43, scope: !106)
!132 = !DILocation(line: 208, column: 43, scope: !106)
!133 = !DILocation(line: 209, column: 44, scope: !106)
!134 = !DILocation(line: 210, column: 44, scope: !106)
!135 = !DILocation(line: 211, column: 45, scope: !106)
!136 = !DILocation(line: 212, column: 45, scope: !106)
!137 = !DILocation(line: 213, column: 41, scope: !106)
!138 = !DILocation(line: 214, column: 41, scope: !106)
!139 = !DILocation(line: 223, column: 9, scope: !106)
!140 = !DILocation(line: 218, column: 44, scope: !106)
!141 = !DILocation(line: 219, column: 41, scope: !106)
!142 = !DILocation(line: 220, column: 41, scope: !106)
!143 = !DILocation(line: 221, column: 41, scope: !106)
!144 = !DILocation(line: 222, column: 43, scope: !106)
!145 = !DILocation(line: 227, column: 9, scope: !106)
!146 = !DILocation(line: 229, column: 5, scope: !106)
!147 = !DILocation(line: 226, column: 29, scope: !106)
!148 = distinct !DISubprogram(name: "max_reg_width", linkageName: "max_reg_width", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !149)
!149 = !{!150}
!150 = !DILocalVariable(name: "aid", scope: !148, file: !1, line: 232, type: !30)
!151 = !DILocation(line: 232, column: 5, scope: !148)
!152 = !DILocation(line: 232, scope: !148)
!153 = !DILocation(line: 239, column: 9, scope: !148)
!154 = !DILocation(line: 234, column: 27, scope: !148)
!155 = !DILocation(line: 235, column: 27, scope: !148)
!156 = !DILocation(line: 236, column: 27, scope: !148)
!157 = !DILocation(line: 237, column: 27, scope: !148)
!158 = !DILocation(line: 238, column: 28, scope: !148)
!159 = !DILocation(line: 245, column: 9, scope: !148)
!160 = !DILocation(line: 242, column: 26, scope: !148)
!161 = !DILocation(line: 243, column: 26, scope: !148)
!162 = !DILocation(line: 244, column: 26, scope: !148)
!163 = !DILocation(line: 247, column: 19, scope: !148)
!164 = !DILocation(line: 248, column: 19, scope: !148)
!165 = !DILocation(line: 249, column: 19, scope: !148)
!166 = !DILocation(line: 250, column: 19, scope: !148)
!167 = !DILocation(line: 251, column: 5, scope: !148)
!168 = distinct !DISubprogram(name: "validate_asm_operand", linkageName: "validate_asm_operand", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !169)
!169 = !{!170, !171}
!170 = !DILocalVariable(name: "aname", scope: !168, file: !1, line: 261, type: !30)
!171 = !DILocalVariable(name: "max_w", scope: !168, file: !1, line: 264, type: !30)
!172 = !DILocation(line: 255, column: 9, scope: !168)
!173 = !DILocation(line: 258, column: 9, scope: !168)
!174 = !DILocation(line: 261, column: 9, scope: !168)
!175 = !DILocation(line: 261, scope: !168)
!176 = !DILocation(line: 262, column: 9, scope: !168)
!177 = !DILocation(line: 264, column: 5, scope: !168)
!178 = !DILocation(line: 264, scope: !168)
!179 = !DILocation(line: 266, column: 9, scope: !168)
!180 = !DILocation(line: 268, column: 5, scope: !168)
!181 = distinct !DISubprogram(name: "strip_x86_prefix", linkageName: "strip_x86_prefix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !182)
!182 = !{!183}
!183 = !DILocalVariable(name: "b", scope: !181, file: !1, line: 272, type: !30)
!184 = !DILocation(line: 271, column: 24, scope: !181)
!185 = !DILocation(line: 272, column: 5, scope: !181)
!186 = !DILocation(line: 272, scope: !181)
!187 = !DILocation(line: 273, column: 31, scope: !181)
!188 = !DILocation(line: 274, column: 5, scope: !181)
!189 = distinct !DISubprogram(name: "strip_aarch64_prefix", linkageName: "strip_aarch64_prefix", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !190)
!190 = !{!191}
!191 = !DILocalVariable(name: "b", scope: !189, file: !1, line: 278, type: !30)
!192 = !DILocation(line: 277, column: 24, scope: !189)
!193 = !DILocation(line: 278, column: 5, scope: !189)
!194 = !DILocation(line: 278, scope: !189)
!195 = !DILocation(line: 280, column: 9, scope: !189)
!196 = !DILocation(line: 282, column: 5, scope: !189)
!197 = distinct !DISubprogram(name: "avr_canon", linkageName: "avr_canon", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!198 = !DILocation(line: 285, column: 22, scope: !197)
!199 = !DILocation(line: 286, column: 22, scope: !197)
!200 = !DILocation(line: 287, column: 22, scope: !197)
!201 = !DILocation(line: 288, column: 22, scope: !197)
!202 = !DILocation(line: 289, column: 22, scope: !197)
!203 = !DILocation(line: 290, column: 22, scope: !197)
!204 = !DILocation(line: 291, column: 5, scope: !197)
!205 = distinct !DISubprogram(name: "regs_alias", linkageName: "regs_alias", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !206)
!206 = !{!207}
!207 = !DILocalVariable(name: "aid", scope: !205, file: !1, line: 295, type: !30)
!208 = !DILocation(line: 294, column: 17, scope: !205)
!209 = !DILocation(line: 295, column: 5, scope: !205)
!210 = !DILocation(line: 295, scope: !205)
!211 = !DILocation(line: 296, column: 19, scope: !205)
!212 = !DILocation(line: 297, column: 19, scope: !205)
!213 = !DILocation(line: 298, column: 19, scope: !205)
!214 = !DILocation(line: 299, column: 5, scope: !205)
!215 = distinct !DISubprogram(name: "validate_asm_block", linkageName: "validate_asm_block", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !216)
!216 = !{!217, !218, !219, !220, !221, !222, !223, !224, !225}
!217 = !DILocalVariable(name: "op", scope: !215, file: !1, line: 303, type: !30)
!218 = !DILocalVariable(name: "err", scope: !215, file: !1, line: 304, type: !30)
!219 = !DILocalVariable(name: "op", scope: !215, file: !1, line: 308, type: !30)
!220 = !DILocalVariable(name: "kid", scope: !215, file: !1, line: 309, type: !30)
!221 = !DILocalVariable(name: "a", scope: !215, file: !1, line: 322, type: !30)
!222 = !DILocalVariable(name: "b", scope: !215, file: !1, line: 326, type: !30)
!223 = !DILocalVariable(name: "clob", scope: !215, file: !1, line: 335, type: !30)
!224 = !DILocalVariable(name: "ckid", scope: !215, file: !1, line: 336, type: !30)
!225 = !DILocalVariable(name: "op", scope: !215, file: !1, line: 339, type: !30)
!226 = !DILocation(line: 302, column: 5, scope: !215)
!227 = !DILocation(line: 303, column: 9, scope: !215)
!228 = !DILocation(line: 303, scope: !215)
!229 = !DILocation(line: 304, column: 9, scope: !215)
!230 = !DILocation(line: 304, scope: !215)
!231 = !DILocation(line: 305, column: 24, scope: !215)
!232 = !DILocation(line: 307, column: 5, scope: !215)
!233 = !DILocation(line: 308, column: 9, scope: !215)
!234 = !DILocation(line: 308, scope: !215)
!235 = !DILocation(line: 309, column: 9, scope: !215)
!236 = !DILocation(line: 309, scope: !215)
!237 = !DILocation(line: 317, column: 17, scope: !215)
!238 = !DILocation(line: 321, column: 5, scope: !215)
!239 = !DILocation(line: 312, column: 17, scope: !215)
!240 = !DILocation(line: 322, column: 9, scope: !215)
!241 = !DILocation(line: 322, scope: !215)
!242 = !DILocation(line: 328, column: 25, scope: !215)
!243 = !DILocation(line: 334, column: 5, scope: !215)
!244 = !DILocation(line: 324, column: 13, scope: !215)
!245 = !DILocation(line: 326, column: 21, scope: !215)
!246 = !DILocation(line: 326, scope: !215)
!247 = !DILocation(line: 335, column: 9, scope: !215)
!248 = !DILocation(line: 335, scope: !215)
!249 = !DILocation(line: 336, column: 9, scope: !215)
!250 = !DILocation(line: 336, scope: !215)
!251 = !DILocation(line: 341, column: 21, scope: !215)
!252 = !DILocation(line: 346, column: 5, scope: !215)
!253 = !DILocation(line: 338, column: 13, scope: !215)
!254 = !DILocation(line: 339, column: 17, scope: !215)
!255 = !DILocation(line: 339, scope: !215)
!256 = distinct !DISubprogram(name: "validate_asm_match", linkageName: "validate_asm_match", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !257)
!257 = !{!258, !259, !260, !261}
!258 = !DILocalVariable(name: "aid", scope: !256, file: !1, line: 351, type: !30)
!259 = !DILocalVariable(name: "found", scope: !256, file: !1, line: 353, type: !30)
!260 = !DILocalVariable(name: "branch", scope: !256, file: !1, line: 355, type: !30)
!261 = !DILocalVariable(name: "bid", scope: !256, file: !1, line: 356, type: !30)
!262 = !DILocation(line: 350, column: 35, scope: !256)
!263 = !DILocation(line: 351, column: 5, scope: !256)
!264 = !DILocation(line: 351, scope: !256)
!265 = !DILocation(line: 352, column: 5, scope: !256)
!266 = !DILocation(line: 353, column: 9, scope: !256)
!267 = !DILocation(line: 353, scope: !256)
!268 = !DILocation(line: 354, column: 9, scope: !256)
!269 = !DILocation(line: 365, column: 5, scope: !256)
!270 = !DILocation(line: 355, column: 13, scope: !256)
!271 = !DILocation(line: 355, scope: !256)
!272 = !DILocation(line: 356, column: 13, scope: !256)
!273 = !DILocation(line: 356, scope: !256)
!274 = !DILocation(line: 358, column: 33, scope: !256)
!275 = !DILocation(line: 357, column: 35, scope: !256)
!276 = !DILocation(line: 361, column: 13, scope: !256)
!277 = !DILocation(line: 363, column: 13, scope: !256)
!278 = distinct !DISubprogram(name: "asm_trust_level", linkageName: "asm_trust_level", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !279)
!279 = !{!280}
!280 = !DILocalVariable(name: "aid", scope: !278, file: !1, line: 369, type: !30)
!281 = !DILocation(line: 368, column: 24, scope: !278)
!282 = !DILocation(line: 369, column: 5, scope: !278)
!283 = !DILocation(line: 369, scope: !278)
!284 = !DILocation(line: 370, column: 19, scope: !278)
!285 = !DILocation(line: 371, column: 19, scope: !278)
!286 = !DILocation(line: 372, column: 5, scope: !278)
!287 = distinct !DISubprogram(name: "format_llvm_constraint", linkageName: "format_llvm_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !288)
!288 = !{!289, !290, !291, !292, !293}
!289 = !DILocalVariable(name: "lb", scope: !287, file: !1, line: 375, type: !30)
!290 = !DILocalVariable(name: "rb", scope: !287, file: !1, line: 376, type: !30)
!291 = !DILocalVariable(name: "kid", scope: !287, file: !1, line: 377, type: !30)
!292 = !DILocalVariable(name: "prefix", scope: !287, file: !1, line: 378, type: !30)
!293 = !DILocalVariable(name: "aid", scope: !287, file: !1, line: 384, type: !30)
!294 = !DILocation(line: 375, column: 5, scope: !287)
!295 = !DILocation(line: 375, scope: !287)
!296 = !DILocation(line: 376, column: 5, scope: !287)
!297 = !DILocation(line: 376, scope: !287)
!298 = !DILocation(line: 377, column: 5, scope: !287)
!299 = !DILocation(line: 377, scope: !287)
!300 = !DILocation(line: 378, column: 5, scope: !287)
!301 = !DILocation(line: 378, scope: !287)
!302 = !DILocation(line: 379, column: 26, scope: !287)
!303 = !DILocation(line: 380, column: 26, scope: !287)
!304 = !DILocation(line: 382, column: 9, scope: !287)
!305 = !DILocation(line: 384, column: 5, scope: !287)
!306 = !DILocation(line: 384, scope: !287)
!307 = !DILocation(line: 389, column: 9, scope: !287)
!308 = !DILocation(line: 386, column: 23, scope: !287)
!309 = !DILocation(line: 387, column: 23, scope: !287)
!310 = !DILocation(line: 388, column: 23, scope: !287)
!311 = !DILocation(line: 394, column: 9, scope: !287)
!312 = !DILocation(line: 396, column: 5, scope: !287)
!313 = !DILocation(line: 392, column: 23, scope: !287)
!314 = !DILocation(line: 393, column: 23, scope: !287)
!315 = distinct !DISubprogram(name: "format_llvm_clobber", linkageName: "format_llvm_clobber", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !316)
!316 = !{!317, !318, !319}
!317 = !DILocalVariable(name: "lb", scope: !315, file: !1, line: 399, type: !30)
!318 = !DILocalVariable(name: "rb", scope: !315, file: !1, line: 400, type: !30)
!319 = !DILocalVariable(name: "ckid", scope: !315, file: !1, line: 401, type: !30)
!320 = !DILocation(line: 399, column: 5, scope: !315)
!321 = !DILocation(line: 399, scope: !315)
!322 = !DILocation(line: 400, column: 5, scope: !315)
!323 = !DILocation(line: 400, scope: !315)
!324 = !DILocation(line: 401, column: 5, scope: !315)
!325 = !DILocation(line: 401, scope: !315)
!326 = !DILocation(line: 402, column: 20, scope: !315)
!327 = !DILocation(line: 403, column: 20, scope: !315)
!328 = !DILocation(line: 404, column: 20, scope: !315)
!329 = !DILocation(line: 405, column: 5, scope: !315)
!330 = distinct !DISubprogram(name: "format_llvm_asm", linkageName: "format_llvm_asm", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !331)
!331 = !{!332, !333, !334, !335, !336, !337, !338, !339, !340, !341, !342, !343, !344, !345, !346}
!332 = !DILocalVariable(name: "asm_str", scope: !330, file: !1, line: 408, type: !30)
!333 = !DILocalVariable(name: "instr", scope: !330, file: !1, line: 410, type: !30)
!334 = !DILocalVariable(name: "constraints", scope: !330, file: !1, line: 414, type: !30)
!335 = !DILocalVariable(name: "out_count", scope: !330, file: !1, line: 415, type: !30)
!336 = !DILocalVariable(name: "last_width", scope: !330, file: !1, line: 416, type: !30)
!337 = !DILocalVariable(name: "lb", scope: !330, file: !1, line: 417, type: !30)
!338 = !DILocalVariable(name: "rb", scope: !330, file: !1, line: 418, type: !30)
!339 = !DILocalVariable(name: "struct_parts", scope: !330, file: !1, line: 419, type: !30)
!340 = !DILocalVariable(name: "op", scope: !330, file: !1, line: 421, type: !30)
!341 = !DILocalVariable(name: "c", scope: !330, file: !1, line: 423, type: !30)
!342 = !DILocalVariable(name: "kid", scope: !330, file: !1, line: 425, type: !30)
!343 = !DILocalVariable(name: "clob", scope: !330, file: !1, line: 434, type: !30)
!344 = !DILocalVariable(name: "cc", scope: !330, file: !1, line: 436, type: !30)
!345 = !DILocalVariable(name: "ret_type", scope: !330, file: !1, line: 439, type: !30)
!346 = !DILocalVariable(name: "result", scope: !330, file: !1, line: 442, type: !30)
!347 = !DILocation(line: 408, column: 5, scope: !330)
!348 = !DILocation(line: 408, scope: !330)
!349 = !DILocation(line: 409, column: 5, scope: !330)
!350 = !DILocation(line: 410, column: 9, scope: !330)
!351 = !DILocation(line: 410, scope: !330)
!352 = !DILocation(line: 412, column: 17, scope: !330)
!353 = !DILocation(line: 414, column: 5, scope: !330)
!354 = !DILocation(line: 414, scope: !330)
!355 = !DILocation(line: 415, column: 5, scope: !330)
!356 = !DILocation(line: 415, scope: !330)
!357 = !DILocation(line: 416, column: 5, scope: !330)
!358 = !DILocation(line: 416, scope: !330)
!359 = !DILocation(line: 417, column: 5, scope: !330)
!360 = !DILocation(line: 417, scope: !330)
!361 = !DILocation(line: 418, column: 5, scope: !330)
!362 = !DILocation(line: 418, scope: !330)
!363 = !DILocation(line: 419, column: 5, scope: !330)
!364 = !DILocation(line: 419, scope: !330)
!365 = !DILocation(line: 420, column: 5, scope: !330)
!366 = !DILocation(line: 411, column: 28, scope: !330)
!367 = !DILocation(line: 421, column: 9, scope: !330)
!368 = !DILocation(line: 421, scope: !330)
!369 = !DILocation(line: 430, column: 24, scope: !330)
!370 = !DILocation(line: 433, column: 5, scope: !330)
!371 = !DILocation(line: 422, column: 32, scope: !330)
!372 = !DILocation(line: 423, column: 9, scope: !330)
!373 = !DILocation(line: 423, scope: !330)
!374 = !DILocation(line: 424, column: 21, scope: !330)
!375 = !DILocation(line: 425, column: 9, scope: !330)
!376 = !DILocation(line: 425, scope: !330)
!377 = !DILocation(line: 427, column: 45, scope: !330)
!378 = !DILocation(line: 428, column: 26, scope: !330)
!379 = !DILocation(line: 429, column: 23, scope: !330)
!380 = !DILocation(line: 434, column: 9, scope: !330)
!381 = !DILocation(line: 434, scope: !330)
!382 = !DILocation(line: 437, column: 21, scope: !330)
!383 = !DILocation(line: 439, column: 5, scope: !330)
!384 = !DILocation(line: 439, scope: !330)
!385 = !DILocation(line: 435, column: 44, scope: !330)
!386 = !DILocation(line: 436, column: 9, scope: !330)
!387 = !DILocation(line: 436, scope: !330)
!388 = !DILocation(line: 440, column: 34, scope: !330)
!389 = !DILocation(line: 441, column: 33, scope: !330)
!390 = !DILocation(line: 442, column: 5, scope: !330)
!391 = !DILocation(line: 442, scope: !330)
!392 = !DILocation(line: 443, column: 35, scope: !330)
!393 = !DILocation(line: 444, column: 12, scope: !330)
!394 = !DILocation(line: 445, column: 5, scope: !330)

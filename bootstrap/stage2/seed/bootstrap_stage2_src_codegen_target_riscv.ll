; ModuleID = 'bootstrap/stage2/src/codegen/target/riscv.vl'
source_filename = "bootstrap/stage2/src/codegen/target/riscv.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"riscv64-unknown-linux-gnu\00" }>
@.vstr.1 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"riscv64-unknown-linux-musl\00" }>
@.vstr.2 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"riscv64-unknown-elf\00" }>
@.vstr.3 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"riscv64-unknown-freebsd\00" }>
@.vstr.4 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"riscv64-linux-android\00" }>
@.vstr.5 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"riscv64-unknown-elf\00" }>
@.vstr.6 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"riscv32-unknown-linux-gnu\00" }>
@.vstr.7 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"riscv32-unknown-linux-musl\00" }>
@.vstr.8 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"riscv32-unknown-elf\00" }>
@.vstr.9 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"riscv32-unknown-freebsd\00" }>
@.vstr.10 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"riscv32-linux-android\00" }>
@.vstr.11 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"riscv32-unknown-elf\00" }>
@.vstr.12 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"RV32I\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"RV32IM\00" }>
@.vstr.14 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"RV32IMC\00" }>
@.vstr.15 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"RV32IMFC\00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"RV64I\00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"RV64IM\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"RV64IMAC\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"RV64GC\00" }>
@.vstr.20 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.21 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"linux-gnu\00" }>
@.vstr.22 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"linux-musl\00" }>
@.vstr.23 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"bare-metal-none\00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"freebsd\00" }>
@.vstr.25 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"android\00" }>
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.27 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"ilp32\00" }>
@.vstr.28 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"lp64\00" }>
@.vstr.29 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"ilp32f\00" }>
@.vstr.30 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"lp64d\00" }>
@.vstr.31 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.32 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"e-m:e-p:64:64-i64:64-i128:128-n32:64-S128\00" }>
@.vstr.33 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.34 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"e-m:e-p:32:32-i64:64-n32-S128\00" }>
@.vstr.35 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"x0\00" }>
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"zero\00" }>
@.vstr.37 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"x1\00" }>
@.vstr.38 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ra\00" }>
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"x2\00" }>
@.vstr.40 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"sp\00" }>
@.vstr.41 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"x3\00" }>
@.vstr.42 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"gp\00" }>
@.vstr.43 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"x4\00" }>
@.vstr.44 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"tp\00" }>
@.vstr.45 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"x5\00" }>
@.vstr.46 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"t0\00" }>
@.vstr.47 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"x6\00" }>
@.vstr.48 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"t1\00" }>
@.vstr.49 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"x7\00" }>
@.vstr.50 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"t2\00" }>
@.vstr.51 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"x8\00" }>
@.vstr.52 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s0\00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"x9\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s1\00" }>
@.vstr.55 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x10\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"a0\00" }>
@.vstr.57 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x11\00" }>
@.vstr.58 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"a1\00" }>
@.vstr.59 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x12\00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"a2\00" }>
@.vstr.61 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x13\00" }>
@.vstr.62 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"a3\00" }>
@.vstr.63 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x14\00" }>
@.vstr.64 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"a4\00" }>
@.vstr.65 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x15\00" }>
@.vstr.66 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"a5\00" }>
@.vstr.67 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x16\00" }>
@.vstr.68 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"a6\00" }>
@.vstr.69 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x17\00" }>
@.vstr.70 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"a7\00" }>
@.vstr.71 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x18\00" }>
@.vstr.72 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s2\00" }>
@.vstr.73 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x19\00" }>
@.vstr.74 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s3\00" }>
@.vstr.75 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x20\00" }>
@.vstr.76 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s4\00" }>
@.vstr.77 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x21\00" }>
@.vstr.78 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s5\00" }>
@.vstr.79 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x22\00" }>
@.vstr.80 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s6\00" }>
@.vstr.81 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x23\00" }>
@.vstr.82 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s7\00" }>
@.vstr.83 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x24\00" }>
@.vstr.84 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s8\00" }>
@.vstr.85 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x25\00" }>
@.vstr.86 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s9\00" }>
@.vstr.87 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x26\00" }>
@.vstr.88 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"s10\00" }>
@.vstr.89 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x27\00" }>
@.vstr.90 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"s11\00" }>
@.vstr.91 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x28\00" }>
@.vstr.92 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"t3\00" }>
@.vstr.93 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x29\00" }>
@.vstr.94 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"t4\00" }>
@.vstr.95 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x30\00" }>
@.vstr.96 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"t5\00" }>
@.vstr.97 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x31\00" }>
@.vstr.98 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"t6\00" }>
@.vstr.99 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"x8\00" }>
@.vstr.100 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s0\00" }>
@.vstr.101 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"x9\00" }>
@.vstr.102 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s1\00" }>
@.vstr.103 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x18\00" }>
@.vstr.104 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s2\00" }>
@.vstr.105 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x19\00" }>
@.vstr.106 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s3\00" }>
@.vstr.107 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x20\00" }>
@.vstr.108 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s4\00" }>
@.vstr.109 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x21\00" }>
@.vstr.110 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s5\00" }>
@.vstr.111 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x22\00" }>
@.vstr.112 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s6\00" }>
@.vstr.113 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x23\00" }>
@.vstr.114 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s7\00" }>
@.vstr.115 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x24\00" }>
@.vstr.116 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s8\00" }>
@.vstr.117 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x25\00" }>
@.vstr.118 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"s9\00" }>
@.vstr.119 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x26\00" }>
@.vstr.120 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"s10\00" }>
@.vstr.121 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"x27\00" }>
@.vstr.122 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"s11\00" }>
@.vstr.123 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.124 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-target\00" }>
@.vstr.125 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.126 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lm\00" }>
@.vstr.127 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"-lpthread\00" }>
@.vstr.128 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-target\00" }>
@.vstr.129 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-static\00" }>
@.vstr.130 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.131 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-target\00" }>
@.vstr.132 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"-nostdlib\00" }>
@.vstr.133 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"-ffreestanding\00" }>
@.vstr.134 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-target\00" }>
@.vstr.135 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.136 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lm\00" }>
@.vstr.137 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"-target\00" }>
@.vstr.138 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"-lc\00" }>
@.vstr.139 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"-ldl\00" }>
@.vstr.140 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+m\00" }>
@.vstr.141 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+a\00" }>
@.vstr.142 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+a\00" }>
@.vstr.143 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+f\00" }>
@.vstr.144 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+f\00" }>
@.vstr.145 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+d\00" }>
@.vstr.146 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+c\00" }>
@.vstr.147 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+c\00" }>
@.vstr.148 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+c\00" }>
@.vstr.149 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"+c\00" }>
@.vstr.150 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"+zicsr\00" }>
@.vstr.151 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"+zicsr\00" }>
@.vstr.152 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"+zifencei\00" }>
@.vstr.153 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"halt\00" }>
@.vstr.154 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"unwind\00" }>

declare void @println(ptr)

declare void @eprintln(ptr)

define i64 @RiscvVariant.RV32I() {
entry:
  ret i64 0
}

define i64 @RiscvVariant.RV32IM() {
entry:
  ret i64 1
}

define i64 @RiscvVariant.RV32IMC() {
entry:
  ret i64 2
}

define i64 @RiscvVariant.RV32IMFC() {
entry:
  ret i64 3
}

define i64 @RiscvVariant.RV64I() {
entry:
  ret i64 4
}

define i64 @RiscvVariant.RV64IM() {
entry:
  ret i64 5
}

define i64 @RiscvVariant.RV64IMAC() {
entry:
  ret i64 6
}

define i64 @RiscvVariant.RV64GC() {
entry:
  ret i64 7
}

define i64 @RiscvPlatform.LinuxGnu() {
entry:
  ret i64 0
}

define i64 @RiscvPlatform.LinuxMusl() {
entry:
  ret i64 1
}

define i64 @RiscvPlatform.BareMetalNone() {
entry:
  ret i64 2
}

define i64 @RiscvPlatform.FreeBSD() {
entry:
  ret i64 3
}

define i64 @RiscvPlatform.Android() {
entry:
  ret i64 4
}

define i64 @RiscvTargetCaps.__field_get_xlen(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %xlen = load i64, ptr %f.ptr, align 8
  ret i64 %xlen
}

define i64 @RiscvTargetCaps.__field_set_xlen(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_m(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %has_m = load i64, ptr %f.ptr, align 8
  ret i64 %has_m
}

define i64 @RiscvTargetCaps.__field_set_has_m(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_a(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %has_a = load i64, ptr %f.ptr, align 8
  ret i64 %has_a
}

define i64 @RiscvTargetCaps.__field_set_has_a(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_f(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %has_f = load i64, ptr %f.ptr, align 8
  ret i64 %has_f
}

define i64 @RiscvTargetCaps.__field_set_has_f(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_d(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %has_d = load i64, ptr %f.ptr, align 8
  ret i64 %has_d
}

define i64 @RiscvTargetCaps.__field_set_has_d(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_c(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %has_c = load i64, ptr %f.ptr, align 8
  ret i64 %has_c
}

define i64 @RiscvTargetCaps.__field_set_has_c(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_v(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %has_v = load i64, ptr %f.ptr, align 8
  ret i64 %has_v
}

define i64 @RiscvTargetCaps.__field_set_has_v(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_b(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %has_b = load i64, ptr %f.ptr, align 8
  ret i64 %has_b
}

define i64 @RiscvTargetCaps.__field_set_has_b(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_zicsr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %has_zicsr = load i64, ptr %f.ptr, align 8
  ret i64 %has_zicsr
}

define i64 @RiscvTargetCaps.__field_set_has_zicsr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_zifencei(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %has_zifencei = load i64, ptr %f.ptr, align 8
  ret i64 %has_zifencei
}

define i64 @RiscvTargetCaps.__field_set_has_zifencei(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_pmp(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %has_pmp = load i64, ptr %f.ptr, align 8
  ret i64 %has_pmp
}

define i64 @RiscvTargetCaps.__field_set_has_pmp(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_num_pmp_regions(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %num_pmp_regions = load i64, ptr %f.ptr, align 8
  ret i64 %num_pmp_regions
}

define i64 @RiscvTargetCaps.__field_set_num_pmp_regions(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_smode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %has_smode = load i64, ptr %f.ptr, align 8
  ret i64 %has_smode
}

define i64 @RiscvTargetCaps.__field_set_has_smode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_hmode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  %has_hmode = load i64, ptr %f.ptr, align 8
  ret i64 %has_hmode
}

define i64 @RiscvTargetCaps.__field_set_has_hmode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvAbiInfo.__field_get_xlen(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %xlen = load i64, ptr %f.ptr, align 8
  ret i64 %xlen
}

define i64 @RiscvAbiInfo.__field_set_xlen(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvAbiInfo.__field_get_flen(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %flen = load i64, ptr %f.ptr, align 8
  ret i64 %flen
}

define i64 @RiscvAbiInfo.__field_set_flen(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvAbiInfo.__field_get_int_arg_regs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %int_arg_regs = load i64, ptr %f.ptr, align 8
  ret i64 %int_arg_regs
}

define i64 @RiscvAbiInfo.__field_set_int_arg_regs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvAbiInfo.__field_get_float_arg_regs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %float_arg_regs = load i64, ptr %f.ptr, align 8
  ret i64 %float_arg_regs
}

define i64 @RiscvAbiInfo.__field_set_float_arg_regs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvAbiInfo.__field_get_stack_alignment(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %stack_alignment = load i64, ptr %f.ptr, align 8
  ret i64 %stack_alignment
}

define i64 @RiscvAbiInfo.__field_set_stack_alignment(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvAbiInfo.__field_get_return_regs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %return_regs = load i64, ptr %f.ptr, align 8
  ret i64 %return_regs
}

define i64 @RiscvAbiInfo.__field_set_return_regs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvAbiInfo.__field_get_abi_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %abi_name = load i64, ptr %f.ptr, align 8
  ret i64 %abi_name
}

define i64 @RiscvAbiInfo.__field_set_abi_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_endianness(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %endianness = load i64, ptr %f.ptr, align 8
  ret i64 %endianness
}

define i64 @RiscvDataLayout.__field_set_endianness(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_pointer_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @RiscvDataLayout.__field_set_pointer_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_pointer_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pointer_align = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_align
}

define i64 @RiscvDataLayout.__field_set_pointer_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_i32_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %i32_align = load i64, ptr %f.ptr, align 8
  ret i64 %i32_align
}

define i64 @RiscvDataLayout.__field_set_i32_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_i64_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %i64_align = load i64, ptr %f.ptr, align 8
  ret i64 %i64_align
}

define i64 @RiscvDataLayout.__field_set_i64_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_f32_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %f32_align = load i64, ptr %f.ptr, align 8
  ret i64 %f32_align
}

define i64 @RiscvDataLayout.__field_set_f32_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_f64_align(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %f64_align = load i64, ptr %f.ptr, align 8
  ret i64 %f64_align
}

define i64 @RiscvDataLayout.__field_set_f64_align(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_llvm_data_layout(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %llvm_data_layout = load i64, ptr %f.ptr, align 8
  ret i64 %llvm_data_layout
}

define i64 @RiscvDataLayout.__field_set_llvm_data_layout(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvRegister.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @RiscvRegister.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvRegister.__field_get_abi_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %abi_name = load i64, ptr %f.ptr, align 8
  ret i64 %abi_name
}

define i64 @RiscvRegister.__field_set_abi_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvRegister.__field_get_number(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %number = load i64, ptr %f.ptr, align 8
  ret i64 %number
}

define i64 @RiscvRegister.__field_set_number(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvRegister.__field_get_callee_saved(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %callee_saved = load i64, ptr %f.ptr, align 8
  ret i64 %callee_saved
}

define i64 @RiscvRegister.__field_set_callee_saved(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvRegister.__field_get_allocatable(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %allocatable = load i64, ptr %f.ptr, align 8
  ret i64 %allocatable
}

define i64 @RiscvRegister.__field_set_allocatable(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @riscv_variant_id(i64 %0) !dbg !2 {
entry:
  %v = alloca i64, align 8
  store i64 %0, ptr %v, align 8
  %v1 = load i64, ptr %v, align 8
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %v1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next19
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
  br i1 %match.cmp15, label %match.arm14, label %match.next16, !dbg !11

match.arm14:                                      ; preds = %match.next13
  ret i64 5, !dbg !12

match.next16:                                     ; preds = %match.next13
  %match.cmp18 = icmp eq i64 %tag, 6, !dbg !12
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !12

match.arm17:                                      ; preds = %match.next16
  ret i64 6, !dbg !13

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !13
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !13

match.arm20:                                      ; preds = %match.next19
  ret i64 7, !dbg !5
}

define i64 @riscv_platform_id(i64 %0) !dbg !14 {
entry:
  %p = alloca i64, align 8, !dbg !6
  store i64 %0, ptr %p, align 8, !dbg !6
  %p1 = load i64, ptr %p, align 8, !dbg !6
  %match.res = alloca i64, align 8, !dbg !6
  store i64 0, ptr %match.res, align 8, !dbg !6
  %tag = and i64 %p1, 255, !dbg !6
  %match.cmp = icmp eq i64 %tag, 0, !dbg !6
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !6

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !15
  ret i64 99, !dbg !16

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !17

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !17
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !17

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !18

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !18
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !18

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !19

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !19
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !19

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !20

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !20
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !20

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !15
}

define internal i1 @is_rv64(i64 %0) !dbg !21 {
entry:
  %vid = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %vid, align 8, !dbg !16
  %vid1 = load i64, ptr %vid, align 8, !dbg !16
  %ge = icmp sge i64 %vid1, 4, !dbg !16
  %ge.i64 = zext i1 %ge to i64, !dbg !16
  %cond = trunc i64 %ge.i64 to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  ret i1 true, !dbg !22

else:                                             ; preds = %entry
  br label %merge, !dbg !22

merge:                                            ; preds = %else
  ret i1 false, !dbg !23
}

define ptr @riscv_triple(i64 %0, i64 %1) !dbg !24 {
entry:
  %variant = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %variant, align 8, !dbg !23
  %platform = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %platform, align 8, !dbg !23
  %variant1 = load i64, ptr %variant, align 8, !dbg !29
  %a.ptr = inttoptr i64 %variant1 to ptr, !dbg !29
  %call = call i64 @riscv_variant_id(ptr %a.ptr), !dbg !29
  %vid = alloca i64, align 8, !dbg !29
  store i64 %call, ptr %vid, align 8, !dbg !29
    #dbg_declare(ptr %vid, !26, !DIExpression(), !30)
  %platform2 = load i64, ptr %platform, align 8, !dbg !31
  %a.ptr3 = inttoptr i64 %platform2 to ptr, !dbg !31
  %call4 = call i64 @riscv_platform_id(ptr %a.ptr3), !dbg !31
  %pid = alloca i64, align 8, !dbg !31
  store i64 %call4, ptr %pid, align 8, !dbg !31
    #dbg_declare(ptr %pid, !28, !DIExpression(), !32)
  %call5 = call i1 @is_rv64(i64 %call), !dbg !31
  %p.i64 = zext i1 %call5 to i64, !dbg !31
  %cond = trunc i64 %p.i64 to i1, !dbg !31
  br i1 %cond, label %then, label %else, !dbg !31

then:                                             ; preds = %entry
  %eq = icmp eq i64 %call4, 0, !dbg !31
  %eq.i64 = zext i1 %eq to i64, !dbg !31
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !31
  br i1 %cond6, label %then7, label %else8, !dbg !31

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %eq34 = icmp eq i64 %call4, 0, !dbg !33
  %eq.i6435 = zext i1 %eq34 to i64, !dbg !33
  %cond36 = trunc i64 %eq.i6435 to i1, !dbg !33
  br i1 %cond36, label %then37, label %else38, !dbg !33

then7:                                            ; preds = %then
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64) to ptr), !dbg !34

else8:                                            ; preds = %then
  br label %merge9, !dbg !34

merge9:                                           ; preds = %else8
  %eq10 = icmp eq i64 %call4, 1, !dbg !34
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !34
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !34
  br i1 %cond12, label %then13, label %else14, !dbg !34

then13:                                           ; preds = %merge9
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !35

else14:                                           ; preds = %merge9
  br label %merge15, !dbg !35

merge15:                                          ; preds = %else14
  %eq16 = icmp eq i64 %call4, 2, !dbg !35
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !35
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !35
  br i1 %cond18, label %then19, label %else20, !dbg !35

then19:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !36

else20:                                           ; preds = %merge15
  br label %merge21, !dbg !36

merge21:                                          ; preds = %else20
  %eq22 = icmp eq i64 %call4, 3, !dbg !36
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !36
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !36
  br i1 %cond24, label %then25, label %else26, !dbg !36

then25:                                           ; preds = %merge21
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !37

else26:                                           ; preds = %merge21
  br label %merge27, !dbg !37

merge27:                                          ; preds = %else26
  %eq28 = icmp eq i64 %call4, 4, !dbg !37
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !37
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !37
  br i1 %cond30, label %then31, label %else32, !dbg !37

then31:                                           ; preds = %merge27
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !38

else32:                                           ; preds = %merge27
  br label %merge33, !dbg !38

merge33:                                          ; preds = %else32
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !33

then37:                                           ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !39

else38:                                           ; preds = %merge
  br label %merge39, !dbg !39

merge39:                                          ; preds = %else38
  %eq40 = icmp eq i64 %call4, 1, !dbg !39
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !39
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !39
  br i1 %cond42, label %then43, label %else44, !dbg !39

then43:                                           ; preds = %merge39
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !40

else44:                                           ; preds = %merge39
  br label %merge45, !dbg !40

merge45:                                          ; preds = %else44
  %eq46 = icmp eq i64 %call4, 2, !dbg !40
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !40
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !40
  br i1 %cond48, label %then49, label %else50, !dbg !40

then49:                                           ; preds = %merge45
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !41

else50:                                           ; preds = %merge45
  br label %merge51, !dbg !41

merge51:                                          ; preds = %else50
  %eq52 = icmp eq i64 %call4, 3, !dbg !41
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !41
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !41
  br i1 %cond54, label %then55, label %else56, !dbg !41

then55:                                           ; preds = %merge51
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !42

else56:                                           ; preds = %merge51
  br label %merge57, !dbg !42

merge57:                                          ; preds = %else56
  %eq58 = icmp eq i64 %call4, 4, !dbg !42
  %eq.i6459 = zext i1 %eq58 to i64, !dbg !42
  %cond60 = trunc i64 %eq.i6459 to i1, !dbg !42
  br i1 %cond60, label %then61, label %else62, !dbg !42

then61:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !43

else62:                                           ; preds = %merge57
  br label %merge63, !dbg !43

merge63:                                          ; preds = %else62
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !44
}

define ptr @riscv_variant_name(i64 %0) !dbg !45 {
entry:
  %variant = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %variant, align 8, !dbg !44
  %variant1 = load i64, ptr %variant, align 8, !dbg !48
  %a.ptr = inttoptr i64 %variant1 to ptr, !dbg !48
  %call = call i64 @riscv_variant_id(ptr %a.ptr), !dbg !48
  %vid = alloca i64, align 8, !dbg !48
  store i64 %call, ptr %vid, align 8, !dbg !48
    #dbg_declare(ptr %vid, !47, !DIExpression(), !49)
  %eq = icmp eq i64 %call, 0, !dbg !48
  %eq.i64 = zext i1 %eq to i64, !dbg !48
  %cond = trunc i64 %eq.i64 to i1, !dbg !48
  br i1 %cond, label %then, label %else, !dbg !48

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !50

else:                                             ; preds = %entry
  br label %merge, !dbg !50

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !50
  %eq.i643 = zext i1 %eq2 to i64, !dbg !50
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !50
  br i1 %cond4, label %then5, label %else6, !dbg !50

then5:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !51

else6:                                            ; preds = %merge
  br label %merge7, !dbg !51

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !51
  %eq.i649 = zext i1 %eq8 to i64, !dbg !51
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !51
  br i1 %cond10, label %then11, label %else12, !dbg !51

then11:                                           ; preds = %merge7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !52

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !52

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !52
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !52
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !52
  br i1 %cond16, label %then17, label %else18, !dbg !52

then17:                                           ; preds = %merge13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !53

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !53

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !53
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !53
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !53
  br i1 %cond22, label %then23, label %else24, !dbg !53

then23:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !54

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !54

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %call, 5, !dbg !54
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !54
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !54
  br i1 %cond28, label %then29, label %else30, !dbg !54

then29:                                           ; preds = %merge25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !55

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !55

merge31:                                          ; preds = %else30
  %eq32 = icmp eq i64 %call, 6, !dbg !55
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !55
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !55
  br i1 %cond34, label %then35, label %else36, !dbg !55

then35:                                           ; preds = %merge31
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !56

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !56

merge37:                                          ; preds = %else36
  %eq38 = icmp eq i64 %call, 7, !dbg !56
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !56
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !56
  br i1 %cond40, label %then41, label %else42, !dbg !56

then41:                                           ; preds = %merge37
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !57

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !57

merge43:                                          ; preds = %else42
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr), !dbg !58
}

define ptr @riscv_platform_name(i64 %0) !dbg !59 {
entry:
  %platform = alloca i64, align 8, !dbg !58
  store i64 %0, ptr %platform, align 8, !dbg !58
  %platform1 = load i64, ptr %platform, align 8, !dbg !62
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !62
  %call = call i64 @riscv_platform_id(ptr %a.ptr), !dbg !62
  %pid = alloca i64, align 8, !dbg !62
  store i64 %call, ptr %pid, align 8, !dbg !62
    #dbg_declare(ptr %pid, !61, !DIExpression(), !63)
  %eq = icmp eq i64 %call, 0, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !64

else:                                             ; preds = %entry
  br label %merge, !dbg !64

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !64
  %eq.i643 = zext i1 %eq2 to i64, !dbg !64
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !64
  br i1 %cond4, label %then5, label %else6, !dbg !64

then5:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr), !dbg !65

else6:                                            ; preds = %merge
  br label %merge7, !dbg !65

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !65
  %eq.i649 = zext i1 %eq8 to i64, !dbg !65
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !65
  br i1 %cond10, label %then11, label %else12, !dbg !65

then11:                                           ; preds = %merge7
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !66

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !66

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !66
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !66
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !66
  br i1 %cond16, label %then17, label %else18, !dbg !66

then17:                                           ; preds = %merge13
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr), !dbg !67

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !67

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !67
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !67
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !67
  br i1 %cond22, label %then23, label %else24, !dbg !67

then23:                                           ; preds = %merge19
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !68

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !68

merge25:                                          ; preds = %else24
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr), !dbg !69
}

define ptr @riscv_target_caps(i64 %0) !dbg !70 {
entry:
  %variant = alloca i64, align 8, !dbg !69
  store i64 %0, ptr %variant, align 8, !dbg !69
  %variant1 = load i64, ptr %variant, align 8, !dbg !75
  %a.ptr = inttoptr i64 %variant1 to ptr, !dbg !75
  %call = call i64 @riscv_variant_id(ptr %a.ptr), !dbg !75
  %vid = alloca i64, align 8, !dbg !75
  store i64 %call, ptr %vid, align 8, !dbg !75
    #dbg_declare(ptr %vid, !72, !DIExpression(), !76)
  %xlen = alloca i64, align 8, !dbg !77
  store i64 32, ptr %xlen, align 8, !dbg !77
    #dbg_declare(ptr %xlen, !73, !DIExpression(), !78)
  %call2 = call i1 @is_rv64(i64 %call), !dbg !77
  %p.i64 = zext i1 %call2 to i64, !dbg !77
  %cond = trunc i64 %p.i64 to i1, !dbg !77
  br i1 %cond, label %then, label %else, !dbg !77

then:                                             ; preds = %entry
  store i64 64, ptr %xlen, align 8, !dbg !79
  br label %merge, !dbg !79

else:                                             ; preds = %entry
  br label %merge, !dbg !79

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 64, %then ], [ 0, %else ], !dbg !79
  %caps = alloca ptr, align 8, !dbg !80
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !80
  %xlen3 = load i64, ptr %xlen, align 8, !dbg !80
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !80
  store i64 %xlen3, ptr %field, align 8, !dbg !80
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !80
  store i64 0, ptr %field4, align 8, !dbg !80
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !80
  store i64 0, ptr %field5, align 8, !dbg !80
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !80
  store i64 0, ptr %field6, align 8, !dbg !80
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !80
  store i64 0, ptr %field7, align 8, !dbg !80
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !80
  store i64 0, ptr %field8, align 8, !dbg !80
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !80
  store i64 0, ptr %field9, align 8, !dbg !80
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !80
  store i64 0, ptr %field10, align 8, !dbg !80
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !80
  store i64 0, ptr %field11, align 8, !dbg !80
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !80
  store i64 0, ptr %field12, align 8, !dbg !80
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !80
  store i64 0, ptr %field13, align 8, !dbg !80
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !80
  store i64 0, ptr %field14, align 8, !dbg !80
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !80
  store i64 0, ptr %field15, align 8, !dbg !80
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !80
  store i64 0, ptr %field16, align 8, !dbg !80
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !80
  store i64 %struct.i64, ptr %caps, align 8, !dbg !80
    #dbg_declare(ptr %caps, !74, !DIExpression(), !81)
  %ne = icmp ne i64 %call, 0, !dbg !80
  %ne.i64 = zext i1 %ne to i64, !dbg !80
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !80
  br i1 %cond17, label %then18, label %else19, !dbg !80

then18:                                           ; preds = %merge
  %ne21 = icmp ne i64 %call, 4, !dbg !80
  %ne.i6422 = zext i1 %ne21 to i64, !dbg !80
  %cond23 = trunc i64 %ne.i6422 to i1, !dbg !80
  br i1 %cond23, label %then24, label %else25, !dbg !80

else19:                                           ; preds = %merge
  br label %merge20, !dbg !82

merge20:                                          ; preds = %else19, %merge26
  %ifval30 = phi i64 [ %ifval29, %merge26 ], [ 0, %else19 ], !dbg !82
  %eq = icmp eq i64 %call, 6, !dbg !82
  %eq.i64 = zext i1 %eq to i64, !dbg !82
  %cond31 = trunc i64 %eq.i64 to i1, !dbg !82
  br i1 %cond31, label %then32, label %else33, !dbg !82

then24:                                           ; preds = %then18
  %caps27 = load ptr, ptr %caps, align 8, !dbg !82
  %v.i64 = ptrtoint ptr %caps27 to i64, !dbg !82
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !82
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !82
  store i64 1, ptr %field28, align 8, !dbg !82
  br label %merge26, !dbg !82

else25:                                           ; preds = %then18
  br label %merge26, !dbg !82

merge26:                                          ; preds = %else25, %then24
  %ifval29 = phi i64 [ 1, %then24 ], [ 0, %else25 ], !dbg !82
  br label %merge20, !dbg !82

then32:                                           ; preds = %merge20
  %caps35 = load ptr, ptr %caps, align 8, !dbg !83
  %v.i6436 = ptrtoint ptr %caps35 to i64, !dbg !83
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !83
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 2, !dbg !83
  store i64 1, ptr %field38, align 8, !dbg !83
  br label %merge34, !dbg !83

else33:                                           ; preds = %merge20
  br label %merge34, !dbg !83

merge34:                                          ; preds = %else33, %then32
  %ifval39 = phi i64 [ 1, %then32 ], [ 0, %else33 ], !dbg !83
  %eq40 = icmp eq i64 %call, 7, !dbg !83
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !83
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !83
  br i1 %cond42, label %then43, label %else44, !dbg !83

then43:                                           ; preds = %merge34
  %caps46 = load ptr, ptr %caps, align 8, !dbg !84
  %v.i6447 = ptrtoint ptr %caps46 to i64, !dbg !84
  %s.ptr48 = inttoptr i64 %v.i6447 to ptr, !dbg !84
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 2, !dbg !84
  store i64 1, ptr %field49, align 8, !dbg !84
  br label %merge45, !dbg !84

else44:                                           ; preds = %merge34
  br label %merge45, !dbg !84

merge45:                                          ; preds = %else44, %then43
  %ifval50 = phi i64 [ 1, %then43 ], [ 0, %else44 ], !dbg !84
  %eq51 = icmp eq i64 %call, 3, !dbg !84
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !84
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !84
  br i1 %cond53, label %then54, label %else55, !dbg !84

then54:                                           ; preds = %merge45
  %caps57 = load ptr, ptr %caps, align 8, !dbg !85
  %v.i6458 = ptrtoint ptr %caps57 to i64, !dbg !85
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !85
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 3, !dbg !85
  store i64 1, ptr %field60, align 8, !dbg !85
  br label %merge56, !dbg !85

else55:                                           ; preds = %merge45
  br label %merge56, !dbg !85

merge56:                                          ; preds = %else55, %then54
  %ifval61 = phi i64 [ 1, %then54 ], [ 0, %else55 ], !dbg !85
  %eq62 = icmp eq i64 %call, 7, !dbg !85
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !85
  %cond64 = trunc i64 %eq.i6463 to i1, !dbg !85
  br i1 %cond64, label %then65, label %else66, !dbg !85

then65:                                           ; preds = %merge56
  %caps68 = load ptr, ptr %caps, align 8, !dbg !86
  %v.i6469 = ptrtoint ptr %caps68 to i64, !dbg !86
  %s.ptr70 = inttoptr i64 %v.i6469 to ptr, !dbg !86
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 3, !dbg !86
  store i64 1, ptr %field71, align 8, !dbg !86
  br label %merge67, !dbg !86

else66:                                           ; preds = %merge56
  br label %merge67, !dbg !86

merge67:                                          ; preds = %else66, %then65
  %ifval72 = phi i64 [ 1, %then65 ], [ 0, %else66 ], !dbg !86
  %eq73 = icmp eq i64 %call, 7, !dbg !86
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !86
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !86
  br i1 %cond75, label %then76, label %else77, !dbg !86

then76:                                           ; preds = %merge67
  %caps79 = load ptr, ptr %caps, align 8, !dbg !87
  %v.i6480 = ptrtoint ptr %caps79 to i64, !dbg !87
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !87
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 4, !dbg !87
  store i64 1, ptr %field82, align 8, !dbg !87
  br label %merge78, !dbg !87

else77:                                           ; preds = %merge67
  br label %merge78, !dbg !87

merge78:                                          ; preds = %else77, %then76
  %ifval83 = phi i64 [ 1, %then76 ], [ 0, %else77 ], !dbg !87
  %eq84 = icmp eq i64 %call, 2, !dbg !87
  %eq.i6485 = zext i1 %eq84 to i64, !dbg !87
  %cond86 = trunc i64 %eq.i6485 to i1, !dbg !87
  br i1 %cond86, label %then87, label %else88, !dbg !87

then87:                                           ; preds = %merge78
  %caps90 = load ptr, ptr %caps, align 8, !dbg !88
  %v.i6491 = ptrtoint ptr %caps90 to i64, !dbg !88
  %s.ptr92 = inttoptr i64 %v.i6491 to ptr, !dbg !88
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 5, !dbg !88
  store i64 1, ptr %field93, align 8, !dbg !88
  br label %merge89, !dbg !88

else88:                                           ; preds = %merge78
  br label %merge89, !dbg !88

merge89:                                          ; preds = %else88, %then87
  %ifval94 = phi i64 [ 1, %then87 ], [ 0, %else88 ], !dbg !88
  %eq95 = icmp eq i64 %call, 3, !dbg !88
  %eq.i6496 = zext i1 %eq95 to i64, !dbg !88
  %cond97 = trunc i64 %eq.i6496 to i1, !dbg !88
  br i1 %cond97, label %then98, label %else99, !dbg !88

then98:                                           ; preds = %merge89
  %caps101 = load ptr, ptr %caps, align 8, !dbg !89
  %v.i64102 = ptrtoint ptr %caps101 to i64, !dbg !89
  %s.ptr103 = inttoptr i64 %v.i64102 to ptr, !dbg !89
  %field104 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr103, i32 0, i32 5, !dbg !89
  store i64 1, ptr %field104, align 8, !dbg !89
  br label %merge100, !dbg !89

else99:                                           ; preds = %merge89
  br label %merge100, !dbg !89

merge100:                                         ; preds = %else99, %then98
  %ifval105 = phi i64 [ 1, %then98 ], [ 0, %else99 ], !dbg !89
  %eq106 = icmp eq i64 %call, 6, !dbg !89
  %eq.i64107 = zext i1 %eq106 to i64, !dbg !89
  %cond108 = trunc i64 %eq.i64107 to i1, !dbg !89
  br i1 %cond108, label %then109, label %else110, !dbg !89

then109:                                          ; preds = %merge100
  %caps112 = load ptr, ptr %caps, align 8, !dbg !90
  %v.i64113 = ptrtoint ptr %caps112 to i64, !dbg !90
  %s.ptr114 = inttoptr i64 %v.i64113 to ptr, !dbg !90
  %field115 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr114, i32 0, i32 5, !dbg !90
  store i64 1, ptr %field115, align 8, !dbg !90
  br label %merge111, !dbg !90

else110:                                          ; preds = %merge100
  br label %merge111, !dbg !90

merge111:                                         ; preds = %else110, %then109
  %ifval116 = phi i64 [ 1, %then109 ], [ 0, %else110 ], !dbg !90
  %eq117 = icmp eq i64 %call, 7, !dbg !90
  %eq.i64118 = zext i1 %eq117 to i64, !dbg !90
  %cond119 = trunc i64 %eq.i64118 to i1, !dbg !90
  br i1 %cond119, label %then120, label %else121, !dbg !90

then120:                                          ; preds = %merge111
  %caps123 = load ptr, ptr %caps, align 8, !dbg !91
  %v.i64124 = ptrtoint ptr %caps123 to i64, !dbg !91
  %s.ptr125 = inttoptr i64 %v.i64124 to ptr, !dbg !91
  %field126 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr125, i32 0, i32 5, !dbg !91
  store i64 1, ptr %field126, align 8, !dbg !91
  br label %merge122, !dbg !91

else121:                                          ; preds = %merge111
  br label %merge122, !dbg !91

merge122:                                         ; preds = %else121, %then120
  %ifval127 = phi i64 [ 1, %then120 ], [ 0, %else121 ], !dbg !91
  %eq128 = icmp eq i64 %call, 3, !dbg !91
  %eq.i64129 = zext i1 %eq128 to i64, !dbg !91
  %cond130 = trunc i64 %eq.i64129 to i1, !dbg !91
  br i1 %cond130, label %then131, label %else132, !dbg !91

then131:                                          ; preds = %merge122
  %caps134 = load ptr, ptr %caps, align 8, !dbg !92
  %v.i64135 = ptrtoint ptr %caps134 to i64, !dbg !92
  %s.ptr136 = inttoptr i64 %v.i64135 to ptr, !dbg !92
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 8, !dbg !92
  store i64 1, ptr %field137, align 8, !dbg !92
  br label %merge133, !dbg !92

else132:                                          ; preds = %merge122
  br label %merge133, !dbg !92

merge133:                                         ; preds = %else132, %then131
  %ifval138 = phi i64 [ 1, %then131 ], [ 0, %else132 ], !dbg !92
  %eq139 = icmp eq i64 %call, 7, !dbg !92
  %eq.i64140 = zext i1 %eq139 to i64, !dbg !92
  %cond141 = trunc i64 %eq.i64140 to i1, !dbg !92
  br i1 %cond141, label %then142, label %else143, !dbg !92

then142:                                          ; preds = %merge133
  %caps145 = load ptr, ptr %caps, align 8, !dbg !93
  %v.i64146 = ptrtoint ptr %caps145 to i64, !dbg !93
  %s.ptr147 = inttoptr i64 %v.i64146 to ptr, !dbg !93
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 8, !dbg !93
  store i64 1, ptr %field148, align 8, !dbg !93
  br label %merge144, !dbg !93

else143:                                          ; preds = %merge133
  br label %merge144, !dbg !93

merge144:                                         ; preds = %else143, %then142
  %ifval149 = phi i64 [ 1, %then142 ], [ 0, %else143 ], !dbg !93
  %eq150 = icmp eq i64 %call, 7, !dbg !93
  %eq.i64151 = zext i1 %eq150 to i64, !dbg !93
  %cond152 = trunc i64 %eq.i64151 to i1, !dbg !93
  br i1 %cond152, label %then153, label %else154, !dbg !93

then153:                                          ; preds = %merge144
  %caps156 = load ptr, ptr %caps, align 8, !dbg !94
  %v.i64157 = ptrtoint ptr %caps156 to i64, !dbg !94
  %s.ptr158 = inttoptr i64 %v.i64157 to ptr, !dbg !94
  %field159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr158, i32 0, i32 9, !dbg !94
  store i64 1, ptr %field159, align 8, !dbg !94
  br label %merge155, !dbg !94

else154:                                          ; preds = %merge144
  br label %merge155, !dbg !94

merge155:                                         ; preds = %else154, %then153
  %ifval160 = phi i64 [ 1, %then153 ], [ 0, %else154 ], !dbg !94
  %caps161 = load ptr, ptr %caps, align 8, !dbg !95
  %v.i64162 = ptrtoint ptr %caps161 to i64, !dbg !95
  %ret.ptr = inttoptr i64 %v.i64162 to ptr, !dbg !95
  ret ptr %ret.ptr, !dbg !95
}

declare noalias ptr @malloc(i32)

define ptr @riscv_abi_info(i64 %0) !dbg !96 {
entry:
  %variant = alloca i64, align 8, !dbg !95
  store i64 %0, ptr %variant, align 8, !dbg !95
  %variant1 = load i64, ptr %variant, align 8, !dbg !103
  %a.ptr = inttoptr i64 %variant1 to ptr, !dbg !103
  %call = call i64 @riscv_variant_id(ptr %a.ptr), !dbg !103
  %vid = alloca i64, align 8, !dbg !103
  store i64 %call, ptr %vid, align 8, !dbg !103
    #dbg_declare(ptr %vid, !98, !DIExpression(), !104)
  %xlen = alloca i64, align 8, !dbg !105
  store i64 32, ptr %xlen, align 8, !dbg !105
    #dbg_declare(ptr %xlen, !99, !DIExpression(), !106)
  %call2 = call i1 @is_rv64(i64 %call), !dbg !105
  %p.i64 = zext i1 %call2 to i64, !dbg !105
  %cond = trunc i64 %p.i64 to i1, !dbg !105
  br i1 %cond, label %then, label %else, !dbg !105

then:                                             ; preds = %entry
  store i64 64, ptr %xlen, align 8, !dbg !107
  br label %merge, !dbg !107

else:                                             ; preds = %entry
  br label %merge, !dbg !107

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 64, %then ], [ 0, %else ], !dbg !107
  %flen = alloca i64, align 8, !dbg !108
  store i64 0, ptr %flen, align 8, !dbg !108
    #dbg_declare(ptr %flen, !100, !DIExpression(), !109)
  %float_arg_regs = alloca i64, align 8, !dbg !110
  store i64 0, ptr %float_arg_regs, align 8, !dbg !110
    #dbg_declare(ptr %float_arg_regs, !101, !DIExpression(), !111)
  %abi_name = alloca ptr, align 8, !dbg !112
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %abi_name, align 8, !dbg !112
    #dbg_declare(ptr %abi_name, !102, !DIExpression(), !113)
  %call3 = call i1 @is_rv64(i64 %call), !dbg !112
  %p.i644 = zext i1 %call3 to i64, !dbg !112
  %cond5 = trunc i64 %p.i644 to i1, !dbg !112
  br i1 %cond5, label %then6, label %else7, !dbg !112

then6:                                            ; preds = %merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %abi_name, align 8, !dbg !114
  br label %merge8, !dbg !114

else7:                                            ; preds = %merge
  br label %merge8, !dbg !114

merge8:                                           ; preds = %else7, %then6
  %ifval9 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), %then6 ], [ 0, %else7 ], !dbg !114
  %eq = icmp eq i64 %call, 3, !dbg !114
  %eq.i64 = zext i1 %eq to i64, !dbg !114
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !114
  br i1 %cond10, label %then11, label %else12, !dbg !114

then11:                                           ; preds = %merge8
  store i64 32, ptr %flen, align 8, !dbg !115
  store i64 8, ptr %float_arg_regs, align 8, !dbg !116
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %abi_name, align 8, !dbg !117
  br label %merge13, !dbg !117

else12:                                           ; preds = %merge8
  br label %merge13, !dbg !117

merge13:                                          ; preds = %else12, %then11
  %ifval14 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), %then11 ], [ 0, %else12 ], !dbg !117
  %eq15 = icmp eq i64 %call, 7, !dbg !117
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !117
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !117
  br i1 %cond17, label %then18, label %else19, !dbg !117

then18:                                           ; preds = %merge13
  store i64 64, ptr %flen, align 8, !dbg !118
  store i64 8, ptr %float_arg_regs, align 8, !dbg !119
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %abi_name, align 8, !dbg !120
  br label %merge20, !dbg !120

else19:                                           ; preds = %merge13
  br label %merge20, !dbg !120

merge20:                                          ; preds = %else19, %then18
  %ifval21 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), %then18 ], [ 0, %else19 ], !dbg !120
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !121
  %xlen22 = load i64, ptr %xlen, align 8, !dbg !121
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !121
  store i64 %xlen22, ptr %field, align 8, !dbg !121
  %flen23 = load i64, ptr %flen, align 8, !dbg !121
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !121
  store i64 %flen23, ptr %field24, align 8, !dbg !121
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !121
  store i64 8, ptr %field25, align 8, !dbg !121
  %float_arg_regs26 = load i64, ptr %float_arg_regs, align 8, !dbg !121
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !121
  store i64 %float_arg_regs26, ptr %field27, align 8, !dbg !121
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !121
  store i64 16, ptr %field28, align 8, !dbg !121
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !121
  store i64 2, ptr %field29, align 8, !dbg !121
  %abi_name30 = load ptr, ptr %abi_name, align 8, !dbg !121
  %v.i64 = ptrtoint ptr %abi_name30 to i64, !dbg !121
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !121
  store i64 %v.i64, ptr %field31, align 8, !dbg !121
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !121
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !121
  ret ptr %ret.ptr, !dbg !121
}

define ptr @riscv_data_layout(i64 %0) !dbg !122 {
entry:
  %variant = alloca i64, align 8, !dbg !121
  store i64 %0, ptr %variant, align 8, !dbg !121
  %variant1 = load i64, ptr %variant, align 8, !dbg !125
  %a.ptr = inttoptr i64 %variant1 to ptr, !dbg !125
  %call = call i64 @riscv_variant_id(ptr %a.ptr), !dbg !125
  %vid = alloca i64, align 8, !dbg !125
  store i64 %call, ptr %vid, align 8, !dbg !125
    #dbg_declare(ptr %vid, !124, !DIExpression(), !126)
  %call2 = call i1 @is_rv64(i64 %call), !dbg !125
  %p.i64 = zext i1 %call2 to i64, !dbg !125
  %cond = trunc i64 %p.i64 to i1, !dbg !125
  br i1 %cond, label %then, label %else, !dbg !125

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !127
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !127
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !127
  store i64 8, ptr %field3, align 8, !dbg !127
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !127
  store i64 8, ptr %field4, align 8, !dbg !127
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !127
  store i64 4, ptr %field5, align 8, !dbg !127
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !127
  store i64 8, ptr %field6, align 8, !dbg !127
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !127
  store i64 4, ptr %field7, align 8, !dbg !127
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !127
  store i64 8, ptr %field8, align 8, !dbg !127
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !127
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !127
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !127
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !127
  ret ptr %ret.ptr, !dbg !127

else:                                             ; preds = %entry
  br label %merge, !dbg !127

merge:                                            ; preds = %else
  %struct10 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !128
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 0, !dbg !128
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !128
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 1, !dbg !128
  store i64 4, ptr %field12, align 8, !dbg !128
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 2, !dbg !128
  store i64 4, ptr %field13, align 8, !dbg !128
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 3, !dbg !128
  store i64 4, ptr %field14, align 8, !dbg !128
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 4, !dbg !128
  store i64 8, ptr %field15, align 8, !dbg !128
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 5, !dbg !128
  store i64 4, ptr %field16, align 8, !dbg !128
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 6, !dbg !128
  store i64 8, ptr %field17, align 8, !dbg !128
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 7, !dbg !128
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %field18, align 8, !dbg !128
  %struct.i6419 = ptrtoint ptr %struct10 to i64, !dbg !128
  %ret.ptr20 = inttoptr i64 %struct.i6419 to ptr, !dbg !128
  ret ptr %ret.ptr20, !dbg !128
}

define internal ptr @make_rv_reg(ptr %0, ptr %1, i32 %2, i1 %3, i1 %4) !dbg !129 {
entry:
  %name = alloca ptr, align 8, !dbg !128
  store ptr %0, ptr %name, align 8, !dbg !128
  %abi_name = alloca ptr, align 8, !dbg !128
  store ptr %1, ptr %abi_name, align 8, !dbg !128
  %number = alloca i64, align 8, !dbg !128
  %p.i64 = zext i32 %2 to i64, !dbg !128
  store i64 %p.i64, ptr %number, align 8, !dbg !128
  %callee_saved = alloca i64, align 8, !dbg !128
  %p.i641 = zext i1 %3 to i64, !dbg !128
  store i64 %p.i641, ptr %callee_saved, align 8, !dbg !128
  %allocatable = alloca i64, align 8, !dbg !128
  %p.i642 = zext i1 %4 to i64, !dbg !128
  store i64 %p.i642, ptr %allocatable, align 8, !dbg !128
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !130
  %name3 = load ptr, ptr %name, align 8, !dbg !130
  %v.i64 = ptrtoint ptr %name3 to i64, !dbg !130
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !130
  store i64 %v.i64, ptr %field, align 8, !dbg !130
  %abi_name4 = load ptr, ptr %abi_name, align 8, !dbg !130
  %v.i645 = ptrtoint ptr %abi_name4 to i64, !dbg !130
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !130
  store i64 %v.i645, ptr %field6, align 8, !dbg !130
  %number7 = load i64, ptr %number, align 8, !dbg !130
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !130
  store i64 %number7, ptr %field8, align 8, !dbg !130
  %callee_saved9 = load i64, ptr %callee_saved, align 8, !dbg !130
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !130
  store i64 %callee_saved9, ptr %field10, align 8, !dbg !130
  %allocatable11 = load i64, ptr %allocatable, align 8, !dbg !130
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !130
  store i64 %allocatable11, ptr %field12, align 8, !dbg !130
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !130
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !130
  ret ptr %ret.ptr, !dbg !130
}

define ptr @riscv_gp_registers(i64 %0) !dbg !131 {
entry:
  %variant = alloca i64, align 8, !dbg !130
  store i64 %0, ptr %variant, align 8, !dbg !130
  %regs = alloca i64, align 8, !dbg !134
  %call = call i64 @List.new(), !dbg !134
  store i64 %call, ptr %regs, align 8, !dbg !134
    #dbg_declare(ptr %regs, !133, !DIExpression(), !135)
  %regs1 = load i64, ptr %regs, align 8, !dbg !134
  %call2 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr), i32 0, i1 false, i1 false), !dbg !134
  %r.i64 = ptrtoint ptr %call2 to i64, !dbg !134
  %call3 = call i64 @List.push(i64 %regs1, i64 %r.i64), !dbg !134
  %regs4 = load i64, ptr %regs, align 8, !dbg !134
  %call5 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr), i32 1, i1 false, i1 false), !dbg !134
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !134
  %call7 = call i64 @List.push(i64 %regs4, i64 %r.i646), !dbg !134
  %regs8 = load i64, ptr %regs, align 8, !dbg !134
  %call9 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr), i32 2, i1 false, i1 false), !dbg !134
  %r.i6410 = ptrtoint ptr %call9 to i64, !dbg !134
  %call11 = call i64 @List.push(i64 %regs8, i64 %r.i6410), !dbg !134
  %regs12 = load i64, ptr %regs, align 8, !dbg !134
  %call13 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), i32 3, i1 false, i1 false), !dbg !134
  %r.i6414 = ptrtoint ptr %call13 to i64, !dbg !134
  %call15 = call i64 @List.push(i64 %regs12, i64 %r.i6414), !dbg !134
  %regs16 = load i64, ptr %regs, align 8, !dbg !134
  %call17 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr), i32 4, i1 false, i1 false), !dbg !134
  %r.i6418 = ptrtoint ptr %call17 to i64, !dbg !134
  %call19 = call i64 @List.push(i64 %regs16, i64 %r.i6418), !dbg !134
  %regs20 = load i64, ptr %regs, align 8, !dbg !134
  %call21 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr), i32 5, i1 false, i1 true), !dbg !134
  %r.i6422 = ptrtoint ptr %call21 to i64, !dbg !134
  %call23 = call i64 @List.push(i64 %regs20, i64 %r.i6422), !dbg !134
  %regs24 = load i64, ptr %regs, align 8, !dbg !134
  %call25 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr), i32 6, i1 false, i1 true), !dbg !134
  %r.i6426 = ptrtoint ptr %call25 to i64, !dbg !134
  %call27 = call i64 @List.push(i64 %regs24, i64 %r.i6426), !dbg !134
  %regs28 = load i64, ptr %regs, align 8, !dbg !134
  %call29 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr), i32 7, i1 false, i1 true), !dbg !134
  %r.i6430 = ptrtoint ptr %call29 to i64, !dbg !134
  %call31 = call i64 @List.push(i64 %regs28, i64 %r.i6430), !dbg !134
  %regs32 = load i64, ptr %regs, align 8, !dbg !134
  %call33 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr), i32 8, i1 true, i1 true), !dbg !134
  %r.i6434 = ptrtoint ptr %call33 to i64, !dbg !134
  %call35 = call i64 @List.push(i64 %regs32, i64 %r.i6434), !dbg !134
  %regs36 = load i64, ptr %regs, align 8, !dbg !134
  %call37 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr), i32 9, i1 true, i1 true), !dbg !134
  %r.i6438 = ptrtoint ptr %call37 to i64, !dbg !134
  %call39 = call i64 @List.push(i64 %regs36, i64 %r.i6438), !dbg !134
  %regs40 = load i64, ptr %regs, align 8, !dbg !134
  %call41 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr), i32 10, i1 false, i1 true), !dbg !134
  %r.i6442 = ptrtoint ptr %call41 to i64, !dbg !134
  %call43 = call i64 @List.push(i64 %regs40, i64 %r.i6442), !dbg !134
  %regs44 = load i64, ptr %regs, align 8, !dbg !134
  %call45 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr), i32 11, i1 false, i1 true), !dbg !134
  %r.i6446 = ptrtoint ptr %call45 to i64, !dbg !134
  %call47 = call i64 @List.push(i64 %regs44, i64 %r.i6446), !dbg !134
  %regs48 = load i64, ptr %regs, align 8, !dbg !134
  %call49 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64) to ptr), i32 12, i1 false, i1 true), !dbg !134
  %r.i6450 = ptrtoint ptr %call49 to i64, !dbg !134
  %call51 = call i64 @List.push(i64 %regs48, i64 %r.i6450), !dbg !134
  %regs52 = load i64, ptr %regs, align 8, !dbg !134
  %call53 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr), i32 13, i1 false, i1 true), !dbg !134
  %r.i6454 = ptrtoint ptr %call53 to i64, !dbg !134
  %call55 = call i64 @List.push(i64 %regs52, i64 %r.i6454), !dbg !134
  %regs56 = load i64, ptr %regs, align 8, !dbg !134
  %call57 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr), i32 14, i1 false, i1 true), !dbg !134
  %r.i6458 = ptrtoint ptr %call57 to i64, !dbg !134
  %call59 = call i64 @List.push(i64 %regs56, i64 %r.i6458), !dbg !134
  %regs60 = load i64, ptr %regs, align 8, !dbg !134
  %call61 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr), i32 15, i1 false, i1 true), !dbg !134
  %r.i6462 = ptrtoint ptr %call61 to i64, !dbg !134
  %call63 = call i64 @List.push(i64 %regs60, i64 %r.i6462), !dbg !134
  %regs64 = load i64, ptr %regs, align 8, !dbg !134
  %call65 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64) to ptr), i32 16, i1 false, i1 true), !dbg !134
  %r.i6466 = ptrtoint ptr %call65 to i64, !dbg !134
  %call67 = call i64 @List.push(i64 %regs64, i64 %r.i6466), !dbg !134
  %regs68 = load i64, ptr %regs, align 8, !dbg !134
  %call69 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64) to ptr), i32 17, i1 false, i1 true), !dbg !134
  %r.i6470 = ptrtoint ptr %call69 to i64, !dbg !134
  %call71 = call i64 @List.push(i64 %regs68, i64 %r.i6470), !dbg !134
  %regs72 = load i64, ptr %regs, align 8, !dbg !134
  %call73 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64) to ptr), i32 18, i1 true, i1 true), !dbg !134
  %r.i6474 = ptrtoint ptr %call73 to i64, !dbg !134
  %call75 = call i64 @List.push(i64 %regs72, i64 %r.i6474), !dbg !134
  %regs76 = load i64, ptr %regs, align 8, !dbg !134
  %call77 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64) to ptr), i32 19, i1 true, i1 true), !dbg !134
  %r.i6478 = ptrtoint ptr %call77 to i64, !dbg !134
  %call79 = call i64 @List.push(i64 %regs76, i64 %r.i6478), !dbg !134
  %regs80 = load i64, ptr %regs, align 8, !dbg !134
  %call81 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64) to ptr), i32 20, i1 true, i1 true), !dbg !134
  %r.i6482 = ptrtoint ptr %call81 to i64, !dbg !134
  %call83 = call i64 @List.push(i64 %regs80, i64 %r.i6482), !dbg !134
  %regs84 = load i64, ptr %regs, align 8, !dbg !134
  %call85 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr), i32 21, i1 true, i1 true), !dbg !134
  %r.i6486 = ptrtoint ptr %call85 to i64, !dbg !134
  %call87 = call i64 @List.push(i64 %regs84, i64 %r.i6486), !dbg !134
  %regs88 = load i64, ptr %regs, align 8, !dbg !134
  %call89 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr), i32 22, i1 true, i1 true), !dbg !134
  %r.i6490 = ptrtoint ptr %call89 to i64, !dbg !134
  %call91 = call i64 @List.push(i64 %regs88, i64 %r.i6490), !dbg !134
  %regs92 = load i64, ptr %regs, align 8, !dbg !134
  %call93 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr), i32 23, i1 true, i1 true), !dbg !134
  %r.i6494 = ptrtoint ptr %call93 to i64, !dbg !134
  %call95 = call i64 @List.push(i64 %regs92, i64 %r.i6494), !dbg !134
  %regs96 = load i64, ptr %regs, align 8, !dbg !134
  %call97 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr), i32 24, i1 true, i1 true), !dbg !134
  %r.i6498 = ptrtoint ptr %call97 to i64, !dbg !134
  %call99 = call i64 @List.push(i64 %regs96, i64 %r.i6498), !dbg !134
  %regs100 = load i64, ptr %regs, align 8, !dbg !134
  %call101 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr), i32 25, i1 true, i1 true), !dbg !134
  %r.i64102 = ptrtoint ptr %call101 to i64, !dbg !134
  %call103 = call i64 @List.push(i64 %regs100, i64 %r.i64102), !dbg !134
  %regs104 = load i64, ptr %regs, align 8, !dbg !134
  %call105 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr), i32 26, i1 true, i1 true), !dbg !134
  %r.i64106 = ptrtoint ptr %call105 to i64, !dbg !134
  %call107 = call i64 @List.push(i64 %regs104, i64 %r.i64106), !dbg !134
  %regs108 = load i64, ptr %regs, align 8, !dbg !134
  %call109 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr), i32 27, i1 true, i1 true), !dbg !134
  %r.i64110 = ptrtoint ptr %call109 to i64, !dbg !134
  %call111 = call i64 @List.push(i64 %regs108, i64 %r.i64110), !dbg !134
  %regs112 = load i64, ptr %regs, align 8, !dbg !134
  %call113 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr), i32 28, i1 false, i1 true), !dbg !134
  %r.i64114 = ptrtoint ptr %call113 to i64, !dbg !134
  %call115 = call i64 @List.push(i64 %regs112, i64 %r.i64114), !dbg !134
  %regs116 = load i64, ptr %regs, align 8, !dbg !134
  %call117 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr), i32 29, i1 false, i1 true), !dbg !134
  %r.i64118 = ptrtoint ptr %call117 to i64, !dbg !134
  %call119 = call i64 @List.push(i64 %regs116, i64 %r.i64118), !dbg !134
  %regs120 = load i64, ptr %regs, align 8, !dbg !134
  %call121 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), i32 30, i1 false, i1 true), !dbg !134
  %r.i64122 = ptrtoint ptr %call121 to i64, !dbg !134
  %call123 = call i64 @List.push(i64 %regs120, i64 %r.i64122), !dbg !134
  %regs124 = load i64, ptr %regs, align 8, !dbg !134
  %call125 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr), i32 31, i1 false, i1 true), !dbg !134
  %r.i64126 = ptrtoint ptr %call125 to i64, !dbg !134
  %call127 = call i64 @List.push(i64 %regs124, i64 %r.i64126), !dbg !134
  %regs128 = load i64, ptr %regs, align 8, !dbg !136
  %ret.ptr = inttoptr i64 %regs128 to ptr, !dbg !136
  ret ptr %ret.ptr, !dbg !136
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define ptr @riscv_callee_saved_regs() !dbg !137 {
entry:
  %regs = alloca i64, align 8, !dbg !140
  %call = call i64 @List.new(), !dbg !140
  store i64 %call, ptr %regs, align 8, !dbg !140
    #dbg_declare(ptr %regs, !139, !DIExpression(), !141)
  %regs1 = load i64, ptr %regs, align 8, !dbg !140
  %call2 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr), i32 8, i1 true, i1 true), !dbg !140
  %r.i64 = ptrtoint ptr %call2 to i64, !dbg !140
  %call3 = call i64 @List.push(i64 %regs1, i64 %r.i64), !dbg !140
  %regs4 = load i64, ptr %regs, align 8, !dbg !140
  %call5 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr), i32 9, i1 true, i1 true), !dbg !140
  %r.i646 = ptrtoint ptr %call5 to i64, !dbg !140
  %call7 = call i64 @List.push(i64 %regs4, i64 %r.i646), !dbg !140
  %regs8 = load i64, ptr %regs, align 8, !dbg !140
  %call9 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64) to ptr), i32 18, i1 true, i1 true), !dbg !140
  %r.i6410 = ptrtoint ptr %call9 to i64, !dbg !140
  %call11 = call i64 @List.push(i64 %regs8, i64 %r.i6410), !dbg !140
  %regs12 = load i64, ptr %regs, align 8, !dbg !140
  %call13 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64) to ptr), i32 19, i1 true, i1 true), !dbg !140
  %r.i6414 = ptrtoint ptr %call13 to i64, !dbg !140
  %call15 = call i64 @List.push(i64 %regs12, i64 %r.i6414), !dbg !140
  %regs16 = load i64, ptr %regs, align 8, !dbg !140
  %call17 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64) to ptr), i32 20, i1 true, i1 true), !dbg !140
  %r.i6418 = ptrtoint ptr %call17 to i64, !dbg !140
  %call19 = call i64 @List.push(i64 %regs16, i64 %r.i6418), !dbg !140
  %regs20 = load i64, ptr %regs, align 8, !dbg !140
  %call21 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64) to ptr), i32 21, i1 true, i1 true), !dbg !140
  %r.i6422 = ptrtoint ptr %call21 to i64, !dbg !140
  %call23 = call i64 @List.push(i64 %regs20, i64 %r.i6422), !dbg !140
  %regs24 = load i64, ptr %regs, align 8, !dbg !140
  %call25 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64) to ptr), i32 22, i1 true, i1 true), !dbg !140
  %r.i6426 = ptrtoint ptr %call25 to i64, !dbg !140
  %call27 = call i64 @List.push(i64 %regs24, i64 %r.i6426), !dbg !140
  %regs28 = load i64, ptr %regs, align 8, !dbg !140
  %call29 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64) to ptr), i32 23, i1 true, i1 true), !dbg !140
  %r.i6430 = ptrtoint ptr %call29 to i64, !dbg !140
  %call31 = call i64 @List.push(i64 %regs28, i64 %r.i6430), !dbg !140
  %regs32 = load i64, ptr %regs, align 8, !dbg !140
  %call33 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64) to ptr), i32 24, i1 true, i1 true), !dbg !140
  %r.i6434 = ptrtoint ptr %call33 to i64, !dbg !140
  %call35 = call i64 @List.push(i64 %regs32, i64 %r.i6434), !dbg !140
  %regs36 = load i64, ptr %regs, align 8, !dbg !140
  %call37 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64) to ptr), i32 25, i1 true, i1 true), !dbg !140
  %r.i6438 = ptrtoint ptr %call37 to i64, !dbg !140
  %call39 = call i64 @List.push(i64 %regs36, i64 %r.i6438), !dbg !140
  %regs40 = load i64, ptr %regs, align 8, !dbg !140
  %call41 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64) to ptr), i32 26, i1 true, i1 true), !dbg !140
  %r.i6442 = ptrtoint ptr %call41 to i64, !dbg !140
  %call43 = call i64 @List.push(i64 %regs40, i64 %r.i6442), !dbg !140
  %regs44 = load i64, ptr %regs, align 8, !dbg !140
  %call45 = call ptr @make_rv_reg(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64) to ptr), ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64) to ptr), i32 27, i1 true, i1 true), !dbg !140
  %r.i6446 = ptrtoint ptr %call45 to i64, !dbg !140
  %call47 = call i64 @List.push(i64 %regs44, i64 %r.i6446), !dbg !140
  %regs48 = load i64, ptr %regs, align 8, !dbg !142
  %ret.ptr = inttoptr i64 %regs48 to ptr, !dbg !142
  ret ptr %ret.ptr, !dbg !142
}

define ptr @riscv_validate_platform(i64 %0, i64 %1) !dbg !143 {
entry:
  %variant = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %variant, align 8, !dbg !142
  %platform = alloca i64, align 8, !dbg !142
  store i64 %1, ptr %platform, align 8, !dbg !142
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64) to ptr), !dbg !144
}

define ptr @riscv_linker_flags(i64 %0, i64 %1) !dbg !145 {
entry:
  %variant = alloca i64, align 8, !dbg !144
  store i64 %0, ptr %variant, align 8, !dbg !144
  %platform = alloca i64, align 8, !dbg !144
  store i64 %1, ptr %platform, align 8, !dbg !144
  %flags = alloca i64, align 8, !dbg !150
  %call = call i64 @List.new(), !dbg !150
  store i64 %call, ptr %flags, align 8, !dbg !150
    #dbg_declare(ptr %flags, !147, !DIExpression(), !151)
  %platform1 = load i64, ptr %platform, align 8, !dbg !152
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !152
  %call2 = call i64 @riscv_platform_id(ptr %a.ptr), !dbg !152
  %pid = alloca i64, align 8, !dbg !152
  store i64 %call2, ptr %pid, align 8, !dbg !152
    #dbg_declare(ptr %pid, !148, !DIExpression(), !153)
  %variant3 = load i64, ptr %variant, align 8, !dbg !154
  %platform4 = load i64, ptr %platform, align 8, !dbg !154
  %a.ptr5 = inttoptr i64 %variant3 to ptr, !dbg !154
  %a.ptr6 = inttoptr i64 %platform4 to ptr, !dbg !154
  %call7 = call ptr @riscv_triple(ptr %a.ptr5, ptr %a.ptr6), !dbg !154
  %r.i64 = ptrtoint ptr %call7 to i64, !dbg !154
  %triple = alloca i64, align 8, !dbg !154
  store i64 %r.i64, ptr %triple, align 8, !dbg !154
    #dbg_declare(ptr %triple, !149, !DIExpression(), !155)
  %eq = icmp eq i64 %call2, 0, !dbg !154
  %eq.i64 = zext i1 %eq to i64, !dbg !154
  %cond = trunc i64 %eq.i64 to i1, !dbg !154
  br i1 %cond, label %then, label %else, !dbg !154

then:                                             ; preds = %entry
  %flags8 = load i64, ptr %flags, align 8, !dbg !154
  %call9 = call i64 @List.push(i64 %flags8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !154
  %flags10 = load i64, ptr %flags, align 8, !dbg !154
  %call11 = call i64 @List.push(i64 %flags10, i64 %r.i64), !dbg !154
  %flags12 = load i64, ptr %flags, align 8, !dbg !154
  %call13 = call i64 @List.push(i64 %flags12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !154
  %flags14 = load i64, ptr %flags, align 8, !dbg !154
  %call15 = call i64 @List.push(i64 %flags14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !154
  %flags16 = load i64, ptr %flags, align 8, !dbg !154
  %call17 = call i64 @List.push(i64 %flags16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !154
  br label %merge, !dbg !154

else:                                             ; preds = %entry
  br label %merge, !dbg !154

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call17, %then ], [ 0, %else ], !dbg !154
  %eq18 = icmp eq i64 %call2, 1, !dbg !154
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !154
  %cond20 = trunc i64 %eq.i6419 to i1, !dbg !154
  br i1 %cond20, label %then21, label %else22, !dbg !154

then21:                                           ; preds = %merge
  %flags24 = load i64, ptr %flags, align 8, !dbg !154
  %call25 = call i64 @List.push(i64 %flags24, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !154
  %flags26 = load i64, ptr %flags, align 8, !dbg !154
  %call27 = call i64 @List.push(i64 %flags26, i64 %r.i64), !dbg !154
  %flags28 = load i64, ptr %flags, align 8, !dbg !154
  %call29 = call i64 @List.push(i64 %flags28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !154
  %flags30 = load i64, ptr %flags, align 8, !dbg !154
  %call31 = call i64 @List.push(i64 %flags30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !154
  br label %merge23, !dbg !154

else22:                                           ; preds = %merge
  br label %merge23, !dbg !154

merge23:                                          ; preds = %else22, %then21
  %ifval32 = phi i64 [ %call31, %then21 ], [ 0, %else22 ], !dbg !154
  %eq33 = icmp eq i64 %call2, 2, !dbg !154
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !154
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !154
  br i1 %cond35, label %then36, label %else37, !dbg !154

then36:                                           ; preds = %merge23
  %flags39 = load i64, ptr %flags, align 8, !dbg !154
  %call40 = call i64 @List.push(i64 %flags39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !154
  %flags41 = load i64, ptr %flags, align 8, !dbg !154
  %call42 = call i64 @List.push(i64 %flags41, i64 %r.i64), !dbg !154
  %flags43 = load i64, ptr %flags, align 8, !dbg !154
  %call44 = call i64 @List.push(i64 %flags43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !154
  %flags45 = load i64, ptr %flags, align 8, !dbg !154
  %call46 = call i64 @List.push(i64 %flags45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !154
  br label %merge38, !dbg !154

else37:                                           ; preds = %merge23
  br label %merge38, !dbg !154

merge38:                                          ; preds = %else37, %then36
  %ifval47 = phi i64 [ %call46, %then36 ], [ 0, %else37 ], !dbg !154
  %eq48 = icmp eq i64 %call2, 3, !dbg !154
  %eq.i6449 = zext i1 %eq48 to i64, !dbg !154
  %cond50 = trunc i64 %eq.i6449 to i1, !dbg !154
  br i1 %cond50, label %then51, label %else52, !dbg !154

then51:                                           ; preds = %merge38
  %flags54 = load i64, ptr %flags, align 8, !dbg !154
  %call55 = call i64 @List.push(i64 %flags54, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !154
  %flags56 = load i64, ptr %flags, align 8, !dbg !154
  %call57 = call i64 @List.push(i64 %flags56, i64 %r.i64), !dbg !154
  %flags58 = load i64, ptr %flags, align 8, !dbg !154
  %call59 = call i64 @List.push(i64 %flags58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !154
  %flags60 = load i64, ptr %flags, align 8, !dbg !154
  %call61 = call i64 @List.push(i64 %flags60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64)), !dbg !154
  br label %merge53, !dbg !154

else52:                                           ; preds = %merge38
  br label %merge53, !dbg !154

merge53:                                          ; preds = %else52, %then51
  %ifval62 = phi i64 [ %call61, %then51 ], [ 0, %else52 ], !dbg !154
  %eq63 = icmp eq i64 %call2, 4, !dbg !154
  %eq.i6464 = zext i1 %eq63 to i64, !dbg !154
  %cond65 = trunc i64 %eq.i6464 to i1, !dbg !154
  br i1 %cond65, label %then66, label %else67, !dbg !154

then66:                                           ; preds = %merge53
  %flags69 = load i64, ptr %flags, align 8, !dbg !154
  %call70 = call i64 @List.push(i64 %flags69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !154
  %flags71 = load i64, ptr %flags, align 8, !dbg !154
  %call72 = call i64 @List.push(i64 %flags71, i64 %r.i64), !dbg !154
  %flags73 = load i64, ptr %flags, align 8, !dbg !154
  %call74 = call i64 @List.push(i64 %flags73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64)), !dbg !154
  %flags75 = load i64, ptr %flags, align 8, !dbg !154
  %call76 = call i64 @List.push(i64 %flags75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !154
  br label %merge68, !dbg !154

else67:                                           ; preds = %merge53
  br label %merge68, !dbg !154

merge68:                                          ; preds = %else67, %then66
  %ifval77 = phi i64 [ %call76, %then66 ], [ 0, %else67 ], !dbg !154
  %flags78 = load i64, ptr %flags, align 8, !dbg !156
  %ret.ptr = inttoptr i64 %flags78 to ptr, !dbg !156
  ret ptr %ret.ptr, !dbg !156
}

define ptr @riscv_default_features(i64 %0) !dbg !157 {
entry:
  %variant = alloca i64, align 8, !dbg !156
  store i64 %0, ptr %variant, align 8, !dbg !156
  %feats = alloca i64, align 8, !dbg !161
  %call = call i64 @List.new(), !dbg !161
  store i64 %call, ptr %feats, align 8, !dbg !161
    #dbg_declare(ptr %feats, !159, !DIExpression(), !162)
  %variant1 = load i64, ptr %variant, align 8, !dbg !163
  %a.ptr = inttoptr i64 %variant1 to ptr, !dbg !163
  %call2 = call i64 @riscv_variant_id(ptr %a.ptr), !dbg !163
  %vid = alloca i64, align 8, !dbg !163
  store i64 %call2, ptr %vid, align 8, !dbg !163
    #dbg_declare(ptr %vid, !160, !DIExpression(), !164)
  %ne = icmp ne i64 %call2, 0, !dbg !163
  %ne.i64 = zext i1 %ne to i64, !dbg !163
  %cond = trunc i64 %ne.i64 to i1, !dbg !163
  br i1 %cond, label %then, label %else, !dbg !163

then:                                             ; preds = %entry
  %ne3 = icmp ne i64 %call2, 4, !dbg !163
  %ne.i644 = zext i1 %ne3 to i64, !dbg !163
  %cond5 = trunc i64 %ne.i644 to i1, !dbg !163
  br i1 %cond5, label %then6, label %else7, !dbg !163

else:                                             ; preds = %entry
  br label %merge, !dbg !163

merge:                                            ; preds = %else, %merge8
  %ifval11 = phi i64 [ %ifval, %merge8 ], [ 0, %else ], !dbg !163
  %eq = icmp eq i64 %call2, 6, !dbg !163
  %eq.i64 = zext i1 %eq to i64, !dbg !163
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !163
  br i1 %cond12, label %then13, label %else14, !dbg !163

then6:                                            ; preds = %then
  %feats9 = load i64, ptr %feats, align 8, !dbg !163
  %call10 = call i64 @List.push(i64 %feats9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64)), !dbg !163
  br label %merge8, !dbg !163

else7:                                            ; preds = %then
  br label %merge8, !dbg !163

merge8:                                           ; preds = %else7, %then6
  %ifval = phi i64 [ %call10, %then6 ], [ 0, %else7 ], !dbg !163
  br label %merge, !dbg !163

then13:                                           ; preds = %merge
  %feats16 = load i64, ptr %feats, align 8, !dbg !163
  %call17 = call i64 @List.push(i64 %feats16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64)), !dbg !163
  br label %merge15, !dbg !163

else14:                                           ; preds = %merge
  br label %merge15, !dbg !163

merge15:                                          ; preds = %else14, %then13
  %ifval18 = phi i64 [ %call17, %then13 ], [ 0, %else14 ], !dbg !163
  %eq19 = icmp eq i64 %call2, 7, !dbg !163
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !163
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !163
  br i1 %cond21, label %then22, label %else23, !dbg !163

then22:                                           ; preds = %merge15
  %feats25 = load i64, ptr %feats, align 8, !dbg !163
  %call26 = call i64 @List.push(i64 %feats25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64)), !dbg !163
  br label %merge24, !dbg !163

else23:                                           ; preds = %merge15
  br label %merge24, !dbg !163

merge24:                                          ; preds = %else23, %then22
  %ifval27 = phi i64 [ %call26, %then22 ], [ 0, %else23 ], !dbg !163
  %eq28 = icmp eq i64 %call2, 3, !dbg !163
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !163
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !163
  br i1 %cond30, label %then31, label %else32, !dbg !163

then31:                                           ; preds = %merge24
  %feats34 = load i64, ptr %feats, align 8, !dbg !163
  %call35 = call i64 @List.push(i64 %feats34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64)), !dbg !163
  br label %merge33, !dbg !163

else32:                                           ; preds = %merge24
  br label %merge33, !dbg !163

merge33:                                          ; preds = %else32, %then31
  %ifval36 = phi i64 [ %call35, %then31 ], [ 0, %else32 ], !dbg !163
  %eq37 = icmp eq i64 %call2, 7, !dbg !163
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !163
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !163
  br i1 %cond39, label %then40, label %else41, !dbg !163

then40:                                           ; preds = %merge33
  %feats43 = load i64, ptr %feats, align 8, !dbg !163
  %call44 = call i64 @List.push(i64 %feats43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64)), !dbg !163
  br label %merge42, !dbg !163

else41:                                           ; preds = %merge33
  br label %merge42, !dbg !163

merge42:                                          ; preds = %else41, %then40
  %ifval45 = phi i64 [ %call44, %then40 ], [ 0, %else41 ], !dbg !163
  %eq46 = icmp eq i64 %call2, 7, !dbg !163
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !163
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !163
  br i1 %cond48, label %then49, label %else50, !dbg !163

then49:                                           ; preds = %merge42
  %feats52 = load i64, ptr %feats, align 8, !dbg !163
  %call53 = call i64 @List.push(i64 %feats52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64)), !dbg !163
  br label %merge51, !dbg !163

else50:                                           ; preds = %merge42
  br label %merge51, !dbg !163

merge51:                                          ; preds = %else50, %then49
  %ifval54 = phi i64 [ %call53, %then49 ], [ 0, %else50 ], !dbg !163
  %eq55 = icmp eq i64 %call2, 2, !dbg !163
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !163
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !163
  br i1 %cond57, label %then58, label %else59, !dbg !163

then58:                                           ; preds = %merge51
  %feats61 = load i64, ptr %feats, align 8, !dbg !163
  %call62 = call i64 @List.push(i64 %feats61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64)), !dbg !163
  br label %merge60, !dbg !163

else59:                                           ; preds = %merge51
  br label %merge60, !dbg !163

merge60:                                          ; preds = %else59, %then58
  %ifval63 = phi i64 [ %call62, %then58 ], [ 0, %else59 ], !dbg !163
  %eq64 = icmp eq i64 %call2, 3, !dbg !163
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !163
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !163
  br i1 %cond66, label %then67, label %else68, !dbg !163

then67:                                           ; preds = %merge60
  %feats70 = load i64, ptr %feats, align 8, !dbg !163
  %call71 = call i64 @List.push(i64 %feats70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64)), !dbg !163
  br label %merge69, !dbg !163

else68:                                           ; preds = %merge60
  br label %merge69, !dbg !163

merge69:                                          ; preds = %else68, %then67
  %ifval72 = phi i64 [ %call71, %then67 ], [ 0, %else68 ], !dbg !163
  %eq73 = icmp eq i64 %call2, 6, !dbg !163
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !163
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !163
  br i1 %cond75, label %then76, label %else77, !dbg !163

then76:                                           ; preds = %merge69
  %feats79 = load i64, ptr %feats, align 8, !dbg !163
  %call80 = call i64 @List.push(i64 %feats79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64)), !dbg !163
  br label %merge78, !dbg !163

else77:                                           ; preds = %merge69
  br label %merge78, !dbg !163

merge78:                                          ; preds = %else77, %then76
  %ifval81 = phi i64 [ %call80, %then76 ], [ 0, %else77 ], !dbg !163
  %eq82 = icmp eq i64 %call2, 7, !dbg !163
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !163
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !163
  br i1 %cond84, label %then85, label %else86, !dbg !163

then85:                                           ; preds = %merge78
  %feats88 = load i64, ptr %feats, align 8, !dbg !163
  %call89 = call i64 @List.push(i64 %feats88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64)), !dbg !163
  br label %merge87, !dbg !163

else86:                                           ; preds = %merge78
  br label %merge87, !dbg !163

merge87:                                          ; preds = %else86, %then85
  %ifval90 = phi i64 [ %call89, %then85 ], [ 0, %else86 ], !dbg !163
  %eq91 = icmp eq i64 %call2, 3, !dbg !163
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !163
  %cond93 = trunc i64 %eq.i6492 to i1, !dbg !163
  br i1 %cond93, label %then94, label %else95, !dbg !163

then94:                                           ; preds = %merge87
  %feats97 = load i64, ptr %feats, align 8, !dbg !163
  %call98 = call i64 @List.push(i64 %feats97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64)), !dbg !163
  br label %merge96, !dbg !163

else95:                                           ; preds = %merge87
  br label %merge96, !dbg !163

merge96:                                          ; preds = %else95, %then94
  %ifval99 = phi i64 [ %call98, %then94 ], [ 0, %else95 ], !dbg !163
  %eq100 = icmp eq i64 %call2, 7, !dbg !163
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !163
  %cond102 = trunc i64 %eq.i64101 to i1, !dbg !163
  br i1 %cond102, label %then103, label %else104, !dbg !163

then103:                                          ; preds = %merge96
  %feats106 = load i64, ptr %feats, align 8, !dbg !163
  %call107 = call i64 @List.push(i64 %feats106, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64)), !dbg !163
  br label %merge105, !dbg !163

else104:                                          ; preds = %merge96
  br label %merge105, !dbg !163

merge105:                                         ; preds = %else104, %then103
  %ifval108 = phi i64 [ %call107, %then103 ], [ 0, %else104 ], !dbg !163
  %eq109 = icmp eq i64 %call2, 7, !dbg !163
  %eq.i64110 = zext i1 %eq109 to i64, !dbg !163
  %cond111 = trunc i64 %eq.i64110 to i1, !dbg !163
  br i1 %cond111, label %then112, label %else113, !dbg !163

then112:                                          ; preds = %merge105
  %feats115 = load i64, ptr %feats, align 8, !dbg !163
  %call116 = call i64 @List.push(i64 %feats115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64)), !dbg !163
  br label %merge114, !dbg !163

else113:                                          ; preds = %merge105
  br label %merge114, !dbg !163

merge114:                                         ; preds = %else113, %then112
  %ifval117 = phi i64 [ %call116, %then112 ], [ 0, %else113 ], !dbg !163
  %feats118 = load i64, ptr %feats, align 8, !dbg !165
  %ret.ptr = inttoptr i64 %feats118 to ptr, !dbg !165
  ret ptr %ret.ptr, !dbg !165
}

define ptr @riscv_panic_strategy(i64 %0) !dbg !166 {
entry:
  %platform = alloca i64, align 8, !dbg !165
  store i64 %0, ptr %platform, align 8, !dbg !165
  %platform1 = load i64, ptr %platform, align 8, !dbg !169
  %a.ptr = inttoptr i64 %platform1 to ptr, !dbg !169
  %call = call i64 @riscv_platform_id(ptr %a.ptr), !dbg !169
  %pid = alloca i64, align 8, !dbg !169
  store i64 %call, ptr %pid, align 8, !dbg !169
    #dbg_declare(ptr %pid, !168, !DIExpression(), !170)
  %eq = icmp eq i64 %call, 2, !dbg !169
  %eq.i64 = zext i1 %eq to i64, !dbg !169
  %cond = trunc i64 %eq.i64 to i1, !dbg !169
  br i1 %cond, label %then, label %else, !dbg !169

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64) to ptr), !dbg !171

else:                                             ; preds = %entry
  br label %merge, !dbg !171

merge:                                            ; preds = %else
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64) to ptr), !dbg !172
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/target/riscv.vl", directory: ".")
!2 = distinct !DISubprogram(name: "riscv_variant_id", linkageName: "riscv_variant_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 80, column: 36, scope: !2)
!6 = !DILocation(line: 82, column: 5, scope: !2)
!7 = !DILocation(line: 73, column: 36, scope: !2)
!8 = !DILocation(line: 74, column: 36, scope: !2)
!9 = !DILocation(line: 75, column: 36, scope: !2)
!10 = !DILocation(line: 76, column: 36, scope: !2)
!11 = !DILocation(line: 77, column: 36, scope: !2)
!12 = !DILocation(line: 78, column: 36, scope: !2)
!13 = !DILocation(line: 79, column: 36, scope: !2)
!14 = distinct !DISubprogram(name: "riscv_platform_id", linkageName: "riscv_platform_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 91, column: 42, scope: !14)
!16 = !DILocation(line: 93, column: 5, scope: !14)
!17 = !DILocation(line: 87, column: 42, scope: !14)
!18 = !DILocation(line: 88, column: 42, scope: !14)
!19 = !DILocation(line: 89, column: 42, scope: !14)
!20 = !DILocation(line: 90, column: 42, scope: !14)
!21 = distinct !DISubprogram(name: "is_rv64", linkageName: "is_rv64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 97, column: 19, scope: !21)
!23 = !DILocation(line: 98, column: 5, scope: !21)
!24 = distinct !DISubprogram(name: "riscv_triple", linkageName: "riscv_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !25)
!25 = !{!26, !28}
!26 = !DILocalVariable(name: "vid", scope: !24, file: !1, line: 102, type: !27)
!27 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!28 = !DILocalVariable(name: "pid", scope: !24, file: !1, line: 103, type: !27)
!29 = !DILocation(line: 102, column: 5, scope: !24)
!30 = !DILocation(line: 102, scope: !24)
!31 = !DILocation(line: 103, column: 5, scope: !24)
!32 = !DILocation(line: 103, scope: !24)
!33 = !DILocation(line: 110, column: 9, scope: !24)
!34 = !DILocation(line: 105, column: 23, scope: !24)
!35 = !DILocation(line: 106, column: 23, scope: !24)
!36 = !DILocation(line: 107, column: 23, scope: !24)
!37 = !DILocation(line: 108, column: 23, scope: !24)
!38 = !DILocation(line: 109, column: 23, scope: !24)
!39 = !DILocation(line: 112, column: 19, scope: !24)
!40 = !DILocation(line: 113, column: 19, scope: !24)
!41 = !DILocation(line: 114, column: 19, scope: !24)
!42 = !DILocation(line: 115, column: 19, scope: !24)
!43 = !DILocation(line: 116, column: 19, scope: !24)
!44 = !DILocation(line: 117, column: 5, scope: !24)
!45 = distinct !DISubprogram(name: "riscv_variant_name", linkageName: "riscv_variant_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47}
!47 = !DILocalVariable(name: "vid", scope: !45, file: !1, line: 121, type: !27)
!48 = !DILocation(line: 121, column: 5, scope: !45)
!49 = !DILocation(line: 121, scope: !45)
!50 = !DILocation(line: 122, column: 19, scope: !45)
!51 = !DILocation(line: 123, column: 19, scope: !45)
!52 = !DILocation(line: 124, column: 19, scope: !45)
!53 = !DILocation(line: 125, column: 19, scope: !45)
!54 = !DILocation(line: 126, column: 19, scope: !45)
!55 = !DILocation(line: 127, column: 19, scope: !45)
!56 = !DILocation(line: 128, column: 19, scope: !45)
!57 = !DILocation(line: 129, column: 19, scope: !45)
!58 = !DILocation(line: 130, column: 5, scope: !45)
!59 = distinct !DISubprogram(name: "riscv_platform_name", linkageName: "riscv_platform_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61}
!61 = !DILocalVariable(name: "pid", scope: !59, file: !1, line: 134, type: !27)
!62 = !DILocation(line: 134, column: 5, scope: !59)
!63 = !DILocation(line: 134, scope: !59)
!64 = !DILocation(line: 135, column: 19, scope: !59)
!65 = !DILocation(line: 136, column: 19, scope: !59)
!66 = !DILocation(line: 137, column: 19, scope: !59)
!67 = !DILocation(line: 138, column: 19, scope: !59)
!68 = !DILocation(line: 139, column: 19, scope: !59)
!69 = !DILocation(line: 140, column: 5, scope: !59)
!70 = distinct !DISubprogram(name: "riscv_target_caps", linkageName: "riscv_target_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72, !73, !74}
!72 = !DILocalVariable(name: "vid", scope: !70, file: !1, line: 144, type: !27)
!73 = !DILocalVariable(name: "xlen", scope: !70, file: !1, line: 145, type: !27)
!74 = !DILocalVariable(name: "caps", scope: !70, file: !1, line: 147, type: !27)
!75 = !DILocation(line: 144, column: 5, scope: !70)
!76 = !DILocation(line: 144, scope: !70)
!77 = !DILocation(line: 145, column: 5, scope: !70)
!78 = !DILocation(line: 145, scope: !70)
!79 = !DILocation(line: 146, column: 28, scope: !70)
!80 = !DILocation(line: 147, column: 5, scope: !70)
!81 = !DILocation(line: 147, scope: !70)
!82 = !DILocation(line: 157, column: 34, scope: !70)
!83 = !DILocation(line: 160, column: 30, scope: !70)
!84 = !DILocation(line: 161, column: 30, scope: !70)
!85 = !DILocation(line: 163, column: 30, scope: !70)
!86 = !DILocation(line: 164, column: 30, scope: !70)
!87 = !DILocation(line: 166, column: 30, scope: !70)
!88 = !DILocation(line: 168, column: 30, scope: !70)
!89 = !DILocation(line: 169, column: 30, scope: !70)
!90 = !DILocation(line: 170, column: 30, scope: !70)
!91 = !DILocation(line: 171, column: 30, scope: !70)
!92 = !DILocation(line: 173, column: 34, scope: !70)
!93 = !DILocation(line: 174, column: 34, scope: !70)
!94 = !DILocation(line: 176, column: 37, scope: !70)
!95 = !DILocation(line: 177, column: 5, scope: !70)
!96 = distinct !DISubprogram(name: "riscv_abi_info", linkageName: "riscv_abi_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !97)
!97 = !{!98, !99, !100, !101, !102}
!98 = !DILocalVariable(name: "vid", scope: !96, file: !1, line: 181, type: !27)
!99 = !DILocalVariable(name: "xlen", scope: !96, file: !1, line: 182, type: !27)
!100 = !DILocalVariable(name: "flen", scope: !96, file: !1, line: 184, type: !27)
!101 = !DILocalVariable(name: "float_arg_regs", scope: !96, file: !1, line: 185, type: !27)
!102 = !DILocalVariable(name: "abi_name", scope: !96, file: !1, line: 186, type: !27)
!103 = !DILocation(line: 181, column: 5, scope: !96)
!104 = !DILocation(line: 181, scope: !96)
!105 = !DILocation(line: 182, column: 5, scope: !96)
!106 = !DILocation(line: 182, scope: !96)
!107 = !DILocation(line: 183, column: 28, scope: !96)
!108 = !DILocation(line: 184, column: 5, scope: !96)
!109 = !DILocation(line: 184, scope: !96)
!110 = !DILocation(line: 185, column: 5, scope: !96)
!111 = !DILocation(line: 185, scope: !96)
!112 = !DILocation(line: 186, column: 5, scope: !96)
!113 = !DILocation(line: 186, scope: !96)
!114 = !DILocation(line: 187, column: 32, scope: !96)
!115 = !DILocation(line: 189, column: 14, scope: !96)
!116 = !DILocation(line: 190, column: 24, scope: !96)
!117 = !DILocation(line: 191, column: 18, scope: !96)
!118 = !DILocation(line: 194, column: 14, scope: !96)
!119 = !DILocation(line: 195, column: 24, scope: !96)
!120 = !DILocation(line: 196, column: 18, scope: !96)
!121 = !DILocation(line: 198, column: 5, scope: !96)
!122 = distinct !DISubprogram(name: "riscv_data_layout", linkageName: "riscv_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !123)
!123 = !{!124}
!124 = !DILocalVariable(name: "vid", scope: !122, file: !1, line: 207, type: !27)
!125 = !DILocation(line: 207, column: 5, scope: !122)
!126 = !DILocation(line: 207, scope: !122)
!127 = !DILocation(line: 209, column: 9, scope: !122)
!128 = !DILocation(line: 215, column: 5, scope: !122)
!129 = distinct !DISubprogram(name: "make_rv_reg", linkageName: "make_rv_reg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!130 = !DILocation(line: 224, column: 5, scope: !129)
!131 = distinct !DISubprogram(name: "riscv_gp_registers", linkageName: "riscv_gp_registers", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133}
!133 = !DILocalVariable(name: "regs", scope: !131, file: !1, line: 231, type: !27)
!134 = !DILocation(line: 231, column: 5, scope: !131)
!135 = !DILocation(line: 231, scope: !131)
!136 = !DILocation(line: 264, column: 5, scope: !131)
!137 = distinct !DISubprogram(name: "riscv_callee_saved_regs", linkageName: "riscv_callee_saved_regs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139}
!139 = !DILocalVariable(name: "regs", scope: !137, file: !1, line: 269, type: !27)
!140 = !DILocation(line: 269, column: 5, scope: !137)
!141 = !DILocation(line: 269, scope: !137)
!142 = !DILocation(line: 282, column: 5, scope: !137)
!143 = distinct !DISubprogram(name: "riscv_validate_platform", linkageName: "riscv_validate_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!144 = !DILocation(line: 288, column: 5, scope: !143)
!145 = distinct !DISubprogram(name: "riscv_linker_flags", linkageName: "riscv_linker_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !146)
!146 = !{!147, !148, !149}
!147 = !DILocalVariable(name: "flags", scope: !145, file: !1, line: 292, type: !27)
!148 = !DILocalVariable(name: "pid", scope: !145, file: !1, line: 293, type: !27)
!149 = !DILocalVariable(name: "triple", scope: !145, file: !1, line: 294, type: !27)
!150 = !DILocation(line: 292, column: 5, scope: !145)
!151 = !DILocation(line: 292, scope: !145)
!152 = !DILocation(line: 293, column: 5, scope: !145)
!153 = !DILocation(line: 293, scope: !145)
!154 = !DILocation(line: 294, column: 5, scope: !145)
!155 = !DILocation(line: 294, scope: !145)
!156 = !DILocation(line: 326, column: 5, scope: !145)
!157 = distinct !DISubprogram(name: "riscv_default_features", linkageName: "riscv_default_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !158)
!158 = !{!159, !160}
!159 = !DILocalVariable(name: "feats", scope: !157, file: !1, line: 330, type: !27)
!160 = !DILocalVariable(name: "vid", scope: !157, file: !1, line: 331, type: !27)
!161 = !DILocation(line: 330, column: 5, scope: !157)
!162 = !DILocation(line: 330, scope: !157)
!163 = !DILocation(line: 331, column: 5, scope: !157)
!164 = !DILocation(line: 331, scope: !157)
!165 = !DILocation(line: 347, column: 5, scope: !157)
!166 = distinct !DISubprogram(name: "riscv_panic_strategy", linkageName: "riscv_panic_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !167)
!167 = !{!168}
!168 = !DILocalVariable(name: "pid", scope: !166, file: !1, line: 351, type: !27)
!169 = !DILocation(line: 351, column: 5, scope: !166)
!170 = !DILocation(line: 351, scope: !166)
!171 = !DILocation(line: 352, column: 19, scope: !166)
!172 = !DILocation(line: 353, column: 5, scope: !166)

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

declare i64 @println(i64)

declare i64 @eprintln(i64)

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

define i64 @RiscvTargetCaps.__field_get_xlen(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %xlen = load i64, ptr %f.ptr, align 8
  ret i64 %xlen
}

define i64 @RiscvTargetCaps.__field_set_xlen(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_m(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %has_m = load i64, ptr %f.ptr, align 8
  ret i64 %has_m
}

define i64 @RiscvTargetCaps.__field_set_has_m(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_a(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %has_a = load i64, ptr %f.ptr, align 8
  ret i64 %has_a
}

define i64 @RiscvTargetCaps.__field_set_has_a(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_f(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %has_f = load i64, ptr %f.ptr, align 8
  ret i64 %has_f
}

define i64 @RiscvTargetCaps.__field_set_has_f(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_d(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %has_d = load i64, ptr %f.ptr, align 8
  ret i64 %has_d
}

define i64 @RiscvTargetCaps.__field_set_has_d(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_c(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %has_c = load i64, ptr %f.ptr, align 8
  ret i64 %has_c
}

define i64 @RiscvTargetCaps.__field_set_has_c(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_v(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %has_v = load i64, ptr %f.ptr, align 8
  ret i64 %has_v
}

define i64 @RiscvTargetCaps.__field_set_has_v(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_b(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %has_b = load i64, ptr %f.ptr, align 8
  ret i64 %has_b
}

define i64 @RiscvTargetCaps.__field_set_has_b(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_zicsr(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %has_zicsr = load i64, ptr %f.ptr, align 8
  ret i64 %has_zicsr
}

define i64 @RiscvTargetCaps.__field_set_has_zicsr(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_zifencei(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %has_zifencei = load i64, ptr %f.ptr, align 8
  ret i64 %has_zifencei
}

define i64 @RiscvTargetCaps.__field_set_has_zifencei(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_pmp(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %has_pmp = load i64, ptr %f.ptr, align 8
  ret i64 %has_pmp
}

define i64 @RiscvTargetCaps.__field_set_has_pmp(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_num_pmp_regions(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %num_pmp_regions = load i64, ptr %f.ptr, align 8
  ret i64 %num_pmp_regions
}

define i64 @RiscvTargetCaps.__field_set_num_pmp_regions(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_smode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  %has_smode = load i64, ptr %f.ptr, align 8
  ret i64 %has_smode
}

define i64 @RiscvTargetCaps.__field_set_has_smode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvTargetCaps.__field_get_has_hmode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  %has_hmode = load i64, ptr %f.ptr, align 8
  ret i64 %has_hmode
}

define i64 @RiscvTargetCaps.__field_set_has_hmode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvAbiInfo.__field_get_xlen(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %xlen = load i64, ptr %f.ptr, align 8
  ret i64 %xlen
}

define i64 @RiscvAbiInfo.__field_set_xlen(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvAbiInfo.__field_get_flen(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %flen = load i64, ptr %f.ptr, align 8
  ret i64 %flen
}

define i64 @RiscvAbiInfo.__field_set_flen(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvAbiInfo.__field_get_int_arg_regs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %int_arg_regs = load i64, ptr %f.ptr, align 8
  ret i64 %int_arg_regs
}

define i64 @RiscvAbiInfo.__field_set_int_arg_regs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvAbiInfo.__field_get_float_arg_regs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %float_arg_regs = load i64, ptr %f.ptr, align 8
  ret i64 %float_arg_regs
}

define i64 @RiscvAbiInfo.__field_set_float_arg_regs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvAbiInfo.__field_get_stack_alignment(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %stack_alignment = load i64, ptr %f.ptr, align 8
  ret i64 %stack_alignment
}

define i64 @RiscvAbiInfo.__field_set_stack_alignment(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvAbiInfo.__field_get_return_regs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %return_regs = load i64, ptr %f.ptr, align 8
  ret i64 %return_regs
}

define i64 @RiscvAbiInfo.__field_set_return_regs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvAbiInfo.__field_get_abi_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %abi_name = load i64, ptr %f.ptr, align 8
  ret i64 %abi_name
}

define i64 @RiscvAbiInfo.__field_set_abi_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_endianness(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %endianness = load i64, ptr %f.ptr, align 8
  ret i64 %endianness
}

define i64 @RiscvDataLayout.__field_set_endianness(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_pointer_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %pointer_size = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_size
}

define i64 @RiscvDataLayout.__field_set_pointer_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_pointer_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pointer_align = load i64, ptr %f.ptr, align 8
  ret i64 %pointer_align
}

define i64 @RiscvDataLayout.__field_set_pointer_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_i32_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %i32_align = load i64, ptr %f.ptr, align 8
  ret i64 %i32_align
}

define i64 @RiscvDataLayout.__field_set_i32_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_i64_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %i64_align = load i64, ptr %f.ptr, align 8
  ret i64 %i64_align
}

define i64 @RiscvDataLayout.__field_set_i64_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_f32_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %f32_align = load i64, ptr %f.ptr, align 8
  ret i64 %f32_align
}

define i64 @RiscvDataLayout.__field_set_f32_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_f64_align(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %f64_align = load i64, ptr %f.ptr, align 8
  ret i64 %f64_align
}

define i64 @RiscvDataLayout.__field_set_f64_align(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvDataLayout.__field_get_llvm_data_layout(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %llvm_data_layout = load i64, ptr %f.ptr, align 8
  ret i64 %llvm_data_layout
}

define i64 @RiscvDataLayout.__field_set_llvm_data_layout(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvRegister.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @RiscvRegister.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvRegister.__field_get_abi_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %abi_name = load i64, ptr %f.ptr, align 8
  ret i64 %abi_name
}

define i64 @RiscvRegister.__field_set_abi_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvRegister.__field_get_number(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %number = load i64, ptr %f.ptr, align 8
  ret i64 %number
}

define i64 @RiscvRegister.__field_set_number(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvRegister.__field_get_callee_saved(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %callee_saved = load i64, ptr %f.ptr, align 8
  ret i64 %callee_saved
}

define i64 @RiscvRegister.__field_set_callee_saved(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @RiscvRegister.__field_get_allocatable(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %allocatable = load i64, ptr %f.ptr, align 8
  ret i64 %allocatable
}

define i64 @RiscvRegister.__field_set_allocatable(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @riscv_variant_id(i64 %0) !dbg !2 {
entry:
  %v = alloca i64, align 8
  store i64 %0, ptr %v, align 8
  %v1 = load i64, ptr %v, align 8, !tbaa !5
  %match.res = alloca i64, align 8
  store i64 0, ptr %match.res, align 8
  %tag = and i64 %v1, 255
  %match.cmp = icmp eq i64 %tag, 0
  br i1 %match.cmp, label %match.arm, label %match.next

match.end:                                        ; preds = %match.next19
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
  br i1 %match.cmp18, label %match.arm17, label %match.next19, !dbg !16

match.arm17:                                      ; preds = %match.next16
  ret i64 6, !dbg !17

match.next19:                                     ; preds = %match.next16
  %match.cmp21 = icmp eq i64 %tag, 7, !dbg !17
  br i1 %match.cmp21, label %match.arm20, label %match.end, !dbg !17

match.arm20:                                      ; preds = %match.next19
  ret i64 7, !dbg !9
}

define i64 @riscv_platform_id(i64 %0) !dbg !18 {
entry:
  %p = alloca i64, align 8, !dbg !10
  store i64 %0, ptr %p, align 8, !dbg !10
  %p1 = load i64, ptr %p, align 8, !dbg !10, !tbaa !5
  %match.res = alloca i64, align 8, !dbg !10
  store i64 0, ptr %match.res, align 8, !dbg !10
  %tag = and i64 %p1, 255, !dbg !10
  %match.cmp = icmp eq i64 %tag, 0, !dbg !10
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !10

match.end:                                        ; preds = %match.next10
  %match.val = load i64, ptr %match.res, align 8, !dbg !19
  ret i64 99, !dbg !20

match.arm:                                        ; preds = %entry
  ret i64 0, !dbg !21

match.next:                                       ; preds = %entry
  %match.cmp3 = icmp eq i64 %tag, 1, !dbg !21
  br i1 %match.cmp3, label %match.arm2, label %match.next4, !dbg !21

match.arm2:                                       ; preds = %match.next
  ret i64 1, !dbg !22

match.next4:                                      ; preds = %match.next
  %match.cmp6 = icmp eq i64 %tag, 2, !dbg !22
  br i1 %match.cmp6, label %match.arm5, label %match.next7, !dbg !22

match.arm5:                                       ; preds = %match.next4
  ret i64 2, !dbg !23

match.next7:                                      ; preds = %match.next4
  %match.cmp9 = icmp eq i64 %tag, 3, !dbg !23
  br i1 %match.cmp9, label %match.arm8, label %match.next10, !dbg !23

match.arm8:                                       ; preds = %match.next7
  ret i64 3, !dbg !24

match.next10:                                     ; preds = %match.next7
  %match.cmp12 = icmp eq i64 %tag, 4, !dbg !24
  br i1 %match.cmp12, label %match.arm11, label %match.end, !dbg !24

match.arm11:                                      ; preds = %match.next10
  ret i64 4, !dbg !19
}

define internal i64 @is_rv64(i64 %0) !dbg !25 {
entry:
  %vid = alloca i64, align 8, !dbg !20
  store i64 %0, ptr %vid, align 8, !dbg !20
  %vid1 = load i64, ptr %vid, align 8, !dbg !20, !tbaa !5
  %ge = icmp sge i64 %vid1, 4, !dbg !20
  %ge.i64 = zext i1 %ge to i64, !dbg !20
  %cond = trunc i64 %ge.i64 to i1, !dbg !20
  br i1 %cond, label %then, label %else, !dbg !20

then:                                             ; preds = %entry
  ret i64 1, !dbg !26

else:                                             ; preds = %entry
  br label %merge, !dbg !26

merge:                                            ; preds = %else
  ret i64 0, !dbg !27
}

define i64 @riscv_triple(i64 %0, i64 %1) !dbg !28 {
entry:
  %variant = alloca i64, align 8, !dbg !27
  store i64 %0, ptr %variant, align 8, !dbg !27
  %platform = alloca i64, align 8, !dbg !27
  store i64 %1, ptr %platform, align 8, !dbg !27
  %variant1 = load i64, ptr %variant, align 8, !dbg !33, !tbaa !5
  %call = call i64 @riscv_variant_id(i64 %variant1), !dbg !33
  %vid = alloca i64, align 8, !dbg !33
  store i64 %call, ptr %vid, align 8, !dbg !33
    #dbg_declare(ptr %vid, !30, !DIExpression(), !34)
  %platform2 = load i64, ptr %platform, align 8, !dbg !35, !tbaa !5
  %call3 = call i64 @riscv_platform_id(i64 %platform2), !dbg !35
  %pid = alloca i64, align 8, !dbg !35
  store i64 %call3, ptr %pid, align 8, !dbg !35
    #dbg_declare(ptr %pid, !32, !DIExpression(), !36)
  %call4 = call i64 @is_rv64(i64 %call), !dbg !35
  %cond = trunc i64 %call4 to i1, !dbg !35
  br i1 %cond, label %then, label %else, !dbg !35

then:                                             ; preds = %entry
  %eq = icmp eq i64 %call3, 0, !dbg !35
  %eq.i64 = zext i1 %eq to i64, !dbg !35
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !35
  br i1 %cond5, label %then6, label %else7, !dbg !35

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else
  %eq33 = icmp eq i64 %call3, 0, !dbg !37
  %eq.i6434 = zext i1 %eq33 to i64, !dbg !37
  %cond35 = trunc i64 %eq.i6434 to i1, !dbg !37
  br i1 %cond35, label %then36, label %else37, !dbg !37

then6:                                            ; preds = %then
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !38

else7:                                            ; preds = %then
  br label %merge8, !dbg !38

merge8:                                           ; preds = %else7
  %eq9 = icmp eq i64 %call3, 1, !dbg !38
  %eq.i6410 = zext i1 %eq9 to i64, !dbg !38
  %cond11 = trunc i64 %eq.i6410 to i1, !dbg !38
  br i1 %cond11, label %then12, label %else13, !dbg !38

then12:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !39

else13:                                           ; preds = %merge8
  br label %merge14, !dbg !39

merge14:                                          ; preds = %else13
  %eq15 = icmp eq i64 %call3, 2, !dbg !39
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !39
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !39
  br i1 %cond17, label %then18, label %else19, !dbg !39

then18:                                           ; preds = %merge14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !40

else19:                                           ; preds = %merge14
  br label %merge20, !dbg !40

merge20:                                          ; preds = %else19
  %eq21 = icmp eq i64 %call3, 3, !dbg !40
  %eq.i6422 = zext i1 %eq21 to i64, !dbg !40
  %cond23 = trunc i64 %eq.i6422 to i1, !dbg !40
  br i1 %cond23, label %then24, label %else25, !dbg !40

then24:                                           ; preds = %merge20
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !41

else25:                                           ; preds = %merge20
  br label %merge26, !dbg !41

merge26:                                          ; preds = %else25
  %eq27 = icmp eq i64 %call3, 4, !dbg !41
  %eq.i6428 = zext i1 %eq27 to i64, !dbg !41
  %cond29 = trunc i64 %eq.i6428 to i1, !dbg !41
  br i1 %cond29, label %then30, label %else31, !dbg !41

then30:                                           ; preds = %merge26
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !42

else31:                                           ; preds = %merge26
  br label %merge32, !dbg !42

merge32:                                          ; preds = %else31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !37

then36:                                           ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !43

else37:                                           ; preds = %merge
  br label %merge38, !dbg !43

merge38:                                          ; preds = %else37
  %eq39 = icmp eq i64 %call3, 1, !dbg !43
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !43
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !43
  br i1 %cond41, label %then42, label %else43, !dbg !43

then42:                                           ; preds = %merge38
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !44

else43:                                           ; preds = %merge38
  br label %merge44, !dbg !44

merge44:                                          ; preds = %else43
  %eq45 = icmp eq i64 %call3, 2, !dbg !44
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !44
  %cond47 = trunc i64 %eq.i6446 to i1, !dbg !44
  br i1 %cond47, label %then48, label %else49, !dbg !44

then48:                                           ; preds = %merge44
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !45

else49:                                           ; preds = %merge44
  br label %merge50, !dbg !45

merge50:                                          ; preds = %else49
  %eq51 = icmp eq i64 %call3, 3, !dbg !45
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !45
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !45
  br i1 %cond53, label %then54, label %else55, !dbg !45

then54:                                           ; preds = %merge50
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !46

else55:                                           ; preds = %merge50
  br label %merge56, !dbg !46

merge56:                                          ; preds = %else55
  %eq57 = icmp eq i64 %call3, 4, !dbg !46
  %eq.i6458 = zext i1 %eq57 to i64, !dbg !46
  %cond59 = trunc i64 %eq.i6458 to i1, !dbg !46
  br i1 %cond59, label %then60, label %else61, !dbg !46

then60:                                           ; preds = %merge56
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !47

else61:                                           ; preds = %merge56
  br label %merge62, !dbg !47

merge62:                                          ; preds = %else61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !48
}

define i64 @riscv_variant_name(i64 %0) !dbg !49 {
entry:
  %variant = alloca i64, align 8, !dbg !48
  store i64 %0, ptr %variant, align 8, !dbg !48
  %variant1 = load i64, ptr %variant, align 8, !dbg !52, !tbaa !5
  %call = call i64 @riscv_variant_id(i64 %variant1), !dbg !52
  %vid = alloca i64, align 8, !dbg !52
  store i64 %call, ptr %vid, align 8, !dbg !52
    #dbg_declare(ptr %vid, !51, !DIExpression(), !53)
  %eq = icmp eq i64 %call, 0, !dbg !52
  %eq.i64 = zext i1 %eq to i64, !dbg !52
  %cond = trunc i64 %eq.i64 to i1, !dbg !52
  br i1 %cond, label %then, label %else, !dbg !52

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !54

else:                                             ; preds = %entry
  br label %merge, !dbg !54

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !54
  %eq.i643 = zext i1 %eq2 to i64, !dbg !54
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !54
  br i1 %cond4, label %then5, label %else6, !dbg !54

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !55

else6:                                            ; preds = %merge
  br label %merge7, !dbg !55

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !55
  %eq.i649 = zext i1 %eq8 to i64, !dbg !55
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !55
  br i1 %cond10, label %then11, label %else12, !dbg !55

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !56

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !56

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !56
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !56
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !56
  br i1 %cond16, label %then17, label %else18, !dbg !56

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !57

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !57

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !57
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !57
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !57
  br i1 %cond22, label %then23, label %else24, !dbg !57

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !58

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !58

merge25:                                          ; preds = %else24
  %eq26 = icmp eq i64 %call, 5, !dbg !58
  %eq.i6427 = zext i1 %eq26 to i64, !dbg !58
  %cond28 = trunc i64 %eq.i6427 to i1, !dbg !58
  br i1 %cond28, label %then29, label %else30, !dbg !58

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !59

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !59

merge31:                                          ; preds = %else30
  %eq32 = icmp eq i64 %call, 6, !dbg !59
  %eq.i6433 = zext i1 %eq32 to i64, !dbg !59
  %cond34 = trunc i64 %eq.i6433 to i1, !dbg !59
  br i1 %cond34, label %then35, label %else36, !dbg !59

then35:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !60

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !60

merge37:                                          ; preds = %else36
  %eq38 = icmp eq i64 %call, 7, !dbg !60
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !60
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !60
  br i1 %cond40, label %then41, label %else42, !dbg !60

then41:                                           ; preds = %merge37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !61

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !61

merge43:                                          ; preds = %else42
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), !dbg !62
}

define i64 @riscv_platform_name(i64 %0) !dbg !63 {
entry:
  %platform = alloca i64, align 8, !dbg !62
  store i64 %0, ptr %platform, align 8, !dbg !62
  %platform1 = load i64, ptr %platform, align 8, !dbg !66, !tbaa !5
  %call = call i64 @riscv_platform_id(i64 %platform1), !dbg !66
  %pid = alloca i64, align 8, !dbg !66
  store i64 %call, ptr %pid, align 8, !dbg !66
    #dbg_declare(ptr %pid, !65, !DIExpression(), !67)
  %eq = icmp eq i64 %call, 0, !dbg !66
  %eq.i64 = zext i1 %eq to i64, !dbg !66
  %cond = trunc i64 %eq.i64 to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !68

else:                                             ; preds = %entry
  br label %merge, !dbg !68

merge:                                            ; preds = %else
  %eq2 = icmp eq i64 %call, 1, !dbg !68
  %eq.i643 = zext i1 %eq2 to i64, !dbg !68
  %cond4 = trunc i64 %eq.i643 to i1, !dbg !68
  br i1 %cond4, label %then5, label %else6, !dbg !68

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), !dbg !69

else6:                                            ; preds = %merge
  br label %merge7, !dbg !69

merge7:                                           ; preds = %else6
  %eq8 = icmp eq i64 %call, 2, !dbg !69
  %eq.i649 = zext i1 %eq8 to i64, !dbg !69
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !69
  br i1 %cond10, label %then11, label %else12, !dbg !69

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !70

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !70

merge13:                                          ; preds = %else12
  %eq14 = icmp eq i64 %call, 3, !dbg !70
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !70
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !70
  br i1 %cond16, label %then17, label %else18, !dbg !70

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64), !dbg !71

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !71

merge19:                                          ; preds = %else18
  %eq20 = icmp eq i64 %call, 4, !dbg !71
  %eq.i6421 = zext i1 %eq20 to i64, !dbg !71
  %cond22 = trunc i64 %eq.i6421 to i1, !dbg !71
  br i1 %cond22, label %then23, label %else24, !dbg !71

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !72

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !72

merge25:                                          ; preds = %else24
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), !dbg !73
}

define i64 @riscv_target_caps(i64 %0) !dbg !74 {
entry:
  %variant = alloca i64, align 8, !dbg !73
  store i64 %0, ptr %variant, align 8, !dbg !73
  %variant1 = load i64, ptr %variant, align 8, !dbg !79, !tbaa !5
  %call = call i64 @riscv_variant_id(i64 %variant1), !dbg !79
  %vid = alloca i64, align 8, !dbg !79
  store i64 %call, ptr %vid, align 8, !dbg !79
    #dbg_declare(ptr %vid, !76, !DIExpression(), !80)
  %xlen = alloca i64, align 8, !dbg !81
  store i64 32, ptr %xlen, align 8, !dbg !81, !tbaa !5
    #dbg_declare(ptr %xlen, !77, !DIExpression(), !82)
  %call2 = call i64 @is_rv64(i64 %call), !dbg !81
  %cond = trunc i64 %call2 to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  store i64 64, ptr %xlen, align 8, !dbg !83, !tbaa !5
  br label %merge, !dbg !83

else:                                             ; preds = %entry
  br label %merge, !dbg !83

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 64, %then ], [ 0, %else ], !dbg !83
  %caps = alloca i64, align 8, !dbg !84
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !84
  %xlen3 = load i64, ptr %xlen, align 8, !dbg !84, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !84
  store i64 %xlen3, ptr %field, align 8, !dbg !84
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !84
  store i64 0, ptr %field4, align 8, !dbg !84
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !84
  store i64 0, ptr %field5, align 8, !dbg !84
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !84
  store i64 0, ptr %field6, align 8, !dbg !84
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !84
  store i64 0, ptr %field7, align 8, !dbg !84
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !84
  store i64 0, ptr %field8, align 8, !dbg !84
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !84
  store i64 0, ptr %field9, align 8, !dbg !84
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !84
  store i64 0, ptr %field10, align 8, !dbg !84
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !84
  store i64 0, ptr %field11, align 8, !dbg !84
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !84
  store i64 0, ptr %field12, align 8, !dbg !84
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !84
  store i64 0, ptr %field13, align 8, !dbg !84
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !84
  store i64 0, ptr %field14, align 8, !dbg !84
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !84
  store i64 0, ptr %field15, align 8, !dbg !84
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !84
  store i64 0, ptr %field16, align 8, !dbg !84
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !84
  store i64 %struct.i64, ptr %caps, align 8, !dbg !84, !tbaa !5
    #dbg_declare(ptr %caps, !78, !DIExpression(), !85)
  %ne = icmp ne i64 %call, 0, !dbg !84
  %ne.i64 = zext i1 %ne to i64, !dbg !84
  %cond17 = trunc i64 %ne.i64 to i1, !dbg !84
  br i1 %cond17, label %then18, label %else19, !dbg !84

then18:                                           ; preds = %merge
  %ne21 = icmp ne i64 %call, 4, !dbg !84
  %ne.i6422 = zext i1 %ne21 to i64, !dbg !84
  %cond23 = trunc i64 %ne.i6422 to i1, !dbg !84
  br i1 %cond23, label %then24, label %else25, !dbg !84

else19:                                           ; preds = %merge
  br label %merge20, !dbg !86

merge20:                                          ; preds = %else19, %merge26
  %ifval30 = phi i64 [ %ifval29, %merge26 ], [ 0, %else19 ], !dbg !86
  %eq = icmp eq i64 %call, 6, !dbg !86
  %eq.i64 = zext i1 %eq to i64, !dbg !86
  %cond31 = trunc i64 %eq.i64 to i1, !dbg !86
  br i1 %cond31, label %then32, label %else33, !dbg !86

then24:                                           ; preds = %then18
  %caps27 = load i64, ptr %caps, align 8, !dbg !86, !tbaa !5
  %s.ptr = inttoptr i64 %caps27 to ptr, !dbg !86
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !86
  store i64 1, ptr %field28, align 8, !dbg !86
  br label %merge26, !dbg !86

else25:                                           ; preds = %then18
  br label %merge26, !dbg !86

merge26:                                          ; preds = %else25, %then24
  %ifval29 = phi i64 [ 1, %then24 ], [ 0, %else25 ], !dbg !86
  br label %merge20, !dbg !86

then32:                                           ; preds = %merge20
  %caps35 = load i64, ptr %caps, align 8, !dbg !87, !tbaa !5
  %s.ptr36 = inttoptr i64 %caps35 to ptr, !dbg !87
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !87
  store i64 1, ptr %field37, align 8, !dbg !87
  br label %merge34, !dbg !87

else33:                                           ; preds = %merge20
  br label %merge34, !dbg !87

merge34:                                          ; preds = %else33, %then32
  %ifval38 = phi i64 [ 1, %then32 ], [ 0, %else33 ], !dbg !87
  %eq39 = icmp eq i64 %call, 7, !dbg !87
  %eq.i6440 = zext i1 %eq39 to i64, !dbg !87
  %cond41 = trunc i64 %eq.i6440 to i1, !dbg !87
  br i1 %cond41, label %then42, label %else43, !dbg !87

then42:                                           ; preds = %merge34
  %caps45 = load i64, ptr %caps, align 8, !dbg !88, !tbaa !5
  %s.ptr46 = inttoptr i64 %caps45 to ptr, !dbg !88
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 2, !dbg !88
  store i64 1, ptr %field47, align 8, !dbg !88
  br label %merge44, !dbg !88

else43:                                           ; preds = %merge34
  br label %merge44, !dbg !88

merge44:                                          ; preds = %else43, %then42
  %ifval48 = phi i64 [ 1, %then42 ], [ 0, %else43 ], !dbg !88
  %eq49 = icmp eq i64 %call, 3, !dbg !88
  %eq.i6450 = zext i1 %eq49 to i64, !dbg !88
  %cond51 = trunc i64 %eq.i6450 to i1, !dbg !88
  br i1 %cond51, label %then52, label %else53, !dbg !88

then52:                                           ; preds = %merge44
  %caps55 = load i64, ptr %caps, align 8, !dbg !89, !tbaa !5
  %s.ptr56 = inttoptr i64 %caps55 to ptr, !dbg !89
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 3, !dbg !89
  store i64 1, ptr %field57, align 8, !dbg !89
  br label %merge54, !dbg !89

else53:                                           ; preds = %merge44
  br label %merge54, !dbg !89

merge54:                                          ; preds = %else53, %then52
  %ifval58 = phi i64 [ 1, %then52 ], [ 0, %else53 ], !dbg !89
  %eq59 = icmp eq i64 %call, 7, !dbg !89
  %eq.i6460 = zext i1 %eq59 to i64, !dbg !89
  %cond61 = trunc i64 %eq.i6460 to i1, !dbg !89
  br i1 %cond61, label %then62, label %else63, !dbg !89

then62:                                           ; preds = %merge54
  %caps65 = load i64, ptr %caps, align 8, !dbg !90, !tbaa !5
  %s.ptr66 = inttoptr i64 %caps65 to ptr, !dbg !90
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 3, !dbg !90
  store i64 1, ptr %field67, align 8, !dbg !90
  br label %merge64, !dbg !90

else63:                                           ; preds = %merge54
  br label %merge64, !dbg !90

merge64:                                          ; preds = %else63, %then62
  %ifval68 = phi i64 [ 1, %then62 ], [ 0, %else63 ], !dbg !90
  %eq69 = icmp eq i64 %call, 7, !dbg !90
  %eq.i6470 = zext i1 %eq69 to i64, !dbg !90
  %cond71 = trunc i64 %eq.i6470 to i1, !dbg !90
  br i1 %cond71, label %then72, label %else73, !dbg !90

then72:                                           ; preds = %merge64
  %caps75 = load i64, ptr %caps, align 8, !dbg !91, !tbaa !5
  %s.ptr76 = inttoptr i64 %caps75 to ptr, !dbg !91
  %field77 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr76, i32 0, i32 4, !dbg !91
  store i64 1, ptr %field77, align 8, !dbg !91
  br label %merge74, !dbg !91

else73:                                           ; preds = %merge64
  br label %merge74, !dbg !91

merge74:                                          ; preds = %else73, %then72
  %ifval78 = phi i64 [ 1, %then72 ], [ 0, %else73 ], !dbg !91
  %eq79 = icmp eq i64 %call, 2, !dbg !91
  %eq.i6480 = zext i1 %eq79 to i64, !dbg !91
  %cond81 = trunc i64 %eq.i6480 to i1, !dbg !91
  br i1 %cond81, label %then82, label %else83, !dbg !91

then82:                                           ; preds = %merge74
  %caps85 = load i64, ptr %caps, align 8, !dbg !92, !tbaa !5
  %s.ptr86 = inttoptr i64 %caps85 to ptr, !dbg !92
  %field87 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr86, i32 0, i32 5, !dbg !92
  store i64 1, ptr %field87, align 8, !dbg !92
  br label %merge84, !dbg !92

else83:                                           ; preds = %merge74
  br label %merge84, !dbg !92

merge84:                                          ; preds = %else83, %then82
  %ifval88 = phi i64 [ 1, %then82 ], [ 0, %else83 ], !dbg !92
  %eq89 = icmp eq i64 %call, 3, !dbg !92
  %eq.i6490 = zext i1 %eq89 to i64, !dbg !92
  %cond91 = trunc i64 %eq.i6490 to i1, !dbg !92
  br i1 %cond91, label %then92, label %else93, !dbg !92

then92:                                           ; preds = %merge84
  %caps95 = load i64, ptr %caps, align 8, !dbg !93, !tbaa !5
  %s.ptr96 = inttoptr i64 %caps95 to ptr, !dbg !93
  %field97 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 5, !dbg !93
  store i64 1, ptr %field97, align 8, !dbg !93
  br label %merge94, !dbg !93

else93:                                           ; preds = %merge84
  br label %merge94, !dbg !93

merge94:                                          ; preds = %else93, %then92
  %ifval98 = phi i64 [ 1, %then92 ], [ 0, %else93 ], !dbg !93
  %eq99 = icmp eq i64 %call, 6, !dbg !93
  %eq.i64100 = zext i1 %eq99 to i64, !dbg !93
  %cond101 = trunc i64 %eq.i64100 to i1, !dbg !93
  br i1 %cond101, label %then102, label %else103, !dbg !93

then102:                                          ; preds = %merge94
  %caps105 = load i64, ptr %caps, align 8, !dbg !94, !tbaa !5
  %s.ptr106 = inttoptr i64 %caps105 to ptr, !dbg !94
  %field107 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr106, i32 0, i32 5, !dbg !94
  store i64 1, ptr %field107, align 8, !dbg !94
  br label %merge104, !dbg !94

else103:                                          ; preds = %merge94
  br label %merge104, !dbg !94

merge104:                                         ; preds = %else103, %then102
  %ifval108 = phi i64 [ 1, %then102 ], [ 0, %else103 ], !dbg !94
  %eq109 = icmp eq i64 %call, 7, !dbg !94
  %eq.i64110 = zext i1 %eq109 to i64, !dbg !94
  %cond111 = trunc i64 %eq.i64110 to i1, !dbg !94
  br i1 %cond111, label %then112, label %else113, !dbg !94

then112:                                          ; preds = %merge104
  %caps115 = load i64, ptr %caps, align 8, !dbg !95, !tbaa !5
  %s.ptr116 = inttoptr i64 %caps115 to ptr, !dbg !95
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 5, !dbg !95
  store i64 1, ptr %field117, align 8, !dbg !95
  br label %merge114, !dbg !95

else113:                                          ; preds = %merge104
  br label %merge114, !dbg !95

merge114:                                         ; preds = %else113, %then112
  %ifval118 = phi i64 [ 1, %then112 ], [ 0, %else113 ], !dbg !95
  %eq119 = icmp eq i64 %call, 3, !dbg !95
  %eq.i64120 = zext i1 %eq119 to i64, !dbg !95
  %cond121 = trunc i64 %eq.i64120 to i1, !dbg !95
  br i1 %cond121, label %then122, label %else123, !dbg !95

then122:                                          ; preds = %merge114
  %caps125 = load i64, ptr %caps, align 8, !dbg !96, !tbaa !5
  %s.ptr126 = inttoptr i64 %caps125 to ptr, !dbg !96
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr126, i32 0, i32 8, !dbg !96
  store i64 1, ptr %field127, align 8, !dbg !96
  br label %merge124, !dbg !96

else123:                                          ; preds = %merge114
  br label %merge124, !dbg !96

merge124:                                         ; preds = %else123, %then122
  %ifval128 = phi i64 [ 1, %then122 ], [ 0, %else123 ], !dbg !96
  %eq129 = icmp eq i64 %call, 7, !dbg !96
  %eq.i64130 = zext i1 %eq129 to i64, !dbg !96
  %cond131 = trunc i64 %eq.i64130 to i1, !dbg !96
  br i1 %cond131, label %then132, label %else133, !dbg !96

then132:                                          ; preds = %merge124
  %caps135 = load i64, ptr %caps, align 8, !dbg !97, !tbaa !5
  %s.ptr136 = inttoptr i64 %caps135 to ptr, !dbg !97
  %field137 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr136, i32 0, i32 8, !dbg !97
  store i64 1, ptr %field137, align 8, !dbg !97
  br label %merge134, !dbg !97

else133:                                          ; preds = %merge124
  br label %merge134, !dbg !97

merge134:                                         ; preds = %else133, %then132
  %ifval138 = phi i64 [ 1, %then132 ], [ 0, %else133 ], !dbg !97
  %eq139 = icmp eq i64 %call, 7, !dbg !97
  %eq.i64140 = zext i1 %eq139 to i64, !dbg !97
  %cond141 = trunc i64 %eq.i64140 to i1, !dbg !97
  br i1 %cond141, label %then142, label %else143, !dbg !97

then142:                                          ; preds = %merge134
  %caps145 = load i64, ptr %caps, align 8, !dbg !98, !tbaa !5
  %s.ptr146 = inttoptr i64 %caps145 to ptr, !dbg !98
  %field147 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr146, i32 0, i32 9, !dbg !98
  store i64 1, ptr %field147, align 8, !dbg !98
  br label %merge144, !dbg !98

else143:                                          ; preds = %merge134
  br label %merge144, !dbg !98

merge144:                                         ; preds = %else143, %then142
  %ifval148 = phi i64 [ 1, %then142 ], [ 0, %else143 ], !dbg !98
  %caps149 = load i64, ptr %caps, align 8, !dbg !99, !tbaa !5
  ret i64 %caps149, !dbg !99
}

declare noalias ptr @malloc(i32)

define i64 @riscv_abi_info(i64 %0) !dbg !100 {
entry:
  %variant = alloca i64, align 8, !dbg !99
  store i64 %0, ptr %variant, align 8, !dbg !99
  %variant1 = load i64, ptr %variant, align 8, !dbg !107, !tbaa !5
  %call = call i64 @riscv_variant_id(i64 %variant1), !dbg !107
  %vid = alloca i64, align 8, !dbg !107
  store i64 %call, ptr %vid, align 8, !dbg !107
    #dbg_declare(ptr %vid, !102, !DIExpression(), !108)
  %xlen = alloca i64, align 8, !dbg !109
  store i64 32, ptr %xlen, align 8, !dbg !109, !tbaa !5
    #dbg_declare(ptr %xlen, !103, !DIExpression(), !110)
  %call2 = call i64 @is_rv64(i64 %call), !dbg !109
  %cond = trunc i64 %call2 to i1, !dbg !109
  br i1 %cond, label %then, label %else, !dbg !109

then:                                             ; preds = %entry
  store i64 64, ptr %xlen, align 8, !dbg !111, !tbaa !5
  br label %merge, !dbg !111

else:                                             ; preds = %entry
  br label %merge, !dbg !111

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 64, %then ], [ 0, %else ], !dbg !111
  %flen = alloca i64, align 8, !dbg !112
  store i64 0, ptr %flen, align 8, !dbg !112, !tbaa !5
    #dbg_declare(ptr %flen, !104, !DIExpression(), !113)
  %float_arg_regs = alloca i64, align 8, !dbg !114
  store i64 0, ptr %float_arg_regs, align 8, !dbg !114, !tbaa !5
    #dbg_declare(ptr %float_arg_regs, !105, !DIExpression(), !115)
  %abi_name = alloca i64, align 8, !dbg !116
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), ptr %abi_name, align 8, !dbg !116, !tbaa !5
    #dbg_declare(ptr %abi_name, !106, !DIExpression(), !117)
  %call3 = call i64 @is_rv64(i64 %call), !dbg !116
  %cond4 = trunc i64 %call3 to i1, !dbg !116
  br i1 %cond4, label %then5, label %else6, !dbg !116

then5:                                            ; preds = %merge
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %abi_name, align 8, !dbg !118, !tbaa !5
  br label %merge7, !dbg !118

else6:                                            ; preds = %merge
  br label %merge7, !dbg !118

merge7:                                           ; preds = %else6, %then5
  %ifval8 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), %then5 ], [ 0, %else6 ], !dbg !118
  %eq = icmp eq i64 %call, 3, !dbg !118
  %eq.i64 = zext i1 %eq to i64, !dbg !118
  %cond9 = trunc i64 %eq.i64 to i1, !dbg !118
  br i1 %cond9, label %then10, label %else11, !dbg !118

then10:                                           ; preds = %merge7
  store i64 32, ptr %flen, align 8, !dbg !119, !tbaa !5
  store i64 8, ptr %float_arg_regs, align 8, !dbg !120, !tbaa !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), ptr %abi_name, align 8, !dbg !121, !tbaa !5
  br label %merge12, !dbg !121

else11:                                           ; preds = %merge7
  br label %merge12, !dbg !121

merge12:                                          ; preds = %else11, %then10
  %ifval13 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), %then10 ], [ 0, %else11 ], !dbg !121
  %eq14 = icmp eq i64 %call, 7, !dbg !121
  %eq.i6415 = zext i1 %eq14 to i64, !dbg !121
  %cond16 = trunc i64 %eq.i6415 to i1, !dbg !121
  br i1 %cond16, label %then17, label %else18, !dbg !121

then17:                                           ; preds = %merge12
  store i64 64, ptr %flen, align 8, !dbg !122, !tbaa !5
  store i64 8, ptr %float_arg_regs, align 8, !dbg !123, !tbaa !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), ptr %abi_name, align 8, !dbg !124, !tbaa !5
  br label %merge19, !dbg !124

else18:                                           ; preds = %merge12
  br label %merge19, !dbg !124

merge19:                                          ; preds = %else18, %then17
  %ifval20 = phi i64 [ ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64), %then17 ], [ 0, %else18 ], !dbg !124
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !125
  %xlen21 = load i64, ptr %xlen, align 8, !dbg !125, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !125
  store i64 %xlen21, ptr %field, align 8, !dbg !125
  %flen22 = load i64, ptr %flen, align 8, !dbg !125, !tbaa !5
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !125
  store i64 %flen22, ptr %field23, align 8, !dbg !125
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !125
  store i64 8, ptr %field24, align 8, !dbg !125
  %float_arg_regs25 = load i64, ptr %float_arg_regs, align 8, !dbg !125, !tbaa !5
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !125
  store i64 %float_arg_regs25, ptr %field26, align 8, !dbg !125
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !125
  store i64 16, ptr %field27, align 8, !dbg !125
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !125
  store i64 2, ptr %field28, align 8, !dbg !125
  %abi_name29 = load i64, ptr %abi_name, align 8, !dbg !125, !tbaa !5
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !125
  store i64 %abi_name29, ptr %field30, align 8, !dbg !125
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !125
  ret i64 %struct.i64, !dbg !125
}

define i64 @riscv_data_layout(i64 %0) !dbg !126 {
entry:
  %variant = alloca i64, align 8, !dbg !125
  store i64 %0, ptr %variant, align 8, !dbg !125
  %variant1 = load i64, ptr %variant, align 8, !dbg !129, !tbaa !5
  %call = call i64 @riscv_variant_id(i64 %variant1), !dbg !129
  %vid = alloca i64, align 8, !dbg !129
  store i64 %call, ptr %vid, align 8, !dbg !129
    #dbg_declare(ptr %vid, !128, !DIExpression(), !130)
  %call2 = call i64 @is_rv64(i64 %call), !dbg !129
  %cond = trunc i64 %call2 to i1, !dbg !129
  br i1 %cond, label %then, label %else, !dbg !129

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !131
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !131
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !131
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !131
  store i64 8, ptr %field3, align 8, !dbg !131
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !131
  store i64 8, ptr %field4, align 8, !dbg !131
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !131
  store i64 4, ptr %field5, align 8, !dbg !131
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !131
  store i64 8, ptr %field6, align 8, !dbg !131
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !131
  store i64 4, ptr %field7, align 8, !dbg !131
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !131
  store i64 8, ptr %field8, align 8, !dbg !131
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !131
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !131
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !131
  ret i64 %struct.i64, !dbg !131

else:                                             ; preds = %entry
  br label %merge, !dbg !131

merge:                                            ; preds = %else
  %struct10 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !132
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 0, !dbg !132
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), ptr %field11, align 8, !dbg !132
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 1, !dbg !132
  store i64 4, ptr %field12, align 8, !dbg !132
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 2, !dbg !132
  store i64 4, ptr %field13, align 8, !dbg !132
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 3, !dbg !132
  store i64 4, ptr %field14, align 8, !dbg !132
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 4, !dbg !132
  store i64 8, ptr %field15, align 8, !dbg !132
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 5, !dbg !132
  store i64 4, ptr %field16, align 8, !dbg !132
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 6, !dbg !132
  store i64 8, ptr %field17, align 8, !dbg !132
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct10, i32 0, i32 7, !dbg !132
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), ptr %field18, align 8, !dbg !132
  %struct.i6419 = ptrtoint ptr %struct10 to i64, !dbg !132
  ret i64 %struct.i6419, !dbg !132
}

define internal i64 @make_rv_reg(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4) !dbg !133 {
entry:
  %name = alloca i64, align 8, !dbg !132
  store i64 %0, ptr %name, align 8, !dbg !132
  %abi_name = alloca i64, align 8, !dbg !132
  store i64 %1, ptr %abi_name, align 8, !dbg !132
  %number = alloca i64, align 8, !dbg !132
  store i64 %2, ptr %number, align 8, !dbg !132
  %callee_saved = alloca i64, align 8, !dbg !132
  store i64 %3, ptr %callee_saved, align 8, !dbg !132
  %allocatable = alloca i64, align 8, !dbg !132
  store i64 %4, ptr %allocatable, align 8, !dbg !132
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !134
  %name1 = load i64, ptr %name, align 8, !dbg !134, !tbaa !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !134
  store i64 %name1, ptr %field, align 8, !dbg !134
  %abi_name2 = load i64, ptr %abi_name, align 8, !dbg !134, !tbaa !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !134
  store i64 %abi_name2, ptr %field3, align 8, !dbg !134
  %number4 = load i64, ptr %number, align 8, !dbg !134, !tbaa !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !134
  store i64 %number4, ptr %field5, align 8, !dbg !134
  %callee_saved6 = load i64, ptr %callee_saved, align 8, !dbg !134, !tbaa !5
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !134
  store i64 %callee_saved6, ptr %field7, align 8, !dbg !134
  %allocatable8 = load i64, ptr %allocatable, align 8, !dbg !134, !tbaa !5
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !134
  store i64 %allocatable8, ptr %field9, align 8, !dbg !134
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !134
  ret i64 %struct.i64, !dbg !134
}

define i64 @riscv_gp_registers(i64 %0) !dbg !135 {
entry:
  %variant = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %variant, align 8, !dbg !134
  %regs = alloca i64, align 8, !dbg !138
  %call = call i64 @List.new(), !dbg !138
  store i64 %call, ptr %regs, align 8, !dbg !138, !tbaa !5
    #dbg_declare(ptr %regs, !137, !DIExpression(), !139)
  %regs1 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call2 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), i64 0, i64 0, i64 0), !dbg !138
  %call3 = call i64 @List.push(i64 %regs1, i64 %call2), !dbg !138
  %regs4 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call5 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), i64 1, i64 0, i64 0), !dbg !138
  %call6 = call i64 @List.push(i64 %regs4, i64 %call5), !dbg !138
  %regs7 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call8 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64), i64 2, i64 0, i64 0), !dbg !138
  %call9 = call i64 @List.push(i64 %regs7, i64 %call8), !dbg !138
  %regs10 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call11 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 3, i64 0, i64 0), !dbg !138
  %call12 = call i64 @List.push(i64 %regs10, i64 %call11), !dbg !138
  %regs13 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call14 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 4, i64 0, i64 0), !dbg !138
  %call15 = call i64 @List.push(i64 %regs13, i64 %call14), !dbg !138
  %regs16 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call17 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64), i64 5, i64 0, i64 1), !dbg !138
  %call18 = call i64 @List.push(i64 %regs16, i64 %call17), !dbg !138
  %regs19 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call20 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), i64 6, i64 0, i64 1), !dbg !138
  %call21 = call i64 @List.push(i64 %regs19, i64 %call20), !dbg !138
  %regs22 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call23 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 7, i64 0, i64 1), !dbg !138
  %call24 = call i64 @List.push(i64 %regs22, i64 %call23), !dbg !138
  %regs25 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call26 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 8, i64 1, i64 1), !dbg !138
  %call27 = call i64 @List.push(i64 %regs25, i64 %call26), !dbg !138
  %regs28 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call29 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), i64 9, i64 1, i64 1), !dbg !138
  %call30 = call i64 @List.push(i64 %regs28, i64 %call29), !dbg !138
  %regs31 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call32 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), i64 10, i64 0, i64 1), !dbg !138
  %call33 = call i64 @List.push(i64 %regs31, i64 %call32), !dbg !138
  %regs34 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call35 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64), i64 11, i64 0, i64 1), !dbg !138
  %call36 = call i64 @List.push(i64 %regs34, i64 %call35), !dbg !138
  %regs37 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call38 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64), i64 12, i64 0, i64 1), !dbg !138
  %call39 = call i64 @List.push(i64 %regs37, i64 %call38), !dbg !138
  %regs40 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call41 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), i64 13, i64 0, i64 1), !dbg !138
  %call42 = call i64 @List.push(i64 %regs40, i64 %call41), !dbg !138
  %regs43 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call44 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64), i64 14, i64 0, i64 1), !dbg !138
  %call45 = call i64 @List.push(i64 %regs43, i64 %call44), !dbg !138
  %regs46 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call47 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64), i64 15, i64 0, i64 1), !dbg !138
  %call48 = call i64 @List.push(i64 %regs46, i64 %call47), !dbg !138
  %regs49 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call50 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64), i64 16, i64 0, i64 1), !dbg !138
  %call51 = call i64 @List.push(i64 %regs49, i64 %call50), !dbg !138
  %regs52 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call53 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64), i64 17, i64 0, i64 1), !dbg !138
  %call54 = call i64 @List.push(i64 %regs52, i64 %call53), !dbg !138
  %regs55 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call56 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64), i64 18, i64 1, i64 1), !dbg !138
  %call57 = call i64 @List.push(i64 %regs55, i64 %call56), !dbg !138
  %regs58 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call59 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), i64 19, i64 1, i64 1), !dbg !138
  %call60 = call i64 @List.push(i64 %regs58, i64 %call59), !dbg !138
  %regs61 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call62 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), i64 20, i64 1, i64 1), !dbg !138
  %call63 = call i64 @List.push(i64 %regs61, i64 %call62), !dbg !138
  %regs64 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call65 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64), i64 21, i64 1, i64 1), !dbg !138
  %call66 = call i64 @List.push(i64 %regs64, i64 %call65), !dbg !138
  %regs67 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call68 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), i64 22, i64 1, i64 1), !dbg !138
  %call69 = call i64 @List.push(i64 %regs67, i64 %call68), !dbg !138
  %regs70 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call71 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), i64 23, i64 1, i64 1), !dbg !138
  %call72 = call i64 @List.push(i64 %regs70, i64 %call71), !dbg !138
  %regs73 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call74 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64), i64 24, i64 1, i64 1), !dbg !138
  %call75 = call i64 @List.push(i64 %regs73, i64 %call74), !dbg !138
  %regs76 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call77 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64), i64 25, i64 1, i64 1), !dbg !138
  %call78 = call i64 @List.push(i64 %regs76, i64 %call77), !dbg !138
  %regs79 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call80 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64), i64 26, i64 1, i64 1), !dbg !138
  %call81 = call i64 @List.push(i64 %regs79, i64 %call80), !dbg !138
  %regs82 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call83 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64), i64 27, i64 1, i64 1), !dbg !138
  %call84 = call i64 @List.push(i64 %regs82, i64 %call83), !dbg !138
  %regs85 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call86 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64), i64 28, i64 0, i64 1), !dbg !138
  %call87 = call i64 @List.push(i64 %regs85, i64 %call86), !dbg !138
  %regs88 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call89 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), i64 29, i64 0, i64 1), !dbg !138
  %call90 = call i64 @List.push(i64 %regs88, i64 %call89), !dbg !138
  %regs91 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call92 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64), i64 30, i64 0, i64 1), !dbg !138
  %call93 = call i64 @List.push(i64 %regs91, i64 %call92), !dbg !138
  %regs94 = load i64, ptr %regs, align 8, !dbg !138, !tbaa !5
  %call95 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64), i64 31, i64 0, i64 1), !dbg !138
  %call96 = call i64 @List.push(i64 %regs94, i64 %call95), !dbg !138
  %regs97 = load i64, ptr %regs, align 8, !dbg !140, !tbaa !5
  ret i64 %regs97, !dbg !140
}

declare i64 @List.new()

declare i64 @List.push(i64, i64)

define i64 @riscv_callee_saved_regs() !dbg !141 {
entry:
  %regs = alloca i64, align 8, !dbg !144
  %call = call i64 @List.new(), !dbg !144
  store i64 %call, ptr %regs, align 8, !dbg !144, !tbaa !5
    #dbg_declare(ptr %regs, !143, !DIExpression(), !145)
  %regs1 = load i64, ptr %regs, align 8, !dbg !144, !tbaa !5
  %call2 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), i64 8, i64 1, i64 1), !dbg !144
  %call3 = call i64 @List.push(i64 %regs1, i64 %call2), !dbg !144
  %regs4 = load i64, ptr %regs, align 8, !dbg !144, !tbaa !5
  %call5 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), i64 9, i64 1, i64 1), !dbg !144
  %call6 = call i64 @List.push(i64 %regs4, i64 %call5), !dbg !144
  %regs7 = load i64, ptr %regs, align 8, !dbg !144, !tbaa !5
  %call8 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64), i64 18, i64 1, i64 1), !dbg !144
  %call9 = call i64 @List.push(i64 %regs7, i64 %call8), !dbg !144
  %regs10 = load i64, ptr %regs, align 8, !dbg !144, !tbaa !5
  %call11 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64), i64 19, i64 1, i64 1), !dbg !144
  %call12 = call i64 @List.push(i64 %regs10, i64 %call11), !dbg !144
  %regs13 = load i64, ptr %regs, align 8, !dbg !144, !tbaa !5
  %call14 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64), i64 20, i64 1, i64 1), !dbg !144
  %call15 = call i64 @List.push(i64 %regs13, i64 %call14), !dbg !144
  %regs16 = load i64, ptr %regs, align 8, !dbg !144, !tbaa !5
  %call17 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64), i64 21, i64 1, i64 1), !dbg !144
  %call18 = call i64 @List.push(i64 %regs16, i64 %call17), !dbg !144
  %regs19 = load i64, ptr %regs, align 8, !dbg !144, !tbaa !5
  %call20 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64), i64 22, i64 1, i64 1), !dbg !144
  %call21 = call i64 @List.push(i64 %regs19, i64 %call20), !dbg !144
  %regs22 = load i64, ptr %regs, align 8, !dbg !144, !tbaa !5
  %call23 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64), i64 23, i64 1, i64 1), !dbg !144
  %call24 = call i64 @List.push(i64 %regs22, i64 %call23), !dbg !144
  %regs25 = load i64, ptr %regs, align 8, !dbg !144, !tbaa !5
  %call26 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64), i64 24, i64 1, i64 1), !dbg !144
  %call27 = call i64 @List.push(i64 %regs25, i64 %call26), !dbg !144
  %regs28 = load i64, ptr %regs, align 8, !dbg !144, !tbaa !5
  %call29 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64), i64 25, i64 1, i64 1), !dbg !144
  %call30 = call i64 @List.push(i64 %regs28, i64 %call29), !dbg !144
  %regs31 = load i64, ptr %regs, align 8, !dbg !144, !tbaa !5
  %call32 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64), i64 26, i64 1, i64 1), !dbg !144
  %call33 = call i64 @List.push(i64 %regs31, i64 %call32), !dbg !144
  %regs34 = load i64, ptr %regs, align 8, !dbg !144, !tbaa !5
  %call35 = call i64 @make_rv_reg(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64), i64 27, i64 1, i64 1), !dbg !144
  %call36 = call i64 @List.push(i64 %regs34, i64 %call35), !dbg !144
  %regs37 = load i64, ptr %regs, align 8, !dbg !146, !tbaa !5
  ret i64 %regs37, !dbg !146
}

define i64 @riscv_validate_platform(i64 %0, i64 %1) !dbg !147 {
entry:
  %variant = alloca i64, align 8, !dbg !146
  store i64 %0, ptr %variant, align 8, !dbg !146
  %platform = alloca i64, align 8, !dbg !146
  store i64 %1, ptr %platform, align 8, !dbg !146
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64), !dbg !148
}

define i64 @riscv_linker_flags(i64 %0, i64 %1) !dbg !149 {
entry:
  %variant = alloca i64, align 8, !dbg !148
  store i64 %0, ptr %variant, align 8, !dbg !148
  %platform = alloca i64, align 8, !dbg !148
  store i64 %1, ptr %platform, align 8, !dbg !148
  %flags = alloca i64, align 8, !dbg !154
  %call = call i64 @List.new(), !dbg !154
  store i64 %call, ptr %flags, align 8, !dbg !154, !tbaa !5
    #dbg_declare(ptr %flags, !151, !DIExpression(), !155)
  %platform1 = load i64, ptr %platform, align 8, !dbg !156, !tbaa !5
  %call2 = call i64 @riscv_platform_id(i64 %platform1), !dbg !156
  %pid = alloca i64, align 8, !dbg !156
  store i64 %call2, ptr %pid, align 8, !dbg !156
    #dbg_declare(ptr %pid, !152, !DIExpression(), !157)
  %variant3 = load i64, ptr %variant, align 8, !dbg !158, !tbaa !5
  %platform4 = load i64, ptr %platform, align 8, !dbg !158, !tbaa !5
  %call5 = call i64 @riscv_triple(i64 %variant3, i64 %platform4), !dbg !158
  %triple = alloca i64, align 8, !dbg !158
  store i64 %call5, ptr %triple, align 8, !dbg !158
    #dbg_declare(ptr %triple, !153, !DIExpression(), !159)
  %eq = icmp eq i64 %call2, 0, !dbg !158
  %eq.i64 = zext i1 %eq to i64, !dbg !158
  %cond = trunc i64 %eq.i64 to i1, !dbg !158
  br i1 %cond, label %then, label %else, !dbg !158

then:                                             ; preds = %entry
  %flags6 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call7 = call i64 @List.push(i64 %flags6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !158
  %flags8 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call9 = call i64 @List.push(i64 %flags8, i64 %call5), !dbg !158
  %flags10 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call11 = call i64 @List.push(i64 %flags10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !158
  %flags12 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call13 = call i64 @List.push(i64 %flags12, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !158
  %flags14 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call15 = call i64 @List.push(i64 %flags14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !158
  br label %merge, !dbg !158

else:                                             ; preds = %entry
  br label %merge, !dbg !158

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call15, %then ], [ 0, %else ], !dbg !158
  %eq16 = icmp eq i64 %call2, 1, !dbg !158
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !158
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !158
  br i1 %cond18, label %then19, label %else20, !dbg !158

then19:                                           ; preds = %merge
  %flags22 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call23 = call i64 @List.push(i64 %flags22, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !158
  %flags24 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call25 = call i64 @List.push(i64 %flags24, i64 %call5), !dbg !158
  %flags26 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call27 = call i64 @List.push(i64 %flags26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !158
  %flags28 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call29 = call i64 @List.push(i64 %flags28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !158
  br label %merge21, !dbg !158

else20:                                           ; preds = %merge
  br label %merge21, !dbg !158

merge21:                                          ; preds = %else20, %then19
  %ifval30 = phi i64 [ %call29, %then19 ], [ 0, %else20 ], !dbg !158
  %eq31 = icmp eq i64 %call2, 2, !dbg !158
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !158
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !158
  br i1 %cond33, label %then34, label %else35, !dbg !158

then34:                                           ; preds = %merge21
  %flags37 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call38 = call i64 @List.push(i64 %flags37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !158
  %flags39 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call40 = call i64 @List.push(i64 %flags39, i64 %call5), !dbg !158
  %flags41 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call42 = call i64 @List.push(i64 %flags41, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !158
  %flags43 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call44 = call i64 @List.push(i64 %flags43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !158
  br label %merge36, !dbg !158

else35:                                           ; preds = %merge21
  br label %merge36, !dbg !158

merge36:                                          ; preds = %else35, %then34
  %ifval45 = phi i64 [ %call44, %then34 ], [ 0, %else35 ], !dbg !158
  %eq46 = icmp eq i64 %call2, 3, !dbg !158
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !158
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !158
  br i1 %cond48, label %then49, label %else50, !dbg !158

then49:                                           ; preds = %merge36
  %flags52 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call53 = call i64 @List.push(i64 %flags52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !158
  %flags54 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call55 = call i64 @List.push(i64 %flags54, i64 %call5), !dbg !158
  %flags56 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call57 = call i64 @List.push(i64 %flags56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !158
  %flags58 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call59 = call i64 @List.push(i64 %flags58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64)), !dbg !158
  br label %merge51, !dbg !158

else50:                                           ; preds = %merge36
  br label %merge51, !dbg !158

merge51:                                          ; preds = %else50, %then49
  %ifval60 = phi i64 [ %call59, %then49 ], [ 0, %else50 ], !dbg !158
  %eq61 = icmp eq i64 %call2, 4, !dbg !158
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !158
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !158
  br i1 %cond63, label %then64, label %else65, !dbg !158

then64:                                           ; preds = %merge51
  %flags67 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call68 = call i64 @List.push(i64 %flags67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !158
  %flags69 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call70 = call i64 @List.push(i64 %flags69, i64 %call5), !dbg !158
  %flags71 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call72 = call i64 @List.push(i64 %flags71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64)), !dbg !158
  %flags73 = load i64, ptr %flags, align 8, !dbg !158, !tbaa !5
  %call74 = call i64 @List.push(i64 %flags73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !158
  br label %merge66, !dbg !158

else65:                                           ; preds = %merge51
  br label %merge66, !dbg !158

merge66:                                          ; preds = %else65, %then64
  %ifval75 = phi i64 [ %call74, %then64 ], [ 0, %else65 ], !dbg !158
  %flags76 = load i64, ptr %flags, align 8, !dbg !160, !tbaa !5
  ret i64 %flags76, !dbg !160
}

define i64 @riscv_default_features(i64 %0) !dbg !161 {
entry:
  %variant = alloca i64, align 8, !dbg !160
  store i64 %0, ptr %variant, align 8, !dbg !160
  %feats = alloca i64, align 8, !dbg !165
  %call = call i64 @List.new(), !dbg !165
  store i64 %call, ptr %feats, align 8, !dbg !165, !tbaa !5
    #dbg_declare(ptr %feats, !163, !DIExpression(), !166)
  %variant1 = load i64, ptr %variant, align 8, !dbg !167, !tbaa !5
  %call2 = call i64 @riscv_variant_id(i64 %variant1), !dbg !167
  %vid = alloca i64, align 8, !dbg !167
  store i64 %call2, ptr %vid, align 8, !dbg !167
    #dbg_declare(ptr %vid, !164, !DIExpression(), !168)
  %ne = icmp ne i64 %call2, 0, !dbg !167
  %ne.i64 = zext i1 %ne to i64, !dbg !167
  %cond = trunc i64 %ne.i64 to i1, !dbg !167
  br i1 %cond, label %then, label %else, !dbg !167

then:                                             ; preds = %entry
  %ne3 = icmp ne i64 %call2, 4, !dbg !167
  %ne.i644 = zext i1 %ne3 to i64, !dbg !167
  %cond5 = trunc i64 %ne.i644 to i1, !dbg !167
  br i1 %cond5, label %then6, label %else7, !dbg !167

else:                                             ; preds = %entry
  br label %merge, !dbg !167

merge:                                            ; preds = %else, %merge8
  %ifval11 = phi i64 [ %ifval, %merge8 ], [ 0, %else ], !dbg !167
  %eq = icmp eq i64 %call2, 6, !dbg !167
  %eq.i64 = zext i1 %eq to i64, !dbg !167
  %cond12 = trunc i64 %eq.i64 to i1, !dbg !167
  br i1 %cond12, label %then13, label %else14, !dbg !167

then6:                                            ; preds = %then
  %feats9 = load i64, ptr %feats, align 8, !dbg !167, !tbaa !5
  %call10 = call i64 @List.push(i64 %feats9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64)), !dbg !167
  br label %merge8, !dbg !167

else7:                                            ; preds = %then
  br label %merge8, !dbg !167

merge8:                                           ; preds = %else7, %then6
  %ifval = phi i64 [ %call10, %then6 ], [ 0, %else7 ], !dbg !167
  br label %merge, !dbg !167

then13:                                           ; preds = %merge
  %feats16 = load i64, ptr %feats, align 8, !dbg !167, !tbaa !5
  %call17 = call i64 @List.push(i64 %feats16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64)), !dbg !167
  br label %merge15, !dbg !167

else14:                                           ; preds = %merge
  br label %merge15, !dbg !167

merge15:                                          ; preds = %else14, %then13
  %ifval18 = phi i64 [ %call17, %then13 ], [ 0, %else14 ], !dbg !167
  %eq19 = icmp eq i64 %call2, 7, !dbg !167
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !167
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !167
  br i1 %cond21, label %then22, label %else23, !dbg !167

then22:                                           ; preds = %merge15
  %feats25 = load i64, ptr %feats, align 8, !dbg !167, !tbaa !5
  %call26 = call i64 @List.push(i64 %feats25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64)), !dbg !167
  br label %merge24, !dbg !167

else23:                                           ; preds = %merge15
  br label %merge24, !dbg !167

merge24:                                          ; preds = %else23, %then22
  %ifval27 = phi i64 [ %call26, %then22 ], [ 0, %else23 ], !dbg !167
  %eq28 = icmp eq i64 %call2, 3, !dbg !167
  %eq.i6429 = zext i1 %eq28 to i64, !dbg !167
  %cond30 = trunc i64 %eq.i6429 to i1, !dbg !167
  br i1 %cond30, label %then31, label %else32, !dbg !167

then31:                                           ; preds = %merge24
  %feats34 = load i64, ptr %feats, align 8, !dbg !167, !tbaa !5
  %call35 = call i64 @List.push(i64 %feats34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64)), !dbg !167
  br label %merge33, !dbg !167

else32:                                           ; preds = %merge24
  br label %merge33, !dbg !167

merge33:                                          ; preds = %else32, %then31
  %ifval36 = phi i64 [ %call35, %then31 ], [ 0, %else32 ], !dbg !167
  %eq37 = icmp eq i64 %call2, 7, !dbg !167
  %eq.i6438 = zext i1 %eq37 to i64, !dbg !167
  %cond39 = trunc i64 %eq.i6438 to i1, !dbg !167
  br i1 %cond39, label %then40, label %else41, !dbg !167

then40:                                           ; preds = %merge33
  %feats43 = load i64, ptr %feats, align 8, !dbg !167, !tbaa !5
  %call44 = call i64 @List.push(i64 %feats43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64)), !dbg !167
  br label %merge42, !dbg !167

else41:                                           ; preds = %merge33
  br label %merge42, !dbg !167

merge42:                                          ; preds = %else41, %then40
  %ifval45 = phi i64 [ %call44, %then40 ], [ 0, %else41 ], !dbg !167
  %eq46 = icmp eq i64 %call2, 7, !dbg !167
  %eq.i6447 = zext i1 %eq46 to i64, !dbg !167
  %cond48 = trunc i64 %eq.i6447 to i1, !dbg !167
  br i1 %cond48, label %then49, label %else50, !dbg !167

then49:                                           ; preds = %merge42
  %feats52 = load i64, ptr %feats, align 8, !dbg !167, !tbaa !5
  %call53 = call i64 @List.push(i64 %feats52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64)), !dbg !167
  br label %merge51, !dbg !167

else50:                                           ; preds = %merge42
  br label %merge51, !dbg !167

merge51:                                          ; preds = %else50, %then49
  %ifval54 = phi i64 [ %call53, %then49 ], [ 0, %else50 ], !dbg !167
  %eq55 = icmp eq i64 %call2, 2, !dbg !167
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !167
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !167
  br i1 %cond57, label %then58, label %else59, !dbg !167

then58:                                           ; preds = %merge51
  %feats61 = load i64, ptr %feats, align 8, !dbg !167, !tbaa !5
  %call62 = call i64 @List.push(i64 %feats61, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64)), !dbg !167
  br label %merge60, !dbg !167

else59:                                           ; preds = %merge51
  br label %merge60, !dbg !167

merge60:                                          ; preds = %else59, %then58
  %ifval63 = phi i64 [ %call62, %then58 ], [ 0, %else59 ], !dbg !167
  %eq64 = icmp eq i64 %call2, 3, !dbg !167
  %eq.i6465 = zext i1 %eq64 to i64, !dbg !167
  %cond66 = trunc i64 %eq.i6465 to i1, !dbg !167
  br i1 %cond66, label %then67, label %else68, !dbg !167

then67:                                           ; preds = %merge60
  %feats70 = load i64, ptr %feats, align 8, !dbg !167, !tbaa !5
  %call71 = call i64 @List.push(i64 %feats70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64)), !dbg !167
  br label %merge69, !dbg !167

else68:                                           ; preds = %merge60
  br label %merge69, !dbg !167

merge69:                                          ; preds = %else68, %then67
  %ifval72 = phi i64 [ %call71, %then67 ], [ 0, %else68 ], !dbg !167
  %eq73 = icmp eq i64 %call2, 6, !dbg !167
  %eq.i6474 = zext i1 %eq73 to i64, !dbg !167
  %cond75 = trunc i64 %eq.i6474 to i1, !dbg !167
  br i1 %cond75, label %then76, label %else77, !dbg !167

then76:                                           ; preds = %merge69
  %feats79 = load i64, ptr %feats, align 8, !dbg !167, !tbaa !5
  %call80 = call i64 @List.push(i64 %feats79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64)), !dbg !167
  br label %merge78, !dbg !167

else77:                                           ; preds = %merge69
  br label %merge78, !dbg !167

merge78:                                          ; preds = %else77, %then76
  %ifval81 = phi i64 [ %call80, %then76 ], [ 0, %else77 ], !dbg !167
  %eq82 = icmp eq i64 %call2, 7, !dbg !167
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !167
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !167
  br i1 %cond84, label %then85, label %else86, !dbg !167

then85:                                           ; preds = %merge78
  %feats88 = load i64, ptr %feats, align 8, !dbg !167, !tbaa !5
  %call89 = call i64 @List.push(i64 %feats88, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64)), !dbg !167
  br label %merge87, !dbg !167

else86:                                           ; preds = %merge78
  br label %merge87, !dbg !167

merge87:                                          ; preds = %else86, %then85
  %ifval90 = phi i64 [ %call89, %then85 ], [ 0, %else86 ], !dbg !167
  %eq91 = icmp eq i64 %call2, 3, !dbg !167
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !167
  %cond93 = trunc i64 %eq.i6492 to i1, !dbg !167
  br i1 %cond93, label %then94, label %else95, !dbg !167

then94:                                           ; preds = %merge87
  %feats97 = load i64, ptr %feats, align 8, !dbg !167, !tbaa !5
  %call98 = call i64 @List.push(i64 %feats97, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64)), !dbg !167
  br label %merge96, !dbg !167

else95:                                           ; preds = %merge87
  br label %merge96, !dbg !167

merge96:                                          ; preds = %else95, %then94
  %ifval99 = phi i64 [ %call98, %then94 ], [ 0, %else95 ], !dbg !167
  %eq100 = icmp eq i64 %call2, 7, !dbg !167
  %eq.i64101 = zext i1 %eq100 to i64, !dbg !167
  %cond102 = trunc i64 %eq.i64101 to i1, !dbg !167
  br i1 %cond102, label %then103, label %else104, !dbg !167

then103:                                          ; preds = %merge96
  %feats106 = load i64, ptr %feats, align 8, !dbg !167, !tbaa !5
  %call107 = call i64 @List.push(i64 %feats106, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64)), !dbg !167
  br label %merge105, !dbg !167

else104:                                          ; preds = %merge96
  br label %merge105, !dbg !167

merge105:                                         ; preds = %else104, %then103
  %ifval108 = phi i64 [ %call107, %then103 ], [ 0, %else104 ], !dbg !167
  %eq109 = icmp eq i64 %call2, 7, !dbg !167
  %eq.i64110 = zext i1 %eq109 to i64, !dbg !167
  %cond111 = trunc i64 %eq.i64110 to i1, !dbg !167
  br i1 %cond111, label %then112, label %else113, !dbg !167

then112:                                          ; preds = %merge105
  %feats115 = load i64, ptr %feats, align 8, !dbg !167, !tbaa !5
  %call116 = call i64 @List.push(i64 %feats115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64)), !dbg !167
  br label %merge114, !dbg !167

else113:                                          ; preds = %merge105
  br label %merge114, !dbg !167

merge114:                                         ; preds = %else113, %then112
  %ifval117 = phi i64 [ %call116, %then112 ], [ 0, %else113 ], !dbg !167
  %feats118 = load i64, ptr %feats, align 8, !dbg !169, !tbaa !5
  ret i64 %feats118, !dbg !169
}

define i64 @riscv_panic_strategy(i64 %0) !dbg !170 {
entry:
  %platform = alloca i64, align 8, !dbg !169
  store i64 %0, ptr %platform, align 8, !dbg !169
  %platform1 = load i64, ptr %platform, align 8, !dbg !173, !tbaa !5
  %call = call i64 @riscv_platform_id(i64 %platform1), !dbg !173
  %pid = alloca i64, align 8, !dbg !173
  store i64 %call, ptr %pid, align 8, !dbg !173
    #dbg_declare(ptr %pid, !172, !DIExpression(), !174)
  %eq = icmp eq i64 %call, 2, !dbg !173
  %eq.i64 = zext i1 %eq to i64, !dbg !173
  %cond = trunc i64 %eq.i64 to i1, !dbg !173
  br i1 %cond, label %then, label %else, !dbg !173

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64), !dbg !175

else:                                             ; preds = %entry
  br label %merge, !dbg !175

merge:                                            ; preds = %else
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64), !dbg !176
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/codegen/target/riscv.vl", directory: ".")
!2 = distinct !DISubprogram(name: "riscv_variant_id", linkageName: "riscv_variant_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 80, column: 36, scope: !2)
!10 = !DILocation(line: 82, column: 5, scope: !2)
!11 = !DILocation(line: 73, column: 36, scope: !2)
!12 = !DILocation(line: 74, column: 36, scope: !2)
!13 = !DILocation(line: 75, column: 36, scope: !2)
!14 = !DILocation(line: 76, column: 36, scope: !2)
!15 = !DILocation(line: 77, column: 36, scope: !2)
!16 = !DILocation(line: 78, column: 36, scope: !2)
!17 = !DILocation(line: 79, column: 36, scope: !2)
!18 = distinct !DISubprogram(name: "riscv_platform_id", linkageName: "riscv_platform_id", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 91, column: 42, scope: !18)
!20 = !DILocation(line: 93, column: 5, scope: !18)
!21 = !DILocation(line: 87, column: 42, scope: !18)
!22 = !DILocation(line: 88, column: 42, scope: !18)
!23 = !DILocation(line: 89, column: 42, scope: !18)
!24 = !DILocation(line: 90, column: 42, scope: !18)
!25 = distinct !DISubprogram(name: "is_rv64", linkageName: "is_rv64", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 97, column: 19, scope: !25)
!27 = !DILocation(line: 98, column: 5, scope: !25)
!28 = distinct !DISubprogram(name: "riscv_triple", linkageName: "riscv_triple", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !29)
!29 = !{!30, !32}
!30 = !DILocalVariable(name: "vid", scope: !28, file: !1, line: 102, type: !31)
!31 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!32 = !DILocalVariable(name: "pid", scope: !28, file: !1, line: 103, type: !31)
!33 = !DILocation(line: 102, column: 5, scope: !28)
!34 = !DILocation(line: 102, scope: !28)
!35 = !DILocation(line: 103, column: 5, scope: !28)
!36 = !DILocation(line: 103, scope: !28)
!37 = !DILocation(line: 110, column: 9, scope: !28)
!38 = !DILocation(line: 105, column: 23, scope: !28)
!39 = !DILocation(line: 106, column: 23, scope: !28)
!40 = !DILocation(line: 107, column: 23, scope: !28)
!41 = !DILocation(line: 108, column: 23, scope: !28)
!42 = !DILocation(line: 109, column: 23, scope: !28)
!43 = !DILocation(line: 112, column: 19, scope: !28)
!44 = !DILocation(line: 113, column: 19, scope: !28)
!45 = !DILocation(line: 114, column: 19, scope: !28)
!46 = !DILocation(line: 115, column: 19, scope: !28)
!47 = !DILocation(line: 116, column: 19, scope: !28)
!48 = !DILocation(line: 117, column: 5, scope: !28)
!49 = distinct !DISubprogram(name: "riscv_variant_name", linkageName: "riscv_variant_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !50)
!50 = !{!51}
!51 = !DILocalVariable(name: "vid", scope: !49, file: !1, line: 121, type: !31)
!52 = !DILocation(line: 121, column: 5, scope: !49)
!53 = !DILocation(line: 121, scope: !49)
!54 = !DILocation(line: 122, column: 19, scope: !49)
!55 = !DILocation(line: 123, column: 19, scope: !49)
!56 = !DILocation(line: 124, column: 19, scope: !49)
!57 = !DILocation(line: 125, column: 19, scope: !49)
!58 = !DILocation(line: 126, column: 19, scope: !49)
!59 = !DILocation(line: 127, column: 19, scope: !49)
!60 = !DILocation(line: 128, column: 19, scope: !49)
!61 = !DILocation(line: 129, column: 19, scope: !49)
!62 = !DILocation(line: 130, column: 5, scope: !49)
!63 = distinct !DISubprogram(name: "riscv_platform_name", linkageName: "riscv_platform_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !64)
!64 = !{!65}
!65 = !DILocalVariable(name: "pid", scope: !63, file: !1, line: 134, type: !31)
!66 = !DILocation(line: 134, column: 5, scope: !63)
!67 = !DILocation(line: 134, scope: !63)
!68 = !DILocation(line: 135, column: 19, scope: !63)
!69 = !DILocation(line: 136, column: 19, scope: !63)
!70 = !DILocation(line: 137, column: 19, scope: !63)
!71 = !DILocation(line: 138, column: 19, scope: !63)
!72 = !DILocation(line: 139, column: 19, scope: !63)
!73 = !DILocation(line: 140, column: 5, scope: !63)
!74 = distinct !DISubprogram(name: "riscv_target_caps", linkageName: "riscv_target_caps", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !75)
!75 = !{!76, !77, !78}
!76 = !DILocalVariable(name: "vid", scope: !74, file: !1, line: 144, type: !31)
!77 = !DILocalVariable(name: "xlen", scope: !74, file: !1, line: 145, type: !31)
!78 = !DILocalVariable(name: "caps", scope: !74, file: !1, line: 147, type: !31)
!79 = !DILocation(line: 144, column: 5, scope: !74)
!80 = !DILocation(line: 144, scope: !74)
!81 = !DILocation(line: 145, column: 5, scope: !74)
!82 = !DILocation(line: 145, scope: !74)
!83 = !DILocation(line: 146, column: 28, scope: !74)
!84 = !DILocation(line: 147, column: 5, scope: !74)
!85 = !DILocation(line: 147, scope: !74)
!86 = !DILocation(line: 157, column: 34, scope: !74)
!87 = !DILocation(line: 160, column: 30, scope: !74)
!88 = !DILocation(line: 161, column: 30, scope: !74)
!89 = !DILocation(line: 163, column: 30, scope: !74)
!90 = !DILocation(line: 164, column: 30, scope: !74)
!91 = !DILocation(line: 166, column: 30, scope: !74)
!92 = !DILocation(line: 168, column: 30, scope: !74)
!93 = !DILocation(line: 169, column: 30, scope: !74)
!94 = !DILocation(line: 170, column: 30, scope: !74)
!95 = !DILocation(line: 171, column: 30, scope: !74)
!96 = !DILocation(line: 173, column: 34, scope: !74)
!97 = !DILocation(line: 174, column: 34, scope: !74)
!98 = !DILocation(line: 176, column: 37, scope: !74)
!99 = !DILocation(line: 177, column: 5, scope: !74)
!100 = distinct !DISubprogram(name: "riscv_abi_info", linkageName: "riscv_abi_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !101)
!101 = !{!102, !103, !104, !105, !106}
!102 = !DILocalVariable(name: "vid", scope: !100, file: !1, line: 181, type: !31)
!103 = !DILocalVariable(name: "xlen", scope: !100, file: !1, line: 182, type: !31)
!104 = !DILocalVariable(name: "flen", scope: !100, file: !1, line: 184, type: !31)
!105 = !DILocalVariable(name: "float_arg_regs", scope: !100, file: !1, line: 185, type: !31)
!106 = !DILocalVariable(name: "abi_name", scope: !100, file: !1, line: 186, type: !31)
!107 = !DILocation(line: 181, column: 5, scope: !100)
!108 = !DILocation(line: 181, scope: !100)
!109 = !DILocation(line: 182, column: 5, scope: !100)
!110 = !DILocation(line: 182, scope: !100)
!111 = !DILocation(line: 183, column: 28, scope: !100)
!112 = !DILocation(line: 184, column: 5, scope: !100)
!113 = !DILocation(line: 184, scope: !100)
!114 = !DILocation(line: 185, column: 5, scope: !100)
!115 = !DILocation(line: 185, scope: !100)
!116 = !DILocation(line: 186, column: 5, scope: !100)
!117 = !DILocation(line: 186, scope: !100)
!118 = !DILocation(line: 187, column: 32, scope: !100)
!119 = !DILocation(line: 189, column: 14, scope: !100)
!120 = !DILocation(line: 190, column: 24, scope: !100)
!121 = !DILocation(line: 191, column: 18, scope: !100)
!122 = !DILocation(line: 194, column: 14, scope: !100)
!123 = !DILocation(line: 195, column: 24, scope: !100)
!124 = !DILocation(line: 196, column: 18, scope: !100)
!125 = !DILocation(line: 198, column: 5, scope: !100)
!126 = distinct !DISubprogram(name: "riscv_data_layout", linkageName: "riscv_data_layout", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !127)
!127 = !{!128}
!128 = !DILocalVariable(name: "vid", scope: !126, file: !1, line: 207, type: !31)
!129 = !DILocation(line: 207, column: 5, scope: !126)
!130 = !DILocation(line: 207, scope: !126)
!131 = !DILocation(line: 209, column: 9, scope: !126)
!132 = !DILocation(line: 215, column: 5, scope: !126)
!133 = distinct !DISubprogram(name: "make_rv_reg", linkageName: "make_rv_reg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!134 = !DILocation(line: 224, column: 5, scope: !133)
!135 = distinct !DISubprogram(name: "riscv_gp_registers", linkageName: "riscv_gp_registers", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !136)
!136 = !{!137}
!137 = !DILocalVariable(name: "regs", scope: !135, file: !1, line: 231, type: !31)
!138 = !DILocation(line: 231, column: 5, scope: !135)
!139 = !DILocation(line: 231, scope: !135)
!140 = !DILocation(line: 264, column: 5, scope: !135)
!141 = distinct !DISubprogram(name: "riscv_callee_saved_regs", linkageName: "riscv_callee_saved_regs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !142)
!142 = !{!143}
!143 = !DILocalVariable(name: "regs", scope: !141, file: !1, line: 269, type: !31)
!144 = !DILocation(line: 269, column: 5, scope: !141)
!145 = !DILocation(line: 269, scope: !141)
!146 = !DILocation(line: 282, column: 5, scope: !141)
!147 = distinct !DISubprogram(name: "riscv_validate_platform", linkageName: "riscv_validate_platform", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!148 = !DILocation(line: 288, column: 5, scope: !147)
!149 = distinct !DISubprogram(name: "riscv_linker_flags", linkageName: "riscv_linker_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !150)
!150 = !{!151, !152, !153}
!151 = !DILocalVariable(name: "flags", scope: !149, file: !1, line: 292, type: !31)
!152 = !DILocalVariable(name: "pid", scope: !149, file: !1, line: 293, type: !31)
!153 = !DILocalVariable(name: "triple", scope: !149, file: !1, line: 294, type: !31)
!154 = !DILocation(line: 292, column: 5, scope: !149)
!155 = !DILocation(line: 292, scope: !149)
!156 = !DILocation(line: 293, column: 5, scope: !149)
!157 = !DILocation(line: 293, scope: !149)
!158 = !DILocation(line: 294, column: 5, scope: !149)
!159 = !DILocation(line: 294, scope: !149)
!160 = !DILocation(line: 326, column: 5, scope: !149)
!161 = distinct !DISubprogram(name: "riscv_default_features", linkageName: "riscv_default_features", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !162)
!162 = !{!163, !164}
!163 = !DILocalVariable(name: "feats", scope: !161, file: !1, line: 330, type: !31)
!164 = !DILocalVariable(name: "vid", scope: !161, file: !1, line: 331, type: !31)
!165 = !DILocation(line: 330, column: 5, scope: !161)
!166 = !DILocation(line: 330, scope: !161)
!167 = !DILocation(line: 331, column: 5, scope: !161)
!168 = !DILocation(line: 331, scope: !161)
!169 = !DILocation(line: 347, column: 5, scope: !161)
!170 = distinct !DISubprogram(name: "riscv_panic_strategy", linkageName: "riscv_panic_strategy", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !171)
!171 = !{!172}
!172 = !DILocalVariable(name: "pid", scope: !170, file: !1, line: 351, type: !31)
!173 = !DILocation(line: 351, column: 5, scope: !170)
!174 = !DILocation(line: 351, scope: !170)
!175 = !DILocation(line: 352, column: 19, scope: !170)
!176 = !DILocation(line: 353, column: 5, scope: !170)

; ModuleID = 'bootstrap/stage2/src/stdlib/embedded.vl'
source_filename = "bootstrap/stage2/src/stdlib/embedded.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.1 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"msp430\00" }>
@.vstr.2 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"arm_thumb\00" }>
@.vstr.3 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"cortex_m\00" }>
@.vstr.4 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m0\00" }>
@.vstr.5 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m4\00" }>
@.vstr.6 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"arm\00" }>
@.vstr.7 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xtensa\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.10 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.12 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.14 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"msp430\00" }>
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.16 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"arm_thumb\00" }>
@.vstr.17 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.18 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"cortex_m\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.20 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m0\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.22 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m4\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.24 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"arm\00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.27 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.28 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.29 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.30 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.31 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.32 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.33 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.34 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xtensa\00" }>
@.vstr.35 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"little\00" }>
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mips\00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"big\00" }>
@.vstr.38 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"m68k\00" }>
@.vstr.39 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"big\00" }>
@.vstr.40 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"sparc\00" }>
@.vstr.41 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"big\00" }>
@.vstr.42 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.43 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.44 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.45 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.46 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mips\00" }>
@.vstr.47 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"sparc\00" }>
@.vstr.48 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m4\00" }>
@.vstr.49 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.50 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.51 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.52 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.53 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"msp430\00" }>
@.vstr.54 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"arm_thumb\00" }>
@.vstr.55 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"cortex_m\00" }>
@.vstr.56 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m0\00" }>
@.vstr.57 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m4\00" }>
@.vstr.58 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"arm\00" }>
@.vstr.59 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.60 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xtensa\00" }>
@.vstr.61 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.62 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.63 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.64 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.65 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"msp430\00" }>
@.vstr.66 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m0\00" }>
@.vstr.67 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"arm_thumb\00" }>
@.vstr.68 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"cortex_m\00" }>
@.vstr.69 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m4\00" }>
@.vstr.70 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"arm\00" }>
@.vstr.71 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.72 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.73 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.74 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.75 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xtensa\00" }>
@.vstr.76 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.77 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"msp430\00" }>
@.vstr.78 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"arm_thumb\00" }>
@.vstr.79 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"cortex_m\00" }>
@.vstr.80 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m0\00" }>
@.vstr.81 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m4\00" }>
@.vstr.82 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"arm\00" }>
@.vstr.83 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.84 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xtensa\00" }>
@.vstr.85 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.86 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.87 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.88 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.89 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"msp430\00" }>
@.vstr.90 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m0\00" }>
@.vstr.91 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"arm_thumb\00" }>
@.vstr.92 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"cortex_m\00" }>
@.vstr.93 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m4\00" }>
@.vstr.94 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"arm\00" }>
@.vstr.95 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.96 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xtensa\00" }>
@.vstr.97 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.98 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.99 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.100 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"tiny\00" }>
@.vstr.101 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"small\00" }>
@.vstr.102 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"medium\00" }>
@.vstr.103 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"large\00" }>
@.vstr.104 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"freertos\00" }>
@.vstr.105 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"zephyr\00" }>
@.vstr.106 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"nuttx\00" }>
@.vstr.107 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"riot\00" }>
@.vstr.108 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"threadx\00" }>
@.vstr.109 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"chibios\00" }>
@.vstr.110 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"mbed\00" }>
@.vstr.111 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"rtems\00" }>
@.vstr.112 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"0x0\00" }>
@.vstr.113 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.114 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"0\00" }>
@.vstr.115 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"1\00" }>
@.vstr.116 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"2\00" }>
@.vstr.117 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"3\00" }>
@.vstr.118 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"4\00" }>
@.vstr.119 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"5\00" }>
@.vstr.120 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"6\00" }>
@.vstr.121 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"7\00" }>
@.vstr.122 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"8\00" }>
@.vstr.123 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"9\00" }>
@.vstr.124 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"a\00" }>
@.vstr.125 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"b\00" }>
@.vstr.126 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"c\00" }>
@.vstr.127 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"d\00" }>
@.vstr.128 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"e\00" }>
@.vstr.129 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"f\00" }>
@.vstr.130 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"0x\00" }>
@.vstr.131 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"M\00" }>
@.vstr.132 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"K\00" }>
@.vstr.133 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"FLASH\00" }>
@.vstr.134 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"rx\00" }>
@.vstr.135 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"ROM\00" }>
@.vstr.136 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"rx\00" }>
@.vstr.137 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"RAM\00" }>
@.vstr.138 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"rwx\00" }>
@.vstr.139 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"SRAM\00" }>
@.vstr.140 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"rwx\00" }>
@.vstr.141 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"CCM\00" }>
@.vstr.142 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"rw\00" }>
@.vstr.143 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"EEPROM\00" }>
@.vstr.144 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"rw\00" }>
@.vstr.145 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"rw\00" }>
@.vstr.146 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" (\00" }>
@.vstr.147 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c") : ORIGIN = \00" }>
@.vstr.148 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", LENGTH = \00" }>
@.vstr.149 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".text\00" }>
@.vstr.150 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ax\00" }>
@.vstr.151 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c".rodata\00" }>
@.vstr.152 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"a\00" }>
@.vstr.153 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".data\00" }>
@.vstr.154 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"aw\00" }>
@.vstr.155 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c".bss\00" }>
@.vstr.156 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"aw,nobits\00" }>
@.vstr.157 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c".stack\00" }>
@.vstr.158 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"aw,nobits\00" }>
@.vstr.159 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".heap\00" }>
@.vstr.160 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"aw,nobits\00" }>
@.vstr.161 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c".isr_vector\00" }>
@.vstr.162 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"a\00" }>
@.vstr.163 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c".init\00" }>
@.vstr.164 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ax\00" }>
@.vstr.165 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.166 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c".word \00" }>
@.vstr.167 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  // IRQ \00" }>
@.vstr.168 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"avr\00" }>
@.vstr.169 = internal constant <{ i64, [79 x i8] }> <{ i64 78, [79 x i8] c"cli; ldi SP,hi(RAMEND); out SPH,r16; ldi SP,lo(RAMEND); out SPL,r16; rjmp main\00" }>
@.vstr.170 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"msp430\00" }>
@.vstr.171 = internal constant <{ i64, [64 x i8] }> <{ i64 63, [64 x i8] c"mov.w #WDTPW|WDTHOLD,&WDTCTL; mov.w #__stack_top,SP; call #main\00" }>
@.vstr.172 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"cortex_m\00" }>
@.vstr.173 = internal constant <{ i64, [90 x i8] }> <{ i64 89, [90 x i8] c"ldr sp,[r0]; ldr r0,[r0,#4]; bx r0  // Load SP from vector table, branch to Reset_Handler\00" }>
@.vstr.174 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m0\00" }>
@.vstr.175 = internal constant <{ i64, [69 x i8] }> <{ i64 68, [69 x i8] c"ldr sp,[r0]; ldr r0,[r0,#4]; bx r0  // Cortex-M0 Reset_Handler entry\00" }>
@.vstr.176 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"cortex_m4\00" }>
@.vstr.177 = internal constant <{ i64, [77 x i8] }> <{ i64 76, [77 x i8] c"ldr sp,[r0]; ldr r0,[r0,#4]; bx r0  // Cortex-M4 Reset_Handler with FPU init\00" }>
@.vstr.178 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"arm_thumb\00" }>
@.vstr.179 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"ldr sp,=_estack; bl SystemInit; bl main\00" }>
@.vstr.180 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"aarch64\00" }>
@.vstr.181 = internal constant <{ i64, [80 x i8] }> <{ i64 79, [80 x i8] c"mrs x0,mpidr_el1; cbz x0,primary; b park  // Multi-core: park non-primary harts\00" }>
@.vstr.182 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv32\00" }>
@.vstr.183 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"la sp,_estack; la gp,__global_pointer; call main\00" }>
@.vstr.184 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"riscv64\00" }>
@.vstr.185 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"la sp,_estack; la gp,__global_pointer; call main\00" }>
@.vstr.186 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"x86_64\00" }>
@.vstr.187 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"xor rbp,rbp; mov rsp,stack_top; call main; hlt\00" }>
@.vstr.188 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"xtensa\00" }>
@.vstr.189 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"movi a1,_estack; call0 main\00" }>
@.vstr.190 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"unknown_arch_startup\00" }>
@.vstr.191 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"none\00" }>
@.vstr.192 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"_baremetal.ld\00" }>
@.vstr.193 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"baremetal\00" }>
@.vstr.194 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"_baremetal.ld\00" }>
@.vstr.195 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"_\00" }>
@.vstr.196 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c".ld\00" }>

declare void @println(ptr)

define i64 @embed_target_word_size(ptr %0) !dbg !2 {
entry:
  %arch = alloca ptr, align 8
  store ptr %0, ptr %arch, align 8
  %arch1 = load ptr, ptr %arch, align 8
  %v.i64 = ptrtoint ptr %arch1 to i64
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  %cond = trunc i64 %streq to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 8, !dbg !5

else:                                             ; preds = %entry
  br label %merge, !dbg !5

merge:                                            ; preds = %else
  %arch2 = load ptr, ptr %arch, align 8, !dbg !5
  %v.i643 = ptrtoint ptr %arch2 to i64, !dbg !5
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !5
  %cond5 = trunc i64 %streq4 to i1, !dbg !5
  br i1 %cond5, label %then6, label %else7, !dbg !5

then6:                                            ; preds = %merge
  ret i64 16, !dbg !6

else7:                                            ; preds = %merge
  br label %merge8, !dbg !6

merge8:                                           ; preds = %else7
  %arch9 = load ptr, ptr %arch, align 8, !dbg !6
  %v.i6410 = ptrtoint ptr %arch9 to i64, !dbg !6
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !6
  %cond12 = trunc i64 %streq11 to i1, !dbg !6
  br i1 %cond12, label %then13, label %else14, !dbg !6

then13:                                           ; preds = %merge8
  ret i64 32, !dbg !7

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !7

merge15:                                          ; preds = %else14
  %arch16 = load ptr, ptr %arch, align 8, !dbg !7
  %v.i6417 = ptrtoint ptr %arch16 to i64, !dbg !7
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !7
  %cond19 = trunc i64 %streq18 to i1, !dbg !7
  br i1 %cond19, label %then20, label %else21, !dbg !7

then20:                                           ; preds = %merge15
  ret i64 32, !dbg !8

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !8

merge22:                                          ; preds = %else21
  %arch23 = load ptr, ptr %arch, align 8, !dbg !8
  %v.i6424 = ptrtoint ptr %arch23 to i64, !dbg !8
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !8
  %cond26 = trunc i64 %streq25 to i1, !dbg !8
  br i1 %cond26, label %then27, label %else28, !dbg !8

then27:                                           ; preds = %merge22
  ret i64 32, !dbg !9

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !9

merge29:                                          ; preds = %else28
  %arch30 = load ptr, ptr %arch, align 8, !dbg !9
  %v.i6431 = ptrtoint ptr %arch30 to i64, !dbg !9
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !9
  %cond33 = trunc i64 %streq32 to i1, !dbg !9
  br i1 %cond33, label %then34, label %else35, !dbg !9

then34:                                           ; preds = %merge29
  ret i64 32, !dbg !10

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !10

merge36:                                          ; preds = %else35
  %arch37 = load ptr, ptr %arch, align 8, !dbg !10
  %v.i6438 = ptrtoint ptr %arch37 to i64, !dbg !10
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !10
  %cond40 = trunc i64 %streq39 to i1, !dbg !10
  br i1 %cond40, label %then41, label %else42, !dbg !10

then41:                                           ; preds = %merge36
  ret i64 32, !dbg !11

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !11

merge43:                                          ; preds = %else42
  %arch44 = load ptr, ptr %arch, align 8, !dbg !11
  %v.i6445 = ptrtoint ptr %arch44 to i64, !dbg !11
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !11
  %cond47 = trunc i64 %streq46 to i1, !dbg !11
  br i1 %cond47, label %then48, label %else49, !dbg !11

then48:                                           ; preds = %merge43
  ret i64 32, !dbg !12

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !12

merge50:                                          ; preds = %else49
  %arch51 = load ptr, ptr %arch, align 8, !dbg !12
  %v.i6452 = ptrtoint ptr %arch51 to i64, !dbg !12
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !12
  %cond54 = trunc i64 %streq53 to i1, !dbg !12
  br i1 %cond54, label %then55, label %else56, !dbg !12

then55:                                           ; preds = %merge50
  ret i64 32, !dbg !13

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !13

merge57:                                          ; preds = %else56
  %arch58 = load ptr, ptr %arch, align 8, !dbg !13
  %v.i6459 = ptrtoint ptr %arch58 to i64, !dbg !13
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !13
  %cond61 = trunc i64 %streq60 to i1, !dbg !13
  br i1 %cond61, label %then62, label %else63, !dbg !13

then62:                                           ; preds = %merge57
  ret i64 64, !dbg !14

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !14

merge64:                                          ; preds = %else63
  %arch65 = load ptr, ptr %arch, align 8, !dbg !14
  %v.i6466 = ptrtoint ptr %arch65 to i64, !dbg !14
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !14
  %cond68 = trunc i64 %streq67 to i1, !dbg !14
  br i1 %cond68, label %then69, label %else70, !dbg !14

then69:                                           ; preds = %merge64
  ret i64 64, !dbg !15

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !15

merge71:                                          ; preds = %else70
  %arch72 = load ptr, ptr %arch, align 8, !dbg !15
  %v.i6473 = ptrtoint ptr %arch72 to i64, !dbg !15
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !15
  %cond75 = trunc i64 %streq74 to i1, !dbg !15
  br i1 %cond75, label %then76, label %else77, !dbg !15

then76:                                           ; preds = %merge71
  ret i64 64, !dbg !16

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !16

merge78:                                          ; preds = %else77
  ret i64 0, !dbg !17
}

declare i64 @str_eq(ptr, ptr)

define ptr @embed_target_endian(ptr %0) !dbg !18 {
entry:
  %arch = alloca ptr, align 8, !dbg !17
  store ptr %0, ptr %arch, align 8, !dbg !17
  %arch1 = load ptr, ptr %arch, align 8, !dbg !17
  %v.i64 = ptrtoint ptr %arch1 to i64, !dbg !17
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !17
  %cond = trunc i64 %streq to i1, !dbg !17
  br i1 %cond, label %then, label %else, !dbg !17

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !19

else:                                             ; preds = %entry
  br label %merge, !dbg !19

merge:                                            ; preds = %else
  %arch2 = load ptr, ptr %arch, align 8, !dbg !19
  %v.i643 = ptrtoint ptr %arch2 to i64, !dbg !19
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !19
  %cond5 = trunc i64 %streq4 to i1, !dbg !19
  br i1 %cond5, label %then6, label %else7, !dbg !19

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !20

else7:                                            ; preds = %merge
  br label %merge8, !dbg !20

merge8:                                           ; preds = %else7
  %arch9 = load ptr, ptr %arch, align 8, !dbg !20
  %v.i6410 = ptrtoint ptr %arch9 to i64, !dbg !20
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !20
  %cond12 = trunc i64 %streq11 to i1, !dbg !20
  br i1 %cond12, label %then13, label %else14, !dbg !20

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !21

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !21

merge15:                                          ; preds = %else14
  %arch16 = load ptr, ptr %arch, align 8, !dbg !21
  %v.i6417 = ptrtoint ptr %arch16 to i64, !dbg !21
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !21
  %cond19 = trunc i64 %streq18 to i1, !dbg !21
  br i1 %cond19, label %then20, label %else21, !dbg !21

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64) to ptr), !dbg !22

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !22

merge22:                                          ; preds = %else21
  %arch23 = load ptr, ptr %arch, align 8, !dbg !22
  %v.i6424 = ptrtoint ptr %arch23 to i64, !dbg !22
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !22
  %cond26 = trunc i64 %streq25 to i1, !dbg !22
  br i1 %cond26, label %then27, label %else28, !dbg !22

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64) to ptr), !dbg !23

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !23

merge29:                                          ; preds = %else28
  %arch30 = load ptr, ptr %arch, align 8, !dbg !23
  %v.i6431 = ptrtoint ptr %arch30 to i64, !dbg !23
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !23
  %cond33 = trunc i64 %streq32 to i1, !dbg !23
  br i1 %cond33, label %then34, label %else35, !dbg !23

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64) to ptr), !dbg !24

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !24

merge36:                                          ; preds = %else35
  %arch37 = load ptr, ptr %arch, align 8, !dbg !24
  %v.i6438 = ptrtoint ptr %arch37 to i64, !dbg !24
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !24
  %cond40 = trunc i64 %streq39 to i1, !dbg !24
  br i1 %cond40, label %then41, label %else42, !dbg !24

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64) to ptr), !dbg !25

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !25

merge43:                                          ; preds = %else42
  %arch44 = load ptr, ptr %arch, align 8, !dbg !25
  %v.i6445 = ptrtoint ptr %arch44 to i64, !dbg !25
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !25
  %cond47 = trunc i64 %streq46 to i1, !dbg !25
  br i1 %cond47, label %then48, label %else49, !dbg !25

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr), !dbg !26

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !26

merge50:                                          ; preds = %else49
  %arch51 = load ptr, ptr %arch, align 8, !dbg !26
  %v.i6452 = ptrtoint ptr %arch51 to i64, !dbg !26
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !26
  %cond54 = trunc i64 %streq53 to i1, !dbg !26
  br i1 %cond54, label %then55, label %else56, !dbg !26

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr), !dbg !27

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !27

merge57:                                          ; preds = %else56
  %arch58 = load ptr, ptr %arch, align 8, !dbg !27
  %v.i6459 = ptrtoint ptr %arch58 to i64, !dbg !27
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !27
  %cond61 = trunc i64 %streq60 to i1, !dbg !27
  br i1 %cond61, label %then62, label %else63, !dbg !27

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr), !dbg !28

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !28

merge64:                                          ; preds = %else63
  %arch65 = load ptr, ptr %arch, align 8, !dbg !28
  %v.i6466 = ptrtoint ptr %arch65 to i64, !dbg !28
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !28
  %cond68 = trunc i64 %streq67 to i1, !dbg !28
  br i1 %cond68, label %then69, label %else70, !dbg !28

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr), !dbg !29

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !29

merge71:                                          ; preds = %else70
  %arch72 = load ptr, ptr %arch, align 8, !dbg !29
  %v.i6473 = ptrtoint ptr %arch72 to i64, !dbg !29
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !29
  %cond75 = trunc i64 %streq74 to i1, !dbg !29
  br i1 %cond75, label %then76, label %else77, !dbg !29

then76:                                           ; preds = %merge71
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64) to ptr), !dbg !30

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !30

merge78:                                          ; preds = %else77
  %arch79 = load ptr, ptr %arch, align 8, !dbg !30
  %v.i6480 = ptrtoint ptr %arch79 to i64, !dbg !30
  %streq81 = call i64 @str_eq(i64 %v.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !30
  %cond82 = trunc i64 %streq81 to i1, !dbg !30
  br i1 %cond82, label %then83, label %else84, !dbg !30

then83:                                           ; preds = %merge78
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr), !dbg !31

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !31

merge85:                                          ; preds = %else84
  %arch86 = load ptr, ptr %arch, align 8, !dbg !31
  %v.i6487 = ptrtoint ptr %arch86 to i64, !dbg !31
  %streq88 = call i64 @str_eq(i64 %v.i6487, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !31
  %cond89 = trunc i64 %streq88 to i1, !dbg !31
  br i1 %cond89, label %then90, label %else91, !dbg !31

then90:                                           ; preds = %merge85
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64) to ptr), !dbg !32

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !32

merge92:                                          ; preds = %else91
  %arch93 = load ptr, ptr %arch, align 8, !dbg !32
  %v.i6494 = ptrtoint ptr %arch93 to i64, !dbg !32
  %streq95 = call i64 @str_eq(i64 %v.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !32
  %cond96 = trunc i64 %streq95 to i1, !dbg !32
  br i1 %cond96, label %then97, label %else98, !dbg !32

then97:                                           ; preds = %merge92
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64) to ptr), !dbg !33

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !33

merge99:                                          ; preds = %else98
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr), !dbg !34
}

define i64 @embed_has_mmu(ptr %0) !dbg !35 {
entry:
  %arch = alloca ptr, align 8, !dbg !34
  store ptr %0, ptr %arch, align 8, !dbg !34
  %arch1 = load ptr, ptr %arch, align 8, !dbg !34
  %v.i64 = ptrtoint ptr %arch1 to i64, !dbg !34
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !34
  %cond = trunc i64 %streq to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  ret i64 1, !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else
  %arch2 = load ptr, ptr %arch, align 8, !dbg !36
  %v.i643 = ptrtoint ptr %arch2 to i64, !dbg !36
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !36
  %cond5 = trunc i64 %streq4 to i1, !dbg !36
  br i1 %cond5, label %then6, label %else7, !dbg !36

then6:                                            ; preds = %merge
  ret i64 1, !dbg !37

else7:                                            ; preds = %merge
  br label %merge8, !dbg !37

merge8:                                           ; preds = %else7
  %arch9 = load ptr, ptr %arch, align 8, !dbg !37
  %v.i6410 = ptrtoint ptr %arch9 to i64, !dbg !37
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !37
  %cond12 = trunc i64 %streq11 to i1, !dbg !37
  br i1 %cond12, label %then13, label %else14, !dbg !37

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !38

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !38

merge15:                                          ; preds = %else14
  %arch16 = load ptr, ptr %arch, align 8, !dbg !38
  %v.i6417 = ptrtoint ptr %arch16 to i64, !dbg !38
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !38
  %cond19 = trunc i64 %streq18 to i1, !dbg !38
  br i1 %cond19, label %then20, label %else21, !dbg !38

then20:                                           ; preds = %merge15
  ret i64 1, !dbg !39

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !39

merge22:                                          ; preds = %else21
  %arch23 = load ptr, ptr %arch, align 8, !dbg !39
  %v.i6424 = ptrtoint ptr %arch23 to i64, !dbg !39
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !39
  %cond26 = trunc i64 %streq25 to i1, !dbg !39
  br i1 %cond26, label %then27, label %else28, !dbg !39

then27:                                           ; preds = %merge22
  ret i64 1, !dbg !40

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !40

merge29:                                          ; preds = %else28
  ret i64 0, !dbg !41
}

define i64 @embed_has_fpu(ptr %0) !dbg !42 {
entry:
  %arch = alloca ptr, align 8, !dbg !41
  store ptr %0, ptr %arch, align 8, !dbg !41
  %arch1 = load ptr, ptr %arch, align 8, !dbg !41
  %v.i64 = ptrtoint ptr %arch1 to i64, !dbg !41
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !41
  %cond = trunc i64 %streq to i1, !dbg !41
  br i1 %cond, label %then, label %else, !dbg !41

then:                                             ; preds = %entry
  ret i64 1, !dbg !43

else:                                             ; preds = %entry
  br label %merge, !dbg !43

merge:                                            ; preds = %else
  %arch2 = load ptr, ptr %arch, align 8, !dbg !43
  %v.i643 = ptrtoint ptr %arch2 to i64, !dbg !43
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !43
  %cond5 = trunc i64 %streq4 to i1, !dbg !43
  br i1 %cond5, label %then6, label %else7, !dbg !43

then6:                                            ; preds = %merge
  ret i64 1, !dbg !44

else7:                                            ; preds = %merge
  br label %merge8, !dbg !44

merge8:                                           ; preds = %else7
  %arch9 = load ptr, ptr %arch, align 8, !dbg !44
  %v.i6410 = ptrtoint ptr %arch9 to i64, !dbg !44
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !44
  %cond12 = trunc i64 %streq11 to i1, !dbg !44
  br i1 %cond12, label %then13, label %else14, !dbg !44

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !45

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !45

merge15:                                          ; preds = %else14
  %arch16 = load ptr, ptr %arch, align 8, !dbg !45
  %v.i6417 = ptrtoint ptr %arch16 to i64, !dbg !45
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !45
  %cond19 = trunc i64 %streq18 to i1, !dbg !45
  br i1 %cond19, label %then20, label %else21, !dbg !45

then20:                                           ; preds = %merge15
  ret i64 1, !dbg !46

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !46

merge22:                                          ; preds = %else21
  ret i64 0, !dbg !47
}

define i64 @embed_stack_align(ptr %0) !dbg !48 {
entry:
  %arch = alloca ptr, align 8, !dbg !47
  store ptr %0, ptr %arch, align 8, !dbg !47
  %arch1 = load ptr, ptr %arch, align 8, !dbg !47
  %v.i64 = ptrtoint ptr %arch1 to i64, !dbg !47
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !47
  %cond = trunc i64 %streq to i1, !dbg !47
  br i1 %cond, label %then, label %else, !dbg !47

then:                                             ; preds = %entry
  ret i64 1, !dbg !49

else:                                             ; preds = %entry
  br label %merge, !dbg !49

merge:                                            ; preds = %else
  %arch2 = load ptr, ptr %arch, align 8, !dbg !49
  %v.i643 = ptrtoint ptr %arch2 to i64, !dbg !49
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !49
  %cond5 = trunc i64 %streq4 to i1, !dbg !49
  br i1 %cond5, label %then6, label %else7, !dbg !49

then6:                                            ; preds = %merge
  ret i64 2, !dbg !50

else7:                                            ; preds = %merge
  br label %merge8, !dbg !50

merge8:                                           ; preds = %else7
  %arch9 = load ptr, ptr %arch, align 8, !dbg !50
  %v.i6410 = ptrtoint ptr %arch9 to i64, !dbg !50
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !50
  %cond12 = trunc i64 %streq11 to i1, !dbg !50
  br i1 %cond12, label %then13, label %else14, !dbg !50

then13:                                           ; preds = %merge8
  ret i64 8, !dbg !51

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !51

merge15:                                          ; preds = %else14
  %arch16 = load ptr, ptr %arch, align 8, !dbg !51
  %v.i6417 = ptrtoint ptr %arch16 to i64, !dbg !51
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !51
  %cond19 = trunc i64 %streq18 to i1, !dbg !51
  br i1 %cond19, label %then20, label %else21, !dbg !51

then20:                                           ; preds = %merge15
  ret i64 8, !dbg !52

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !52

merge22:                                          ; preds = %else21
  %arch23 = load ptr, ptr %arch, align 8, !dbg !52
  %v.i6424 = ptrtoint ptr %arch23 to i64, !dbg !52
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !52
  %cond26 = trunc i64 %streq25 to i1, !dbg !52
  br i1 %cond26, label %then27, label %else28, !dbg !52

then27:                                           ; preds = %merge22
  ret i64 8, !dbg !53

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !53

merge29:                                          ; preds = %else28
  %arch30 = load ptr, ptr %arch, align 8, !dbg !53
  %v.i6431 = ptrtoint ptr %arch30 to i64, !dbg !53
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !53
  %cond33 = trunc i64 %streq32 to i1, !dbg !53
  br i1 %cond33, label %then34, label %else35, !dbg !53

then34:                                           ; preds = %merge29
  ret i64 8, !dbg !54

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !54

merge36:                                          ; preds = %else35
  %arch37 = load ptr, ptr %arch, align 8, !dbg !54
  %v.i6438 = ptrtoint ptr %arch37 to i64, !dbg !54
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !54
  %cond40 = trunc i64 %streq39 to i1, !dbg !54
  br i1 %cond40, label %then41, label %else42, !dbg !54

then41:                                           ; preds = %merge36
  ret i64 8, !dbg !55

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !55

merge43:                                          ; preds = %else42
  %arch44 = load ptr, ptr %arch, align 8, !dbg !55
  %v.i6445 = ptrtoint ptr %arch44 to i64, !dbg !55
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !55
  %cond47 = trunc i64 %streq46 to i1, !dbg !55
  br i1 %cond47, label %then48, label %else49, !dbg !55

then48:                                           ; preds = %merge43
  ret i64 16, !dbg !56

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !56

merge50:                                          ; preds = %else49
  %arch51 = load ptr, ptr %arch, align 8, !dbg !56
  %v.i6452 = ptrtoint ptr %arch51 to i64, !dbg !56
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !56
  %cond54 = trunc i64 %streq53 to i1, !dbg !56
  br i1 %cond54, label %then55, label %else56, !dbg !56

then55:                                           ; preds = %merge50
  ret i64 16, !dbg !57

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !57

merge57:                                          ; preds = %else56
  %arch58 = load ptr, ptr %arch, align 8, !dbg !57
  %v.i6459 = ptrtoint ptr %arch58 to i64, !dbg !57
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !57
  %cond61 = trunc i64 %streq60 to i1, !dbg !57
  br i1 %cond61, label %then62, label %else63, !dbg !57

then62:                                           ; preds = %merge57
  ret i64 16, !dbg !58

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !58

merge64:                                          ; preds = %else63
  %arch65 = load ptr, ptr %arch, align 8, !dbg !58
  %v.i6466 = ptrtoint ptr %arch65 to i64, !dbg !58
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !58
  %cond68 = trunc i64 %streq67 to i1, !dbg !58
  br i1 %cond68, label %then69, label %else70, !dbg !58

then69:                                           ; preds = %merge64
  ret i64 16, !dbg !59

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !59

merge71:                                          ; preds = %else70
  %arch72 = load ptr, ptr %arch, align 8, !dbg !59
  %v.i6473 = ptrtoint ptr %arch72 to i64, !dbg !59
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !59
  %cond75 = trunc i64 %streq74 to i1, !dbg !59
  br i1 %cond75, label %then76, label %else77, !dbg !59

then76:                                           ; preds = %merge71
  ret i64 16, !dbg !60

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !60

merge78:                                          ; preds = %else77
  ret i64 4, !dbg !61
}

define i64 @embed_max_irq_priority(ptr %0) !dbg !62 {
entry:
  %arch = alloca ptr, align 8, !dbg !61
  store ptr %0, ptr %arch, align 8, !dbg !61
  %arch1 = load ptr, ptr %arch, align 8, !dbg !61
  %v.i64 = ptrtoint ptr %arch1 to i64, !dbg !61
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !61
  %cond = trunc i64 %streq to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  ret i64 1, !dbg !63

else:                                             ; preds = %entry
  br label %merge, !dbg !63

merge:                                            ; preds = %else
  %arch2 = load ptr, ptr %arch, align 8, !dbg !63
  %v.i643 = ptrtoint ptr %arch2 to i64, !dbg !63
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !63
  %cond5 = trunc i64 %streq4 to i1, !dbg !63
  br i1 %cond5, label %then6, label %else7, !dbg !63

then6:                                            ; preds = %merge
  ret i64 4, !dbg !64

else7:                                            ; preds = %merge
  br label %merge8, !dbg !64

merge8:                                           ; preds = %else7
  %arch9 = load ptr, ptr %arch, align 8, !dbg !64
  %v.i6410 = ptrtoint ptr %arch9 to i64, !dbg !64
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !64
  %cond12 = trunc i64 %streq11 to i1, !dbg !64
  br i1 %cond12, label %then13, label %else14, !dbg !64

then13:                                           ; preds = %merge8
  ret i64 4, !dbg !65

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !65

merge15:                                          ; preds = %else14
  %arch16 = load ptr, ptr %arch, align 8, !dbg !65
  %v.i6417 = ptrtoint ptr %arch16 to i64, !dbg !65
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !65
  %cond19 = trunc i64 %streq18 to i1, !dbg !65
  br i1 %cond19, label %then20, label %else21, !dbg !65

then20:                                           ; preds = %merge15
  ret i64 8, !dbg !66

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !66

merge22:                                          ; preds = %else21
  %arch23 = load ptr, ptr %arch, align 8, !dbg !66
  %v.i6424 = ptrtoint ptr %arch23 to i64, !dbg !66
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !66
  %cond26 = trunc i64 %streq25 to i1, !dbg !66
  br i1 %cond26, label %then27, label %else28, !dbg !66

then27:                                           ; preds = %merge22
  ret i64 8, !dbg !67

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !67

merge29:                                          ; preds = %else28
  %arch30 = load ptr, ptr %arch, align 8, !dbg !67
  %v.i6431 = ptrtoint ptr %arch30 to i64, !dbg !67
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !67
  %cond33 = trunc i64 %streq32 to i1, !dbg !67
  br i1 %cond33, label %then34, label %else35, !dbg !67

then34:                                           ; preds = %merge29
  ret i64 16, !dbg !68

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !68

merge36:                                          ; preds = %else35
  %arch37 = load ptr, ptr %arch, align 8, !dbg !68
  %v.i6438 = ptrtoint ptr %arch37 to i64, !dbg !68
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !68
  %cond40 = trunc i64 %streq39 to i1, !dbg !68
  br i1 %cond40, label %then41, label %else42, !dbg !68

then41:                                           ; preds = %merge36
  ret i64 16, !dbg !69

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !69

merge43:                                          ; preds = %else42
  %arch44 = load ptr, ptr %arch, align 8, !dbg !69
  %v.i6445 = ptrtoint ptr %arch44 to i64, !dbg !69
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !69
  %cond47 = trunc i64 %streq46 to i1, !dbg !69
  br i1 %cond47, label %then48, label %else49, !dbg !69

then48:                                           ; preds = %merge43
  ret i64 256, !dbg !70

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !70

merge50:                                          ; preds = %else49
  %arch51 = load ptr, ptr %arch, align 8, !dbg !70
  %v.i6452 = ptrtoint ptr %arch51 to i64, !dbg !70
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !70
  %cond54 = trunc i64 %streq53 to i1, !dbg !70
  br i1 %cond54, label %then55, label %else56, !dbg !70

then55:                                           ; preds = %merge50
  ret i64 256, !dbg !71

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !71

merge57:                                          ; preds = %else56
  %arch58 = load ptr, ptr %arch, align 8, !dbg !71
  %v.i6459 = ptrtoint ptr %arch58 to i64, !dbg !71
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !71
  %cond61 = trunc i64 %streq60 to i1, !dbg !71
  br i1 %cond61, label %then62, label %else63, !dbg !71

then62:                                           ; preds = %merge57
  ret i64 16, !dbg !72

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !72

merge64:                                          ; preds = %else63
  %arch65 = load ptr, ptr %arch, align 8, !dbg !72
  %v.i6466 = ptrtoint ptr %arch65 to i64, !dbg !72
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !72
  %cond68 = trunc i64 %streq67 to i1, !dbg !72
  br i1 %cond68, label %then69, label %else70, !dbg !72

then69:                                           ; preds = %merge64
  ret i64 256, !dbg !73

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !73

merge71:                                          ; preds = %else70
  %arch72 = load ptr, ptr %arch, align 8, !dbg !73
  %v.i6473 = ptrtoint ptr %arch72 to i64, !dbg !73
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !73
  %cond75 = trunc i64 %streq74 to i1, !dbg !73
  br i1 %cond75, label %then76, label %else77, !dbg !73

then76:                                           ; preds = %merge71
  ret i64 8, !dbg !74

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !74

merge78:                                          ; preds = %else77
  ret i64 1, !dbg !75
}

define i64 @embed_register_width(ptr %0) !dbg !76 {
entry:
  %arch = alloca ptr, align 8, !dbg !75
  store ptr %0, ptr %arch, align 8, !dbg !75
  %arch1 = load ptr, ptr %arch, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %arch1 to i64, !dbg !75
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !75
  %cond = trunc i64 %streq to i1, !dbg !75
  br i1 %cond, label %then, label %else, !dbg !75

then:                                             ; preds = %entry
  ret i64 8, !dbg !77

else:                                             ; preds = %entry
  br label %merge, !dbg !77

merge:                                            ; preds = %else
  %arch2 = load ptr, ptr %arch, align 8, !dbg !77
  %v.i643 = ptrtoint ptr %arch2 to i64, !dbg !77
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !77
  %cond5 = trunc i64 %streq4 to i1, !dbg !77
  br i1 %cond5, label %then6, label %else7, !dbg !77

then6:                                            ; preds = %merge
  ret i64 16, !dbg !78

else7:                                            ; preds = %merge
  br label %merge8, !dbg !78

merge8:                                           ; preds = %else7
  %arch9 = load ptr, ptr %arch, align 8, !dbg !78
  %v.i6410 = ptrtoint ptr %arch9 to i64, !dbg !78
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !78
  %cond12 = trunc i64 %streq11 to i1, !dbg !78
  br i1 %cond12, label %then13, label %else14, !dbg !78

then13:                                           ; preds = %merge8
  ret i64 32, !dbg !79

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !79

merge15:                                          ; preds = %else14
  %arch16 = load ptr, ptr %arch, align 8, !dbg !79
  %v.i6417 = ptrtoint ptr %arch16 to i64, !dbg !79
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !79
  %cond19 = trunc i64 %streq18 to i1, !dbg !79
  br i1 %cond19, label %then20, label %else21, !dbg !79

then20:                                           ; preds = %merge15
  ret i64 32, !dbg !80

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !80

merge22:                                          ; preds = %else21
  %arch23 = load ptr, ptr %arch, align 8, !dbg !80
  %v.i6424 = ptrtoint ptr %arch23 to i64, !dbg !80
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !80
  %cond26 = trunc i64 %streq25 to i1, !dbg !80
  br i1 %cond26, label %then27, label %else28, !dbg !80

then27:                                           ; preds = %merge22
  ret i64 32, !dbg !81

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !81

merge29:                                          ; preds = %else28
  %arch30 = load ptr, ptr %arch, align 8, !dbg !81
  %v.i6431 = ptrtoint ptr %arch30 to i64, !dbg !81
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !81
  %cond33 = trunc i64 %streq32 to i1, !dbg !81
  br i1 %cond33, label %then34, label %else35, !dbg !81

then34:                                           ; preds = %merge29
  ret i64 32, !dbg !82

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !82

merge36:                                          ; preds = %else35
  %arch37 = load ptr, ptr %arch, align 8, !dbg !82
  %v.i6438 = ptrtoint ptr %arch37 to i64, !dbg !82
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !82
  %cond40 = trunc i64 %streq39 to i1, !dbg !82
  br i1 %cond40, label %then41, label %else42, !dbg !82

then41:                                           ; preds = %merge36
  ret i64 32, !dbg !83

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !83

merge43:                                          ; preds = %else42
  %arch44 = load ptr, ptr %arch, align 8, !dbg !83
  %v.i6445 = ptrtoint ptr %arch44 to i64, !dbg !83
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !83
  %cond47 = trunc i64 %streq46 to i1, !dbg !83
  br i1 %cond47, label %then48, label %else49, !dbg !83

then48:                                           ; preds = %merge43
  ret i64 32, !dbg !84

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !84

merge50:                                          ; preds = %else49
  %arch51 = load ptr, ptr %arch, align 8, !dbg !84
  %v.i6452 = ptrtoint ptr %arch51 to i64, !dbg !84
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !84
  %cond54 = trunc i64 %streq53 to i1, !dbg !84
  br i1 %cond54, label %then55, label %else56, !dbg !84

then55:                                           ; preds = %merge50
  ret i64 32, !dbg !85

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !85

merge57:                                          ; preds = %else56
  %arch58 = load ptr, ptr %arch, align 8, !dbg !85
  %v.i6459 = ptrtoint ptr %arch58 to i64, !dbg !85
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !85
  %cond61 = trunc i64 %streq60 to i1, !dbg !85
  br i1 %cond61, label %then62, label %else63, !dbg !85

then62:                                           ; preds = %merge57
  ret i64 64, !dbg !86

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !86

merge64:                                          ; preds = %else63
  %arch65 = load ptr, ptr %arch, align 8, !dbg !86
  %v.i6466 = ptrtoint ptr %arch65 to i64, !dbg !86
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !86
  %cond68 = trunc i64 %streq67 to i1, !dbg !86
  br i1 %cond68, label %then69, label %else70, !dbg !86

then69:                                           ; preds = %merge64
  ret i64 64, !dbg !87

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !87

merge71:                                          ; preds = %else70
  %arch72 = load ptr, ptr %arch, align 8, !dbg !87
  %v.i6473 = ptrtoint ptr %arch72 to i64, !dbg !87
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !87
  %cond75 = trunc i64 %streq74 to i1, !dbg !87
  br i1 %cond75, label %then76, label %else77, !dbg !87

then76:                                           ; preds = %merge71
  ret i64 64, !dbg !88

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !88

merge78:                                          ; preds = %else77
  ret i64 0, !dbg !89
}

define i64 @embed_flash_page_size(ptr %0) !dbg !90 {
entry:
  %arch = alloca ptr, align 8, !dbg !89
  store ptr %0, ptr %arch, align 8, !dbg !89
  %arch1 = load ptr, ptr %arch, align 8, !dbg !89
  %v.i64 = ptrtoint ptr %arch1 to i64, !dbg !89
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !89
  %cond = trunc i64 %streq to i1, !dbg !89
  br i1 %cond, label %then, label %else, !dbg !89

then:                                             ; preds = %entry
  ret i64 64, !dbg !91

else:                                             ; preds = %entry
  br label %merge, !dbg !91

merge:                                            ; preds = %else
  %arch2 = load ptr, ptr %arch, align 8, !dbg !91
  %v.i643 = ptrtoint ptr %arch2 to i64, !dbg !91
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !91
  %cond5 = trunc i64 %streq4 to i1, !dbg !91
  br i1 %cond5, label %then6, label %else7, !dbg !91

then6:                                            ; preds = %merge
  ret i64 512, !dbg !92

else7:                                            ; preds = %merge
  br label %merge8, !dbg !92

merge8:                                           ; preds = %else7
  %arch9 = load ptr, ptr %arch, align 8, !dbg !92
  %v.i6410 = ptrtoint ptr %arch9 to i64, !dbg !92
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !92
  %cond12 = trunc i64 %streq11 to i1, !dbg !92
  br i1 %cond12, label %then13, label %else14, !dbg !92

then13:                                           ; preds = %merge8
  ret i64 1024, !dbg !93

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !93

merge15:                                          ; preds = %else14
  %arch16 = load ptr, ptr %arch, align 8, !dbg !93
  %v.i6417 = ptrtoint ptr %arch16 to i64, !dbg !93
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !93
  %cond19 = trunc i64 %streq18 to i1, !dbg !93
  br i1 %cond19, label %then20, label %else21, !dbg !93

then20:                                           ; preds = %merge15
  ret i64 2048, !dbg !94

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !94

merge22:                                          ; preds = %else21
  %arch23 = load ptr, ptr %arch, align 8, !dbg !94
  %v.i6424 = ptrtoint ptr %arch23 to i64, !dbg !94
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !94
  %cond26 = trunc i64 %streq25 to i1, !dbg !94
  br i1 %cond26, label %then27, label %else28, !dbg !94

then27:                                           ; preds = %merge22
  ret i64 2048, !dbg !95

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !95

merge29:                                          ; preds = %else28
  %arch30 = load ptr, ptr %arch, align 8, !dbg !95
  %v.i6431 = ptrtoint ptr %arch30 to i64, !dbg !95
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !95
  %cond33 = trunc i64 %streq32 to i1, !dbg !95
  br i1 %cond33, label %then34, label %else35, !dbg !95

then34:                                           ; preds = %merge29
  ret i64 2048, !dbg !96

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !96

merge36:                                          ; preds = %else35
  %arch37 = load ptr, ptr %arch, align 8, !dbg !96
  %v.i6438 = ptrtoint ptr %arch37 to i64, !dbg !96
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !96
  %cond40 = trunc i64 %streq39 to i1, !dbg !96
  br i1 %cond40, label %then41, label %else42, !dbg !96

then41:                                           ; preds = %merge36
  ret i64 4096, !dbg !97

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !97

merge43:                                          ; preds = %else42
  %arch44 = load ptr, ptr %arch, align 8, !dbg !97
  %v.i6445 = ptrtoint ptr %arch44 to i64, !dbg !97
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !97
  %cond47 = trunc i64 %streq46 to i1, !dbg !97
  br i1 %cond47, label %then48, label %else49, !dbg !97

then48:                                           ; preds = %merge43
  ret i64 4096, !dbg !98

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !98

merge50:                                          ; preds = %else49
  %arch51 = load ptr, ptr %arch, align 8, !dbg !98
  %v.i6452 = ptrtoint ptr %arch51 to i64, !dbg !98
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !98
  %cond54 = trunc i64 %streq53 to i1, !dbg !98
  br i1 %cond54, label %then55, label %else56, !dbg !98

then55:                                           ; preds = %merge50
  ret i64 4096, !dbg !99

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !99

merge57:                                          ; preds = %else56
  %arch58 = load ptr, ptr %arch, align 8, !dbg !99
  %v.i6459 = ptrtoint ptr %arch58 to i64, !dbg !99
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !99
  %cond61 = trunc i64 %streq60 to i1, !dbg !99
  br i1 %cond61, label %then62, label %else63, !dbg !99

then62:                                           ; preds = %merge57
  ret i64 4096, !dbg !100

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !100

merge64:                                          ; preds = %else63
  %arch65 = load ptr, ptr %arch, align 8, !dbg !100
  %v.i6466 = ptrtoint ptr %arch65 to i64, !dbg !100
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !100
  %cond68 = trunc i64 %streq67 to i1, !dbg !100
  br i1 %cond68, label %then69, label %else70, !dbg !100

then69:                                           ; preds = %merge64
  ret i64 4096, !dbg !101

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !101

merge71:                                          ; preds = %else70
  %arch72 = load ptr, ptr %arch, align 8, !dbg !101
  %v.i6473 = ptrtoint ptr %arch72 to i64, !dbg !101
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !101
  %cond75 = trunc i64 %streq74 to i1, !dbg !101
  br i1 %cond75, label %then76, label %else77, !dbg !101

then76:                                           ; preds = %merge71
  ret i64 4096, !dbg !102

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !102

merge78:                                          ; preds = %else77
  ret i64 256, !dbg !103
}

define ptr @embed_ram_size_class(i64 %0) !dbg !104 {
entry:
  %bytes = alloca i64, align 8, !dbg !103
  store i64 %0, ptr %bytes, align 8, !dbg !103
  %bytes1 = load i64, ptr %bytes, align 8, !dbg !103
  %lt = icmp slt i64 %bytes1, 1024, !dbg !103
  %lt.i64 = zext i1 %lt to i64, !dbg !103
  %cond = trunc i64 %lt.i64 to i1, !dbg !103
  br i1 %cond, label %then, label %else, !dbg !103

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr), !dbg !105

else:                                             ; preds = %entry
  br label %merge, !dbg !105

merge:                                            ; preds = %else
  %bytes2 = load i64, ptr %bytes, align 8, !dbg !105
  %lt3 = icmp slt i64 %bytes2, 65536, !dbg !105
  %lt.i644 = zext i1 %lt3 to i64, !dbg !105
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !105
  br i1 %cond5, label %then6, label %else7, !dbg !105

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr), !dbg !106

else7:                                            ; preds = %merge
  br label %merge8, !dbg !106

merge8:                                           ; preds = %else7
  %bytes9 = load i64, ptr %bytes, align 8, !dbg !106
  %lt10 = icmp slt i64 %bytes9, 1048576, !dbg !106
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !106
  %cond12 = trunc i64 %lt.i6411 to i1, !dbg !106
  br i1 %cond12, label %then13, label %else14, !dbg !106

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr), !dbg !107

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !107

merge15:                                          ; preds = %else14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr), !dbg !108
}

define i64 @embed_is_rtos_target(ptr %0) !dbg !109 {
entry:
  %os = alloca ptr, align 8, !dbg !108
  store ptr %0, ptr %os, align 8, !dbg !108
  %os1 = load ptr, ptr %os, align 8, !dbg !108
  %v.i64 = ptrtoint ptr %os1 to i64, !dbg !108
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !108
  %cond = trunc i64 %streq to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

then:                                             ; preds = %entry
  ret i64 1, !dbg !110

else:                                             ; preds = %entry
  br label %merge, !dbg !110

merge:                                            ; preds = %else
  %os2 = load ptr, ptr %os, align 8, !dbg !110
  %v.i643 = ptrtoint ptr %os2 to i64, !dbg !110
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !110
  %cond5 = trunc i64 %streq4 to i1, !dbg !110
  br i1 %cond5, label %then6, label %else7, !dbg !110

then6:                                            ; preds = %merge
  ret i64 1, !dbg !111

else7:                                            ; preds = %merge
  br label %merge8, !dbg !111

merge8:                                           ; preds = %else7
  %os9 = load ptr, ptr %os, align 8, !dbg !111
  %v.i6410 = ptrtoint ptr %os9 to i64, !dbg !111
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !111
  %cond12 = trunc i64 %streq11 to i1, !dbg !111
  br i1 %cond12, label %then13, label %else14, !dbg !111

then13:                                           ; preds = %merge8
  ret i64 1, !dbg !112

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !112

merge15:                                          ; preds = %else14
  %os16 = load ptr, ptr %os, align 8, !dbg !112
  %v.i6417 = ptrtoint ptr %os16 to i64, !dbg !112
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !112
  %cond19 = trunc i64 %streq18 to i1, !dbg !112
  br i1 %cond19, label %then20, label %else21, !dbg !112

then20:                                           ; preds = %merge15
  ret i64 1, !dbg !113

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !113

merge22:                                          ; preds = %else21
  %os23 = load ptr, ptr %os, align 8, !dbg !113
  %v.i6424 = ptrtoint ptr %os23 to i64, !dbg !113
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !113
  %cond26 = trunc i64 %streq25 to i1, !dbg !113
  br i1 %cond26, label %then27, label %else28, !dbg !113

then27:                                           ; preds = %merge22
  ret i64 1, !dbg !114

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !114

merge29:                                          ; preds = %else28
  %os30 = load ptr, ptr %os, align 8, !dbg !114
  %v.i6431 = ptrtoint ptr %os30 to i64, !dbg !114
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !114
  %cond33 = trunc i64 %streq32 to i1, !dbg !114
  br i1 %cond33, label %then34, label %else35, !dbg !114

then34:                                           ; preds = %merge29
  ret i64 1, !dbg !115

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !115

merge36:                                          ; preds = %else35
  %os37 = load ptr, ptr %os, align 8, !dbg !115
  %v.i6438 = ptrtoint ptr %os37 to i64, !dbg !115
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !115
  %cond40 = trunc i64 %streq39 to i1, !dbg !115
  br i1 %cond40, label %then41, label %else42, !dbg !115

then41:                                           ; preds = %merge36
  ret i64 1, !dbg !116

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !116

merge43:                                          ; preds = %else42
  %os44 = load ptr, ptr %os, align 8, !dbg !116
  %v.i6445 = ptrtoint ptr %os44 to i64, !dbg !116
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !116
  %cond47 = trunc i64 %streq46 to i1, !dbg !116
  br i1 %cond47, label %then48, label %else49, !dbg !116

then48:                                           ; preds = %merge43
  ret i64 1, !dbg !117

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !117

merge50:                                          ; preds = %else49
  ret i64 0, !dbg !118
}

define internal ptr @_embed_format_hex(i64 %0) !dbg !119 {
entry:
  %val = alloca i64, align 8, !dbg !118
  store i64 %0, ptr %val, align 8, !dbg !118
  %val1 = load i64, ptr %val, align 8, !dbg !118
  %eq = icmp eq i64 %val1, 0, !dbg !118
  %eq.i64 = zext i1 %eq to i64, !dbg !118
  %cond = trunc i64 %eq.i64 to i1, !dbg !118
  br i1 %cond, label %then, label %else, !dbg !118

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64) to ptr), !dbg !125

else:                                             ; preds = %entry
  br label %merge, !dbg !125

merge:                                            ; preds = %else
  %result = alloca ptr, align 8, !dbg !126
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !126
    #dbg_declare(ptr %result, !121, !DIExpression(), !127)
  %n = alloca i64, align 8, !dbg !128
  %val2 = load i64, ptr %val, align 8, !dbg !128
  store i64 %val2, ptr %n, align 8, !dbg !128
    #dbg_declare(ptr %n, !123, !DIExpression(), !129)
  %n3 = load i64, ptr %n, align 8, !dbg !128
  %lt = icmp slt i64 %n3, 0, !dbg !128
  %lt.i64 = zext i1 %lt to i64, !dbg !128
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !128
  br i1 %cond4, label %then5, label %else6, !dbg !128

then5:                                            ; preds = %merge
  %n8 = load i64, ptr %n, align 8, !dbg !130
  %sub = sub i64 0, %n8, !dbg !130
  store i64 %sub, ptr %n, align 8, !dbg !130
  br label %merge7, !dbg !130

else6:                                            ; preds = %merge
  br label %merge7, !dbg !130

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !130
  br label %while.cond, !dbg !131

while.cond:                                       ; preds = %merge20, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !131
  %gt = icmp sgt i64 %n9, 0, !dbg !131
  %gt.i64 = zext i1 %gt to i64, !dbg !131
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !131
  br i1 %cond10, label %while.body, label %while.end, !dbg !131

while.body:                                       ; preds = %while.cond
  %digit = alloca i64, align 8, !dbg !132
  %n11 = load i64, ptr %n, align 8, !dbg !132
  %n12 = load i64, ptr %n, align 8, !dbg !132
  %div = sdiv i64 %n12, 16, !dbg !132
  %mul = mul i64 %div, 16, !dbg !132
  %sub13 = sub i64 %n11, %mul, !dbg !132
  store i64 %sub13, ptr %digit, align 8, !dbg !132
    #dbg_declare(ptr %digit, !124, !DIExpression(), !133)
  %digit14 = load i64, ptr %digit, align 8, !dbg !132
  %lt15 = icmp slt i64 %digit14, 10, !dbg !132
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !132
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !132
  br i1 %cond17, label %then18, label %else19, !dbg !132

while.end:                                        ; preds = %while.cond
  %result213 = load ptr, ptr %result, align 8, !dbg !134
  %v.i64214 = ptrtoint ptr %result213 to i64, !dbg !134
  %concat215 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64), i64 %v.i64214), !dbg !134
  %concat.i64216 = ptrtoint ptr %concat215 to i64, !dbg !134
  %ret.ptr = inttoptr i64 %concat.i64216 to ptr, !dbg !134
  ret ptr %ret.ptr, !dbg !134

then18:                                           ; preds = %while.body
  %digit21 = load i64, ptr %digit, align 8, !dbg !132
  %eq22 = icmp eq i64 %digit21, 0, !dbg !132
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !132
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !132
  br i1 %cond24, label %then25, label %else26, !dbg !132

else19:                                           ; preds = %while.body
  %digit138 = load i64, ptr %digit, align 8, !dbg !135
  %eq139 = icmp eq i64 %digit138, 10, !dbg !135
  %eq.i64140 = zext i1 %eq139 to i64, !dbg !135
  %cond141 = trunc i64 %eq.i64140 to i1, !dbg !135
  br i1 %cond141, label %then142, label %else143, !dbg !135

merge20:                                          ; preds = %merge204, %merge132
  %ifval210 = phi i64 [ %ifval137, %merge132 ], [ %ifval209, %merge204 ], !dbg !136
  %n211 = load i64, ptr %n, align 8, !dbg !137
  %div212 = sdiv i64 %n211, 16, !dbg !137
  store i64 %div212, ptr %n, align 8, !dbg !137
  br label %while.cond, !dbg !137

then25:                                           ; preds = %then18
  %result28 = load ptr, ptr %result, align 8, !dbg !138
  %v.i64 = ptrtoint ptr %result28 to i64, !dbg !138
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64), i64 %v.i64), !dbg !138
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !138
  store i64 %concat.i64, ptr %result, align 8, !dbg !138
  br label %merge27, !dbg !138

else26:                                           ; preds = %then18
  br label %merge27, !dbg !138

merge27:                                          ; preds = %else26, %then25
  %ifval29 = phi i64 [ %concat.i64, %then25 ], [ 0, %else26 ], !dbg !138
  %digit30 = load i64, ptr %digit, align 8, !dbg !138
  %eq31 = icmp eq i64 %digit30, 1, !dbg !138
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !138
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !138
  br i1 %cond33, label %then34, label %else35, !dbg !138

then34:                                           ; preds = %merge27
  %result37 = load ptr, ptr %result, align 8, !dbg !139
  %v.i6438 = ptrtoint ptr %result37 to i64, !dbg !139
  %concat39 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64), i64 %v.i6438), !dbg !139
  %concat.i6440 = ptrtoint ptr %concat39 to i64, !dbg !139
  store i64 %concat.i6440, ptr %result, align 8, !dbg !139
  br label %merge36, !dbg !139

else35:                                           ; preds = %merge27
  br label %merge36, !dbg !139

merge36:                                          ; preds = %else35, %then34
  %ifval41 = phi i64 [ %concat.i6440, %then34 ], [ 0, %else35 ], !dbg !139
  %digit42 = load i64, ptr %digit, align 8, !dbg !139
  %eq43 = icmp eq i64 %digit42, 2, !dbg !139
  %eq.i6444 = zext i1 %eq43 to i64, !dbg !139
  %cond45 = trunc i64 %eq.i6444 to i1, !dbg !139
  br i1 %cond45, label %then46, label %else47, !dbg !139

then46:                                           ; preds = %merge36
  %result49 = load ptr, ptr %result, align 8, !dbg !140
  %v.i6450 = ptrtoint ptr %result49 to i64, !dbg !140
  %concat51 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64), i64 %v.i6450), !dbg !140
  %concat.i6452 = ptrtoint ptr %concat51 to i64, !dbg !140
  store i64 %concat.i6452, ptr %result, align 8, !dbg !140
  br label %merge48, !dbg !140

else47:                                           ; preds = %merge36
  br label %merge48, !dbg !140

merge48:                                          ; preds = %else47, %then46
  %ifval53 = phi i64 [ %concat.i6452, %then46 ], [ 0, %else47 ], !dbg !140
  %digit54 = load i64, ptr %digit, align 8, !dbg !140
  %eq55 = icmp eq i64 %digit54, 3, !dbg !140
  %eq.i6456 = zext i1 %eq55 to i64, !dbg !140
  %cond57 = trunc i64 %eq.i6456 to i1, !dbg !140
  br i1 %cond57, label %then58, label %else59, !dbg !140

then58:                                           ; preds = %merge48
  %result61 = load ptr, ptr %result, align 8, !dbg !141
  %v.i6462 = ptrtoint ptr %result61 to i64, !dbg !141
  %concat63 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64), i64 %v.i6462), !dbg !141
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !141
  store i64 %concat.i6464, ptr %result, align 8, !dbg !141
  br label %merge60, !dbg !141

else59:                                           ; preds = %merge48
  br label %merge60, !dbg !141

merge60:                                          ; preds = %else59, %then58
  %ifval65 = phi i64 [ %concat.i6464, %then58 ], [ 0, %else59 ], !dbg !141
  %digit66 = load i64, ptr %digit, align 8, !dbg !141
  %eq67 = icmp eq i64 %digit66, 4, !dbg !141
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !141
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !141
  br i1 %cond69, label %then70, label %else71, !dbg !141

then70:                                           ; preds = %merge60
  %result73 = load ptr, ptr %result, align 8, !dbg !142
  %v.i6474 = ptrtoint ptr %result73 to i64, !dbg !142
  %concat75 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64), i64 %v.i6474), !dbg !142
  %concat.i6476 = ptrtoint ptr %concat75 to i64, !dbg !142
  store i64 %concat.i6476, ptr %result, align 8, !dbg !142
  br label %merge72, !dbg !142

else71:                                           ; preds = %merge60
  br label %merge72, !dbg !142

merge72:                                          ; preds = %else71, %then70
  %ifval77 = phi i64 [ %concat.i6476, %then70 ], [ 0, %else71 ], !dbg !142
  %digit78 = load i64, ptr %digit, align 8, !dbg !142
  %eq79 = icmp eq i64 %digit78, 5, !dbg !142
  %eq.i6480 = zext i1 %eq79 to i64, !dbg !142
  %cond81 = trunc i64 %eq.i6480 to i1, !dbg !142
  br i1 %cond81, label %then82, label %else83, !dbg !142

then82:                                           ; preds = %merge72
  %result85 = load ptr, ptr %result, align 8, !dbg !143
  %v.i6486 = ptrtoint ptr %result85 to i64, !dbg !143
  %concat87 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64), i64 %v.i6486), !dbg !143
  %concat.i6488 = ptrtoint ptr %concat87 to i64, !dbg !143
  store i64 %concat.i6488, ptr %result, align 8, !dbg !143
  br label %merge84, !dbg !143

else83:                                           ; preds = %merge72
  br label %merge84, !dbg !143

merge84:                                          ; preds = %else83, %then82
  %ifval89 = phi i64 [ %concat.i6488, %then82 ], [ 0, %else83 ], !dbg !143
  %digit90 = load i64, ptr %digit, align 8, !dbg !143
  %eq91 = icmp eq i64 %digit90, 6, !dbg !143
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !143
  %cond93 = trunc i64 %eq.i6492 to i1, !dbg !143
  br i1 %cond93, label %then94, label %else95, !dbg !143

then94:                                           ; preds = %merge84
  %result97 = load ptr, ptr %result, align 8, !dbg !144
  %v.i6498 = ptrtoint ptr %result97 to i64, !dbg !144
  %concat99 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64), i64 %v.i6498), !dbg !144
  %concat.i64100 = ptrtoint ptr %concat99 to i64, !dbg !144
  store i64 %concat.i64100, ptr %result, align 8, !dbg !144
  br label %merge96, !dbg !144

else95:                                           ; preds = %merge84
  br label %merge96, !dbg !144

merge96:                                          ; preds = %else95, %then94
  %ifval101 = phi i64 [ %concat.i64100, %then94 ], [ 0, %else95 ], !dbg !144
  %digit102 = load i64, ptr %digit, align 8, !dbg !144
  %eq103 = icmp eq i64 %digit102, 7, !dbg !144
  %eq.i64104 = zext i1 %eq103 to i64, !dbg !144
  %cond105 = trunc i64 %eq.i64104 to i1, !dbg !144
  br i1 %cond105, label %then106, label %else107, !dbg !144

then106:                                          ; preds = %merge96
  %result109 = load ptr, ptr %result, align 8, !dbg !145
  %v.i64110 = ptrtoint ptr %result109 to i64, !dbg !145
  %concat111 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64), i64 %v.i64110), !dbg !145
  %concat.i64112 = ptrtoint ptr %concat111 to i64, !dbg !145
  store i64 %concat.i64112, ptr %result, align 8, !dbg !145
  br label %merge108, !dbg !145

else107:                                          ; preds = %merge96
  br label %merge108, !dbg !145

merge108:                                         ; preds = %else107, %then106
  %ifval113 = phi i64 [ %concat.i64112, %then106 ], [ 0, %else107 ], !dbg !145
  %digit114 = load i64, ptr %digit, align 8, !dbg !145
  %eq115 = icmp eq i64 %digit114, 8, !dbg !145
  %eq.i64116 = zext i1 %eq115 to i64, !dbg !145
  %cond117 = trunc i64 %eq.i64116 to i1, !dbg !145
  br i1 %cond117, label %then118, label %else119, !dbg !145

then118:                                          ; preds = %merge108
  %result121 = load ptr, ptr %result, align 8, !dbg !146
  %v.i64122 = ptrtoint ptr %result121 to i64, !dbg !146
  %concat123 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64), i64 %v.i64122), !dbg !146
  %concat.i64124 = ptrtoint ptr %concat123 to i64, !dbg !146
  store i64 %concat.i64124, ptr %result, align 8, !dbg !146
  br label %merge120, !dbg !146

else119:                                          ; preds = %merge108
  br label %merge120, !dbg !146

merge120:                                         ; preds = %else119, %then118
  %ifval125 = phi i64 [ %concat.i64124, %then118 ], [ 0, %else119 ], !dbg !146
  %digit126 = load i64, ptr %digit, align 8, !dbg !146
  %eq127 = icmp eq i64 %digit126, 9, !dbg !146
  %eq.i64128 = zext i1 %eq127 to i64, !dbg !146
  %cond129 = trunc i64 %eq.i64128 to i1, !dbg !146
  br i1 %cond129, label %then130, label %else131, !dbg !146

then130:                                          ; preds = %merge120
  %result133 = load ptr, ptr %result, align 8, !dbg !135
  %v.i64134 = ptrtoint ptr %result133 to i64, !dbg !135
  %concat135 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64), i64 %v.i64134), !dbg !135
  %concat.i64136 = ptrtoint ptr %concat135 to i64, !dbg !135
  store i64 %concat.i64136, ptr %result, align 8, !dbg !135
  br label %merge132, !dbg !135

else131:                                          ; preds = %merge120
  br label %merge132, !dbg !135

merge132:                                         ; preds = %else131, %then130
  %ifval137 = phi i64 [ %concat.i64136, %then130 ], [ 0, %else131 ], !dbg !135
  br label %merge20, !dbg !135

then142:                                          ; preds = %else19
  %result145 = load ptr, ptr %result, align 8, !dbg !147
  %v.i64146 = ptrtoint ptr %result145 to i64, !dbg !147
  %concat147 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64), i64 %v.i64146), !dbg !147
  %concat.i64148 = ptrtoint ptr %concat147 to i64, !dbg !147
  store i64 %concat.i64148, ptr %result, align 8, !dbg !147
  br label %merge144, !dbg !147

else143:                                          ; preds = %else19
  br label %merge144, !dbg !147

merge144:                                         ; preds = %else143, %then142
  %ifval149 = phi i64 [ %concat.i64148, %then142 ], [ 0, %else143 ], !dbg !147
  %digit150 = load i64, ptr %digit, align 8, !dbg !147
  %eq151 = icmp eq i64 %digit150, 11, !dbg !147
  %eq.i64152 = zext i1 %eq151 to i64, !dbg !147
  %cond153 = trunc i64 %eq.i64152 to i1, !dbg !147
  br i1 %cond153, label %then154, label %else155, !dbg !147

then154:                                          ; preds = %merge144
  %result157 = load ptr, ptr %result, align 8, !dbg !148
  %v.i64158 = ptrtoint ptr %result157 to i64, !dbg !148
  %concat159 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64), i64 %v.i64158), !dbg !148
  %concat.i64160 = ptrtoint ptr %concat159 to i64, !dbg !148
  store i64 %concat.i64160, ptr %result, align 8, !dbg !148
  br label %merge156, !dbg !148

else155:                                          ; preds = %merge144
  br label %merge156, !dbg !148

merge156:                                         ; preds = %else155, %then154
  %ifval161 = phi i64 [ %concat.i64160, %then154 ], [ 0, %else155 ], !dbg !148
  %digit162 = load i64, ptr %digit, align 8, !dbg !148
  %eq163 = icmp eq i64 %digit162, 12, !dbg !148
  %eq.i64164 = zext i1 %eq163 to i64, !dbg !148
  %cond165 = trunc i64 %eq.i64164 to i1, !dbg !148
  br i1 %cond165, label %then166, label %else167, !dbg !148

then166:                                          ; preds = %merge156
  %result169 = load ptr, ptr %result, align 8, !dbg !149
  %v.i64170 = ptrtoint ptr %result169 to i64, !dbg !149
  %concat171 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64), i64 %v.i64170), !dbg !149
  %concat.i64172 = ptrtoint ptr %concat171 to i64, !dbg !149
  store i64 %concat.i64172, ptr %result, align 8, !dbg !149
  br label %merge168, !dbg !149

else167:                                          ; preds = %merge156
  br label %merge168, !dbg !149

merge168:                                         ; preds = %else167, %then166
  %ifval173 = phi i64 [ %concat.i64172, %then166 ], [ 0, %else167 ], !dbg !149
  %digit174 = load i64, ptr %digit, align 8, !dbg !149
  %eq175 = icmp eq i64 %digit174, 13, !dbg !149
  %eq.i64176 = zext i1 %eq175 to i64, !dbg !149
  %cond177 = trunc i64 %eq.i64176 to i1, !dbg !149
  br i1 %cond177, label %then178, label %else179, !dbg !149

then178:                                          ; preds = %merge168
  %result181 = load ptr, ptr %result, align 8, !dbg !150
  %v.i64182 = ptrtoint ptr %result181 to i64, !dbg !150
  %concat183 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64), i64 %v.i64182), !dbg !150
  %concat.i64184 = ptrtoint ptr %concat183 to i64, !dbg !150
  store i64 %concat.i64184, ptr %result, align 8, !dbg !150
  br label %merge180, !dbg !150

else179:                                          ; preds = %merge168
  br label %merge180, !dbg !150

merge180:                                         ; preds = %else179, %then178
  %ifval185 = phi i64 [ %concat.i64184, %then178 ], [ 0, %else179 ], !dbg !150
  %digit186 = load i64, ptr %digit, align 8, !dbg !150
  %eq187 = icmp eq i64 %digit186, 14, !dbg !150
  %eq.i64188 = zext i1 %eq187 to i64, !dbg !150
  %cond189 = trunc i64 %eq.i64188 to i1, !dbg !150
  br i1 %cond189, label %then190, label %else191, !dbg !150

then190:                                          ; preds = %merge180
  %result193 = load ptr, ptr %result, align 8, !dbg !151
  %v.i64194 = ptrtoint ptr %result193 to i64, !dbg !151
  %concat195 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64), i64 %v.i64194), !dbg !151
  %concat.i64196 = ptrtoint ptr %concat195 to i64, !dbg !151
  store i64 %concat.i64196, ptr %result, align 8, !dbg !151
  br label %merge192, !dbg !151

else191:                                          ; preds = %merge180
  br label %merge192, !dbg !151

merge192:                                         ; preds = %else191, %then190
  %ifval197 = phi i64 [ %concat.i64196, %then190 ], [ 0, %else191 ], !dbg !151
  %digit198 = load i64, ptr %digit, align 8, !dbg !151
  %eq199 = icmp eq i64 %digit198, 15, !dbg !151
  %eq.i64200 = zext i1 %eq199 to i64, !dbg !151
  %cond201 = trunc i64 %eq.i64200 to i1, !dbg !151
  br i1 %cond201, label %then202, label %else203, !dbg !151

then202:                                          ; preds = %merge192
  %result205 = load ptr, ptr %result, align 8, !dbg !136
  %v.i64206 = ptrtoint ptr %result205 to i64, !dbg !136
  %concat207 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64), i64 %v.i64206), !dbg !136
  %concat.i64208 = ptrtoint ptr %concat207 to i64, !dbg !136
  store i64 %concat.i64208, ptr %result, align 8, !dbg !136
  br label %merge204, !dbg !136

else203:                                          ; preds = %merge192
  br label %merge204, !dbg !136

merge204:                                         ; preds = %else203, %then202
  %ifval209 = phi i64 [ %concat.i64208, %then202 ], [ 0, %else203 ], !dbg !136
  br label %merge20, !dbg !136
}

declare ptr @__vela_string_concat(ptr, ptr)

define internal ptr @_embed_format_size(i64 %0) !dbg !152 {
entry:
  %bytes = alloca i64, align 8, !dbg !134
  store i64 %0, ptr %bytes, align 8, !dbg !134
  %bytes1 = load i64, ptr %bytes, align 8, !dbg !134
  %ge = icmp sge i64 %bytes1, 1048576, !dbg !134
  %ge.i64 = zext i1 %ge to i64, !dbg !134
  %cond = trunc i64 %ge.i64 to i1, !dbg !134
  br i1 %cond, label %then, label %else, !dbg !134

then:                                             ; preds = %entry
  %bytes2 = load i64, ptr %bytes, align 8, !dbg !134
  %bytes3 = load i64, ptr %bytes, align 8, !dbg !134
  %div = sdiv i64 %bytes3, 1048576, !dbg !134
  %mul = mul i64 %div, 1048576, !dbg !134
  %sub = sub i64 %bytes2, %mul, !dbg !134
  %eq = icmp eq i64 %sub, 0, !dbg !134
  %eq.i64 = zext i1 %eq to i64, !dbg !134
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !134
  br i1 %cond4, label %then5, label %else6, !dbg !134

else:                                             ; preds = %entry
  br label %merge, !dbg !156

merge:                                            ; preds = %else, %merge7
  %ifval = phi i64 [ 0, %merge7 ], [ 0, %else ], !dbg !156
  %bytes11 = load i64, ptr %bytes, align 8, !dbg !156
  %ge12 = icmp sge i64 %bytes11, 1024, !dbg !156
  %ge.i6413 = zext i1 %ge12 to i64, !dbg !156
  %cond14 = trunc i64 %ge.i6413 to i1, !dbg !156
  br i1 %cond14, label %then15, label %else16, !dbg !156

then5:                                            ; preds = %then
  %mb = alloca i64, align 8, !dbg !157
  %bytes8 = load i64, ptr %bytes, align 8, !dbg !157
  %div9 = sdiv i64 %bytes8, 1048576, !dbg !157
  store i64 %div9, ptr %mb, align 8, !dbg !157
    #dbg_declare(ptr %mb, !154, !DIExpression(), !158)
  %mb10 = load i64, ptr %mb, align 8, !dbg !156
  %istr = call ptr @__vela_i64_to_string(i64 %mb10), !dbg !156
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !156
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !156
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !156
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !156
  ret ptr %ret.ptr, !dbg !156

else6:                                            ; preds = %then
  br label %merge7, !dbg !156

merge7:                                           ; preds = %else6
  br label %merge, !dbg !156

then15:                                           ; preds = %merge
  %bytes18 = load i64, ptr %bytes, align 8, !dbg !156
  %bytes19 = load i64, ptr %bytes, align 8, !dbg !156
  %div20 = sdiv i64 %bytes19, 1024, !dbg !156
  %mul21 = mul i64 %div20, 1024, !dbg !156
  %sub22 = sub i64 %bytes18, %mul21, !dbg !156
  %eq23 = icmp eq i64 %sub22, 0, !dbg !156
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !156
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !156
  br i1 %cond25, label %then26, label %else27, !dbg !156

else16:                                           ; preds = %merge
  br label %merge17, !dbg !159

merge17:                                          ; preds = %else16, %merge28
  %ifval37 = phi i64 [ 0, %merge28 ], [ 0, %else16 ], !dbg !159
  %bytes38 = load i64, ptr %bytes, align 8, !dbg !160
  %istr39 = call ptr @__vela_i64_to_string(i64 %bytes38), !dbg !160
  %istr.i6440 = ptrtoint ptr %istr39 to i64, !dbg !160
  %ret.ptr41 = inttoptr i64 %istr.i6440 to ptr, !dbg !160
  ret ptr %ret.ptr41, !dbg !160

then26:                                           ; preds = %then15
  %kb = alloca i64, align 8, !dbg !161
  %bytes29 = load i64, ptr %bytes, align 8, !dbg !161
  %div30 = sdiv i64 %bytes29, 1024, !dbg !161
  store i64 %div30, ptr %kb, align 8, !dbg !161
    #dbg_declare(ptr %kb, !155, !DIExpression(), !162)
  %kb31 = load i64, ptr %kb, align 8, !dbg !159
  %istr32 = call ptr @__vela_i64_to_string(i64 %kb31), !dbg !159
  %istr.i6433 = ptrtoint ptr %istr32 to i64, !dbg !159
  %concat34 = call ptr @__vela_string_concat(i64 %istr.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !159
  %ret.ptr36 = inttoptr i64 %concat.i6435 to ptr, !dbg !159
  ret ptr %ret.ptr36, !dbg !159

else27:                                           ; preds = %then15
  br label %merge28, !dbg !159

merge28:                                          ; preds = %else27
  br label %merge17, !dbg !159
}

declare ptr @__vela_i64_to_string(i64)

define internal ptr @_embed_region_perms(ptr %0) !dbg !163 {
entry:
  %name = alloca ptr, align 8, !dbg !160
  store ptr %0, ptr %name, align 8, !dbg !160
  %name1 = load ptr, ptr %name, align 8, !dbg !160
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !160
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !160
  %cond = trunc i64 %streq to i1, !dbg !160
  br i1 %cond, label %then, label %else, !dbg !160

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64) to ptr), !dbg !164

else:                                             ; preds = %entry
  br label %merge, !dbg !164

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !164
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !164
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !164
  %cond5 = trunc i64 %streq4 to i1, !dbg !164
  br i1 %cond5, label %then6, label %else7, !dbg !164

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64) to ptr), !dbg !165

else7:                                            ; preds = %merge
  br label %merge8, !dbg !165

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !165
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !165
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !165
  %cond12 = trunc i64 %streq11 to i1, !dbg !165
  br i1 %cond12, label %then13, label %else14, !dbg !165

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64) to ptr), !dbg !166

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !166

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !166
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !166
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !166
  %cond19 = trunc i64 %streq18 to i1, !dbg !166
  br i1 %cond19, label %then20, label %else21, !dbg !166

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64) to ptr), !dbg !167

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !167

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !167
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !167
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64)), !dbg !167
  %cond26 = trunc i64 %streq25 to i1, !dbg !167
  br i1 %cond26, label %then27, label %else28, !dbg !167

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64) to ptr), !dbg !168

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !168

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !168
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !168
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64)), !dbg !168
  %cond33 = trunc i64 %streq32 to i1, !dbg !168
  br i1 %cond33, label %then34, label %else35, !dbg !168

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64) to ptr), !dbg !169

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !169

merge36:                                          ; preds = %else35
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64) to ptr), !dbg !170
}

define ptr @embed_memory_region(ptr %0, i64 %1, i64 %2) !dbg !171 {
entry:
  %name = alloca ptr, align 8, !dbg !170
  store ptr %0, ptr %name, align 8, !dbg !170
  %base = alloca i64, align 8, !dbg !170
  store i64 %1, ptr %base, align 8, !dbg !170
  %size = alloca i64, align 8, !dbg !170
  store i64 %2, ptr %size, align 8, !dbg !170
  %perms = alloca ptr, align 8, !dbg !176
  %name1 = load ptr, ptr %name, align 8, !dbg !176
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !176
  %a.ptr = inttoptr i64 %v.i64 to ptr, !dbg !176
  %call = call ptr @_embed_region_perms(ptr %a.ptr), !dbg !176
  %r.nat = ptrtoint ptr %call to i64, !dbg !176
  store i64 %r.nat, ptr %perms, align 8, !dbg !176
    #dbg_declare(ptr %perms, !173, !DIExpression(), !177)
  %hex_base = alloca ptr, align 8, !dbg !178
  %base2 = load i64, ptr %base, align 8, !dbg !178
  %call3 = call ptr @_embed_format_hex(i64 %base2), !dbg !178
  %r.nat4 = ptrtoint ptr %call3 to i64, !dbg !178
  store i64 %r.nat4, ptr %hex_base, align 8, !dbg !178
    #dbg_declare(ptr %hex_base, !174, !DIExpression(), !179)
  %fmt_size = alloca ptr, align 8, !dbg !180
  %size5 = load i64, ptr %size, align 8, !dbg !180
  %call6 = call ptr @_embed_format_size(i64 %size5), !dbg !180
  %r.nat7 = ptrtoint ptr %call6 to i64, !dbg !180
  store i64 %r.nat7, ptr %fmt_size, align 8, !dbg !180
    #dbg_declare(ptr %fmt_size, !175, !DIExpression(), !181)
  %name8 = load ptr, ptr %name, align 8, !dbg !182
  %concat = call ptr @__vela_string_concat(ptr %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64)), !dbg !182
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !182
  %perms9 = load ptr, ptr %perms, align 8, !dbg !182
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i64, ptr %perms9), !dbg !182
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !182
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64)), !dbg !182
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !182
  %hex_base14 = load ptr, ptr %hex_base, align 8, !dbg !182
  %concat15 = call ptr @__vela_string_concat(i64 %concat.i6413, ptr %hex_base14), !dbg !182
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !182
  %concat17 = call ptr @__vela_string_concat(i64 %concat.i6416, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64)), !dbg !182
  %concat.i6418 = ptrtoint ptr %concat17 to i64, !dbg !182
  %fmt_size19 = load ptr, ptr %fmt_size, align 8, !dbg !182
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6418, ptr %fmt_size19), !dbg !182
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !182
  %ret.ptr = inttoptr i64 %concat.i6421 to ptr, !dbg !182
  ret ptr %ret.ptr, !dbg !182
}

define ptr @embed_section_flags(ptr %0) !dbg !183 {
entry:
  %name = alloca ptr, align 8, !dbg !182
  store ptr %0, ptr %name, align 8, !dbg !182
  %name1 = load ptr, ptr %name, align 8, !dbg !182
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !182
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64)), !dbg !182
  %cond = trunc i64 %streq to i1, !dbg !182
  br i1 %cond, label %then, label %else, !dbg !182

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64) to ptr), !dbg !184

else:                                             ; preds = %entry
  br label %merge, !dbg !184

merge:                                            ; preds = %else
  %name2 = load ptr, ptr %name, align 8, !dbg !184
  %v.i643 = ptrtoint ptr %name2 to i64, !dbg !184
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64)), !dbg !184
  %cond5 = trunc i64 %streq4 to i1, !dbg !184
  br i1 %cond5, label %then6, label %else7, !dbg !184

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64) to ptr), !dbg !185

else7:                                            ; preds = %merge
  br label %merge8, !dbg !185

merge8:                                           ; preds = %else7
  %name9 = load ptr, ptr %name, align 8, !dbg !185
  %v.i6410 = ptrtoint ptr %name9 to i64, !dbg !185
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64)), !dbg !185
  %cond12 = trunc i64 %streq11 to i1, !dbg !185
  br i1 %cond12, label %then13, label %else14, !dbg !185

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64) to ptr), !dbg !186

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !186

merge15:                                          ; preds = %else14
  %name16 = load ptr, ptr %name, align 8, !dbg !186
  %v.i6417 = ptrtoint ptr %name16 to i64, !dbg !186
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.155, i32 0, i32 1) to i64)), !dbg !186
  %cond19 = trunc i64 %streq18 to i1, !dbg !186
  br i1 %cond19, label %then20, label %else21, !dbg !186

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.156, i32 0, i32 1) to i64) to ptr), !dbg !187

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !187

merge22:                                          ; preds = %else21
  %name23 = load ptr, ptr %name, align 8, !dbg !187
  %v.i6424 = ptrtoint ptr %name23 to i64, !dbg !187
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.157, i32 0, i32 1) to i64)), !dbg !187
  %cond26 = trunc i64 %streq25 to i1, !dbg !187
  br i1 %cond26, label %then27, label %else28, !dbg !187

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.158, i32 0, i32 1) to i64) to ptr), !dbg !188

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !188

merge29:                                          ; preds = %else28
  %name30 = load ptr, ptr %name, align 8, !dbg !188
  %v.i6431 = ptrtoint ptr %name30 to i64, !dbg !188
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.159, i32 0, i32 1) to i64)), !dbg !188
  %cond33 = trunc i64 %streq32 to i1, !dbg !188
  br i1 %cond33, label %then34, label %else35, !dbg !188

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.160, i32 0, i32 1) to i64) to ptr), !dbg !189

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !189

merge36:                                          ; preds = %else35
  %name37 = load ptr, ptr %name, align 8, !dbg !189
  %v.i6438 = ptrtoint ptr %name37 to i64, !dbg !189
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.161, i32 0, i32 1) to i64)), !dbg !189
  %cond40 = trunc i64 %streq39 to i1, !dbg !189
  br i1 %cond40, label %then41, label %else42, !dbg !189

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.162, i32 0, i32 1) to i64) to ptr), !dbg !190

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !190

merge43:                                          ; preds = %else42
  %name44 = load ptr, ptr %name, align 8, !dbg !190
  %v.i6445 = ptrtoint ptr %name44 to i64, !dbg !190
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.163, i32 0, i32 1) to i64)), !dbg !190
  %cond47 = trunc i64 %streq46 to i1, !dbg !190
  br i1 %cond47, label %then48, label %else49, !dbg !190

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.164, i32 0, i32 1) to i64) to ptr), !dbg !191

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !191

merge50:                                          ; preds = %else49
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.165, i32 0, i32 1) to i64) to ptr), !dbg !192
}

define ptr @embed_interrupt_vector(i64 %0, ptr %1) !dbg !193 {
entry:
  %index = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %index, align 8, !dbg !192
  %handler = alloca ptr, align 8, !dbg !192
  store ptr %1, ptr %handler, align 8, !dbg !192
  %handler1 = load ptr, ptr %handler, align 8, !dbg !194
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.166, i32 0, i32 1) to i64), ptr %handler1), !dbg !194
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !194
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.167, i32 0, i32 1) to i64)), !dbg !194
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !194
  %index4 = load i64, ptr %index, align 8, !dbg !194
  %istr = call ptr @__vela_i64_to_string(i64 %index4), !dbg !194
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !194
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i64), !dbg !194
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !194
  %ret.ptr = inttoptr i64 %concat.i646 to ptr, !dbg !194
  ret ptr %ret.ptr, !dbg !194
}

define ptr @embed_startup_code(ptr %0) !dbg !195 {
entry:
  %arch = alloca ptr, align 8, !dbg !194
  store ptr %0, ptr %arch, align 8, !dbg !194
  %arch1 = load ptr, ptr %arch, align 8, !dbg !194
  %v.i64 = ptrtoint ptr %arch1 to i64, !dbg !194
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.168, i32 0, i32 1) to i64)), !dbg !194
  %cond = trunc i64 %streq to i1, !dbg !194
  br i1 %cond, label %then, label %else, !dbg !194

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [79 x i8] }>, ptr @.vstr.169, i32 0, i32 1) to i64) to ptr), !dbg !196

else:                                             ; preds = %entry
  br label %merge, !dbg !196

merge:                                            ; preds = %else
  %arch2 = load ptr, ptr %arch, align 8, !dbg !196
  %v.i643 = ptrtoint ptr %arch2 to i64, !dbg !196
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.170, i32 0, i32 1) to i64)), !dbg !196
  %cond5 = trunc i64 %streq4 to i1, !dbg !196
  br i1 %cond5, label %then6, label %else7, !dbg !196

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [64 x i8] }>, ptr @.vstr.171, i32 0, i32 1) to i64) to ptr), !dbg !197

else7:                                            ; preds = %merge
  br label %merge8, !dbg !197

merge8:                                           ; preds = %else7
  %arch9 = load ptr, ptr %arch, align 8, !dbg !197
  %v.i6410 = ptrtoint ptr %arch9 to i64, !dbg !197
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.172, i32 0, i32 1) to i64)), !dbg !197
  %cond12 = trunc i64 %streq11 to i1, !dbg !197
  br i1 %cond12, label %then13, label %else14, !dbg !197

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [90 x i8] }>, ptr @.vstr.173, i32 0, i32 1) to i64) to ptr), !dbg !198

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !198

merge15:                                          ; preds = %else14
  %arch16 = load ptr, ptr %arch, align 8, !dbg !198
  %v.i6417 = ptrtoint ptr %arch16 to i64, !dbg !198
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.174, i32 0, i32 1) to i64)), !dbg !198
  %cond19 = trunc i64 %streq18 to i1, !dbg !198
  br i1 %cond19, label %then20, label %else21, !dbg !198

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.175, i32 0, i32 1) to i64) to ptr), !dbg !199

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !199

merge22:                                          ; preds = %else21
  %arch23 = load ptr, ptr %arch, align 8, !dbg !199
  %v.i6424 = ptrtoint ptr %arch23 to i64, !dbg !199
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.176, i32 0, i32 1) to i64)), !dbg !199
  %cond26 = trunc i64 %streq25 to i1, !dbg !199
  br i1 %cond26, label %then27, label %else28, !dbg !199

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [77 x i8] }>, ptr @.vstr.177, i32 0, i32 1) to i64) to ptr), !dbg !200

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !200

merge29:                                          ; preds = %else28
  %arch30 = load ptr, ptr %arch, align 8, !dbg !200
  %v.i6431 = ptrtoint ptr %arch30 to i64, !dbg !200
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.178, i32 0, i32 1) to i64)), !dbg !200
  %cond33 = trunc i64 %streq32 to i1, !dbg !200
  br i1 %cond33, label %then34, label %else35, !dbg !200

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.179, i32 0, i32 1) to i64) to ptr), !dbg !201

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !201

merge36:                                          ; preds = %else35
  %arch37 = load ptr, ptr %arch, align 8, !dbg !201
  %v.i6438 = ptrtoint ptr %arch37 to i64, !dbg !201
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.180, i32 0, i32 1) to i64)), !dbg !201
  %cond40 = trunc i64 %streq39 to i1, !dbg !201
  br i1 %cond40, label %then41, label %else42, !dbg !201

then41:                                           ; preds = %merge36
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.181, i32 0, i32 1) to i64) to ptr), !dbg !202

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !202

merge43:                                          ; preds = %else42
  %arch44 = load ptr, ptr %arch, align 8, !dbg !202
  %v.i6445 = ptrtoint ptr %arch44 to i64, !dbg !202
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.182, i32 0, i32 1) to i64)), !dbg !202
  %cond47 = trunc i64 %streq46 to i1, !dbg !202
  br i1 %cond47, label %then48, label %else49, !dbg !202

then48:                                           ; preds = %merge43
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.183, i32 0, i32 1) to i64) to ptr), !dbg !203

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !203

merge50:                                          ; preds = %else49
  %arch51 = load ptr, ptr %arch, align 8, !dbg !203
  %v.i6452 = ptrtoint ptr %arch51 to i64, !dbg !203
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.184, i32 0, i32 1) to i64)), !dbg !203
  %cond54 = trunc i64 %streq53 to i1, !dbg !203
  br i1 %cond54, label %then55, label %else56, !dbg !203

then55:                                           ; preds = %merge50
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.185, i32 0, i32 1) to i64) to ptr), !dbg !204

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !204

merge57:                                          ; preds = %else56
  %arch58 = load ptr, ptr %arch, align 8, !dbg !204
  %v.i6459 = ptrtoint ptr %arch58 to i64, !dbg !204
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.186, i32 0, i32 1) to i64)), !dbg !204
  %cond61 = trunc i64 %streq60 to i1, !dbg !204
  br i1 %cond61, label %then62, label %else63, !dbg !204

then62:                                           ; preds = %merge57
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.187, i32 0, i32 1) to i64) to ptr), !dbg !205

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !205

merge64:                                          ; preds = %else63
  %arch65 = load ptr, ptr %arch, align 8, !dbg !205
  %v.i6466 = ptrtoint ptr %arch65 to i64, !dbg !205
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.188, i32 0, i32 1) to i64)), !dbg !205
  %cond68 = trunc i64 %streq67 to i1, !dbg !205
  br i1 %cond68, label %then69, label %else70, !dbg !205

then69:                                           ; preds = %merge64
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.189, i32 0, i32 1) to i64) to ptr), !dbg !206

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !206

merge71:                                          ; preds = %else70
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.190, i32 0, i32 1) to i64) to ptr), !dbg !207
}

define ptr @embed_linker_script_name(ptr %0, ptr %1) !dbg !208 {
entry:
  %arch = alloca ptr, align 8, !dbg !207
  store ptr %0, ptr %arch, align 8, !dbg !207
  %os = alloca ptr, align 8, !dbg !207
  store ptr %1, ptr %os, align 8, !dbg !207
  %os1 = load ptr, ptr %os, align 8, !dbg !207
  %v.i64 = ptrtoint ptr %os1 to i64, !dbg !207
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.191, i32 0, i32 1) to i64)), !dbg !207
  %cond = trunc i64 %streq to i1, !dbg !207
  br i1 %cond, label %then, label %else, !dbg !207

then:                                             ; preds = %entry
  %arch2 = load ptr, ptr %arch, align 8, !dbg !209
  %concat = call ptr @__vela_string_concat(ptr %arch2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.192, i32 0, i32 1) to i64)), !dbg !209
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !209
  %ret.ptr = inttoptr i64 %concat.i64 to ptr, !dbg !209
  ret ptr %ret.ptr, !dbg !209

else:                                             ; preds = %entry
  br label %merge, !dbg !209

merge:                                            ; preds = %else
  %os3 = load ptr, ptr %os, align 8, !dbg !209
  %v.i644 = ptrtoint ptr %os3 to i64, !dbg !209
  %streq5 = call i64 @str_eq(i64 %v.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.193, i32 0, i32 1) to i64)), !dbg !209
  %cond6 = trunc i64 %streq5 to i1, !dbg !209
  br i1 %cond6, label %then7, label %else8, !dbg !209

then7:                                            ; preds = %merge
  %arch10 = load ptr, ptr %arch, align 8, !dbg !210
  %concat11 = call ptr @__vela_string_concat(ptr %arch10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.194, i32 0, i32 1) to i64)), !dbg !210
  %concat.i6412 = ptrtoint ptr %concat11 to i64, !dbg !210
  %ret.ptr13 = inttoptr i64 %concat.i6412 to ptr, !dbg !210
  ret ptr %ret.ptr13, !dbg !210

else8:                                            ; preds = %merge
  br label %merge9, !dbg !210

merge9:                                           ; preds = %else8
  %arch14 = load ptr, ptr %arch, align 8, !dbg !211
  %concat15 = call ptr @__vela_string_concat(ptr %arch14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.195, i32 0, i32 1) to i64)), !dbg !211
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !211
  %os17 = load ptr, ptr %os, align 8, !dbg !211
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6416, ptr %os17), !dbg !211
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !211
  %concat20 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.196, i32 0, i32 1) to i64)), !dbg !211
  %concat.i6421 = ptrtoint ptr %concat20 to i64, !dbg !211
  %ret.ptr22 = inttoptr i64 %concat.i6421 to ptr, !dbg !211
  ret ptr %ret.ptr22, !dbg !211
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/embedded.vl", directory: ".")
!2 = distinct !DISubprogram(name: "embed_target_word_size", linkageName: "embed_target_word_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 16, column: 24, scope: !2)
!6 = !DILocation(line: 17, column: 27, scope: !2)
!7 = !DILocation(line: 18, column: 30, scope: !2)
!8 = !DILocation(line: 19, column: 29, scope: !2)
!9 = !DILocation(line: 20, column: 30, scope: !2)
!10 = !DILocation(line: 21, column: 30, scope: !2)
!11 = !DILocation(line: 22, column: 24, scope: !2)
!12 = !DILocation(line: 23, column: 28, scope: !2)
!13 = !DILocation(line: 24, column: 27, scope: !2)
!14 = !DILocation(line: 25, column: 28, scope: !2)
!15 = !DILocation(line: 26, column: 27, scope: !2)
!16 = !DILocation(line: 27, column: 28, scope: !2)
!17 = !DILocation(line: 28, column: 5, scope: !2)
!18 = distinct !DISubprogram(name: "embed_target_endian", linkageName: "embed_target_endian", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!19 = !DILocation(line: 33, column: 24, scope: !18)
!20 = !DILocation(line: 34, column: 27, scope: !18)
!21 = !DILocation(line: 35, column: 30, scope: !18)
!22 = !DILocation(line: 36, column: 29, scope: !18)
!23 = !DILocation(line: 37, column: 30, scope: !18)
!24 = !DILocation(line: 38, column: 30, scope: !18)
!25 = !DILocation(line: 39, column: 24, scope: !18)
!26 = !DILocation(line: 40, column: 28, scope: !18)
!27 = !DILocation(line: 41, column: 27, scope: !18)
!28 = !DILocation(line: 42, column: 28, scope: !18)
!29 = !DILocation(line: 43, column: 28, scope: !18)
!30 = !DILocation(line: 44, column: 27, scope: !18)
!31 = !DILocation(line: 45, column: 25, scope: !18)
!32 = !DILocation(line: 46, column: 25, scope: !18)
!33 = !DILocation(line: 47, column: 26, scope: !18)
!34 = !DILocation(line: 48, column: 5, scope: !18)
!35 = distinct !DISubprogram(name: "embed_has_mmu", linkageName: "embed_has_mmu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!36 = !DILocation(line: 53, column: 28, scope: !35)
!37 = !DILocation(line: 54, column: 27, scope: !35)
!38 = !DILocation(line: 55, column: 28, scope: !35)
!39 = !DILocation(line: 56, column: 25, scope: !35)
!40 = !DILocation(line: 57, column: 26, scope: !35)
!41 = !DILocation(line: 58, column: 5, scope: !35)
!42 = distinct !DISubprogram(name: "embed_has_fpu", linkageName: "embed_has_fpu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!43 = !DILocation(line: 63, column: 30, scope: !42)
!44 = !DILocation(line: 64, column: 28, scope: !42)
!45 = !DILocation(line: 65, column: 27, scope: !42)
!46 = !DILocation(line: 66, column: 28, scope: !42)
!47 = !DILocation(line: 67, column: 5, scope: !42)
!48 = distinct !DISubprogram(name: "embed_stack_align", linkageName: "embed_stack_align", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!49 = !DILocation(line: 72, column: 24, scope: !48)
!50 = !DILocation(line: 73, column: 27, scope: !48)
!51 = !DILocation(line: 74, column: 30, scope: !48)
!52 = !DILocation(line: 75, column: 29, scope: !48)
!53 = !DILocation(line: 76, column: 30, scope: !48)
!54 = !DILocation(line: 77, column: 30, scope: !48)
!55 = !DILocation(line: 78, column: 24, scope: !48)
!56 = !DILocation(line: 79, column: 28, scope: !48)
!57 = !DILocation(line: 80, column: 27, scope: !48)
!58 = !DILocation(line: 81, column: 28, scope: !48)
!59 = !DILocation(line: 82, column: 27, scope: !48)
!60 = !DILocation(line: 83, column: 28, scope: !48)
!61 = !DILocation(line: 84, column: 5, scope: !48)
!62 = distinct !DISubprogram(name: "embed_max_irq_priority", linkageName: "embed_max_irq_priority", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!63 = !DILocation(line: 89, column: 24, scope: !62)
!64 = !DILocation(line: 90, column: 27, scope: !62)
!65 = !DILocation(line: 91, column: 30, scope: !62)
!66 = !DILocation(line: 92, column: 30, scope: !62)
!67 = !DILocation(line: 93, column: 29, scope: !62)
!68 = !DILocation(line: 94, column: 30, scope: !62)
!69 = !DILocation(line: 95, column: 24, scope: !62)
!70 = !DILocation(line: 96, column: 28, scope: !62)
!71 = !DILocation(line: 97, column: 27, scope: !62)
!72 = !DILocation(line: 98, column: 28, scope: !62)
!73 = !DILocation(line: 99, column: 28, scope: !62)
!74 = !DILocation(line: 100, column: 27, scope: !62)
!75 = !DILocation(line: 101, column: 5, scope: !62)
!76 = distinct !DISubprogram(name: "embed_register_width", linkageName: "embed_register_width", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!77 = !DILocation(line: 106, column: 24, scope: !76)
!78 = !DILocation(line: 107, column: 27, scope: !76)
!79 = !DILocation(line: 108, column: 30, scope: !76)
!80 = !DILocation(line: 109, column: 29, scope: !76)
!81 = !DILocation(line: 110, column: 30, scope: !76)
!82 = !DILocation(line: 111, column: 30, scope: !76)
!83 = !DILocation(line: 112, column: 24, scope: !76)
!84 = !DILocation(line: 113, column: 28, scope: !76)
!85 = !DILocation(line: 114, column: 27, scope: !76)
!86 = !DILocation(line: 115, column: 28, scope: !76)
!87 = !DILocation(line: 116, column: 27, scope: !76)
!88 = !DILocation(line: 117, column: 28, scope: !76)
!89 = !DILocation(line: 118, column: 5, scope: !76)
!90 = distinct !DISubprogram(name: "embed_flash_page_size", linkageName: "embed_flash_page_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!91 = !DILocation(line: 123, column: 24, scope: !90)
!92 = !DILocation(line: 124, column: 27, scope: !90)
!93 = !DILocation(line: 125, column: 30, scope: !90)
!94 = !DILocation(line: 126, column: 30, scope: !90)
!95 = !DILocation(line: 127, column: 29, scope: !90)
!96 = !DILocation(line: 128, column: 30, scope: !90)
!97 = !DILocation(line: 129, column: 24, scope: !90)
!98 = !DILocation(line: 130, column: 28, scope: !90)
!99 = !DILocation(line: 131, column: 27, scope: !90)
!100 = !DILocation(line: 132, column: 28, scope: !90)
!101 = !DILocation(line: 133, column: 27, scope: !90)
!102 = !DILocation(line: 134, column: 28, scope: !90)
!103 = !DILocation(line: 135, column: 5, scope: !90)
!104 = distinct !DISubprogram(name: "embed_ram_size_class", linkageName: "embed_ram_size_class", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 145, column: 23, scope: !104)
!106 = !DILocation(line: 146, column: 24, scope: !104)
!107 = !DILocation(line: 147, column: 26, scope: !104)
!108 = !DILocation(line: 148, column: 5, scope: !104)
!109 = distinct !DISubprogram(name: "embed_is_rtos_target", linkageName: "embed_is_rtos_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!110 = !DILocation(line: 153, column: 27, scope: !109)
!111 = !DILocation(line: 154, column: 25, scope: !109)
!112 = !DILocation(line: 155, column: 24, scope: !109)
!113 = !DILocation(line: 156, column: 23, scope: !109)
!114 = !DILocation(line: 157, column: 26, scope: !109)
!115 = !DILocation(line: 158, column: 26, scope: !109)
!116 = !DILocation(line: 159, column: 23, scope: !109)
!117 = !DILocation(line: 160, column: 24, scope: !109)
!118 = !DILocation(line: 161, column: 5, scope: !109)
!119 = distinct !DISubprogram(name: "_embed_format_hex", linkageName: "_embed_format_hex", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !120)
!120 = !{!121, !123, !124}
!121 = !DILocalVariable(name: "result", scope: !119, file: !1, line: 173, type: !122)
!122 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!123 = !DILocalVariable(name: "n", scope: !119, file: !1, line: 174, type: !122)
!124 = !DILocalVariable(name: "digit", scope: !119, file: !1, line: 177, type: !122)
!125 = !DILocation(line: 172, column: 19, scope: !119)
!126 = !DILocation(line: 173, column: 5, scope: !119)
!127 = !DILocation(line: 173, scope: !119)
!128 = !DILocation(line: 174, column: 5, scope: !119)
!129 = !DILocation(line: 174, scope: !119)
!130 = !DILocation(line: 175, column: 18, scope: !119)
!131 = !DILocation(line: 176, column: 5, scope: !119)
!132 = !DILocation(line: 177, column: 9, scope: !119)
!133 = !DILocation(line: 177, scope: !119)
!134 = !DILocation(line: 199, column: 5, scope: !119)
!135 = !DILocation(line: 188, column: 36, scope: !119)
!136 = !DILocation(line: 195, column: 37, scope: !119)
!137 = !DILocation(line: 197, column: 11, scope: !119)
!138 = !DILocation(line: 179, column: 36, scope: !119)
!139 = !DILocation(line: 180, column: 36, scope: !119)
!140 = !DILocation(line: 181, column: 36, scope: !119)
!141 = !DILocation(line: 182, column: 36, scope: !119)
!142 = !DILocation(line: 183, column: 36, scope: !119)
!143 = !DILocation(line: 184, column: 36, scope: !119)
!144 = !DILocation(line: 185, column: 36, scope: !119)
!145 = !DILocation(line: 186, column: 36, scope: !119)
!146 = !DILocation(line: 187, column: 36, scope: !119)
!147 = !DILocation(line: 190, column: 37, scope: !119)
!148 = !DILocation(line: 191, column: 37, scope: !119)
!149 = !DILocation(line: 192, column: 37, scope: !119)
!150 = !DILocation(line: 193, column: 37, scope: !119)
!151 = !DILocation(line: 194, column: 37, scope: !119)
!152 = distinct !DISubprogram(name: "_embed_format_size", linkageName: "_embed_format_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !153)
!153 = !{!154, !155}
!154 = !DILocalVariable(name: "mb", scope: !152, file: !1, line: 205, type: !122)
!155 = !DILocalVariable(name: "kb", scope: !152, file: !1, line: 211, type: !122)
!156 = !DILocation(line: 206, column: 13, scope: !152)
!157 = !DILocation(line: 205, column: 13, scope: !152)
!158 = !DILocation(line: 205, scope: !152)
!159 = !DILocation(line: 212, column: 13, scope: !152)
!160 = !DILocation(line: 215, column: 5, scope: !152)
!161 = !DILocation(line: 211, column: 13, scope: !152)
!162 = !DILocation(line: 211, scope: !152)
!163 = distinct !DISubprogram(name: "_embed_region_perms", linkageName: "_embed_region_perms", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!164 = !DILocation(line: 219, column: 26, scope: !163)
!165 = !DILocation(line: 220, column: 24, scope: !163)
!166 = !DILocation(line: 221, column: 24, scope: !163)
!167 = !DILocation(line: 222, column: 25, scope: !163)
!168 = !DILocation(line: 223, column: 24, scope: !163)
!169 = !DILocation(line: 224, column: 27, scope: !163)
!170 = !DILocation(line: 225, column: 5, scope: !163)
!171 = distinct !DISubprogram(name: "embed_memory_region", linkageName: "embed_memory_region", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !172)
!172 = !{!173, !174, !175}
!173 = !DILocalVariable(name: "perms", scope: !171, file: !1, line: 229, type: !122)
!174 = !DILocalVariable(name: "hex_base", scope: !171, file: !1, line: 230, type: !122)
!175 = !DILocalVariable(name: "fmt_size", scope: !171, file: !1, line: 231, type: !122)
!176 = !DILocation(line: 229, column: 5, scope: !171)
!177 = !DILocation(line: 229, scope: !171)
!178 = !DILocation(line: 230, column: 5, scope: !171)
!179 = !DILocation(line: 230, scope: !171)
!180 = !DILocation(line: 231, column: 5, scope: !171)
!181 = !DILocation(line: 231, scope: !171)
!182 = !DILocation(line: 232, column: 5, scope: !171)
!183 = distinct !DISubprogram(name: "embed_section_flags", linkageName: "embed_section_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!184 = !DILocation(line: 237, column: 26, scope: !183)
!185 = !DILocation(line: 238, column: 28, scope: !183)
!186 = !DILocation(line: 239, column: 26, scope: !183)
!187 = !DILocation(line: 240, column: 25, scope: !183)
!188 = !DILocation(line: 241, column: 27, scope: !183)
!189 = !DILocation(line: 242, column: 26, scope: !183)
!190 = !DILocation(line: 243, column: 32, scope: !183)
!191 = !DILocation(line: 244, column: 26, scope: !183)
!192 = !DILocation(line: 245, column: 5, scope: !183)
!193 = distinct !DISubprogram(name: "embed_interrupt_vector", linkageName: "embed_interrupt_vector", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!194 = !DILocation(line: 254, column: 5, scope: !193)
!195 = distinct !DISubprogram(name: "embed_startup_code", linkageName: "embed_startup_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!196 = !DILocation(line: 260, column: 9, scope: !195)
!197 = !DILocation(line: 263, column: 9, scope: !195)
!198 = !DILocation(line: 266, column: 9, scope: !195)
!199 = !DILocation(line: 269, column: 9, scope: !195)
!200 = !DILocation(line: 272, column: 9, scope: !195)
!201 = !DILocation(line: 275, column: 9, scope: !195)
!202 = !DILocation(line: 278, column: 9, scope: !195)
!203 = !DILocation(line: 281, column: 9, scope: !195)
!204 = !DILocation(line: 284, column: 9, scope: !195)
!205 = !DILocation(line: 287, column: 9, scope: !195)
!206 = !DILocation(line: 290, column: 9, scope: !195)
!207 = !DILocation(line: 292, column: 5, scope: !195)
!208 = distinct !DISubprogram(name: "embed_linker_script_name", linkageName: "embed_linker_script_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!209 = !DILocation(line: 302, column: 9, scope: !208)
!210 = !DILocation(line: 305, column: 9, scope: !208)
!211 = !DILocation(line: 307, column: 5, scope: !208)

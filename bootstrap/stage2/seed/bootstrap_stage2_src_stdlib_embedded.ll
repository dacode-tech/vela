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

declare i64 @println(i64)

define i64 @embed_target_word_size(i64 %0) !dbg !2 {
entry:
  %arch = alloca i64, align 8
  store i64 %0, ptr %arch, align 8
  %arch1 = load i64, ptr %arch, align 8, !tbaa !5
  %streq = call i64 @str_eq(i64 %arch1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64))
  %cond = trunc i64 %streq to i1
  br i1 %cond, label %then, label %else

then:                                             ; preds = %entry
  ret i64 8, !dbg !9

else:                                             ; preds = %entry
  br label %merge, !dbg !9

merge:                                            ; preds = %else
  %arch2 = load i64, ptr %arch, align 8, !dbg !9, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %arch2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64)), !dbg !9
  %cond4 = trunc i64 %streq3 to i1, !dbg !9
  br i1 %cond4, label %then5, label %else6, !dbg !9

then5:                                            ; preds = %merge
  ret i64 16, !dbg !10

else6:                                            ; preds = %merge
  br label %merge7, !dbg !10

merge7:                                           ; preds = %else6
  %arch8 = load i64, ptr %arch, align 8, !dbg !10, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %arch8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64)), !dbg !10
  %cond10 = trunc i64 %streq9 to i1, !dbg !10
  br i1 %cond10, label %then11, label %else12, !dbg !10

then11:                                           ; preds = %merge7
  ret i64 32, !dbg !11

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !11

merge13:                                          ; preds = %else12
  %arch14 = load i64, ptr %arch, align 8, !dbg !11, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %arch14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64)), !dbg !11
  %cond16 = trunc i64 %streq15 to i1, !dbg !11
  br i1 %cond16, label %then17, label %else18, !dbg !11

then17:                                           ; preds = %merge13
  ret i64 32, !dbg !12

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !12

merge19:                                          ; preds = %else18
  %arch20 = load i64, ptr %arch, align 8, !dbg !12, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %arch20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !12
  %cond22 = trunc i64 %streq21 to i1, !dbg !12
  br i1 %cond22, label %then23, label %else24, !dbg !12

then23:                                           ; preds = %merge19
  ret i64 32, !dbg !13

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !13

merge25:                                          ; preds = %else24
  %arch26 = load i64, ptr %arch, align 8, !dbg !13, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %arch26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64)), !dbg !13
  %cond28 = trunc i64 %streq27 to i1, !dbg !13
  br i1 %cond28, label %then29, label %else30, !dbg !13

then29:                                           ; preds = %merge25
  ret i64 32, !dbg !14

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !14

merge31:                                          ; preds = %else30
  %arch32 = load i64, ptr %arch, align 8, !dbg !14, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %arch32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !14
  %cond34 = trunc i64 %streq33 to i1, !dbg !14
  br i1 %cond34, label %then35, label %else36, !dbg !14

then35:                                           ; preds = %merge31
  ret i64 32, !dbg !15

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !15

merge37:                                          ; preds = %else36
  %arch38 = load i64, ptr %arch, align 8, !dbg !15, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %arch38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !15
  %cond40 = trunc i64 %streq39 to i1, !dbg !15
  br i1 %cond40, label %then41, label %else42, !dbg !15

then41:                                           ; preds = %merge37
  ret i64 32, !dbg !16

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !16

merge43:                                          ; preds = %else42
  %arch44 = load i64, ptr %arch, align 8, !dbg !16, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %arch44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !16
  %cond46 = trunc i64 %streq45 to i1, !dbg !16
  br i1 %cond46, label %then47, label %else48, !dbg !16

then47:                                           ; preds = %merge43
  ret i64 32, !dbg !17

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !17

merge49:                                          ; preds = %else48
  %arch50 = load i64, ptr %arch, align 8, !dbg !17, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %arch50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !17
  %cond52 = trunc i64 %streq51 to i1, !dbg !17
  br i1 %cond52, label %then53, label %else54, !dbg !17

then53:                                           ; preds = %merge49
  ret i64 64, !dbg !18

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !18

merge55:                                          ; preds = %else54
  %arch56 = load i64, ptr %arch, align 8, !dbg !18, !tbaa !5
  %streq57 = call i64 @str_eq(i64 %arch56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !18
  %cond58 = trunc i64 %streq57 to i1, !dbg !18
  br i1 %cond58, label %then59, label %else60, !dbg !18

then59:                                           ; preds = %merge55
  ret i64 64, !dbg !19

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !19

merge61:                                          ; preds = %else60
  %arch62 = load i64, ptr %arch, align 8, !dbg !19, !tbaa !5
  %streq63 = call i64 @str_eq(i64 %arch62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !19
  %cond64 = trunc i64 %streq63 to i1, !dbg !19
  br i1 %cond64, label %then65, label %else66, !dbg !19

then65:                                           ; preds = %merge61
  ret i64 64, !dbg !20

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !20

merge67:                                          ; preds = %else66
  ret i64 0, !dbg !21
}

declare i64 @str_eq(i64, i64)

define i64 @embed_target_endian(i64 %0) !dbg !22 {
entry:
  %arch = alloca i64, align 8, !dbg !21
  store i64 %0, ptr %arch, align 8, !dbg !21
  %arch1 = load i64, ptr %arch, align 8, !dbg !21, !tbaa !5
  %streq = call i64 @str_eq(i64 %arch1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !21
  %cond = trunc i64 %streq to i1, !dbg !21
  br i1 %cond, label %then, label %else, !dbg !21

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !23

else:                                             ; preds = %entry
  br label %merge, !dbg !23

merge:                                            ; preds = %else
  %arch2 = load i64, ptr %arch, align 8, !dbg !23, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %arch2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !23
  %cond4 = trunc i64 %streq3 to i1, !dbg !23
  br i1 %cond4, label %then5, label %else6, !dbg !23

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !24

else6:                                            ; preds = %merge
  br label %merge7, !dbg !24

merge7:                                           ; preds = %else6
  %arch8 = load i64, ptr %arch, align 8, !dbg !24, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %arch8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !24
  %cond10 = trunc i64 %streq9 to i1, !dbg !24
  br i1 %cond10, label %then11, label %else12, !dbg !24

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !25

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !25

merge13:                                          ; preds = %else12
  %arch14 = load i64, ptr %arch, align 8, !dbg !25, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %arch14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !25
  %cond16 = trunc i64 %streq15 to i1, !dbg !25
  br i1 %cond16, label %then17, label %else18, !dbg !25

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), !dbg !26

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !26

merge19:                                          ; preds = %else18
  %arch20 = load i64, ptr %arch, align 8, !dbg !26, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %arch20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !26
  %cond22 = trunc i64 %streq21 to i1, !dbg !26
  br i1 %cond22, label %then23, label %else24, !dbg !26

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), !dbg !27

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !27

merge25:                                          ; preds = %else24
  %arch26 = load i64, ptr %arch, align 8, !dbg !27, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %arch26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !27
  %cond28 = trunc i64 %streq27 to i1, !dbg !27
  br i1 %cond28, label %then29, label %else30, !dbg !27

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), !dbg !28

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !28

merge31:                                          ; preds = %else30
  %arch32 = load i64, ptr %arch, align 8, !dbg !28, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %arch32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !28
  %cond34 = trunc i64 %streq33 to i1, !dbg !28
  br i1 %cond34, label %then35, label %else36, !dbg !28

then35:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64), !dbg !29

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !29

merge37:                                          ; preds = %else36
  %arch38 = load i64, ptr %arch, align 8, !dbg !29, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %arch38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !29
  %cond40 = trunc i64 %streq39 to i1, !dbg !29
  br i1 %cond40, label %then41, label %else42, !dbg !29

then41:                                           ; preds = %merge37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64), !dbg !30

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !30

merge43:                                          ; preds = %else42
  %arch44 = load i64, ptr %arch, align 8, !dbg !30, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %arch44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !30
  %cond46 = trunc i64 %streq45 to i1, !dbg !30
  br i1 %cond46, label %then47, label %else48, !dbg !30

then47:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64), !dbg !31

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !31

merge49:                                          ; preds = %else48
  %arch50 = load i64, ptr %arch, align 8, !dbg !31, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %arch50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !31
  %cond52 = trunc i64 %streq51 to i1, !dbg !31
  br i1 %cond52, label %then53, label %else54, !dbg !31

then53:                                           ; preds = %merge49
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64), !dbg !32

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !32

merge55:                                          ; preds = %else54
  %arch56 = load i64, ptr %arch, align 8, !dbg !32, !tbaa !5
  %streq57 = call i64 @str_eq(i64 %arch56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !32
  %cond58 = trunc i64 %streq57 to i1, !dbg !32
  br i1 %cond58, label %then59, label %else60, !dbg !32

then59:                                           ; preds = %merge55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64), !dbg !33

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !33

merge61:                                          ; preds = %else60
  %arch62 = load i64, ptr %arch, align 8, !dbg !33, !tbaa !5
  %streq63 = call i64 @str_eq(i64 %arch62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !33
  %cond64 = trunc i64 %streq63 to i1, !dbg !33
  br i1 %cond64, label %then65, label %else66, !dbg !33

then65:                                           ; preds = %merge61
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64), !dbg !34

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !34

merge67:                                          ; preds = %else66
  %arch68 = load i64, ptr %arch, align 8, !dbg !34, !tbaa !5
  %streq69 = call i64 @str_eq(i64 %arch68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !34
  %cond70 = trunc i64 %streq69 to i1, !dbg !34
  br i1 %cond70, label %then71, label %else72, !dbg !34

then71:                                           ; preds = %merge67
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64), !dbg !35

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !35

merge73:                                          ; preds = %else72
  %arch74 = load i64, ptr %arch, align 8, !dbg !35, !tbaa !5
  %streq75 = call i64 @str_eq(i64 %arch74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !35
  %cond76 = trunc i64 %streq75 to i1, !dbg !35
  br i1 %cond76, label %then77, label %else78, !dbg !35

then77:                                           ; preds = %merge73
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64), !dbg !36

else78:                                           ; preds = %merge73
  br label %merge79, !dbg !36

merge79:                                          ; preds = %else78
  %arch80 = load i64, ptr %arch, align 8, !dbg !36, !tbaa !5
  %streq81 = call i64 @str_eq(i64 %arch80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !36
  %cond82 = trunc i64 %streq81 to i1, !dbg !36
  br i1 %cond82, label %then83, label %else84, !dbg !36

then83:                                           ; preds = %merge79
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64), !dbg !37

else84:                                           ; preds = %merge79
  br label %merge85, !dbg !37

merge85:                                          ; preds = %else84
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), !dbg !38
}

define i64 @embed_has_mmu(i64 %0) !dbg !39 {
entry:
  %arch = alloca i64, align 8, !dbg !38
  store i64 %0, ptr %arch, align 8, !dbg !38
  %arch1 = load i64, ptr %arch, align 8, !dbg !38, !tbaa !5
  %streq = call i64 @str_eq(i64 %arch1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !38
  %cond = trunc i64 %streq to i1, !dbg !38
  br i1 %cond, label %then, label %else, !dbg !38

then:                                             ; preds = %entry
  ret i64 1, !dbg !40

else:                                             ; preds = %entry
  br label %merge, !dbg !40

merge:                                            ; preds = %else
  %arch2 = load i64, ptr %arch, align 8, !dbg !40, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %arch2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !40
  %cond4 = trunc i64 %streq3 to i1, !dbg !40
  br i1 %cond4, label %then5, label %else6, !dbg !40

then5:                                            ; preds = %merge
  ret i64 1, !dbg !41

else6:                                            ; preds = %merge
  br label %merge7, !dbg !41

merge7:                                           ; preds = %else6
  %arch8 = load i64, ptr %arch, align 8, !dbg !41, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %arch8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !41
  %cond10 = trunc i64 %streq9 to i1, !dbg !41
  br i1 %cond10, label %then11, label %else12, !dbg !41

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !42

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !42

merge13:                                          ; preds = %else12
  %arch14 = load i64, ptr %arch, align 8, !dbg !42, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %arch14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !42
  %cond16 = trunc i64 %streq15 to i1, !dbg !42
  br i1 %cond16, label %then17, label %else18, !dbg !42

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !43

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !43

merge19:                                          ; preds = %else18
  %arch20 = load i64, ptr %arch, align 8, !dbg !43, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %arch20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !43
  %cond22 = trunc i64 %streq21 to i1, !dbg !43
  br i1 %cond22, label %then23, label %else24, !dbg !43

then23:                                           ; preds = %merge19
  ret i64 1, !dbg !44

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !44

merge25:                                          ; preds = %else24
  ret i64 0, !dbg !45
}

define i64 @embed_has_fpu(i64 %0) !dbg !46 {
entry:
  %arch = alloca i64, align 8, !dbg !45
  store i64 %0, ptr %arch, align 8, !dbg !45
  %arch1 = load i64, ptr %arch, align 8, !dbg !45, !tbaa !5
  %streq = call i64 @str_eq(i64 %arch1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !45
  %cond = trunc i64 %streq to i1, !dbg !45
  br i1 %cond, label %then, label %else, !dbg !45

then:                                             ; preds = %entry
  ret i64 1, !dbg !47

else:                                             ; preds = %entry
  br label %merge, !dbg !47

merge:                                            ; preds = %else
  %arch2 = load i64, ptr %arch, align 8, !dbg !47, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %arch2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !47
  %cond4 = trunc i64 %streq3 to i1, !dbg !47
  br i1 %cond4, label %then5, label %else6, !dbg !47

then5:                                            ; preds = %merge
  ret i64 1, !dbg !48

else6:                                            ; preds = %merge
  br label %merge7, !dbg !48

merge7:                                           ; preds = %else6
  %arch8 = load i64, ptr %arch, align 8, !dbg !48, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %arch8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !48
  %cond10 = trunc i64 %streq9 to i1, !dbg !48
  br i1 %cond10, label %then11, label %else12, !dbg !48

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !49

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !49

merge13:                                          ; preds = %else12
  %arch14 = load i64, ptr %arch, align 8, !dbg !49, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %arch14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !49
  %cond16 = trunc i64 %streq15 to i1, !dbg !49
  br i1 %cond16, label %then17, label %else18, !dbg !49

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !50

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !50

merge19:                                          ; preds = %else18
  ret i64 0, !dbg !51
}

define i64 @embed_stack_align(i64 %0) !dbg !52 {
entry:
  %arch = alloca i64, align 8, !dbg !51
  store i64 %0, ptr %arch, align 8, !dbg !51
  %arch1 = load i64, ptr %arch, align 8, !dbg !51, !tbaa !5
  %streq = call i64 @str_eq(i64 %arch1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !51
  %cond = trunc i64 %streq to i1, !dbg !51
  br i1 %cond, label %then, label %else, !dbg !51

then:                                             ; preds = %entry
  ret i64 1, !dbg !53

else:                                             ; preds = %entry
  br label %merge, !dbg !53

merge:                                            ; preds = %else
  %arch2 = load i64, ptr %arch, align 8, !dbg !53, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %arch2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !53
  %cond4 = trunc i64 %streq3 to i1, !dbg !53
  br i1 %cond4, label %then5, label %else6, !dbg !53

then5:                                            ; preds = %merge
  ret i64 2, !dbg !54

else6:                                            ; preds = %merge
  br label %merge7, !dbg !54

merge7:                                           ; preds = %else6
  %arch8 = load i64, ptr %arch, align 8, !dbg !54, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %arch8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !54
  %cond10 = trunc i64 %streq9 to i1, !dbg !54
  br i1 %cond10, label %then11, label %else12, !dbg !54

then11:                                           ; preds = %merge7
  ret i64 8, !dbg !55

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !55

merge13:                                          ; preds = %else12
  %arch14 = load i64, ptr %arch, align 8, !dbg !55, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %arch14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !55
  %cond16 = trunc i64 %streq15 to i1, !dbg !55
  br i1 %cond16, label %then17, label %else18, !dbg !55

then17:                                           ; preds = %merge13
  ret i64 8, !dbg !56

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !56

merge19:                                          ; preds = %else18
  %arch20 = load i64, ptr %arch, align 8, !dbg !56, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %arch20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !56
  %cond22 = trunc i64 %streq21 to i1, !dbg !56
  br i1 %cond22, label %then23, label %else24, !dbg !56

then23:                                           ; preds = %merge19
  ret i64 8, !dbg !57

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !57

merge25:                                          ; preds = %else24
  %arch26 = load i64, ptr %arch, align 8, !dbg !57, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %arch26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !57
  %cond28 = trunc i64 %streq27 to i1, !dbg !57
  br i1 %cond28, label %then29, label %else30, !dbg !57

then29:                                           ; preds = %merge25
  ret i64 8, !dbg !58

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !58

merge31:                                          ; preds = %else30
  %arch32 = load i64, ptr %arch, align 8, !dbg !58, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %arch32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !58
  %cond34 = trunc i64 %streq33 to i1, !dbg !58
  br i1 %cond34, label %then35, label %else36, !dbg !58

then35:                                           ; preds = %merge31
  ret i64 8, !dbg !59

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !59

merge37:                                          ; preds = %else36
  %arch38 = load i64, ptr %arch, align 8, !dbg !59, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %arch38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !59
  %cond40 = trunc i64 %streq39 to i1, !dbg !59
  br i1 %cond40, label %then41, label %else42, !dbg !59

then41:                                           ; preds = %merge37
  ret i64 16, !dbg !60

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !60

merge43:                                          ; preds = %else42
  %arch44 = load i64, ptr %arch, align 8, !dbg !60, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %arch44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !60
  %cond46 = trunc i64 %streq45 to i1, !dbg !60
  br i1 %cond46, label %then47, label %else48, !dbg !60

then47:                                           ; preds = %merge43
  ret i64 16, !dbg !61

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !61

merge49:                                          ; preds = %else48
  %arch50 = load i64, ptr %arch, align 8, !dbg !61, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %arch50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !61
  %cond52 = trunc i64 %streq51 to i1, !dbg !61
  br i1 %cond52, label %then53, label %else54, !dbg !61

then53:                                           ; preds = %merge49
  ret i64 16, !dbg !62

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !62

merge55:                                          ; preds = %else54
  %arch56 = load i64, ptr %arch, align 8, !dbg !62, !tbaa !5
  %streq57 = call i64 @str_eq(i64 %arch56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !62
  %cond58 = trunc i64 %streq57 to i1, !dbg !62
  br i1 %cond58, label %then59, label %else60, !dbg !62

then59:                                           ; preds = %merge55
  ret i64 16, !dbg !63

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !63

merge61:                                          ; preds = %else60
  %arch62 = load i64, ptr %arch, align 8, !dbg !63, !tbaa !5
  %streq63 = call i64 @str_eq(i64 %arch62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !63
  %cond64 = trunc i64 %streq63 to i1, !dbg !63
  br i1 %cond64, label %then65, label %else66, !dbg !63

then65:                                           ; preds = %merge61
  ret i64 16, !dbg !64

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !64

merge67:                                          ; preds = %else66
  ret i64 4, !dbg !65
}

define i64 @embed_max_irq_priority(i64 %0) !dbg !66 {
entry:
  %arch = alloca i64, align 8, !dbg !65
  store i64 %0, ptr %arch, align 8, !dbg !65
  %arch1 = load i64, ptr %arch, align 8, !dbg !65, !tbaa !5
  %streq = call i64 @str_eq(i64 %arch1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !65
  %cond = trunc i64 %streq to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %entry
  ret i64 1, !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %arch2 = load i64, ptr %arch, align 8, !dbg !67, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %arch2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !67
  %cond4 = trunc i64 %streq3 to i1, !dbg !67
  br i1 %cond4, label %then5, label %else6, !dbg !67

then5:                                            ; preds = %merge
  ret i64 4, !dbg !68

else6:                                            ; preds = %merge
  br label %merge7, !dbg !68

merge7:                                           ; preds = %else6
  %arch8 = load i64, ptr %arch, align 8, !dbg !68, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %arch8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !68
  %cond10 = trunc i64 %streq9 to i1, !dbg !68
  br i1 %cond10, label %then11, label %else12, !dbg !68

then11:                                           ; preds = %merge7
  ret i64 4, !dbg !69

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !69

merge13:                                          ; preds = %else12
  %arch14 = load i64, ptr %arch, align 8, !dbg !69, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %arch14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !69
  %cond16 = trunc i64 %streq15 to i1, !dbg !69
  br i1 %cond16, label %then17, label %else18, !dbg !69

then17:                                           ; preds = %merge13
  ret i64 8, !dbg !70

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !70

merge19:                                          ; preds = %else18
  %arch20 = load i64, ptr %arch, align 8, !dbg !70, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %arch20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !70
  %cond22 = trunc i64 %streq21 to i1, !dbg !70
  br i1 %cond22, label %then23, label %else24, !dbg !70

then23:                                           ; preds = %merge19
  ret i64 8, !dbg !71

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !71

merge25:                                          ; preds = %else24
  %arch26 = load i64, ptr %arch, align 8, !dbg !71, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %arch26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !71
  %cond28 = trunc i64 %streq27 to i1, !dbg !71
  br i1 %cond28, label %then29, label %else30, !dbg !71

then29:                                           ; preds = %merge25
  ret i64 16, !dbg !72

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !72

merge31:                                          ; preds = %else30
  %arch32 = load i64, ptr %arch, align 8, !dbg !72, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %arch32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !72
  %cond34 = trunc i64 %streq33 to i1, !dbg !72
  br i1 %cond34, label %then35, label %else36, !dbg !72

then35:                                           ; preds = %merge31
  ret i64 16, !dbg !73

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !73

merge37:                                          ; preds = %else36
  %arch38 = load i64, ptr %arch, align 8, !dbg !73, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %arch38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !73
  %cond40 = trunc i64 %streq39 to i1, !dbg !73
  br i1 %cond40, label %then41, label %else42, !dbg !73

then41:                                           ; preds = %merge37
  ret i64 256, !dbg !74

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !74

merge43:                                          ; preds = %else42
  %arch44 = load i64, ptr %arch, align 8, !dbg !74, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %arch44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !74
  %cond46 = trunc i64 %streq45 to i1, !dbg !74
  br i1 %cond46, label %then47, label %else48, !dbg !74

then47:                                           ; preds = %merge43
  ret i64 256, !dbg !75

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !75

merge49:                                          ; preds = %else48
  %arch50 = load i64, ptr %arch, align 8, !dbg !75, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %arch50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !75
  %cond52 = trunc i64 %streq51 to i1, !dbg !75
  br i1 %cond52, label %then53, label %else54, !dbg !75

then53:                                           ; preds = %merge49
  ret i64 16, !dbg !76

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !76

merge55:                                          ; preds = %else54
  %arch56 = load i64, ptr %arch, align 8, !dbg !76, !tbaa !5
  %streq57 = call i64 @str_eq(i64 %arch56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !76
  %cond58 = trunc i64 %streq57 to i1, !dbg !76
  br i1 %cond58, label %then59, label %else60, !dbg !76

then59:                                           ; preds = %merge55
  ret i64 256, !dbg !77

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !77

merge61:                                          ; preds = %else60
  %arch62 = load i64, ptr %arch, align 8, !dbg !77, !tbaa !5
  %streq63 = call i64 @str_eq(i64 %arch62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !77
  %cond64 = trunc i64 %streq63 to i1, !dbg !77
  br i1 %cond64, label %then65, label %else66, !dbg !77

then65:                                           ; preds = %merge61
  ret i64 8, !dbg !78

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !78

merge67:                                          ; preds = %else66
  ret i64 1, !dbg !79
}

define i64 @embed_register_width(i64 %0) !dbg !80 {
entry:
  %arch = alloca i64, align 8, !dbg !79
  store i64 %0, ptr %arch, align 8, !dbg !79
  %arch1 = load i64, ptr %arch, align 8, !dbg !79, !tbaa !5
  %streq = call i64 @str_eq(i64 %arch1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !79
  %cond = trunc i64 %streq to i1, !dbg !79
  br i1 %cond, label %then, label %else, !dbg !79

then:                                             ; preds = %entry
  ret i64 8, !dbg !81

else:                                             ; preds = %entry
  br label %merge, !dbg !81

merge:                                            ; preds = %else
  %arch2 = load i64, ptr %arch, align 8, !dbg !81, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %arch2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !81
  %cond4 = trunc i64 %streq3 to i1, !dbg !81
  br i1 %cond4, label %then5, label %else6, !dbg !81

then5:                                            ; preds = %merge
  ret i64 16, !dbg !82

else6:                                            ; preds = %merge
  br label %merge7, !dbg !82

merge7:                                           ; preds = %else6
  %arch8 = load i64, ptr %arch, align 8, !dbg !82, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %arch8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !82
  %cond10 = trunc i64 %streq9 to i1, !dbg !82
  br i1 %cond10, label %then11, label %else12, !dbg !82

then11:                                           ; preds = %merge7
  ret i64 32, !dbg !83

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !83

merge13:                                          ; preds = %else12
  %arch14 = load i64, ptr %arch, align 8, !dbg !83, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %arch14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !83
  %cond16 = trunc i64 %streq15 to i1, !dbg !83
  br i1 %cond16, label %then17, label %else18, !dbg !83

then17:                                           ; preds = %merge13
  ret i64 32, !dbg !84

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !84

merge19:                                          ; preds = %else18
  %arch20 = load i64, ptr %arch, align 8, !dbg !84, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %arch20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !84
  %cond22 = trunc i64 %streq21 to i1, !dbg !84
  br i1 %cond22, label %then23, label %else24, !dbg !84

then23:                                           ; preds = %merge19
  ret i64 32, !dbg !85

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !85

merge25:                                          ; preds = %else24
  %arch26 = load i64, ptr %arch, align 8, !dbg !85, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %arch26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !85
  %cond28 = trunc i64 %streq27 to i1, !dbg !85
  br i1 %cond28, label %then29, label %else30, !dbg !85

then29:                                           ; preds = %merge25
  ret i64 32, !dbg !86

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !86

merge31:                                          ; preds = %else30
  %arch32 = load i64, ptr %arch, align 8, !dbg !86, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %arch32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !86
  %cond34 = trunc i64 %streq33 to i1, !dbg !86
  br i1 %cond34, label %then35, label %else36, !dbg !86

then35:                                           ; preds = %merge31
  ret i64 32, !dbg !87

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !87

merge37:                                          ; preds = %else36
  %arch38 = load i64, ptr %arch, align 8, !dbg !87, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %arch38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !87
  %cond40 = trunc i64 %streq39 to i1, !dbg !87
  br i1 %cond40, label %then41, label %else42, !dbg !87

then41:                                           ; preds = %merge37
  ret i64 32, !dbg !88

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !88

merge43:                                          ; preds = %else42
  %arch44 = load i64, ptr %arch, align 8, !dbg !88, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %arch44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !88
  %cond46 = trunc i64 %streq45 to i1, !dbg !88
  br i1 %cond46, label %then47, label %else48, !dbg !88

then47:                                           ; preds = %merge43
  ret i64 32, !dbg !89

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !89

merge49:                                          ; preds = %else48
  %arch50 = load i64, ptr %arch, align 8, !dbg !89, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %arch50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !89
  %cond52 = trunc i64 %streq51 to i1, !dbg !89
  br i1 %cond52, label %then53, label %else54, !dbg !89

then53:                                           ; preds = %merge49
  ret i64 64, !dbg !90

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !90

merge55:                                          ; preds = %else54
  %arch56 = load i64, ptr %arch, align 8, !dbg !90, !tbaa !5
  %streq57 = call i64 @str_eq(i64 %arch56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !90
  %cond58 = trunc i64 %streq57 to i1, !dbg !90
  br i1 %cond58, label %then59, label %else60, !dbg !90

then59:                                           ; preds = %merge55
  ret i64 64, !dbg !91

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !91

merge61:                                          ; preds = %else60
  %arch62 = load i64, ptr %arch, align 8, !dbg !91, !tbaa !5
  %streq63 = call i64 @str_eq(i64 %arch62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !91
  %cond64 = trunc i64 %streq63 to i1, !dbg !91
  br i1 %cond64, label %then65, label %else66, !dbg !91

then65:                                           ; preds = %merge61
  ret i64 64, !dbg !92

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !92

merge67:                                          ; preds = %else66
  ret i64 0, !dbg !93
}

define i64 @embed_flash_page_size(i64 %0) !dbg !94 {
entry:
  %arch = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %arch, align 8, !dbg !93
  %arch1 = load i64, ptr %arch, align 8, !dbg !93, !tbaa !5
  %streq = call i64 @str_eq(i64 %arch1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !93
  %cond = trunc i64 %streq to i1, !dbg !93
  br i1 %cond, label %then, label %else, !dbg !93

then:                                             ; preds = %entry
  ret i64 64, !dbg !95

else:                                             ; preds = %entry
  br label %merge, !dbg !95

merge:                                            ; preds = %else
  %arch2 = load i64, ptr %arch, align 8, !dbg !95, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %arch2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !95
  %cond4 = trunc i64 %streq3 to i1, !dbg !95
  br i1 %cond4, label %then5, label %else6, !dbg !95

then5:                                            ; preds = %merge
  ret i64 512, !dbg !96

else6:                                            ; preds = %merge
  br label %merge7, !dbg !96

merge7:                                           ; preds = %else6
  %arch8 = load i64, ptr %arch, align 8, !dbg !96, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %arch8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !96
  %cond10 = trunc i64 %streq9 to i1, !dbg !96
  br i1 %cond10, label %then11, label %else12, !dbg !96

then11:                                           ; preds = %merge7
  ret i64 1024, !dbg !97

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !97

merge13:                                          ; preds = %else12
  %arch14 = load i64, ptr %arch, align 8, !dbg !97, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %arch14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !97
  %cond16 = trunc i64 %streq15 to i1, !dbg !97
  br i1 %cond16, label %then17, label %else18, !dbg !97

then17:                                           ; preds = %merge13
  ret i64 2048, !dbg !98

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !98

merge19:                                          ; preds = %else18
  %arch20 = load i64, ptr %arch, align 8, !dbg !98, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %arch20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !98
  %cond22 = trunc i64 %streq21 to i1, !dbg !98
  br i1 %cond22, label %then23, label %else24, !dbg !98

then23:                                           ; preds = %merge19
  ret i64 2048, !dbg !99

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !99

merge25:                                          ; preds = %else24
  %arch26 = load i64, ptr %arch, align 8, !dbg !99, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %arch26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !99
  %cond28 = trunc i64 %streq27 to i1, !dbg !99
  br i1 %cond28, label %then29, label %else30, !dbg !99

then29:                                           ; preds = %merge25
  ret i64 2048, !dbg !100

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !100

merge31:                                          ; preds = %else30
  %arch32 = load i64, ptr %arch, align 8, !dbg !100, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %arch32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !100
  %cond34 = trunc i64 %streq33 to i1, !dbg !100
  br i1 %cond34, label %then35, label %else36, !dbg !100

then35:                                           ; preds = %merge31
  ret i64 4096, !dbg !101

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !101

merge37:                                          ; preds = %else36
  %arch38 = load i64, ptr %arch, align 8, !dbg !101, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %arch38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !101
  %cond40 = trunc i64 %streq39 to i1, !dbg !101
  br i1 %cond40, label %then41, label %else42, !dbg !101

then41:                                           ; preds = %merge37
  ret i64 4096, !dbg !102

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !102

merge43:                                          ; preds = %else42
  %arch44 = load i64, ptr %arch, align 8, !dbg !102, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %arch44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !102
  %cond46 = trunc i64 %streq45 to i1, !dbg !102
  br i1 %cond46, label %then47, label %else48, !dbg !102

then47:                                           ; preds = %merge43
  ret i64 4096, !dbg !103

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !103

merge49:                                          ; preds = %else48
  %arch50 = load i64, ptr %arch, align 8, !dbg !103, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %arch50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !103
  %cond52 = trunc i64 %streq51 to i1, !dbg !103
  br i1 %cond52, label %then53, label %else54, !dbg !103

then53:                                           ; preds = %merge49
  ret i64 4096, !dbg !104

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !104

merge55:                                          ; preds = %else54
  %arch56 = load i64, ptr %arch, align 8, !dbg !104, !tbaa !5
  %streq57 = call i64 @str_eq(i64 %arch56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !104
  %cond58 = trunc i64 %streq57 to i1, !dbg !104
  br i1 %cond58, label %then59, label %else60, !dbg !104

then59:                                           ; preds = %merge55
  ret i64 4096, !dbg !105

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !105

merge61:                                          ; preds = %else60
  %arch62 = load i64, ptr %arch, align 8, !dbg !105, !tbaa !5
  %streq63 = call i64 @str_eq(i64 %arch62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !105
  %cond64 = trunc i64 %streq63 to i1, !dbg !105
  br i1 %cond64, label %then65, label %else66, !dbg !105

then65:                                           ; preds = %merge61
  ret i64 4096, !dbg !106

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !106

merge67:                                          ; preds = %else66
  ret i64 256, !dbg !107
}

define i64 @embed_ram_size_class(i64 %0) !dbg !108 {
entry:
  %bytes = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %bytes, align 8, !dbg !107
  %bytes1 = load i64, ptr %bytes, align 8, !dbg !107, !tbaa !5
  %lt = icmp slt i64 %bytes1, 1024, !dbg !107
  %lt.i64 = zext i1 %lt to i64, !dbg !107
  %cond = trunc i64 %lt.i64 to i1, !dbg !107
  br i1 %cond, label %then, label %else, !dbg !107

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64), !dbg !109

else:                                             ; preds = %entry
  br label %merge, !dbg !109

merge:                                            ; preds = %else
  %bytes2 = load i64, ptr %bytes, align 8, !dbg !109, !tbaa !5
  %lt3 = icmp slt i64 %bytes2, 65536, !dbg !109
  %lt.i644 = zext i1 %lt3 to i64, !dbg !109
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !109
  br i1 %cond5, label %then6, label %else7, !dbg !109

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64), !dbg !110

else7:                                            ; preds = %merge
  br label %merge8, !dbg !110

merge8:                                           ; preds = %else7
  %bytes9 = load i64, ptr %bytes, align 8, !dbg !110, !tbaa !5
  %lt10 = icmp slt i64 %bytes9, 1048576, !dbg !110
  %lt.i6411 = zext i1 %lt10 to i64, !dbg !110
  %cond12 = trunc i64 %lt.i6411 to i1, !dbg !110
  br i1 %cond12, label %then13, label %else14, !dbg !110

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64), !dbg !111

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !111

merge15:                                          ; preds = %else14
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64), !dbg !112
}

define i64 @embed_is_rtos_target(i64 %0) !dbg !113 {
entry:
  %os = alloca i64, align 8, !dbg !112
  store i64 %0, ptr %os, align 8, !dbg !112
  %os1 = load i64, ptr %os, align 8, !dbg !112, !tbaa !5
  %streq = call i64 @str_eq(i64 %os1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !112
  %cond = trunc i64 %streq to i1, !dbg !112
  br i1 %cond, label %then, label %else, !dbg !112

then:                                             ; preds = %entry
  ret i64 1, !dbg !114

else:                                             ; preds = %entry
  br label %merge, !dbg !114

merge:                                            ; preds = %else
  %os2 = load i64, ptr %os, align 8, !dbg !114, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %os2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !114
  %cond4 = trunc i64 %streq3 to i1, !dbg !114
  br i1 %cond4, label %then5, label %else6, !dbg !114

then5:                                            ; preds = %merge
  ret i64 1, !dbg !115

else6:                                            ; preds = %merge
  br label %merge7, !dbg !115

merge7:                                           ; preds = %else6
  %os8 = load i64, ptr %os, align 8, !dbg !115, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %os8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !115
  %cond10 = trunc i64 %streq9 to i1, !dbg !115
  br i1 %cond10, label %then11, label %else12, !dbg !115

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !116

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !116

merge13:                                          ; preds = %else12
  %os14 = load i64, ptr %os, align 8, !dbg !116, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %os14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !116
  %cond16 = trunc i64 %streq15 to i1, !dbg !116
  br i1 %cond16, label %then17, label %else18, !dbg !116

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !117

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !117

merge19:                                          ; preds = %else18
  %os20 = load i64, ptr %os, align 8, !dbg !117, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %os20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !117
  %cond22 = trunc i64 %streq21 to i1, !dbg !117
  br i1 %cond22, label %then23, label %else24, !dbg !117

then23:                                           ; preds = %merge19
  ret i64 1, !dbg !118

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !118

merge25:                                          ; preds = %else24
  %os26 = load i64, ptr %os, align 8, !dbg !118, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %os26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !118
  %cond28 = trunc i64 %streq27 to i1, !dbg !118
  br i1 %cond28, label %then29, label %else30, !dbg !118

then29:                                           ; preds = %merge25
  ret i64 1, !dbg !119

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !119

merge31:                                          ; preds = %else30
  %os32 = load i64, ptr %os, align 8, !dbg !119, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %os32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !119
  %cond34 = trunc i64 %streq33 to i1, !dbg !119
  br i1 %cond34, label %then35, label %else36, !dbg !119

then35:                                           ; preds = %merge31
  ret i64 1, !dbg !120

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !120

merge37:                                          ; preds = %else36
  %os38 = load i64, ptr %os, align 8, !dbg !120, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %os38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !120
  %cond40 = trunc i64 %streq39 to i1, !dbg !120
  br i1 %cond40, label %then41, label %else42, !dbg !120

then41:                                           ; preds = %merge37
  ret i64 1, !dbg !121

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !121

merge43:                                          ; preds = %else42
  ret i64 0, !dbg !122
}

define internal i64 @_embed_format_hex(i64 %0) !dbg !123 {
entry:
  %val = alloca i64, align 8, !dbg !122
  store i64 %0, ptr %val, align 8, !dbg !122
  %val1 = load i64, ptr %val, align 8, !dbg !122, !tbaa !5
  %eq = icmp eq i64 %val1, 0, !dbg !122
  %eq.i64 = zext i1 %eq to i64, !dbg !122
  %cond = trunc i64 %eq.i64 to i1, !dbg !122
  br i1 %cond, label %then, label %else, !dbg !122

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64), !dbg !129

else:                                             ; preds = %entry
  br label %merge, !dbg !129

merge:                                            ; preds = %else
  %result = alloca i64, align 8, !dbg !130
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64), ptr %result, align 8, !dbg !130, !tbaa !5
    #dbg_declare(ptr %result, !125, !DIExpression(), !131)
  %n = alloca i64, align 8, !dbg !132
  %val2 = load i64, ptr %val, align 8, !dbg !132, !tbaa !5
  store i64 %val2, ptr %n, align 8, !dbg !132, !tbaa !5
    #dbg_declare(ptr %n, !127, !DIExpression(), !133)
  %n3 = load i64, ptr %n, align 8, !dbg !132, !tbaa !5
  %lt = icmp slt i64 %n3, 0, !dbg !132
  %lt.i64 = zext i1 %lt to i64, !dbg !132
  %cond4 = trunc i64 %lt.i64 to i1, !dbg !132
  br i1 %cond4, label %then5, label %else6, !dbg !132

then5:                                            ; preds = %merge
  %n8 = load i64, ptr %n, align 8, !dbg !134, !tbaa !5
  %sub = sub i64 0, %n8, !dbg !134
  store i64 %sub, ptr %n, align 8, !dbg !134, !tbaa !5
  br label %merge7, !dbg !134

else6:                                            ; preds = %merge
  br label %merge7, !dbg !134

merge7:                                           ; preds = %else6, %then5
  %ifval = phi i64 [ %sub, %then5 ], [ 0, %else6 ], !dbg !134
  br label %while.cond, !dbg !135

while.cond:                                       ; preds = %merge20, %merge7
  %n9 = load i64, ptr %n, align 8, !dbg !135, !tbaa !5
  %gt = icmp sgt i64 %n9, 0, !dbg !135
  %gt.i64 = zext i1 %gt to i64, !dbg !135
  %cond10 = trunc i64 %gt.i64 to i1, !dbg !135
  br i1 %cond10, label %while.body, label %while.end, !dbg !135

while.body:                                       ; preds = %while.cond
  %digit = alloca i64, align 8, !dbg !136
  %n11 = load i64, ptr %n, align 8, !dbg !136, !tbaa !5
  %n12 = load i64, ptr %n, align 8, !dbg !136, !tbaa !5
  %div = sdiv i64 %n12, 16, !dbg !136
  %mul = mul i64 %div, 16, !dbg !136
  %sub13 = sub i64 %n11, %mul, !dbg !136
  store i64 %sub13, ptr %digit, align 8, !dbg !136, !tbaa !5
    #dbg_declare(ptr %digit, !128, !DIExpression(), !137)
  %digit14 = load i64, ptr %digit, align 8, !dbg !136, !tbaa !5
  %lt15 = icmp slt i64 %digit14, 10, !dbg !136
  %lt.i6416 = zext i1 %lt15 to i64, !dbg !136
  %cond17 = trunc i64 %lt.i6416 to i1, !dbg !136
  br i1 %cond17, label %then18, label %else19, !dbg !136

while.end:                                        ; preds = %while.cond
  %result183 = load i64, ptr %result, align 8, !dbg !138, !tbaa !5
  %concat184 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64), i64 %result183), !dbg !138
  ret i64 %concat184, !dbg !138

then18:                                           ; preds = %while.body
  %digit21 = load i64, ptr %digit, align 8, !dbg !136, !tbaa !5
  %eq22 = icmp eq i64 %digit21, 0, !dbg !136
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !136
  %cond24 = trunc i64 %eq.i6423 to i1, !dbg !136
  br i1 %cond24, label %then25, label %else26, !dbg !136

else19:                                           ; preds = %while.body
  %digit120 = load i64, ptr %digit, align 8, !dbg !139, !tbaa !5
  %eq121 = icmp eq i64 %digit120, 10, !dbg !139
  %eq.i64122 = zext i1 %eq121 to i64, !dbg !139
  %cond123 = trunc i64 %eq.i64122 to i1, !dbg !139
  br i1 %cond123, label %then124, label %else125, !dbg !139

merge20:                                          ; preds = %merge176, %merge116
  %ifval180 = phi i64 [ %ifval119, %merge116 ], [ %ifval179, %merge176 ], !dbg !140
  %n181 = load i64, ptr %n, align 8, !dbg !141, !tbaa !5
  %div182 = sdiv i64 %n181, 16, !dbg !141
  store i64 %div182, ptr %n, align 8, !dbg !141, !tbaa !5
  br label %while.cond, !dbg !141

then25:                                           ; preds = %then18
  %result28 = load i64, ptr %result, align 8, !dbg !142, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64), i64 %result28), !dbg !142
  store i64 %concat, ptr %result, align 8, !dbg !142, !tbaa !5
  br label %merge27, !dbg !142

else26:                                           ; preds = %then18
  br label %merge27, !dbg !142

merge27:                                          ; preds = %else26, %then25
  %ifval29 = phi i64 [ %concat, %then25 ], [ 0, %else26 ], !dbg !142
  %digit30 = load i64, ptr %digit, align 8, !dbg !142, !tbaa !5
  %eq31 = icmp eq i64 %digit30, 1, !dbg !142
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !142
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !142
  br i1 %cond33, label %then34, label %else35, !dbg !142

then34:                                           ; preds = %merge27
  %result37 = load i64, ptr %result, align 8, !dbg !143, !tbaa !5
  %concat38 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64), i64 %result37), !dbg !143
  store i64 %concat38, ptr %result, align 8, !dbg !143, !tbaa !5
  br label %merge36, !dbg !143

else35:                                           ; preds = %merge27
  br label %merge36, !dbg !143

merge36:                                          ; preds = %else35, %then34
  %ifval39 = phi i64 [ %concat38, %then34 ], [ 0, %else35 ], !dbg !143
  %digit40 = load i64, ptr %digit, align 8, !dbg !143, !tbaa !5
  %eq41 = icmp eq i64 %digit40, 2, !dbg !143
  %eq.i6442 = zext i1 %eq41 to i64, !dbg !143
  %cond43 = trunc i64 %eq.i6442 to i1, !dbg !143
  br i1 %cond43, label %then44, label %else45, !dbg !143

then44:                                           ; preds = %merge36
  %result47 = load i64, ptr %result, align 8, !dbg !144, !tbaa !5
  %concat48 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64), i64 %result47), !dbg !144
  store i64 %concat48, ptr %result, align 8, !dbg !144, !tbaa !5
  br label %merge46, !dbg !144

else45:                                           ; preds = %merge36
  br label %merge46, !dbg !144

merge46:                                          ; preds = %else45, %then44
  %ifval49 = phi i64 [ %concat48, %then44 ], [ 0, %else45 ], !dbg !144
  %digit50 = load i64, ptr %digit, align 8, !dbg !144, !tbaa !5
  %eq51 = icmp eq i64 %digit50, 3, !dbg !144
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !144
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !144
  br i1 %cond53, label %then54, label %else55, !dbg !144

then54:                                           ; preds = %merge46
  %result57 = load i64, ptr %result, align 8, !dbg !145, !tbaa !5
  %concat58 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64), i64 %result57), !dbg !145
  store i64 %concat58, ptr %result, align 8, !dbg !145, !tbaa !5
  br label %merge56, !dbg !145

else55:                                           ; preds = %merge46
  br label %merge56, !dbg !145

merge56:                                          ; preds = %else55, %then54
  %ifval59 = phi i64 [ %concat58, %then54 ], [ 0, %else55 ], !dbg !145
  %digit60 = load i64, ptr %digit, align 8, !dbg !145, !tbaa !5
  %eq61 = icmp eq i64 %digit60, 4, !dbg !145
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !145
  %cond63 = trunc i64 %eq.i6462 to i1, !dbg !145
  br i1 %cond63, label %then64, label %else65, !dbg !145

then64:                                           ; preds = %merge56
  %result67 = load i64, ptr %result, align 8, !dbg !146, !tbaa !5
  %concat68 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64), i64 %result67), !dbg !146
  store i64 %concat68, ptr %result, align 8, !dbg !146, !tbaa !5
  br label %merge66, !dbg !146

else65:                                           ; preds = %merge56
  br label %merge66, !dbg !146

merge66:                                          ; preds = %else65, %then64
  %ifval69 = phi i64 [ %concat68, %then64 ], [ 0, %else65 ], !dbg !146
  %digit70 = load i64, ptr %digit, align 8, !dbg !146, !tbaa !5
  %eq71 = icmp eq i64 %digit70, 5, !dbg !146
  %eq.i6472 = zext i1 %eq71 to i64, !dbg !146
  %cond73 = trunc i64 %eq.i6472 to i1, !dbg !146
  br i1 %cond73, label %then74, label %else75, !dbg !146

then74:                                           ; preds = %merge66
  %result77 = load i64, ptr %result, align 8, !dbg !147, !tbaa !5
  %concat78 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64), i64 %result77), !dbg !147
  store i64 %concat78, ptr %result, align 8, !dbg !147, !tbaa !5
  br label %merge76, !dbg !147

else75:                                           ; preds = %merge66
  br label %merge76, !dbg !147

merge76:                                          ; preds = %else75, %then74
  %ifval79 = phi i64 [ %concat78, %then74 ], [ 0, %else75 ], !dbg !147
  %digit80 = load i64, ptr %digit, align 8, !dbg !147, !tbaa !5
  %eq81 = icmp eq i64 %digit80, 6, !dbg !147
  %eq.i6482 = zext i1 %eq81 to i64, !dbg !147
  %cond83 = trunc i64 %eq.i6482 to i1, !dbg !147
  br i1 %cond83, label %then84, label %else85, !dbg !147

then84:                                           ; preds = %merge76
  %result87 = load i64, ptr %result, align 8, !dbg !148, !tbaa !5
  %concat88 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64), i64 %result87), !dbg !148
  store i64 %concat88, ptr %result, align 8, !dbg !148, !tbaa !5
  br label %merge86, !dbg !148

else85:                                           ; preds = %merge76
  br label %merge86, !dbg !148

merge86:                                          ; preds = %else85, %then84
  %ifval89 = phi i64 [ %concat88, %then84 ], [ 0, %else85 ], !dbg !148
  %digit90 = load i64, ptr %digit, align 8, !dbg !148, !tbaa !5
  %eq91 = icmp eq i64 %digit90, 7, !dbg !148
  %eq.i6492 = zext i1 %eq91 to i64, !dbg !148
  %cond93 = trunc i64 %eq.i6492 to i1, !dbg !148
  br i1 %cond93, label %then94, label %else95, !dbg !148

then94:                                           ; preds = %merge86
  %result97 = load i64, ptr %result, align 8, !dbg !149, !tbaa !5
  %concat98 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64), i64 %result97), !dbg !149
  store i64 %concat98, ptr %result, align 8, !dbg !149, !tbaa !5
  br label %merge96, !dbg !149

else95:                                           ; preds = %merge86
  br label %merge96, !dbg !149

merge96:                                          ; preds = %else95, %then94
  %ifval99 = phi i64 [ %concat98, %then94 ], [ 0, %else95 ], !dbg !149
  %digit100 = load i64, ptr %digit, align 8, !dbg !149, !tbaa !5
  %eq101 = icmp eq i64 %digit100, 8, !dbg !149
  %eq.i64102 = zext i1 %eq101 to i64, !dbg !149
  %cond103 = trunc i64 %eq.i64102 to i1, !dbg !149
  br i1 %cond103, label %then104, label %else105, !dbg !149

then104:                                          ; preds = %merge96
  %result107 = load i64, ptr %result, align 8, !dbg !150, !tbaa !5
  %concat108 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64), i64 %result107), !dbg !150
  store i64 %concat108, ptr %result, align 8, !dbg !150, !tbaa !5
  br label %merge106, !dbg !150

else105:                                          ; preds = %merge96
  br label %merge106, !dbg !150

merge106:                                         ; preds = %else105, %then104
  %ifval109 = phi i64 [ %concat108, %then104 ], [ 0, %else105 ], !dbg !150
  %digit110 = load i64, ptr %digit, align 8, !dbg !150, !tbaa !5
  %eq111 = icmp eq i64 %digit110, 9, !dbg !150
  %eq.i64112 = zext i1 %eq111 to i64, !dbg !150
  %cond113 = trunc i64 %eq.i64112 to i1, !dbg !150
  br i1 %cond113, label %then114, label %else115, !dbg !150

then114:                                          ; preds = %merge106
  %result117 = load i64, ptr %result, align 8, !dbg !139, !tbaa !5
  %concat118 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64), i64 %result117), !dbg !139
  store i64 %concat118, ptr %result, align 8, !dbg !139, !tbaa !5
  br label %merge116, !dbg !139

else115:                                          ; preds = %merge106
  br label %merge116, !dbg !139

merge116:                                         ; preds = %else115, %then114
  %ifval119 = phi i64 [ %concat118, %then114 ], [ 0, %else115 ], !dbg !139
  br label %merge20, !dbg !139

then124:                                          ; preds = %else19
  %result127 = load i64, ptr %result, align 8, !dbg !151, !tbaa !5
  %concat128 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64), i64 %result127), !dbg !151
  store i64 %concat128, ptr %result, align 8, !dbg !151, !tbaa !5
  br label %merge126, !dbg !151

else125:                                          ; preds = %else19
  br label %merge126, !dbg !151

merge126:                                         ; preds = %else125, %then124
  %ifval129 = phi i64 [ %concat128, %then124 ], [ 0, %else125 ], !dbg !151
  %digit130 = load i64, ptr %digit, align 8, !dbg !151, !tbaa !5
  %eq131 = icmp eq i64 %digit130, 11, !dbg !151
  %eq.i64132 = zext i1 %eq131 to i64, !dbg !151
  %cond133 = trunc i64 %eq.i64132 to i1, !dbg !151
  br i1 %cond133, label %then134, label %else135, !dbg !151

then134:                                          ; preds = %merge126
  %result137 = load i64, ptr %result, align 8, !dbg !152, !tbaa !5
  %concat138 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64), i64 %result137), !dbg !152
  store i64 %concat138, ptr %result, align 8, !dbg !152, !tbaa !5
  br label %merge136, !dbg !152

else135:                                          ; preds = %merge126
  br label %merge136, !dbg !152

merge136:                                         ; preds = %else135, %then134
  %ifval139 = phi i64 [ %concat138, %then134 ], [ 0, %else135 ], !dbg !152
  %digit140 = load i64, ptr %digit, align 8, !dbg !152, !tbaa !5
  %eq141 = icmp eq i64 %digit140, 12, !dbg !152
  %eq.i64142 = zext i1 %eq141 to i64, !dbg !152
  %cond143 = trunc i64 %eq.i64142 to i1, !dbg !152
  br i1 %cond143, label %then144, label %else145, !dbg !152

then144:                                          ; preds = %merge136
  %result147 = load i64, ptr %result, align 8, !dbg !153, !tbaa !5
  %concat148 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64), i64 %result147), !dbg !153
  store i64 %concat148, ptr %result, align 8, !dbg !153, !tbaa !5
  br label %merge146, !dbg !153

else145:                                          ; preds = %merge136
  br label %merge146, !dbg !153

merge146:                                         ; preds = %else145, %then144
  %ifval149 = phi i64 [ %concat148, %then144 ], [ 0, %else145 ], !dbg !153
  %digit150 = load i64, ptr %digit, align 8, !dbg !153, !tbaa !5
  %eq151 = icmp eq i64 %digit150, 13, !dbg !153
  %eq.i64152 = zext i1 %eq151 to i64, !dbg !153
  %cond153 = trunc i64 %eq.i64152 to i1, !dbg !153
  br i1 %cond153, label %then154, label %else155, !dbg !153

then154:                                          ; preds = %merge146
  %result157 = load i64, ptr %result, align 8, !dbg !154, !tbaa !5
  %concat158 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64), i64 %result157), !dbg !154
  store i64 %concat158, ptr %result, align 8, !dbg !154, !tbaa !5
  br label %merge156, !dbg !154

else155:                                          ; preds = %merge146
  br label %merge156, !dbg !154

merge156:                                         ; preds = %else155, %then154
  %ifval159 = phi i64 [ %concat158, %then154 ], [ 0, %else155 ], !dbg !154
  %digit160 = load i64, ptr %digit, align 8, !dbg !154, !tbaa !5
  %eq161 = icmp eq i64 %digit160, 14, !dbg !154
  %eq.i64162 = zext i1 %eq161 to i64, !dbg !154
  %cond163 = trunc i64 %eq.i64162 to i1, !dbg !154
  br i1 %cond163, label %then164, label %else165, !dbg !154

then164:                                          ; preds = %merge156
  %result167 = load i64, ptr %result, align 8, !dbg !155, !tbaa !5
  %concat168 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64), i64 %result167), !dbg !155
  store i64 %concat168, ptr %result, align 8, !dbg !155, !tbaa !5
  br label %merge166, !dbg !155

else165:                                          ; preds = %merge156
  br label %merge166, !dbg !155

merge166:                                         ; preds = %else165, %then164
  %ifval169 = phi i64 [ %concat168, %then164 ], [ 0, %else165 ], !dbg !155
  %digit170 = load i64, ptr %digit, align 8, !dbg !155, !tbaa !5
  %eq171 = icmp eq i64 %digit170, 15, !dbg !155
  %eq.i64172 = zext i1 %eq171 to i64, !dbg !155
  %cond173 = trunc i64 %eq.i64172 to i1, !dbg !155
  br i1 %cond173, label %then174, label %else175, !dbg !155

then174:                                          ; preds = %merge166
  %result177 = load i64, ptr %result, align 8, !dbg !140, !tbaa !5
  %concat178 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64), i64 %result177), !dbg !140
  store i64 %concat178, ptr %result, align 8, !dbg !140, !tbaa !5
  br label %merge176, !dbg !140

else175:                                          ; preds = %merge166
  br label %merge176, !dbg !140

merge176:                                         ; preds = %else175, %then174
  %ifval179 = phi i64 [ %concat178, %then174 ], [ 0, %else175 ], !dbg !140
  br label %merge20, !dbg !140
}

declare i64 @__vela_string_concat(i64, i64)

define internal i64 @_embed_format_size(i64 %0) !dbg !156 {
entry:
  %bytes = alloca i64, align 8, !dbg !138
  store i64 %0, ptr %bytes, align 8, !dbg !138
  %bytes1 = load i64, ptr %bytes, align 8, !dbg !138, !tbaa !5
  %ge = icmp sge i64 %bytes1, 1048576, !dbg !138
  %ge.i64 = zext i1 %ge to i64, !dbg !138
  %cond = trunc i64 %ge.i64 to i1, !dbg !138
  br i1 %cond, label %then, label %else, !dbg !138

then:                                             ; preds = %entry
  %bytes2 = load i64, ptr %bytes, align 8, !dbg !138, !tbaa !5
  %bytes3 = load i64, ptr %bytes, align 8, !dbg !138, !tbaa !5
  %div = sdiv i64 %bytes3, 1048576, !dbg !138
  %mul = mul i64 %div, 1048576, !dbg !138
  %sub = sub i64 %bytes2, %mul, !dbg !138
  %eq = icmp eq i64 %sub, 0, !dbg !138
  %eq.i64 = zext i1 %eq to i64, !dbg !138
  %cond4 = trunc i64 %eq.i64 to i1, !dbg !138
  br i1 %cond4, label %then5, label %else6, !dbg !138

else:                                             ; preds = %entry
  br label %merge, !dbg !160

merge:                                            ; preds = %else, %merge7
  %ifval = phi i64 [ 0, %merge7 ], [ 0, %else ], !dbg !160
  %bytes11 = load i64, ptr %bytes, align 8, !dbg !160, !tbaa !5
  %ge12 = icmp sge i64 %bytes11, 1024, !dbg !160
  %ge.i6413 = zext i1 %ge12 to i64, !dbg !160
  %cond14 = trunc i64 %ge.i6413 to i1, !dbg !160
  br i1 %cond14, label %then15, label %else16, !dbg !160

then5:                                            ; preds = %then
  %mb = alloca i64, align 8, !dbg !161
  %bytes8 = load i64, ptr %bytes, align 8, !dbg !161, !tbaa !5
  %div9 = sdiv i64 %bytes8, 1048576, !dbg !161
  store i64 %div9, ptr %mb, align 8, !dbg !161, !tbaa !5
    #dbg_declare(ptr %mb, !158, !DIExpression(), !162)
  %mb10 = load i64, ptr %mb, align 8, !dbg !160, !tbaa !5
  %istr = call i64 @__vela_i64_to_string(i64 %mb10), !dbg !160
  %concat = call i64 @__vela_string_concat(i64 %istr, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !160
  ret i64 %concat, !dbg !160

else6:                                            ; preds = %then
  br label %merge7, !dbg !160

merge7:                                           ; preds = %else6
  br label %merge, !dbg !160

then15:                                           ; preds = %merge
  %bytes18 = load i64, ptr %bytes, align 8, !dbg !160, !tbaa !5
  %bytes19 = load i64, ptr %bytes, align 8, !dbg !160, !tbaa !5
  %div20 = sdiv i64 %bytes19, 1024, !dbg !160
  %mul21 = mul i64 %div20, 1024, !dbg !160
  %sub22 = sub i64 %bytes18, %mul21, !dbg !160
  %eq23 = icmp eq i64 %sub22, 0, !dbg !160
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !160
  %cond25 = trunc i64 %eq.i6424 to i1, !dbg !160
  br i1 %cond25, label %then26, label %else27, !dbg !160

else16:                                           ; preds = %merge
  br label %merge17, !dbg !163

merge17:                                          ; preds = %else16, %merge28
  %ifval34 = phi i64 [ 0, %merge28 ], [ 0, %else16 ], !dbg !163
  %bytes35 = load i64, ptr %bytes, align 8, !dbg !164, !tbaa !5
  %istr36 = call i64 @__vela_i64_to_string(i64 %bytes35), !dbg !164
  ret i64 %istr36, !dbg !164

then26:                                           ; preds = %then15
  %kb = alloca i64, align 8, !dbg !165
  %bytes29 = load i64, ptr %bytes, align 8, !dbg !165, !tbaa !5
  %div30 = sdiv i64 %bytes29, 1024, !dbg !165
  store i64 %div30, ptr %kb, align 8, !dbg !165, !tbaa !5
    #dbg_declare(ptr %kb, !159, !DIExpression(), !166)
  %kb31 = load i64, ptr %kb, align 8, !dbg !163, !tbaa !5
  %istr32 = call i64 @__vela_i64_to_string(i64 %kb31), !dbg !163
  %concat33 = call i64 @__vela_string_concat(i64 %istr32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !163
  ret i64 %concat33, !dbg !163

else27:                                           ; preds = %then15
  br label %merge28, !dbg !163

merge28:                                          ; preds = %else27
  br label %merge17, !dbg !163
}

declare i64 @__vela_i64_to_string(i64)

define internal i64 @_embed_region_perms(i64 %0) !dbg !167 {
entry:
  %name = alloca i64, align 8, !dbg !164
  store i64 %0, ptr %name, align 8, !dbg !164
  %name1 = load i64, ptr %name, align 8, !dbg !164, !tbaa !5
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !164
  %cond = trunc i64 %streq to i1, !dbg !164
  br i1 %cond, label %then, label %else, !dbg !164

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64), !dbg !168

else:                                             ; preds = %entry
  br label %merge, !dbg !168

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !168, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !168
  %cond4 = trunc i64 %streq3 to i1, !dbg !168
  br i1 %cond4, label %then5, label %else6, !dbg !168

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64), !dbg !169

else6:                                            ; preds = %merge
  br label %merge7, !dbg !169

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !169, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !169
  %cond10 = trunc i64 %streq9 to i1, !dbg !169
  br i1 %cond10, label %then11, label %else12, !dbg !169

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64), !dbg !170

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !170

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !170, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !170
  %cond16 = trunc i64 %streq15 to i1, !dbg !170
  br i1 %cond16, label %then17, label %else18, !dbg !170

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64), !dbg !171

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !171

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !171, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64)), !dbg !171
  %cond22 = trunc i64 %streq21 to i1, !dbg !171
  br i1 %cond22, label %then23, label %else24, !dbg !171

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64), !dbg !172

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !172

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !172, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64)), !dbg !172
  %cond28 = trunc i64 %streq27 to i1, !dbg !172
  br i1 %cond28, label %then29, label %else30, !dbg !172

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64), !dbg !173

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !173

merge31:                                          ; preds = %else30
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64), !dbg !174
}

define i64 @embed_memory_region(i64 %0, i64 %1, i64 %2) !dbg !175 {
entry:
  %name = alloca i64, align 8, !dbg !174
  store i64 %0, ptr %name, align 8, !dbg !174
  %base = alloca i64, align 8, !dbg !174
  store i64 %1, ptr %base, align 8, !dbg !174
  %size = alloca i64, align 8, !dbg !174
  store i64 %2, ptr %size, align 8, !dbg !174
  %perms = alloca i64, align 8, !dbg !180
  %name1 = load i64, ptr %name, align 8, !dbg !180, !tbaa !5
  %call = call i64 @_embed_region_perms(i64 %name1), !dbg !180
  store i64 %call, ptr %perms, align 8, !dbg !180, !tbaa !5
    #dbg_declare(ptr %perms, !177, !DIExpression(), !181)
  %hex_base = alloca i64, align 8, !dbg !182
  %base2 = load i64, ptr %base, align 8, !dbg !182, !tbaa !5
  %call3 = call i64 @_embed_format_hex(i64 %base2), !dbg !182
  store i64 %call3, ptr %hex_base, align 8, !dbg !182, !tbaa !5
    #dbg_declare(ptr %hex_base, !178, !DIExpression(), !183)
  %fmt_size = alloca i64, align 8, !dbg !184
  %size4 = load i64, ptr %size, align 8, !dbg !184, !tbaa !5
  %call5 = call i64 @_embed_format_size(i64 %size4), !dbg !184
  store i64 %call5, ptr %fmt_size, align 8, !dbg !184, !tbaa !5
    #dbg_declare(ptr %fmt_size, !179, !DIExpression(), !185)
  %name6 = load i64, ptr %name, align 8, !dbg !186, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %name6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64)), !dbg !186
  %perms7 = load i64, ptr %perms, align 8, !dbg !186, !tbaa !5
  %concat8 = call i64 @__vela_string_concat(i64 %concat, i64 %perms7), !dbg !186
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64)), !dbg !186
  %hex_base10 = load i64, ptr %hex_base, align 8, !dbg !186, !tbaa !5
  %concat11 = call i64 @__vela_string_concat(i64 %concat9, i64 %hex_base10), !dbg !186
  %concat12 = call i64 @__vela_string_concat(i64 %concat11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64)), !dbg !186
  %fmt_size13 = load i64, ptr %fmt_size, align 8, !dbg !186, !tbaa !5
  %concat14 = call i64 @__vela_string_concat(i64 %concat12, i64 %fmt_size13), !dbg !186
  ret i64 %concat14, !dbg !186
}

define i64 @embed_section_flags(i64 %0) !dbg !187 {
entry:
  %name = alloca i64, align 8, !dbg !186
  store i64 %0, ptr %name, align 8, !dbg !186
  %name1 = load i64, ptr %name, align 8, !dbg !186, !tbaa !5
  %streq = call i64 @str_eq(i64 %name1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64)), !dbg !186
  %cond = trunc i64 %streq to i1, !dbg !186
  br i1 %cond, label %then, label %else, !dbg !186

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64), !dbg !188

else:                                             ; preds = %entry
  br label %merge, !dbg !188

merge:                                            ; preds = %else
  %name2 = load i64, ptr %name, align 8, !dbg !188, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %name2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64)), !dbg !188
  %cond4 = trunc i64 %streq3 to i1, !dbg !188
  br i1 %cond4, label %then5, label %else6, !dbg !188

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64), !dbg !189

else6:                                            ; preds = %merge
  br label %merge7, !dbg !189

merge7:                                           ; preds = %else6
  %name8 = load i64, ptr %name, align 8, !dbg !189, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %name8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64)), !dbg !189
  %cond10 = trunc i64 %streq9 to i1, !dbg !189
  br i1 %cond10, label %then11, label %else12, !dbg !189

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64), !dbg !190

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !190

merge13:                                          ; preds = %else12
  %name14 = load i64, ptr %name, align 8, !dbg !190, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %name14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.155, i32 0, i32 1) to i64)), !dbg !190
  %cond16 = trunc i64 %streq15 to i1, !dbg !190
  br i1 %cond16, label %then17, label %else18, !dbg !190

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.156, i32 0, i32 1) to i64), !dbg !191

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !191

merge19:                                          ; preds = %else18
  %name20 = load i64, ptr %name, align 8, !dbg !191, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %name20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.157, i32 0, i32 1) to i64)), !dbg !191
  %cond22 = trunc i64 %streq21 to i1, !dbg !191
  br i1 %cond22, label %then23, label %else24, !dbg !191

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.158, i32 0, i32 1) to i64), !dbg !192

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !192

merge25:                                          ; preds = %else24
  %name26 = load i64, ptr %name, align 8, !dbg !192, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %name26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.159, i32 0, i32 1) to i64)), !dbg !192
  %cond28 = trunc i64 %streq27 to i1, !dbg !192
  br i1 %cond28, label %then29, label %else30, !dbg !192

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.160, i32 0, i32 1) to i64), !dbg !193

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !193

merge31:                                          ; preds = %else30
  %name32 = load i64, ptr %name, align 8, !dbg !193, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.161, i32 0, i32 1) to i64)), !dbg !193
  %cond34 = trunc i64 %streq33 to i1, !dbg !193
  br i1 %cond34, label %then35, label %else36, !dbg !193

then35:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.162, i32 0, i32 1) to i64), !dbg !194

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !194

merge37:                                          ; preds = %else36
  %name38 = load i64, ptr %name, align 8, !dbg !194, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %name38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.163, i32 0, i32 1) to i64)), !dbg !194
  %cond40 = trunc i64 %streq39 to i1, !dbg !194
  br i1 %cond40, label %then41, label %else42, !dbg !194

then41:                                           ; preds = %merge37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.164, i32 0, i32 1) to i64), !dbg !195

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !195

merge43:                                          ; preds = %else42
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.165, i32 0, i32 1) to i64), !dbg !196
}

define i64 @embed_interrupt_vector(i64 %0, i64 %1) !dbg !197 {
entry:
  %index = alloca i64, align 8, !dbg !196
  store i64 %0, ptr %index, align 8, !dbg !196
  %handler = alloca i64, align 8, !dbg !196
  store i64 %1, ptr %handler, align 8, !dbg !196
  %handler1 = load i64, ptr %handler, align 8, !dbg !198, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.166, i32 0, i32 1) to i64), i64 %handler1), !dbg !198
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.167, i32 0, i32 1) to i64)), !dbg !198
  %index3 = load i64, ptr %index, align 8, !dbg !198, !tbaa !5
  %istr = call i64 @__vela_i64_to_string(i64 %index3), !dbg !198
  %concat4 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr), !dbg !198
  ret i64 %concat4, !dbg !198
}

define i64 @embed_startup_code(i64 %0) !dbg !199 {
entry:
  %arch = alloca i64, align 8, !dbg !198
  store i64 %0, ptr %arch, align 8, !dbg !198
  %arch1 = load i64, ptr %arch, align 8, !dbg !198, !tbaa !5
  %streq = call i64 @str_eq(i64 %arch1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.168, i32 0, i32 1) to i64)), !dbg !198
  %cond = trunc i64 %streq to i1, !dbg !198
  br i1 %cond, label %then, label %else, !dbg !198

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [79 x i8] }>, ptr @.vstr.169, i32 0, i32 1) to i64), !dbg !200

else:                                             ; preds = %entry
  br label %merge, !dbg !200

merge:                                            ; preds = %else
  %arch2 = load i64, ptr %arch, align 8, !dbg !200, !tbaa !5
  %streq3 = call i64 @str_eq(i64 %arch2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.170, i32 0, i32 1) to i64)), !dbg !200
  %cond4 = trunc i64 %streq3 to i1, !dbg !200
  br i1 %cond4, label %then5, label %else6, !dbg !200

then5:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [64 x i8] }>, ptr @.vstr.171, i32 0, i32 1) to i64), !dbg !201

else6:                                            ; preds = %merge
  br label %merge7, !dbg !201

merge7:                                           ; preds = %else6
  %arch8 = load i64, ptr %arch, align 8, !dbg !201, !tbaa !5
  %streq9 = call i64 @str_eq(i64 %arch8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.172, i32 0, i32 1) to i64)), !dbg !201
  %cond10 = trunc i64 %streq9 to i1, !dbg !201
  br i1 %cond10, label %then11, label %else12, !dbg !201

then11:                                           ; preds = %merge7
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [90 x i8] }>, ptr @.vstr.173, i32 0, i32 1) to i64), !dbg !202

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !202

merge13:                                          ; preds = %else12
  %arch14 = load i64, ptr %arch, align 8, !dbg !202, !tbaa !5
  %streq15 = call i64 @str_eq(i64 %arch14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.174, i32 0, i32 1) to i64)), !dbg !202
  %cond16 = trunc i64 %streq15 to i1, !dbg !202
  br i1 %cond16, label %then17, label %else18, !dbg !202

then17:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.175, i32 0, i32 1) to i64), !dbg !203

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !203

merge19:                                          ; preds = %else18
  %arch20 = load i64, ptr %arch, align 8, !dbg !203, !tbaa !5
  %streq21 = call i64 @str_eq(i64 %arch20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.176, i32 0, i32 1) to i64)), !dbg !203
  %cond22 = trunc i64 %streq21 to i1, !dbg !203
  br i1 %cond22, label %then23, label %else24, !dbg !203

then23:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [77 x i8] }>, ptr @.vstr.177, i32 0, i32 1) to i64), !dbg !204

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !204

merge25:                                          ; preds = %else24
  %arch26 = load i64, ptr %arch, align 8, !dbg !204, !tbaa !5
  %streq27 = call i64 @str_eq(i64 %arch26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.178, i32 0, i32 1) to i64)), !dbg !204
  %cond28 = trunc i64 %streq27 to i1, !dbg !204
  br i1 %cond28, label %then29, label %else30, !dbg !204

then29:                                           ; preds = %merge25
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.179, i32 0, i32 1) to i64), !dbg !205

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !205

merge31:                                          ; preds = %else30
  %arch32 = load i64, ptr %arch, align 8, !dbg !205, !tbaa !5
  %streq33 = call i64 @str_eq(i64 %arch32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.180, i32 0, i32 1) to i64)), !dbg !205
  %cond34 = trunc i64 %streq33 to i1, !dbg !205
  br i1 %cond34, label %then35, label %else36, !dbg !205

then35:                                           ; preds = %merge31
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.181, i32 0, i32 1) to i64), !dbg !206

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !206

merge37:                                          ; preds = %else36
  %arch38 = load i64, ptr %arch, align 8, !dbg !206, !tbaa !5
  %streq39 = call i64 @str_eq(i64 %arch38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.182, i32 0, i32 1) to i64)), !dbg !206
  %cond40 = trunc i64 %streq39 to i1, !dbg !206
  br i1 %cond40, label %then41, label %else42, !dbg !206

then41:                                           ; preds = %merge37
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.183, i32 0, i32 1) to i64), !dbg !207

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !207

merge43:                                          ; preds = %else42
  %arch44 = load i64, ptr %arch, align 8, !dbg !207, !tbaa !5
  %streq45 = call i64 @str_eq(i64 %arch44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.184, i32 0, i32 1) to i64)), !dbg !207
  %cond46 = trunc i64 %streq45 to i1, !dbg !207
  br i1 %cond46, label %then47, label %else48, !dbg !207

then47:                                           ; preds = %merge43
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.185, i32 0, i32 1) to i64), !dbg !208

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !208

merge49:                                          ; preds = %else48
  %arch50 = load i64, ptr %arch, align 8, !dbg !208, !tbaa !5
  %streq51 = call i64 @str_eq(i64 %arch50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.186, i32 0, i32 1) to i64)), !dbg !208
  %cond52 = trunc i64 %streq51 to i1, !dbg !208
  br i1 %cond52, label %then53, label %else54, !dbg !208

then53:                                           ; preds = %merge49
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.187, i32 0, i32 1) to i64), !dbg !209

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !209

merge55:                                          ; preds = %else54
  %arch56 = load i64, ptr %arch, align 8, !dbg !209, !tbaa !5
  %streq57 = call i64 @str_eq(i64 %arch56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.188, i32 0, i32 1) to i64)), !dbg !209
  %cond58 = trunc i64 %streq57 to i1, !dbg !209
  br i1 %cond58, label %then59, label %else60, !dbg !209

then59:                                           ; preds = %merge55
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.189, i32 0, i32 1) to i64), !dbg !210

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !210

merge61:                                          ; preds = %else60
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.190, i32 0, i32 1) to i64), !dbg !211
}

define i64 @embed_linker_script_name(i64 %0, i64 %1) !dbg !212 {
entry:
  %arch = alloca i64, align 8, !dbg !211
  store i64 %0, ptr %arch, align 8, !dbg !211
  %os = alloca i64, align 8, !dbg !211
  store i64 %1, ptr %os, align 8, !dbg !211
  %os1 = load i64, ptr %os, align 8, !dbg !211, !tbaa !5
  %streq = call i64 @str_eq(i64 %os1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.191, i32 0, i32 1) to i64)), !dbg !211
  %cond = trunc i64 %streq to i1, !dbg !211
  br i1 %cond, label %then, label %else, !dbg !211

then:                                             ; preds = %entry
  %arch2 = load i64, ptr %arch, align 8, !dbg !213, !tbaa !5
  %concat = call i64 @__vela_string_concat(i64 %arch2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.192, i32 0, i32 1) to i64)), !dbg !213
  ret i64 %concat, !dbg !213

else:                                             ; preds = %entry
  br label %merge, !dbg !213

merge:                                            ; preds = %else
  %os3 = load i64, ptr %os, align 8, !dbg !213, !tbaa !5
  %streq4 = call i64 @str_eq(i64 %os3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.193, i32 0, i32 1) to i64)), !dbg !213
  %cond5 = trunc i64 %streq4 to i1, !dbg !213
  br i1 %cond5, label %then6, label %else7, !dbg !213

then6:                                            ; preds = %merge
  %arch9 = load i64, ptr %arch, align 8, !dbg !214, !tbaa !5
  %concat10 = call i64 @__vela_string_concat(i64 %arch9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.194, i32 0, i32 1) to i64)), !dbg !214
  ret i64 %concat10, !dbg !214

else7:                                            ; preds = %merge
  br label %merge8, !dbg !214

merge8:                                           ; preds = %else7
  %arch11 = load i64, ptr %arch, align 8, !dbg !215, !tbaa !5
  %concat12 = call i64 @__vela_string_concat(i64 %arch11, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.195, i32 0, i32 1) to i64)), !dbg !215
  %os13 = load i64, ptr %os, align 8, !dbg !215, !tbaa !5
  %concat14 = call i64 @__vela_string_concat(i64 %concat12, i64 %os13), !dbg !215
  %concat15 = call i64 @__vela_string_concat(i64 %concat14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.196, i32 0, i32 1) to i64)), !dbg !215
  ret i64 %concat15, !dbg !215
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/stdlib/embedded.vl", directory: ".")
!2 = distinct !DISubprogram(name: "embed_target_word_size", linkageName: "embed_target_word_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !{!6, !6, i64 0}
!6 = !{!"vela_i64", !7, i64 0}
!7 = !{!"omnipotent_char", !8, i64 0}
!8 = !{!"Vela TBAA"}
!9 = !DILocation(line: 16, column: 24, scope: !2)
!10 = !DILocation(line: 17, column: 27, scope: !2)
!11 = !DILocation(line: 18, column: 30, scope: !2)
!12 = !DILocation(line: 19, column: 29, scope: !2)
!13 = !DILocation(line: 20, column: 30, scope: !2)
!14 = !DILocation(line: 21, column: 30, scope: !2)
!15 = !DILocation(line: 22, column: 24, scope: !2)
!16 = !DILocation(line: 23, column: 28, scope: !2)
!17 = !DILocation(line: 24, column: 27, scope: !2)
!18 = !DILocation(line: 25, column: 28, scope: !2)
!19 = !DILocation(line: 26, column: 27, scope: !2)
!20 = !DILocation(line: 27, column: 28, scope: !2)
!21 = !DILocation(line: 28, column: 5, scope: !2)
!22 = distinct !DISubprogram(name: "embed_target_endian", linkageName: "embed_target_endian", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!23 = !DILocation(line: 33, column: 24, scope: !22)
!24 = !DILocation(line: 34, column: 27, scope: !22)
!25 = !DILocation(line: 35, column: 30, scope: !22)
!26 = !DILocation(line: 36, column: 29, scope: !22)
!27 = !DILocation(line: 37, column: 30, scope: !22)
!28 = !DILocation(line: 38, column: 30, scope: !22)
!29 = !DILocation(line: 39, column: 24, scope: !22)
!30 = !DILocation(line: 40, column: 28, scope: !22)
!31 = !DILocation(line: 41, column: 27, scope: !22)
!32 = !DILocation(line: 42, column: 28, scope: !22)
!33 = !DILocation(line: 43, column: 28, scope: !22)
!34 = !DILocation(line: 44, column: 27, scope: !22)
!35 = !DILocation(line: 45, column: 25, scope: !22)
!36 = !DILocation(line: 46, column: 25, scope: !22)
!37 = !DILocation(line: 47, column: 26, scope: !22)
!38 = !DILocation(line: 48, column: 5, scope: !22)
!39 = distinct !DISubprogram(name: "embed_has_mmu", linkageName: "embed_has_mmu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!40 = !DILocation(line: 53, column: 28, scope: !39)
!41 = !DILocation(line: 54, column: 27, scope: !39)
!42 = !DILocation(line: 55, column: 28, scope: !39)
!43 = !DILocation(line: 56, column: 25, scope: !39)
!44 = !DILocation(line: 57, column: 26, scope: !39)
!45 = !DILocation(line: 58, column: 5, scope: !39)
!46 = distinct !DISubprogram(name: "embed_has_fpu", linkageName: "embed_has_fpu", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!47 = !DILocation(line: 63, column: 30, scope: !46)
!48 = !DILocation(line: 64, column: 28, scope: !46)
!49 = !DILocation(line: 65, column: 27, scope: !46)
!50 = !DILocation(line: 66, column: 28, scope: !46)
!51 = !DILocation(line: 67, column: 5, scope: !46)
!52 = distinct !DISubprogram(name: "embed_stack_align", linkageName: "embed_stack_align", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!53 = !DILocation(line: 72, column: 24, scope: !52)
!54 = !DILocation(line: 73, column: 27, scope: !52)
!55 = !DILocation(line: 74, column: 30, scope: !52)
!56 = !DILocation(line: 75, column: 29, scope: !52)
!57 = !DILocation(line: 76, column: 30, scope: !52)
!58 = !DILocation(line: 77, column: 30, scope: !52)
!59 = !DILocation(line: 78, column: 24, scope: !52)
!60 = !DILocation(line: 79, column: 28, scope: !52)
!61 = !DILocation(line: 80, column: 27, scope: !52)
!62 = !DILocation(line: 81, column: 28, scope: !52)
!63 = !DILocation(line: 82, column: 27, scope: !52)
!64 = !DILocation(line: 83, column: 28, scope: !52)
!65 = !DILocation(line: 84, column: 5, scope: !52)
!66 = distinct !DISubprogram(name: "embed_max_irq_priority", linkageName: "embed_max_irq_priority", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!67 = !DILocation(line: 89, column: 24, scope: !66)
!68 = !DILocation(line: 90, column: 27, scope: !66)
!69 = !DILocation(line: 91, column: 30, scope: !66)
!70 = !DILocation(line: 92, column: 30, scope: !66)
!71 = !DILocation(line: 93, column: 29, scope: !66)
!72 = !DILocation(line: 94, column: 30, scope: !66)
!73 = !DILocation(line: 95, column: 24, scope: !66)
!74 = !DILocation(line: 96, column: 28, scope: !66)
!75 = !DILocation(line: 97, column: 27, scope: !66)
!76 = !DILocation(line: 98, column: 28, scope: !66)
!77 = !DILocation(line: 99, column: 28, scope: !66)
!78 = !DILocation(line: 100, column: 27, scope: !66)
!79 = !DILocation(line: 101, column: 5, scope: !66)
!80 = distinct !DISubprogram(name: "embed_register_width", linkageName: "embed_register_width", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!81 = !DILocation(line: 106, column: 24, scope: !80)
!82 = !DILocation(line: 107, column: 27, scope: !80)
!83 = !DILocation(line: 108, column: 30, scope: !80)
!84 = !DILocation(line: 109, column: 29, scope: !80)
!85 = !DILocation(line: 110, column: 30, scope: !80)
!86 = !DILocation(line: 111, column: 30, scope: !80)
!87 = !DILocation(line: 112, column: 24, scope: !80)
!88 = !DILocation(line: 113, column: 28, scope: !80)
!89 = !DILocation(line: 114, column: 27, scope: !80)
!90 = !DILocation(line: 115, column: 28, scope: !80)
!91 = !DILocation(line: 116, column: 27, scope: !80)
!92 = !DILocation(line: 117, column: 28, scope: !80)
!93 = !DILocation(line: 118, column: 5, scope: !80)
!94 = distinct !DISubprogram(name: "embed_flash_page_size", linkageName: "embed_flash_page_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!95 = !DILocation(line: 123, column: 24, scope: !94)
!96 = !DILocation(line: 124, column: 27, scope: !94)
!97 = !DILocation(line: 125, column: 30, scope: !94)
!98 = !DILocation(line: 126, column: 30, scope: !94)
!99 = !DILocation(line: 127, column: 29, scope: !94)
!100 = !DILocation(line: 128, column: 30, scope: !94)
!101 = !DILocation(line: 129, column: 24, scope: !94)
!102 = !DILocation(line: 130, column: 28, scope: !94)
!103 = !DILocation(line: 131, column: 27, scope: !94)
!104 = !DILocation(line: 132, column: 28, scope: !94)
!105 = !DILocation(line: 133, column: 27, scope: !94)
!106 = !DILocation(line: 134, column: 28, scope: !94)
!107 = !DILocation(line: 135, column: 5, scope: !94)
!108 = distinct !DISubprogram(name: "embed_ram_size_class", linkageName: "embed_ram_size_class", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 145, column: 23, scope: !108)
!110 = !DILocation(line: 146, column: 24, scope: !108)
!111 = !DILocation(line: 147, column: 26, scope: !108)
!112 = !DILocation(line: 148, column: 5, scope: !108)
!113 = distinct !DISubprogram(name: "embed_is_rtos_target", linkageName: "embed_is_rtos_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!114 = !DILocation(line: 153, column: 27, scope: !113)
!115 = !DILocation(line: 154, column: 25, scope: !113)
!116 = !DILocation(line: 155, column: 24, scope: !113)
!117 = !DILocation(line: 156, column: 23, scope: !113)
!118 = !DILocation(line: 157, column: 26, scope: !113)
!119 = !DILocation(line: 158, column: 26, scope: !113)
!120 = !DILocation(line: 159, column: 23, scope: !113)
!121 = !DILocation(line: 160, column: 24, scope: !113)
!122 = !DILocation(line: 161, column: 5, scope: !113)
!123 = distinct !DISubprogram(name: "_embed_format_hex", linkageName: "_embed_format_hex", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !124)
!124 = !{!125, !127, !128}
!125 = !DILocalVariable(name: "result", scope: !123, file: !1, line: 173, type: !126)
!126 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!127 = !DILocalVariable(name: "n", scope: !123, file: !1, line: 174, type: !126)
!128 = !DILocalVariable(name: "digit", scope: !123, file: !1, line: 177, type: !126)
!129 = !DILocation(line: 172, column: 19, scope: !123)
!130 = !DILocation(line: 173, column: 5, scope: !123)
!131 = !DILocation(line: 173, scope: !123)
!132 = !DILocation(line: 174, column: 5, scope: !123)
!133 = !DILocation(line: 174, scope: !123)
!134 = !DILocation(line: 175, column: 18, scope: !123)
!135 = !DILocation(line: 176, column: 5, scope: !123)
!136 = !DILocation(line: 177, column: 9, scope: !123)
!137 = !DILocation(line: 177, scope: !123)
!138 = !DILocation(line: 199, column: 5, scope: !123)
!139 = !DILocation(line: 188, column: 36, scope: !123)
!140 = !DILocation(line: 195, column: 37, scope: !123)
!141 = !DILocation(line: 197, column: 11, scope: !123)
!142 = !DILocation(line: 179, column: 36, scope: !123)
!143 = !DILocation(line: 180, column: 36, scope: !123)
!144 = !DILocation(line: 181, column: 36, scope: !123)
!145 = !DILocation(line: 182, column: 36, scope: !123)
!146 = !DILocation(line: 183, column: 36, scope: !123)
!147 = !DILocation(line: 184, column: 36, scope: !123)
!148 = !DILocation(line: 185, column: 36, scope: !123)
!149 = !DILocation(line: 186, column: 36, scope: !123)
!150 = !DILocation(line: 187, column: 36, scope: !123)
!151 = !DILocation(line: 190, column: 37, scope: !123)
!152 = !DILocation(line: 191, column: 37, scope: !123)
!153 = !DILocation(line: 192, column: 37, scope: !123)
!154 = !DILocation(line: 193, column: 37, scope: !123)
!155 = !DILocation(line: 194, column: 37, scope: !123)
!156 = distinct !DISubprogram(name: "_embed_format_size", linkageName: "_embed_format_size", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !157)
!157 = !{!158, !159}
!158 = !DILocalVariable(name: "mb", scope: !156, file: !1, line: 205, type: !126)
!159 = !DILocalVariable(name: "kb", scope: !156, file: !1, line: 211, type: !126)
!160 = !DILocation(line: 206, column: 13, scope: !156)
!161 = !DILocation(line: 205, column: 13, scope: !156)
!162 = !DILocation(line: 205, scope: !156)
!163 = !DILocation(line: 212, column: 13, scope: !156)
!164 = !DILocation(line: 215, column: 5, scope: !156)
!165 = !DILocation(line: 211, column: 13, scope: !156)
!166 = !DILocation(line: 211, scope: !156)
!167 = distinct !DISubprogram(name: "_embed_region_perms", linkageName: "_embed_region_perms", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!168 = !DILocation(line: 219, column: 26, scope: !167)
!169 = !DILocation(line: 220, column: 24, scope: !167)
!170 = !DILocation(line: 221, column: 24, scope: !167)
!171 = !DILocation(line: 222, column: 25, scope: !167)
!172 = !DILocation(line: 223, column: 24, scope: !167)
!173 = !DILocation(line: 224, column: 27, scope: !167)
!174 = !DILocation(line: 225, column: 5, scope: !167)
!175 = distinct !DISubprogram(name: "embed_memory_region", linkageName: "embed_memory_region", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177, !178, !179}
!177 = !DILocalVariable(name: "perms", scope: !175, file: !1, line: 229, type: !126)
!178 = !DILocalVariable(name: "hex_base", scope: !175, file: !1, line: 230, type: !126)
!179 = !DILocalVariable(name: "fmt_size", scope: !175, file: !1, line: 231, type: !126)
!180 = !DILocation(line: 229, column: 5, scope: !175)
!181 = !DILocation(line: 229, scope: !175)
!182 = !DILocation(line: 230, column: 5, scope: !175)
!183 = !DILocation(line: 230, scope: !175)
!184 = !DILocation(line: 231, column: 5, scope: !175)
!185 = !DILocation(line: 231, scope: !175)
!186 = !DILocation(line: 232, column: 5, scope: !175)
!187 = distinct !DISubprogram(name: "embed_section_flags", linkageName: "embed_section_flags", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!188 = !DILocation(line: 237, column: 26, scope: !187)
!189 = !DILocation(line: 238, column: 28, scope: !187)
!190 = !DILocation(line: 239, column: 26, scope: !187)
!191 = !DILocation(line: 240, column: 25, scope: !187)
!192 = !DILocation(line: 241, column: 27, scope: !187)
!193 = !DILocation(line: 242, column: 26, scope: !187)
!194 = !DILocation(line: 243, column: 32, scope: !187)
!195 = !DILocation(line: 244, column: 26, scope: !187)
!196 = !DILocation(line: 245, column: 5, scope: !187)
!197 = distinct !DISubprogram(name: "embed_interrupt_vector", linkageName: "embed_interrupt_vector", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!198 = !DILocation(line: 254, column: 5, scope: !197)
!199 = distinct !DISubprogram(name: "embed_startup_code", linkageName: "embed_startup_code", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!200 = !DILocation(line: 260, column: 9, scope: !199)
!201 = !DILocation(line: 263, column: 9, scope: !199)
!202 = !DILocation(line: 266, column: 9, scope: !199)
!203 = !DILocation(line: 269, column: 9, scope: !199)
!204 = !DILocation(line: 272, column: 9, scope: !199)
!205 = !DILocation(line: 275, column: 9, scope: !199)
!206 = !DILocation(line: 278, column: 9, scope: !199)
!207 = !DILocation(line: 281, column: 9, scope: !199)
!208 = !DILocation(line: 284, column: 9, scope: !199)
!209 = !DILocation(line: 287, column: 9, scope: !199)
!210 = !DILocation(line: 290, column: 9, scope: !199)
!211 = !DILocation(line: 292, column: 5, scope: !199)
!212 = distinct !DISubprogram(name: "embed_linker_script_name", linkageName: "embed_linker_script_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!213 = !DILocation(line: 302, column: 9, scope: !212)
!214 = !DILocation(line: 305, column: 9, scope: !212)
!215 = !DILocation(line: 307, column: 5, scope: !212)

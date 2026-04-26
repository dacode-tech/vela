; ModuleID = 'bootstrap/stage2/src/main.vl'
source_filename = "bootstrap/stage2/src/main.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%HirDecl = type { i8, i64 }

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"llvm-ir\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--version\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--help\00" }>
@.vstr.14 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-h\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-o\00" }>
@.vstr.16 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela: error: -o requires an argument\00" }>
@.vstr.17 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--target\00" }>
@.vstr.18 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --target requires an argument\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--link\00" }>
@.vstr.20 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela: error: --link requires an argument\00" }>
@.vstr.21 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"--linker-script\00" }>
@.vstr.22 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"vela: error: --linker-script requires an argument\00" }>
@.vstr.23 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--emit\00" }>
@.vstr.24 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela: error: --emit requires an argument\00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--test\00" }>
@.vstr.26 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"--check\00" }>
@.vstr.27 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--dump-hir\00" }>
@.vstr.28 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--dump-mir\00" }>
@.vstr.29 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"--typed-abi\00" }>
@.vstr.30 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"--no-typed-abi\00" }>
@.vstr.31 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--no-hir\00" }>
@.vstr.32 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"--hir\00" }>
@.vstr.33 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--no-mir\00" }>
@.vstr.34 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"--mir\00" }>
@.vstr.35 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"--test-filter\00" }>
@.vstr.36 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"vela: error: --test-filter requires an argument\00" }>
@.vstr.37 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--emit-dir\00" }>
@.vstr.38 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"vela: error: --emit-dir requires an argument\00" }>
@.vstr.39 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"--emit-meta-dir\00" }>
@.vstr.40 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"vela: error: --emit-meta-dir requires an argument\00" }>
@.vstr.41 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--dep-meta\00" }>
@.vstr.42 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"vela: error: --dep-meta requires an argument\00" }>
@.vstr.43 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"--struct-types\00" }>
@.vstr.44 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"vela: error: --struct-types requires an argument\00" }>
@.vstr.45 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"--func-types\00" }>
@.vstr.46 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"vela: error: --func-types requires an argument\00" }>
@.vstr.47 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"vela: error: --func-types specified more than once\00" }>
@.vstr.48 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"--enum-types\00" }>
@.vstr.49 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"vela: error: --enum-types requires an argument\00" }>
@.vstr.50 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"vela: error: --enum-types specified more than once\00" }>
@.vstr.51 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"--p050-nonfatal\00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.53 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--enable\00" }>
@.vstr.54 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--disable\00" }>
@.vstr.55 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--config\00" }>
@.vstr.56 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"vela: error: flag requires a value\00" }>
@.vstr.57 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"vela: error: unknown flag\00" }>
@.vstr.58 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-o\00" }>
@.vstr.60 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--link\00" }>
@.vstr.61 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"--linker-script\00" }>
@.vstr.62 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--target\00" }>
@.vstr.63 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--emit\00" }>
@.vstr.64 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"--test-filter\00" }>
@.vstr.65 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--emit-dir\00" }>
@.vstr.66 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"--emit-meta-dir\00" }>
@.vstr.67 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--enable\00" }>
@.vstr.68 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--disable\00" }>
@.vstr.69 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--config\00" }>
@.vstr.70 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"--struct-types\00" }>
@.vstr.71 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"--func-types\00" }>
@.vstr.72 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"--enum-types\00" }>
@.vstr.73 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--dep-meta\00" }>
@.vstr.74 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.75 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.76 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.77 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.78 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"vela: [\00" }>
@.vstr.79 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"] compiling \00" }>
@.vstr.80 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"vela: parse error in \00" }>
@.vstr.81 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"vela: error writing \00" }>
@.vstr.82 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"vela: error: --emit-dir requires input files\00" }>
@.vstr.83 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"vela: compiled \00" }>
@.vstr.84 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" files\00" }>
@.vstr.85 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"vela: \00" }>
@.vstr.86 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" errors\00" }>
@.vstr.87 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"vela: done\00" }>
@.vstr.88 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fmt\00" }>
@.vstr.89 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mod\00" }>
@.vstr.90 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"lint\00" }>
@.vstr.91 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"features\00" }>
@.vstr.92 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"configure\00" }>
@.vstr.93 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"net-test\00" }>
@.vstr.94 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"lsp\00" }>
@.vstr.95 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela 0.11.0 (stage2-t7)\00" }>
@.vstr.96 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.97 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.98 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.99 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela: error: no input file specified\00" }>
@.vstr.100 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.101 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --test-filter requires --test\00" }>
@.vstr.102 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"llvm-ir\00" }>
@.vstr.103 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"obj\00" }>
@.vstr.104 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"asm\00" }>
@.vstr.105 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.106 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.107 = internal constant <{ i64, [76 x i8] }> <{ i64 75, [76 x i8] c"vela: error: unsupported emit mode (supported: llvm-ir, obj, asm, hir, mir)\00" }>
@.vstr.108 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.109 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.110 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.111 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.112 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.113 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [1/\00" }>
@.vstr.114 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"] parsing...\00" }>
@.vstr.115 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"vela: parse failed\00" }>
@.vstr.116 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela: warning: no declarations found\00" }>
@.vstr.117 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.118 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"vela: [2/2] lowering to HIR...\00" }>
@.vstr.119 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"vela: HIR lowering failed\00" }>
@.vstr.120 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: HIR lowering complete\00" }>
@.vstr.121 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"HIR summary:\00" }>
@.vstr.122 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"  declarations: \00" }>
@.vstr.123 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"  desugar changes: \00" }>
@.vstr.124 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.125 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"vela: [2/4] lowering to HIR...\00" }>
@.vstr.126 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"vela: HIR lowering failed\00" }>
@.vstr.127 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: [3/4] building MIR...\00" }>
@.vstr.128 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela: mir: building fn \00" }>
@.vstr.129 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  mir fn \00" }>
@.vstr.130 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c": blocks=\00" }>
@.vstr.131 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" locals=\00" }>
@.vstr.132 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" stmts=\00" }>
@.vstr.133 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"vela: MIR build complete\00" }>
@.vstr.134 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"vela: [4/4] analyzing CFG...\00" }>
@.vstr.135 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  cfg fn \00" }>
@.vstr.136 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c": reachable=\00" }>
@.vstr.137 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.138 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" loops=\00" }>
@.vstr.139 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"MIR summary:\00" }>
@.vstr.140 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"  functions: \00" }>
@.vstr.141 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"  total blocks: \00" }>
@.vstr.142 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"  total statements: \00" }>
@.vstr.143 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"  total loops: \00" }>
@.vstr.144 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"  reachable blocks: \00" }>
@.vstr.145 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  mir fn \00" }>
@.vstr.146 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c": blocks=\00" }>
@.vstr.147 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" locals=\00" }>
@.vstr.148 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" stmts=\00" }>
@.vstr.149 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [2/\00" }>
@.vstr.150 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"] type checking...\00" }>
@.vstr.151 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela: type check failed\00" }>
@.vstr.152 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela: type check passed\00" }>
@.vstr.153 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [2/\00" }>
@.vstr.154 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"] validating HIR...\00" }>
@.vstr.155 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: HIR validation failed\00" }>
@.vstr.156 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: HIR validation passed\00" }>
@.vstr.157 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [3/\00" }>
@.vstr.158 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"] analyzing MIR...\00" }>
@.vstr.159 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: MIR analysis passed (\00" }>
@.vstr.160 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" fns, \00" }>
@.vstr.161 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" blocks, \00" }>
@.vstr.162 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" loops, \00" }>
@.vstr.163 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" dead)\00" }>
@.vstr.164 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"vela: MIR borrows: \00" }>
@.vstr.165 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" total, \00" }>
@.vstr.166 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" mut, \00" }>
@.vstr.167 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" conflicts\00" }>
@.vstr.168 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"vela: MIR escapes: \00" }>
@.vstr.169 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" escaping, \00" }>
@.vstr.170 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c" stack-promotable\00" }>
@.vstr.171 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"vela: MIR lifetime: \00" }>
@.vstr.172 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" violations\00" }>
@.vstr.173 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"vela: MIR scope: \00" }>
@.vstr.174 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c" cross-scope, \00" }>
@.vstr.175 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" arena locals\00" }>
@.vstr.176 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"vela: [\00" }>
@.vstr.177 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.178 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"] generating IR...\00" }>
@.vstr.179 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"vela: error: codegen failed (\00" }>
@.vstr.180 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" errors)\00" }>
@.vstr.181 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"obj\00" }>
@.vstr.182 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.183 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --emit obj requires -o <file>\00" }>
@.vstr.184 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"vela: error: no target machine for object emission\00" }>
@.vstr.185 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"vela: error: failed to emit object file\00" }>
@.vstr.186 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"asm\00" }>
@.vstr.187 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.188 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --emit asm requires -o <file>\00" }>
@.vstr.189 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"vela: error: no target machine for assembly emission\00" }>
@.vstr.190 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"vela: error: failed to emit assembly file\00" }>
@.vstr.191 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.192 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela: error: failed to write output file\00" }>
@.vstr.193 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"vela: done\00" }>

declare i32 @__vela_get_argc()

declare ptr @__vela_get_arg_cstr(i32)

declare void @__libc_exit(i32)

declare void @eprintln(ptr)

declare void @eprint(ptr)

declare void @println(ptr)

declare void @print(ptr)

declare ptr @__vela_i64_to_string(i64)

declare void @LLVMDisposeMessage(i64)

declare i64 @LLVMPrintModuleToFile(i64, ptr, i64)

declare ptr @__vela_raw_cstr(i64)

declare ptr @__vela_page_alloc(i64)

declare void @__vela_store_byte(ptr, i64, i64)

declare i64 @emit_to_file(i64, i64, ptr, i64)

declare i1 @starts_with(ptr, ptr)

declare i64 @byte_at(ptr, i64)

declare void @reset_isolated_registry()

declare void @reset_capabilities_registry()

declare void @run_fmt(i32)

declare void @run_mod(i32)

declare void @run_lint(i32)

declare void @run_features(i32)

declare void @run_configure(i32)

declare void @run_net_test(i64)

declare void @run_lsp()

declare void @abi_set_typed(i64)

declare i32 @link_invoke(ptr, ptr, ptr, ptr)

define i64 @CliOptions.__field_get_input_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %input_path = load i64, ptr %f.ptr, align 8
  ret i64 %input_path
}

define i64 @CliOptions.__field_set_input_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_input_cstr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %input_cstr = load i64, ptr %f.ptr, align 8
  ret i64 %input_cstr
}

define i64 @CliOptions.__field_set_input_cstr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_output_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %output_path = load i64, ptr %f.ptr, align 8
  ret i64 %output_path
}

define i64 @CliOptions.__field_set_output_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_link_output(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %link_output = load i64, ptr %f.ptr, align 8
  ret i64 %link_output
}

define i64 @CliOptions.__field_set_link_output(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_linker_script(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %linker_script = load i64, ptr %f.ptr, align 8
  ret i64 %linker_script
}

define i64 @CliOptions.__field_set_linker_script(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_link_inputs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %link_inputs = load i64, ptr %f.ptr, align 8
  ret i64 %link_inputs
}

define i64 @CliOptions.__field_set_link_inputs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_target_triple(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %target_triple = load i64, ptr %f.ptr, align 8
  ret i64 %target_triple
}

define i64 @CliOptions.__field_set_target_triple(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_emit_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %emit_mode = load i64, ptr %f.ptr, align 8
  ret i64 %emit_mode
}

define i64 @CliOptions.__field_set_emit_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_emit_dir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %emit_dir = load i64, ptr %f.ptr, align 8
  ret i64 %emit_dir
}

define i64 @CliOptions.__field_set_emit_dir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_show_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %show_version = load i64, ptr %f.ptr, align 8
  ret i64 %show_version
}

define i64 @CliOptions.__field_set_show_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_show_help(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %show_help = load i64, ptr %f.ptr, align 8
  ret i64 %show_help
}

define i64 @CliOptions.__field_set_show_help(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_test_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %test_mode = load i64, ptr %f.ptr, align 8
  ret i64 %test_mode
}

define i64 @CliOptions.__field_set_test_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_test_filter(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %test_filter = load i64, ptr %f.ptr, align 8
  ret i64 %test_filter
}

define i64 @CliOptions.__field_set_test_filter(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_check_only(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  %check_only = load i64, ptr %f.ptr, align 8
  ret i64 %check_only
}

define i64 @CliOptions.__field_set_check_only(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_dump_hir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  %dump_hir = load i64, ptr %f.ptr, align 8
  ret i64 %dump_hir
}

define i64 @CliOptions.__field_set_dump_hir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_dump_mir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15
  %dump_mir = load i64, ptr %f.ptr, align 8
  ret i64 %dump_mir
}

define i64 @CliOptions.__field_set_dump_mir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_typed_abi(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16
  %typed_abi = load i64, ptr %f.ptr, align 8
  ret i64 %typed_abi
}

define i64 @CliOptions.__field_set_typed_abi(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_enable_hir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17
  %enable_hir = load i64, ptr %f.ptr, align 8
  ret i64 %enable_hir
}

define i64 @CliOptions.__field_set_enable_hir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_enable_mir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 18
  %enable_mir = load i64, ptr %f.ptr, align 8
  ret i64 %enable_mir
}

define i64 @CliOptions.__field_set_enable_mir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 18
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_no_mir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 19
  %no_mir = load i64, ptr %f.ptr, align 8
  ret i64 %no_mir
}

define i64 @CliOptions.__field_set_no_mir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 19
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_struct_types_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 20
  %struct_types_path = load i64, ptr %f.ptr, align 8
  ret i64 %struct_types_path
}

define i64 @CliOptions.__field_set_struct_types_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 20
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_struct_types_cstr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 21
  %struct_types_cstr = load i64, ptr %f.ptr, align 8
  ret i64 %struct_types_cstr
}

define i64 @CliOptions.__field_set_struct_types_cstr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 21
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_func_types_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 22
  %func_types_path = load i64, ptr %f.ptr, align 8
  ret i64 %func_types_path
}

define i64 @CliOptions.__field_set_func_types_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 22
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_func_types_cstr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 23
  %func_types_cstr = load i64, ptr %f.ptr, align 8
  ret i64 %func_types_cstr
}

define i64 @CliOptions.__field_set_func_types_cstr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 23
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_enum_types_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 24
  %enum_types_path = load i64, ptr %f.ptr, align 8
  ret i64 %enum_types_path
}

define i64 @CliOptions.__field_set_enum_types_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 24
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_enum_types_cstr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 25
  %enum_types_cstr = load i64, ptr %f.ptr, align 8
  ret i64 %enum_types_cstr
}

define i64 @CliOptions.__field_set_enum_types_cstr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 25
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_p050_nonfatal(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 26
  %p050_nonfatal = load i64, ptr %f.ptr, align 8
  ret i64 %p050_nonfatal
}

define i64 @CliOptions.__field_set_p050_nonfatal(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 26
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_emit_meta_dir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 27
  %emit_meta_dir = load i64, ptr %f.ptr, align 8
  ret i64 %emit_meta_dir
}

define i64 @CliOptions.__field_set_emit_meta_dir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 27
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_dep_meta_paths(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 28
  %dep_meta_paths = load i64, ptr %f.ptr, align 8
  ret i64 %dep_meta_paths
}

define i64 @CliOptions.__field_set_dep_meta_paths(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 28
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_dep_meta_cstrs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 29
  %dep_meta_cstrs = load i64, ptr %f.ptr, align 8
  ret i64 %dep_meta_cstrs
}

define i64 @CliOptions.__field_set_dep_meta_cstrs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 29
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal ptr @make_arg_string(i32 %0) !dbg !2 {
entry:
  %i = alloca i64, align 8
  %p.nat = sext i32 %0 to i64
  store i64 %p.nat, ptr %i, align 8
  %i1 = load i64, ptr %i, align 8, !dbg !5
  %a.i32 = trunc i64 %i1 to i32, !dbg !5
  %call = call ptr @__vela_get_arg_cstr(i32 %a.i32), !dbg !5
  %r.nat = ptrtoint ptr %call to i64, !dbg !5
  %ret.ptr = inttoptr i64 %r.nat to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

define internal ptr @parse_cli(i32 %0) !dbg !6 {
entry:
  %argc = alloca i64, align 8, !dbg !5
  %p.nat = sext i32 %0 to i64, !dbg !5
  store i64 %p.nat, ptr %argc, align 8, !dbg !5
  %opts = alloca ptr, align 8, !dbg !12
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !12
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !12
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !12
  store i64 0, ptr %field1, align 8, !dbg !12
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !12
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !12
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !12
  %call = call i64 @List.new(), !dbg !12
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !12
  store i64 %call, ptr %field5, align 8, !dbg !12
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !12
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !12
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !12
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !12
  store i64 0, ptr %field9, align 8, !dbg !12
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !12
  store i64 0, ptr %field10, align 8, !dbg !12
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !12
  store i64 0, ptr %field11, align 8, !dbg !12
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field12, align 8, !dbg !12
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !12
  store i64 0, ptr %field13, align 8, !dbg !12
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !12
  store i64 0, ptr %field14, align 8, !dbg !12
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !12
  store i64 0, ptr %field15, align 8, !dbg !12
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !12
  store i64 1, ptr %field16, align 8, !dbg !12
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 17, !dbg !12
  store i64 1, ptr %field17, align 8, !dbg !12
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 18, !dbg !12
  store i64 1, ptr %field18, align 8, !dbg !12
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 19, !dbg !12
  store i64 0, ptr %field19, align 8, !dbg !12
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 20, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field20, align 8, !dbg !12
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 21, !dbg !12
  store i64 0, ptr %field21, align 8, !dbg !12
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 22, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field22, align 8, !dbg !12
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 23, !dbg !12
  store i64 0, ptr %field23, align 8, !dbg !12
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 24, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field24, align 8, !dbg !12
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 25, !dbg !12
  store i64 0, ptr %field25, align 8, !dbg !12
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 26, !dbg !12
  store i64 0, ptr %field26, align 8, !dbg !12
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 27, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field27, align 8, !dbg !12
  %call28 = call i64 @List.new(), !dbg !12
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 28, !dbg !12
  store i64 %call28, ptr %field29, align 8, !dbg !12
  %call30 = call i64 @List.new(), !dbg !12
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 29, !dbg !12
  store i64 %call30, ptr %field31, align 8, !dbg !12
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !12
  store i64 %struct.i64, ptr %opts, align 8, !dbg !12
    #dbg_declare(ptr %opts, !8, !DIExpression(), !13)
  %i = alloca i64, align 8, !dbg !14
  store i64 1, ptr %i, align 8, !dbg !14
    #dbg_declare(ptr %i, !10, !DIExpression(), !15)
  br label %while.cond, !dbg !16

while.cond:                                       ; preds = %merge641, %merge621, %then581, %merge557, %merge509, %merge463, %merge425, %merge397, %merge369, %merge341, %then316, %then299, %then286, %then269, %then256, %then243, %then230, %then217, %then204, %then191, %merge175, %merge147, %merge119, %merge91, %merge65, %entry
  %i32 = load i64, ptr %i, align 8, !dbg !16
  %argc33 = load i64, ptr %argc, align 8, !dbg !16
  %lt = icmp slt i64 %i32, %argc33, !dbg !16
  %lt.i64 = zext i1 %lt to i64, !dbg !16
  %cond = trunc i64 %lt.i64 to i1, !dbg !16
  br i1 %cond, label %while.body, label %while.end, !dbg !16

while.body:                                       ; preds = %while.cond
  %i34 = load i64, ptr %i, align 8, !dbg !17
  %a.i32 = trunc i64 %i34 to i32, !dbg !17
  %call35 = call ptr @make_arg_string(i32 %a.i32), !dbg !17
  %r.nat = ptrtoint ptr %call35 to i64, !dbg !17
  %arg = alloca i64, align 8, !dbg !17
  store i64 %r.nat, ptr %arg, align 8, !dbg !17
    #dbg_declare(ptr %arg, !11, !DIExpression(), !18)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !17
  %cond36 = trunc i64 %streq to i1, !dbg !17
  br i1 %cond36, label %then, label %else, !dbg !17

while.end:                                        ; preds = %while.cond
  %opts657 = load ptr, ptr %opts, align 8, !dbg !19
  %v.i64658 = ptrtoint ptr %opts657 to i64, !dbg !19
  %ret.ptr659 = inttoptr i64 %v.i64658 to ptr, !dbg !19
  ret ptr %ret.ptr659, !dbg !19

then:                                             ; preds = %while.body
  %opts37 = load ptr, ptr %opts, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %opts37 to i64, !dbg !20
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !20
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !20
  store i64 1, ptr %field38, align 8, !dbg !20
  %opts39 = load ptr, ptr %opts, align 8, !dbg !21
  %v.i6440 = ptrtoint ptr %opts39 to i64, !dbg !21
  %ret.ptr = inttoptr i64 %v.i6440 to ptr, !dbg !21
  ret ptr %ret.ptr, !dbg !21

else:                                             ; preds = %while.body
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %streq41 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !21
  %or.l = trunc i64 %streq41 to i1, !dbg !21
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !21

or.rhs:                                           ; preds = %merge
  %streq42 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !21
  br label %or.merge, !dbg !21

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %streq42, %or.rhs ], !dbg !21
  %cond43 = trunc i64 %or to i1, !dbg !21
  br i1 %cond43, label %then44, label %else45, !dbg !21

then44:                                           ; preds = %or.merge
  %opts47 = load ptr, ptr %opts, align 8, !dbg !22
  %v.i6448 = ptrtoint ptr %opts47 to i64, !dbg !22
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !22
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 10, !dbg !22
  store i64 1, ptr %field50, align 8, !dbg !22
  %opts51 = load ptr, ptr %opts, align 8, !dbg !23
  %v.i6452 = ptrtoint ptr %opts51 to i64, !dbg !23
  %ret.ptr53 = inttoptr i64 %v.i6452 to ptr, !dbg !23
  ret ptr %ret.ptr53, !dbg !23

else45:                                           ; preds = %or.merge
  br label %merge46, !dbg !23

merge46:                                          ; preds = %else45
  %streq54 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !23
  %cond55 = trunc i64 %streq54 to i1, !dbg !23
  br i1 %cond55, label %then56, label %else57, !dbg !23

then56:                                           ; preds = %merge46
  %i59 = load i64, ptr %i, align 8, !dbg !24
  %add = add i64 %i59, 1, !dbg !24
  store i64 %add, ptr %i, align 8, !dbg !24
  %i60 = load i64, ptr %i, align 8, !dbg !24
  %argc61 = load i64, ptr %argc, align 8, !dbg !24
  %ge = icmp sge i64 %i60, %argc61, !dbg !24
  %ge.i64 = zext i1 %ge to i64, !dbg !24
  %cond62 = trunc i64 %ge.i64 to i1, !dbg !24
  br i1 %cond62, label %then63, label %else64, !dbg !24

else57:                                           ; preds = %merge46
  br label %merge58, !dbg !25

merge58:                                          ; preds = %else57, %post.cont
  %ifval76 = phi i64 [ 0, %post.cont ], [ 0, %else57 ], !dbg !25
  %streq77 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !25
  %cond78 = trunc i64 %streq77 to i1, !dbg !25
  br i1 %cond78, label %then79, label %else80, !dbg !25

then63:                                           ; preds = %then56
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr)), !dbg !24
  call void @__libc_exit(i32 1), !dbg !24
  br label %merge65, !dbg !24

else64:                                           ; preds = %then56
  br label %merge65, !dbg !24

merge65:                                          ; preds = %else64, %then63
  %ifval = phi i64 [ 0, %then63 ], [ 0, %else64 ], !dbg !24
  %i66 = load i64, ptr %i, align 8, !dbg !26
  %a.i3267 = trunc i64 %i66 to i32, !dbg !26
  %call68 = call ptr @make_arg_string(i32 %a.i3267), !dbg !26
  %r.nat69 = ptrtoint ptr %call68 to i64, !dbg !26
  %opts70 = load ptr, ptr %opts, align 8, !dbg !26
  %v.i6471 = ptrtoint ptr %opts70 to i64, !dbg !26
  %s.ptr72 = inttoptr i64 %v.i6471 to ptr, !dbg !26
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 2, !dbg !26
  store i64 %r.nat69, ptr %field73, align 8, !dbg !26
  %i74 = load i64, ptr %i, align 8, !dbg !27
  %add75 = add i64 %i74, 1, !dbg !27
  store i64 %add75, ptr %i, align 8, !dbg !27
  br label %while.cond, !dbg !25

post.cont:                                        ; No predecessors!
  br label %merge58, !dbg !25

then79:                                           ; preds = %merge58
  %i82 = load i64, ptr %i, align 8, !dbg !28
  %add83 = add i64 %i82, 1, !dbg !28
  store i64 %add83, ptr %i, align 8, !dbg !28
  %i84 = load i64, ptr %i, align 8, !dbg !28
  %argc85 = load i64, ptr %argc, align 8, !dbg !28
  %ge86 = icmp sge i64 %i84, %argc85, !dbg !28
  %ge.i6487 = zext i1 %ge86 to i64, !dbg !28
  %cond88 = trunc i64 %ge.i6487 to i1, !dbg !28
  br i1 %cond88, label %then89, label %else90, !dbg !28

else80:                                           ; preds = %merge58
  br label %merge81, !dbg !29

merge81:                                          ; preds = %else80, %post.cont103
  %ifval104 = phi i64 [ 0, %post.cont103 ], [ 0, %else80 ], !dbg !29
  %streq105 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !29
  %cond106 = trunc i64 %streq105 to i1, !dbg !29
  br i1 %cond106, label %then107, label %else108, !dbg !29

then89:                                           ; preds = %then79
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr)), !dbg !28
  call void @__libc_exit(i32 1), !dbg !28
  br label %merge91, !dbg !28

else90:                                           ; preds = %then79
  br label %merge91, !dbg !28

merge91:                                          ; preds = %else90, %then89
  %ifval92 = phi i64 [ 0, %then89 ], [ 0, %else90 ], !dbg !28
  %i93 = load i64, ptr %i, align 8, !dbg !30
  %a.i3294 = trunc i64 %i93 to i32, !dbg !30
  %call95 = call ptr @make_arg_string(i32 %a.i3294), !dbg !30
  %r.nat96 = ptrtoint ptr %call95 to i64, !dbg !30
  %opts97 = load ptr, ptr %opts, align 8, !dbg !30
  %v.i6498 = ptrtoint ptr %opts97 to i64, !dbg !30
  %s.ptr99 = inttoptr i64 %v.i6498 to ptr, !dbg !30
  %field100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr99, i32 0, i32 6, !dbg !30
  store i64 %r.nat96, ptr %field100, align 8, !dbg !30
  %i101 = load i64, ptr %i, align 8, !dbg !31
  %add102 = add i64 %i101, 1, !dbg !31
  store i64 %add102, ptr %i, align 8, !dbg !31
  br label %while.cond, !dbg !29

post.cont103:                                     ; No predecessors!
  br label %merge81, !dbg !29

then107:                                          ; preds = %merge81
  %i110 = load i64, ptr %i, align 8, !dbg !32
  %add111 = add i64 %i110, 1, !dbg !32
  store i64 %add111, ptr %i, align 8, !dbg !32
  %i112 = load i64, ptr %i, align 8, !dbg !32
  %argc113 = load i64, ptr %argc, align 8, !dbg !32
  %ge114 = icmp sge i64 %i112, %argc113, !dbg !32
  %ge.i64115 = zext i1 %ge114 to i64, !dbg !32
  %cond116 = trunc i64 %ge.i64115 to i1, !dbg !32
  br i1 %cond116, label %then117, label %else118, !dbg !32

else108:                                          ; preds = %merge81
  br label %merge109, !dbg !33

merge109:                                         ; preds = %else108, %post.cont131
  %ifval132 = phi i64 [ 0, %post.cont131 ], [ 0, %else108 ], !dbg !33
  %streq133 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !33
  %cond134 = trunc i64 %streq133 to i1, !dbg !33
  br i1 %cond134, label %then135, label %else136, !dbg !33

then117:                                          ; preds = %then107
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64) to ptr)), !dbg !32
  call void @__libc_exit(i32 1), !dbg !32
  br label %merge119, !dbg !32

else118:                                          ; preds = %then107
  br label %merge119, !dbg !32

merge119:                                         ; preds = %else118, %then117
  %ifval120 = phi i64 [ 0, %then117 ], [ 0, %else118 ], !dbg !32
  %i121 = load i64, ptr %i, align 8, !dbg !34
  %a.i32122 = trunc i64 %i121 to i32, !dbg !34
  %call123 = call ptr @make_arg_string(i32 %a.i32122), !dbg !34
  %r.nat124 = ptrtoint ptr %call123 to i64, !dbg !34
  %opts125 = load ptr, ptr %opts, align 8, !dbg !34
  %v.i64126 = ptrtoint ptr %opts125 to i64, !dbg !34
  %s.ptr127 = inttoptr i64 %v.i64126 to ptr, !dbg !34
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 3, !dbg !34
  store i64 %r.nat124, ptr %field128, align 8, !dbg !34
  %i129 = load i64, ptr %i, align 8, !dbg !35
  %add130 = add i64 %i129, 1, !dbg !35
  store i64 %add130, ptr %i, align 8, !dbg !35
  br label %while.cond, !dbg !33

post.cont131:                                     ; No predecessors!
  br label %merge109, !dbg !33

then135:                                          ; preds = %merge109
  %i138 = load i64, ptr %i, align 8, !dbg !36
  %add139 = add i64 %i138, 1, !dbg !36
  store i64 %add139, ptr %i, align 8, !dbg !36
  %i140 = load i64, ptr %i, align 8, !dbg !36
  %argc141 = load i64, ptr %argc, align 8, !dbg !36
  %ge142 = icmp sge i64 %i140, %argc141, !dbg !36
  %ge.i64143 = zext i1 %ge142 to i64, !dbg !36
  %cond144 = trunc i64 %ge.i64143 to i1, !dbg !36
  br i1 %cond144, label %then145, label %else146, !dbg !36

else136:                                          ; preds = %merge109
  br label %merge137, !dbg !37

merge137:                                         ; preds = %else136, %post.cont159
  %ifval160 = phi i64 [ 0, %post.cont159 ], [ 0, %else136 ], !dbg !37
  %streq161 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !37
  %cond162 = trunc i64 %streq161 to i1, !dbg !37
  br i1 %cond162, label %then163, label %else164, !dbg !37

then145:                                          ; preds = %then135
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64) to ptr)), !dbg !36
  call void @__libc_exit(i32 1), !dbg !36
  br label %merge147, !dbg !36

else146:                                          ; preds = %then135
  br label %merge147, !dbg !36

merge147:                                         ; preds = %else146, %then145
  %ifval148 = phi i64 [ 0, %then145 ], [ 0, %else146 ], !dbg !36
  %i149 = load i64, ptr %i, align 8, !dbg !38
  %a.i32150 = trunc i64 %i149 to i32, !dbg !38
  %call151 = call ptr @make_arg_string(i32 %a.i32150), !dbg !38
  %r.nat152 = ptrtoint ptr %call151 to i64, !dbg !38
  %opts153 = load ptr, ptr %opts, align 8, !dbg !38
  %v.i64154 = ptrtoint ptr %opts153 to i64, !dbg !38
  %s.ptr155 = inttoptr i64 %v.i64154 to ptr, !dbg !38
  %field156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr155, i32 0, i32 4, !dbg !38
  store i64 %r.nat152, ptr %field156, align 8, !dbg !38
  %i157 = load i64, ptr %i, align 8, !dbg !39
  %add158 = add i64 %i157, 1, !dbg !39
  store i64 %add158, ptr %i, align 8, !dbg !39
  br label %while.cond, !dbg !37

post.cont159:                                     ; No predecessors!
  br label %merge137, !dbg !37

then163:                                          ; preds = %merge137
  %i166 = load i64, ptr %i, align 8, !dbg !40
  %add167 = add i64 %i166, 1, !dbg !40
  store i64 %add167, ptr %i, align 8, !dbg !40
  %i168 = load i64, ptr %i, align 8, !dbg !40
  %argc169 = load i64, ptr %argc, align 8, !dbg !40
  %ge170 = icmp sge i64 %i168, %argc169, !dbg !40
  %ge.i64171 = zext i1 %ge170 to i64, !dbg !40
  %cond172 = trunc i64 %ge.i64171 to i1, !dbg !40
  br i1 %cond172, label %then173, label %else174, !dbg !40

else164:                                          ; preds = %merge137
  br label %merge165, !dbg !41

merge165:                                         ; preds = %else164, %post.cont187
  %ifval188 = phi i64 [ 0, %post.cont187 ], [ 0, %else164 ], !dbg !41
  %streq189 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !41
  %cond190 = trunc i64 %streq189 to i1, !dbg !41
  br i1 %cond190, label %then191, label %else192, !dbg !41

then173:                                          ; preds = %then163
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64) to ptr)), !dbg !40
  call void @__libc_exit(i32 1), !dbg !40
  br label %merge175, !dbg !40

else174:                                          ; preds = %then163
  br label %merge175, !dbg !40

merge175:                                         ; preds = %else174, %then173
  %ifval176 = phi i64 [ 0, %then173 ], [ 0, %else174 ], !dbg !40
  %i177 = load i64, ptr %i, align 8, !dbg !42
  %a.i32178 = trunc i64 %i177 to i32, !dbg !42
  %call179 = call ptr @make_arg_string(i32 %a.i32178), !dbg !42
  %r.nat180 = ptrtoint ptr %call179 to i64, !dbg !42
  %opts181 = load ptr, ptr %opts, align 8, !dbg !42
  %v.i64182 = ptrtoint ptr %opts181 to i64, !dbg !42
  %s.ptr183 = inttoptr i64 %v.i64182 to ptr, !dbg !42
  %field184 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr183, i32 0, i32 7, !dbg !42
  store i64 %r.nat180, ptr %field184, align 8, !dbg !42
  %i185 = load i64, ptr %i, align 8, !dbg !43
  %add186 = add i64 %i185, 1, !dbg !43
  store i64 %add186, ptr %i, align 8, !dbg !43
  br label %while.cond, !dbg !41

post.cont187:                                     ; No predecessors!
  br label %merge165, !dbg !41

then191:                                          ; preds = %merge165
  %opts194 = load ptr, ptr %opts, align 8, !dbg !44
  %v.i64195 = ptrtoint ptr %opts194 to i64, !dbg !44
  %s.ptr196 = inttoptr i64 %v.i64195 to ptr, !dbg !44
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr196, i32 0, i32 11, !dbg !44
  store i64 1, ptr %field197, align 8, !dbg !44
  %i198 = load i64, ptr %i, align 8, !dbg !45
  %add199 = add i64 %i198, 1, !dbg !45
  store i64 %add199, ptr %i, align 8, !dbg !45
  br label %while.cond, !dbg !46

else192:                                          ; preds = %merge165
  br label %merge193, !dbg !46

merge193:                                         ; preds = %else192, %post.cont200
  %ifval201 = phi i64 [ 0, %post.cont200 ], [ 0, %else192 ], !dbg !46
  %streq202 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !46
  %cond203 = trunc i64 %streq202 to i1, !dbg !46
  br i1 %cond203, label %then204, label %else205, !dbg !46

post.cont200:                                     ; No predecessors!
  br label %merge193, !dbg !46

then204:                                          ; preds = %merge193
  %opts207 = load ptr, ptr %opts, align 8, !dbg !47
  %v.i64208 = ptrtoint ptr %opts207 to i64, !dbg !47
  %s.ptr209 = inttoptr i64 %v.i64208 to ptr, !dbg !47
  %field210 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr209, i32 0, i32 13, !dbg !47
  store i64 1, ptr %field210, align 8, !dbg !47
  %i211 = load i64, ptr %i, align 8, !dbg !48
  %add212 = add i64 %i211, 1, !dbg !48
  store i64 %add212, ptr %i, align 8, !dbg !48
  br label %while.cond, !dbg !49

else205:                                          ; preds = %merge193
  br label %merge206, !dbg !49

merge206:                                         ; preds = %else205, %post.cont213
  %ifval214 = phi i64 [ 0, %post.cont213 ], [ 0, %else205 ], !dbg !49
  %streq215 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !49
  %cond216 = trunc i64 %streq215 to i1, !dbg !49
  br i1 %cond216, label %then217, label %else218, !dbg !49

post.cont213:                                     ; No predecessors!
  br label %merge206, !dbg !49

then217:                                          ; preds = %merge206
  %opts220 = load ptr, ptr %opts, align 8, !dbg !50
  %v.i64221 = ptrtoint ptr %opts220 to i64, !dbg !50
  %s.ptr222 = inttoptr i64 %v.i64221 to ptr, !dbg !50
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr222, i32 0, i32 14, !dbg !50
  store i64 1, ptr %field223, align 8, !dbg !50
  %i224 = load i64, ptr %i, align 8, !dbg !51
  %add225 = add i64 %i224, 1, !dbg !51
  store i64 %add225, ptr %i, align 8, !dbg !51
  br label %while.cond, !dbg !52

else218:                                          ; preds = %merge206
  br label %merge219, !dbg !52

merge219:                                         ; preds = %else218, %post.cont226
  %ifval227 = phi i64 [ 0, %post.cont226 ], [ 0, %else218 ], !dbg !52
  %streq228 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !52
  %cond229 = trunc i64 %streq228 to i1, !dbg !52
  br i1 %cond229, label %then230, label %else231, !dbg !52

post.cont226:                                     ; No predecessors!
  br label %merge219, !dbg !52

then230:                                          ; preds = %merge219
  %opts233 = load ptr, ptr %opts, align 8, !dbg !53
  %v.i64234 = ptrtoint ptr %opts233 to i64, !dbg !53
  %s.ptr235 = inttoptr i64 %v.i64234 to ptr, !dbg !53
  %field236 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr235, i32 0, i32 15, !dbg !53
  store i64 1, ptr %field236, align 8, !dbg !53
  %i237 = load i64, ptr %i, align 8, !dbg !54
  %add238 = add i64 %i237, 1, !dbg !54
  store i64 %add238, ptr %i, align 8, !dbg !54
  br label %while.cond, !dbg !55

else231:                                          ; preds = %merge219
  br label %merge232, !dbg !55

merge232:                                         ; preds = %else231, %post.cont239
  %ifval240 = phi i64 [ 0, %post.cont239 ], [ 0, %else231 ], !dbg !55
  %streq241 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !55
  %cond242 = trunc i64 %streq241 to i1, !dbg !55
  br i1 %cond242, label %then243, label %else244, !dbg !55

post.cont239:                                     ; No predecessors!
  br label %merge232, !dbg !55

then243:                                          ; preds = %merge232
  %opts246 = load ptr, ptr %opts, align 8, !dbg !56
  %v.i64247 = ptrtoint ptr %opts246 to i64, !dbg !56
  %s.ptr248 = inttoptr i64 %v.i64247 to ptr, !dbg !56
  %field249 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr248, i32 0, i32 16, !dbg !56
  store i64 1, ptr %field249, align 8, !dbg !56
  %i250 = load i64, ptr %i, align 8, !dbg !57
  %add251 = add i64 %i250, 1, !dbg !57
  store i64 %add251, ptr %i, align 8, !dbg !57
  br label %while.cond, !dbg !58

else244:                                          ; preds = %merge232
  br label %merge245, !dbg !58

merge245:                                         ; preds = %else244, %post.cont252
  %ifval253 = phi i64 [ 0, %post.cont252 ], [ 0, %else244 ], !dbg !58
  %streq254 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !58
  %cond255 = trunc i64 %streq254 to i1, !dbg !58
  br i1 %cond255, label %then256, label %else257, !dbg !58

post.cont252:                                     ; No predecessors!
  br label %merge245, !dbg !58

then256:                                          ; preds = %merge245
  %opts259 = load ptr, ptr %opts, align 8, !dbg !59
  %v.i64260 = ptrtoint ptr %opts259 to i64, !dbg !59
  %s.ptr261 = inttoptr i64 %v.i64260 to ptr, !dbg !59
  %field262 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr261, i32 0, i32 16, !dbg !59
  store i64 0, ptr %field262, align 8, !dbg !59
  %i263 = load i64, ptr %i, align 8, !dbg !60
  %add264 = add i64 %i263, 1, !dbg !60
  store i64 %add264, ptr %i, align 8, !dbg !60
  br label %while.cond, !dbg !61

else257:                                          ; preds = %merge245
  br label %merge258, !dbg !61

merge258:                                         ; preds = %else257, %post.cont265
  %ifval266 = phi i64 [ 0, %post.cont265 ], [ 0, %else257 ], !dbg !61
  %streq267 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !61
  %cond268 = trunc i64 %streq267 to i1, !dbg !61
  br i1 %cond268, label %then269, label %else270, !dbg !61

post.cont265:                                     ; No predecessors!
  br label %merge258, !dbg !61

then269:                                          ; preds = %merge258
  %opts272 = load ptr, ptr %opts, align 8, !dbg !62
  %v.i64273 = ptrtoint ptr %opts272 to i64, !dbg !62
  %s.ptr274 = inttoptr i64 %v.i64273 to ptr, !dbg !62
  %field275 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr274, i32 0, i32 17, !dbg !62
  store i64 0, ptr %field275, align 8, !dbg !62
  %opts276 = load ptr, ptr %opts, align 8, !dbg !63
  %v.i64277 = ptrtoint ptr %opts276 to i64, !dbg !63
  %s.ptr278 = inttoptr i64 %v.i64277 to ptr, !dbg !63
  %field279 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr278, i32 0, i32 18, !dbg !63
  store i64 0, ptr %field279, align 8, !dbg !63
  %i280 = load i64, ptr %i, align 8, !dbg !64
  %add281 = add i64 %i280, 1, !dbg !64
  store i64 %add281, ptr %i, align 8, !dbg !64
  br label %while.cond, !dbg !65

else270:                                          ; preds = %merge258
  br label %merge271, !dbg !65

merge271:                                         ; preds = %else270, %post.cont282
  %ifval283 = phi i64 [ 0, %post.cont282 ], [ 0, %else270 ], !dbg !65
  %streq284 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !65
  %cond285 = trunc i64 %streq284 to i1, !dbg !65
  br i1 %cond285, label %then286, label %else287, !dbg !65

post.cont282:                                     ; No predecessors!
  br label %merge271, !dbg !65

then286:                                          ; preds = %merge271
  %opts289 = load ptr, ptr %opts, align 8, !dbg !66
  %v.i64290 = ptrtoint ptr %opts289 to i64, !dbg !66
  %s.ptr291 = inttoptr i64 %v.i64290 to ptr, !dbg !66
  %field292 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr291, i32 0, i32 17, !dbg !66
  store i64 1, ptr %field292, align 8, !dbg !66
  %i293 = load i64, ptr %i, align 8, !dbg !67
  %add294 = add i64 %i293, 1, !dbg !67
  store i64 %add294, ptr %i, align 8, !dbg !67
  br label %while.cond, !dbg !68

else287:                                          ; preds = %merge271
  br label %merge288, !dbg !68

merge288:                                         ; preds = %else287, %post.cont295
  %ifval296 = phi i64 [ 0, %post.cont295 ], [ 0, %else287 ], !dbg !68
  %streq297 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !68
  %cond298 = trunc i64 %streq297 to i1, !dbg !68
  br i1 %cond298, label %then299, label %else300, !dbg !68

post.cont295:                                     ; No predecessors!
  br label %merge288, !dbg !68

then299:                                          ; preds = %merge288
  %opts302 = load ptr, ptr %opts, align 8, !dbg !69
  %v.i64303 = ptrtoint ptr %opts302 to i64, !dbg !69
  %s.ptr304 = inttoptr i64 %v.i64303 to ptr, !dbg !69
  %field305 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr304, i32 0, i32 19, !dbg !69
  store i64 1, ptr %field305, align 8, !dbg !69
  %opts306 = load ptr, ptr %opts, align 8, !dbg !70
  %v.i64307 = ptrtoint ptr %opts306 to i64, !dbg !70
  %s.ptr308 = inttoptr i64 %v.i64307 to ptr, !dbg !70
  %field309 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr308, i32 0, i32 18, !dbg !70
  store i64 0, ptr %field309, align 8, !dbg !70
  %i310 = load i64, ptr %i, align 8, !dbg !71
  %add311 = add i64 %i310, 1, !dbg !71
  store i64 %add311, ptr %i, align 8, !dbg !71
  br label %while.cond, !dbg !72

else300:                                          ; preds = %merge288
  br label %merge301, !dbg !72

merge301:                                         ; preds = %else300, %post.cont312
  %ifval313 = phi i64 [ 0, %post.cont312 ], [ 0, %else300 ], !dbg !72
  %streq314 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !72
  %cond315 = trunc i64 %streq314 to i1, !dbg !72
  br i1 %cond315, label %then316, label %else317, !dbg !72

post.cont312:                                     ; No predecessors!
  br label %merge301, !dbg !72

then316:                                          ; preds = %merge301
  %opts319 = load ptr, ptr %opts, align 8, !dbg !73
  %v.i64320 = ptrtoint ptr %opts319 to i64, !dbg !73
  %s.ptr321 = inttoptr i64 %v.i64320 to ptr, !dbg !73
  %field322 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr321, i32 0, i32 18, !dbg !73
  store i64 1, ptr %field322, align 8, !dbg !73
  %i323 = load i64, ptr %i, align 8, !dbg !74
  %add324 = add i64 %i323, 1, !dbg !74
  store i64 %add324, ptr %i, align 8, !dbg !74
  br label %while.cond, !dbg !75

else317:                                          ; preds = %merge301
  br label %merge318, !dbg !75

merge318:                                         ; preds = %else317, %post.cont325
  %ifval326 = phi i64 [ 0, %post.cont325 ], [ 0, %else317 ], !dbg !75
  %streq327 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !75
  %cond328 = trunc i64 %streq327 to i1, !dbg !75
  br i1 %cond328, label %then329, label %else330, !dbg !75

post.cont325:                                     ; No predecessors!
  br label %merge318, !dbg !75

then329:                                          ; preds = %merge318
  %i332 = load i64, ptr %i, align 8, !dbg !76
  %add333 = add i64 %i332, 1, !dbg !76
  store i64 %add333, ptr %i, align 8, !dbg !76
  %i334 = load i64, ptr %i, align 8, !dbg !76
  %argc335 = load i64, ptr %argc, align 8, !dbg !76
  %ge336 = icmp sge i64 %i334, %argc335, !dbg !76
  %ge.i64337 = zext i1 %ge336 to i64, !dbg !76
  %cond338 = trunc i64 %ge.i64337 to i1, !dbg !76
  br i1 %cond338, label %then339, label %else340, !dbg !76

else330:                                          ; preds = %merge318
  br label %merge331, !dbg !77

merge331:                                         ; preds = %else330, %post.cont353
  %ifval354 = phi i64 [ 0, %post.cont353 ], [ 0, %else330 ], !dbg !77
  %streq355 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !77
  %cond356 = trunc i64 %streq355 to i1, !dbg !77
  br i1 %cond356, label %then357, label %else358, !dbg !77

then339:                                          ; preds = %then329
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !76
  call void @__libc_exit(i32 1), !dbg !76
  br label %merge341, !dbg !76

else340:                                          ; preds = %then329
  br label %merge341, !dbg !76

merge341:                                         ; preds = %else340, %then339
  %ifval342 = phi i64 [ 0, %then339 ], [ 0, %else340 ], !dbg !76
  %i343 = load i64, ptr %i, align 8, !dbg !78
  %a.i32344 = trunc i64 %i343 to i32, !dbg !78
  %call345 = call ptr @make_arg_string(i32 %a.i32344), !dbg !78
  %r.nat346 = ptrtoint ptr %call345 to i64, !dbg !78
  %opts347 = load ptr, ptr %opts, align 8, !dbg !78
  %v.i64348 = ptrtoint ptr %opts347 to i64, !dbg !78
  %s.ptr349 = inttoptr i64 %v.i64348 to ptr, !dbg !78
  %field350 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr349, i32 0, i32 12, !dbg !78
  store i64 %r.nat346, ptr %field350, align 8, !dbg !78
  %i351 = load i64, ptr %i, align 8, !dbg !79
  %add352 = add i64 %i351, 1, !dbg !79
  store i64 %add352, ptr %i, align 8, !dbg !79
  br label %while.cond, !dbg !77

post.cont353:                                     ; No predecessors!
  br label %merge331, !dbg !77

then357:                                          ; preds = %merge331
  %i360 = load i64, ptr %i, align 8, !dbg !80
  %add361 = add i64 %i360, 1, !dbg !80
  store i64 %add361, ptr %i, align 8, !dbg !80
  %i362 = load i64, ptr %i, align 8, !dbg !80
  %argc363 = load i64, ptr %argc, align 8, !dbg !80
  %ge364 = icmp sge i64 %i362, %argc363, !dbg !80
  %ge.i64365 = zext i1 %ge364 to i64, !dbg !80
  %cond366 = trunc i64 %ge.i64365 to i1, !dbg !80
  br i1 %cond366, label %then367, label %else368, !dbg !80

else358:                                          ; preds = %merge331
  br label %merge359, !dbg !81

merge359:                                         ; preds = %else358, %post.cont381
  %ifval382 = phi i64 [ 0, %post.cont381 ], [ 0, %else358 ], !dbg !81
  %streq383 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !81
  %cond384 = trunc i64 %streq383 to i1, !dbg !81
  br i1 %cond384, label %then385, label %else386, !dbg !81

then367:                                          ; preds = %then357
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64) to ptr)), !dbg !80
  call void @__libc_exit(i32 1), !dbg !80
  br label %merge369, !dbg !80

else368:                                          ; preds = %then357
  br label %merge369, !dbg !80

merge369:                                         ; preds = %else368, %then367
  %ifval370 = phi i64 [ 0, %then367 ], [ 0, %else368 ], !dbg !80
  %i371 = load i64, ptr %i, align 8, !dbg !82
  %a.i32372 = trunc i64 %i371 to i32, !dbg !82
  %call373 = call ptr @make_arg_string(i32 %a.i32372), !dbg !82
  %r.nat374 = ptrtoint ptr %call373 to i64, !dbg !82
  %opts375 = load ptr, ptr %opts, align 8, !dbg !82
  %v.i64376 = ptrtoint ptr %opts375 to i64, !dbg !82
  %s.ptr377 = inttoptr i64 %v.i64376 to ptr, !dbg !82
  %field378 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr377, i32 0, i32 8, !dbg !82
  store i64 %r.nat374, ptr %field378, align 8, !dbg !82
  %i379 = load i64, ptr %i, align 8, !dbg !83
  %add380 = add i64 %i379, 1, !dbg !83
  store i64 %add380, ptr %i, align 8, !dbg !83
  br label %while.cond, !dbg !81

post.cont381:                                     ; No predecessors!
  br label %merge359, !dbg !81

then385:                                          ; preds = %merge359
  %i388 = load i64, ptr %i, align 8, !dbg !84
  %add389 = add i64 %i388, 1, !dbg !84
  store i64 %add389, ptr %i, align 8, !dbg !84
  %i390 = load i64, ptr %i, align 8, !dbg !84
  %argc391 = load i64, ptr %argc, align 8, !dbg !84
  %ge392 = icmp sge i64 %i390, %argc391, !dbg !84
  %ge.i64393 = zext i1 %ge392 to i64, !dbg !84
  %cond394 = trunc i64 %ge.i64393 to i1, !dbg !84
  br i1 %cond394, label %then395, label %else396, !dbg !84

else386:                                          ; preds = %merge359
  br label %merge387, !dbg !85

merge387:                                         ; preds = %else386, %post.cont409
  %ifval410 = phi i64 [ 0, %post.cont409 ], [ 0, %else386 ], !dbg !85
  %streq411 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !85
  %cond412 = trunc i64 %streq411 to i1, !dbg !85
  br i1 %cond412, label %then413, label %else414, !dbg !85

then395:                                          ; preds = %then385
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64) to ptr)), !dbg !84
  call void @__libc_exit(i32 1), !dbg !84
  br label %merge397, !dbg !84

else396:                                          ; preds = %then385
  br label %merge397, !dbg !84

merge397:                                         ; preds = %else396, %then395
  %ifval398 = phi i64 [ 0, %then395 ], [ 0, %else396 ], !dbg !84
  %i399 = load i64, ptr %i, align 8, !dbg !86
  %a.i32400 = trunc i64 %i399 to i32, !dbg !86
  %call401 = call ptr @make_arg_string(i32 %a.i32400), !dbg !86
  %r.nat402 = ptrtoint ptr %call401 to i64, !dbg !86
  %opts403 = load ptr, ptr %opts, align 8, !dbg !86
  %v.i64404 = ptrtoint ptr %opts403 to i64, !dbg !86
  %s.ptr405 = inttoptr i64 %v.i64404 to ptr, !dbg !86
  %field406 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr405, i32 0, i32 27, !dbg !86
  store i64 %r.nat402, ptr %field406, align 8, !dbg !86
  %i407 = load i64, ptr %i, align 8, !dbg !87
  %add408 = add i64 %i407, 1, !dbg !87
  store i64 %add408, ptr %i, align 8, !dbg !87
  br label %while.cond, !dbg !85

post.cont409:                                     ; No predecessors!
  br label %merge387, !dbg !85

then413:                                          ; preds = %merge387
  %i416 = load i64, ptr %i, align 8, !dbg !88
  %add417 = add i64 %i416, 1, !dbg !88
  store i64 %add417, ptr %i, align 8, !dbg !88
  %i418 = load i64, ptr %i, align 8, !dbg !88
  %argc419 = load i64, ptr %argc, align 8, !dbg !88
  %ge420 = icmp sge i64 %i418, %argc419, !dbg !88
  %ge.i64421 = zext i1 %ge420 to i64, !dbg !88
  %cond422 = trunc i64 %ge.i64421 to i1, !dbg !88
  br i1 %cond422, label %then423, label %else424, !dbg !88

else414:                                          ; preds = %merge387
  br label %merge415, !dbg !89

merge415:                                         ; preds = %else414, %post.cont447
  %ifval448 = phi i64 [ 0, %post.cont447 ], [ 0, %else414 ], !dbg !89
  %streq449 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !89
  %cond450 = trunc i64 %streq449 to i1, !dbg !89
  br i1 %cond450, label %then451, label %else452, !dbg !89

then423:                                          ; preds = %then413
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64) to ptr)), !dbg !88
  call void @__libc_exit(i32 1), !dbg !88
  br label %merge425, !dbg !88

else424:                                          ; preds = %then413
  br label %merge425, !dbg !88

merge425:                                         ; preds = %else424, %then423
  %ifval426 = phi i64 [ 0, %then423 ], [ 0, %else424 ], !dbg !88
  %opts427 = load ptr, ptr %opts, align 8, !dbg !88
  %v.i64428 = ptrtoint ptr %opts427 to i64, !dbg !88
  %s.ptr429 = inttoptr i64 %v.i64428 to ptr, !dbg !88
  %field430 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr429, i32 0, i32 28, !dbg !88
  %dep_meta_paths = load i64, ptr %field430, align 8, !dbg !88
  %i431 = load i64, ptr %i, align 8, !dbg !88
  %a.i32432 = trunc i64 %i431 to i32, !dbg !88
  %call433 = call ptr @make_arg_string(i32 %a.i32432), !dbg !88
  %r.nat434 = ptrtoint ptr %call433 to i64, !dbg !88
  %call435 = call i64 @List.push(i64 %dep_meta_paths, i64 %r.nat434), !dbg !88
  %opts436 = load ptr, ptr %opts, align 8, !dbg !88
  %v.i64437 = ptrtoint ptr %opts436 to i64, !dbg !88
  %s.ptr438 = inttoptr i64 %v.i64437 to ptr, !dbg !88
  %field439 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr438, i32 0, i32 29, !dbg !88
  %dep_meta_cstrs = load i64, ptr %field439, align 8, !dbg !88
  %i440 = load i64, ptr %i, align 8, !dbg !88
  %a.i32441 = trunc i64 %i440 to i32, !dbg !88
  %call442 = call ptr @__vela_get_arg_cstr(i32 %a.i32441), !dbg !88
  %r.nat443 = ptrtoint ptr %call442 to i64, !dbg !88
  %call444 = call i64 @List.push(i64 %dep_meta_cstrs, i64 %r.nat443), !dbg !88
  %i445 = load i64, ptr %i, align 8, !dbg !90
  %add446 = add i64 %i445, 1, !dbg !90
  store i64 %add446, ptr %i, align 8, !dbg !90
  br label %while.cond, !dbg !89

post.cont447:                                     ; No predecessors!
  br label %merge415, !dbg !89

then451:                                          ; preds = %merge415
  %i454 = load i64, ptr %i, align 8, !dbg !91
  %add455 = add i64 %i454, 1, !dbg !91
  store i64 %add455, ptr %i, align 8, !dbg !91
  %i456 = load i64, ptr %i, align 8, !dbg !91
  %argc457 = load i64, ptr %argc, align 8, !dbg !91
  %ge458 = icmp sge i64 %i456, %argc457, !dbg !91
  %ge.i64459 = zext i1 %ge458 to i64, !dbg !91
  %cond460 = trunc i64 %ge.i64459 to i1, !dbg !91
  br i1 %cond460, label %then461, label %else462, !dbg !91

else452:                                          ; preds = %merge415
  br label %merge453, !dbg !92

merge453:                                         ; preds = %else452, %post.cont483
  %ifval484 = phi i64 [ 0, %post.cont483 ], [ 0, %else452 ], !dbg !92
  %streq485 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !92
  %cond486 = trunc i64 %streq485 to i1, !dbg !92
  br i1 %cond486, label %then487, label %else488, !dbg !92

then461:                                          ; preds = %then451
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !91
  call void @__libc_exit(i32 1), !dbg !91
  br label %merge463, !dbg !91

else462:                                          ; preds = %then451
  br label %merge463, !dbg !91

merge463:                                         ; preds = %else462, %then461
  %ifval464 = phi i64 [ 0, %then461 ], [ 0, %else462 ], !dbg !91
  %i465 = load i64, ptr %i, align 8, !dbg !93
  %a.i32466 = trunc i64 %i465 to i32, !dbg !93
  %call467 = call ptr @make_arg_string(i32 %a.i32466), !dbg !93
  %r.nat468 = ptrtoint ptr %call467 to i64, !dbg !93
  %opts469 = load ptr, ptr %opts, align 8, !dbg !93
  %v.i64470 = ptrtoint ptr %opts469 to i64, !dbg !93
  %s.ptr471 = inttoptr i64 %v.i64470 to ptr, !dbg !93
  %field472 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr471, i32 0, i32 20, !dbg !93
  store i64 %r.nat468, ptr %field472, align 8, !dbg !93
  %i473 = load i64, ptr %i, align 8, !dbg !94
  %a.i32474 = trunc i64 %i473 to i32, !dbg !94
  %call475 = call ptr @__vela_get_arg_cstr(i32 %a.i32474), !dbg !94
  %r.nat476 = ptrtoint ptr %call475 to i64, !dbg !94
  %opts477 = load ptr, ptr %opts, align 8, !dbg !94
  %v.i64478 = ptrtoint ptr %opts477 to i64, !dbg !94
  %s.ptr479 = inttoptr i64 %v.i64478 to ptr, !dbg !94
  %field480 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr479, i32 0, i32 21, !dbg !94
  store i64 %r.nat476, ptr %field480, align 8, !dbg !94
  %i481 = load i64, ptr %i, align 8, !dbg !95
  %add482 = add i64 %i481, 1, !dbg !95
  store i64 %add482, ptr %i, align 8, !dbg !95
  br label %while.cond, !dbg !92

post.cont483:                                     ; No predecessors!
  br label %merge453, !dbg !92

then487:                                          ; preds = %merge453
  %i490 = load i64, ptr %i, align 8, !dbg !96
  %add491 = add i64 %i490, 1, !dbg !96
  store i64 %add491, ptr %i, align 8, !dbg !96
  %i492 = load i64, ptr %i, align 8, !dbg !96
  %argc493 = load i64, ptr %argc, align 8, !dbg !96
  %ge494 = icmp sge i64 %i492, %argc493, !dbg !96
  %ge.i64495 = zext i1 %ge494 to i64, !dbg !96
  %cond496 = trunc i64 %ge.i64495 to i1, !dbg !96
  br i1 %cond496, label %then497, label %else498, !dbg !96

else488:                                          ; preds = %merge453
  br label %merge489, !dbg !97

merge489:                                         ; preds = %else488, %post.cont529
  %ifval530 = phi i64 [ 0, %post.cont529 ], [ 0, %else488 ], !dbg !97
  %streq531 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !97
  %cond532 = trunc i64 %streq531 to i1, !dbg !97
  br i1 %cond532, label %then533, label %else534, !dbg !97

then497:                                          ; preds = %then487
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !96
  call void @__libc_exit(i32 1), !dbg !96
  br label %merge499, !dbg !96

else498:                                          ; preds = %then487
  br label %merge499, !dbg !96

merge499:                                         ; preds = %else498, %then497
  %ifval500 = phi i64 [ 0, %then497 ], [ 0, %else498 ], !dbg !96
  %opts501 = load ptr, ptr %opts, align 8, !dbg !96
  %v.i64502 = ptrtoint ptr %opts501 to i64, !dbg !96
  %s.ptr503 = inttoptr i64 %v.i64502 to ptr, !dbg !96
  %field504 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr503, i32 0, i32 22, !dbg !96
  %func_types_path = load i64, ptr %field504, align 8, !dbg !96
  %call505 = call i64 @len(i64 %func_types_path), !dbg !96
  %gt = icmp sgt i64 %call505, 0, !dbg !96
  %gt.i64 = zext i1 %gt to i64, !dbg !96
  %cond506 = trunc i64 %gt.i64 to i1, !dbg !96
  br i1 %cond506, label %then507, label %else508, !dbg !96

then507:                                          ; preds = %merge499
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !96
  call void @__libc_exit(i32 1), !dbg !96
  br label %merge509, !dbg !96

else508:                                          ; preds = %merge499
  br label %merge509, !dbg !96

merge509:                                         ; preds = %else508, %then507
  %ifval510 = phi i64 [ 0, %then507 ], [ 0, %else508 ], !dbg !96
  %i511 = load i64, ptr %i, align 8, !dbg !98
  %a.i32512 = trunc i64 %i511 to i32, !dbg !98
  %call513 = call ptr @make_arg_string(i32 %a.i32512), !dbg !98
  %r.nat514 = ptrtoint ptr %call513 to i64, !dbg !98
  %opts515 = load ptr, ptr %opts, align 8, !dbg !98
  %v.i64516 = ptrtoint ptr %opts515 to i64, !dbg !98
  %s.ptr517 = inttoptr i64 %v.i64516 to ptr, !dbg !98
  %field518 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr517, i32 0, i32 22, !dbg !98
  store i64 %r.nat514, ptr %field518, align 8, !dbg !98
  %i519 = load i64, ptr %i, align 8, !dbg !99
  %a.i32520 = trunc i64 %i519 to i32, !dbg !99
  %call521 = call ptr @__vela_get_arg_cstr(i32 %a.i32520), !dbg !99
  %r.nat522 = ptrtoint ptr %call521 to i64, !dbg !99
  %opts523 = load ptr, ptr %opts, align 8, !dbg !99
  %v.i64524 = ptrtoint ptr %opts523 to i64, !dbg !99
  %s.ptr525 = inttoptr i64 %v.i64524 to ptr, !dbg !99
  %field526 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr525, i32 0, i32 23, !dbg !99
  store i64 %r.nat522, ptr %field526, align 8, !dbg !99
  %i527 = load i64, ptr %i, align 8, !dbg !100
  %add528 = add i64 %i527, 1, !dbg !100
  store i64 %add528, ptr %i, align 8, !dbg !100
  br label %while.cond, !dbg !97

post.cont529:                                     ; No predecessors!
  br label %merge489, !dbg !97

then533:                                          ; preds = %merge489
  %i536 = load i64, ptr %i, align 8, !dbg !101
  %add537 = add i64 %i536, 1, !dbg !101
  store i64 %add537, ptr %i, align 8, !dbg !101
  %i538 = load i64, ptr %i, align 8, !dbg !101
  %argc539 = load i64, ptr %argc, align 8, !dbg !101
  %ge540 = icmp sge i64 %i538, %argc539, !dbg !101
  %ge.i64541 = zext i1 %ge540 to i64, !dbg !101
  %cond542 = trunc i64 %ge.i64541 to i1, !dbg !101
  br i1 %cond542, label %then543, label %else544, !dbg !101

else534:                                          ; preds = %merge489
  br label %merge535, !dbg !102

merge535:                                         ; preds = %else534, %post.cont577
  %ifval578 = phi i64 [ 0, %post.cont577 ], [ 0, %else534 ], !dbg !102
  %streq579 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !102
  %cond580 = trunc i64 %streq579 to i1, !dbg !102
  br i1 %cond580, label %then581, label %else582, !dbg !102

then543:                                          ; preds = %then533
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !101
  call void @__libc_exit(i32 1), !dbg !101
  br label %merge545, !dbg !101

else544:                                          ; preds = %then533
  br label %merge545, !dbg !101

merge545:                                         ; preds = %else544, %then543
  %ifval546 = phi i64 [ 0, %then543 ], [ 0, %else544 ], !dbg !101
  %opts547 = load ptr, ptr %opts, align 8, !dbg !101
  %v.i64548 = ptrtoint ptr %opts547 to i64, !dbg !101
  %s.ptr549 = inttoptr i64 %v.i64548 to ptr, !dbg !101
  %field550 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr549, i32 0, i32 24, !dbg !101
  %enum_types_path = load i64, ptr %field550, align 8, !dbg !101
  %call551 = call i64 @len(i64 %enum_types_path), !dbg !101
  %gt552 = icmp sgt i64 %call551, 0, !dbg !101
  %gt.i64553 = zext i1 %gt552 to i64, !dbg !101
  %cond554 = trunc i64 %gt.i64553 to i1, !dbg !101
  br i1 %cond554, label %then555, label %else556, !dbg !101

then555:                                          ; preds = %merge545
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !101
  call void @__libc_exit(i32 1), !dbg !101
  br label %merge557, !dbg !101

else556:                                          ; preds = %merge545
  br label %merge557, !dbg !101

merge557:                                         ; preds = %else556, %then555
  %ifval558 = phi i64 [ 0, %then555 ], [ 0, %else556 ], !dbg !101
  %i559 = load i64, ptr %i, align 8, !dbg !103
  %a.i32560 = trunc i64 %i559 to i32, !dbg !103
  %call561 = call ptr @make_arg_string(i32 %a.i32560), !dbg !103
  %r.nat562 = ptrtoint ptr %call561 to i64, !dbg !103
  %opts563 = load ptr, ptr %opts, align 8, !dbg !103
  %v.i64564 = ptrtoint ptr %opts563 to i64, !dbg !103
  %s.ptr565 = inttoptr i64 %v.i64564 to ptr, !dbg !103
  %field566 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr565, i32 0, i32 24, !dbg !103
  store i64 %r.nat562, ptr %field566, align 8, !dbg !103
  %i567 = load i64, ptr %i, align 8, !dbg !104
  %a.i32568 = trunc i64 %i567 to i32, !dbg !104
  %call569 = call ptr @__vela_get_arg_cstr(i32 %a.i32568), !dbg !104
  %r.nat570 = ptrtoint ptr %call569 to i64, !dbg !104
  %opts571 = load ptr, ptr %opts, align 8, !dbg !104
  %v.i64572 = ptrtoint ptr %opts571 to i64, !dbg !104
  %s.ptr573 = inttoptr i64 %v.i64572 to ptr, !dbg !104
  %field574 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr573, i32 0, i32 25, !dbg !104
  store i64 %r.nat570, ptr %field574, align 8, !dbg !104
  %i575 = load i64, ptr %i, align 8, !dbg !105
  %add576 = add i64 %i575, 1, !dbg !105
  store i64 %add576, ptr %i, align 8, !dbg !105
  br label %while.cond, !dbg !102

post.cont577:                                     ; No predecessors!
  br label %merge535, !dbg !102

then581:                                          ; preds = %merge535
  %opts584 = load ptr, ptr %opts, align 8, !dbg !106
  %v.i64585 = ptrtoint ptr %opts584 to i64, !dbg !106
  %s.ptr586 = inttoptr i64 %v.i64585 to ptr, !dbg !106
  %field587 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr586, i32 0, i32 26, !dbg !106
  store i64 1, ptr %field587, align 8, !dbg !106
  %i588 = load i64, ptr %i, align 8, !dbg !107
  %add589 = add i64 %i588, 1, !dbg !107
  store i64 %add589, ptr %i, align 8, !dbg !107
  br label %while.cond, !dbg !108

else582:                                          ; preds = %merge535
  br label %merge583, !dbg !108

merge583:                                         ; preds = %else582, %post.cont590
  %ifval591 = phi i64 [ 0, %post.cont590 ], [ 0, %else582 ], !dbg !108
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !108
  %call592 = call i1 @starts_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !108
  %p.nat593 = zext i1 %call592 to i64, !dbg !108
  %cond594 = trunc i64 %p.nat593 to i1, !dbg !108
  br i1 %cond594, label %then595, label %else596, !dbg !108

post.cont590:                                     ; No predecessors!
  br label %merge583, !dbg !108

then595:                                          ; preds = %merge583
  %streq598 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !108
  %or.l599 = trunc i64 %streq598 to i1, !dbg !108
  br i1 %or.l599, label %or.merge601, label %or.rhs600, !dbg !108

else596:                                          ; preds = %merge583
  br label %merge597, !dbg !109

merge597:                                         ; preds = %else596, %merge612
  %ifval627 = phi i64 [ 0, %merge612 ], [ 0, %else596 ], !dbg !109
  %opts628 = load ptr, ptr %opts, align 8, !dbg !109
  %v.i64629 = ptrtoint ptr %opts628 to i64, !dbg !109
  %s.ptr630 = inttoptr i64 %v.i64629 to ptr, !dbg !109
  %field631 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr630, i32 0, i32 5, !dbg !109
  %link_inputs = load i64, ptr %field631, align 8, !dbg !109
  %call632 = call i64 @List.push(i64 %link_inputs, i64 %r.nat), !dbg !109
  %opts633 = load ptr, ptr %opts, align 8, !dbg !109
  %v.i64634 = ptrtoint ptr %opts633 to i64, !dbg !109
  %s.ptr635 = inttoptr i64 %v.i64634 to ptr, !dbg !109
  %field636 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr635, i32 0, i32 0, !dbg !109
  %input_path = load i64, ptr %field636, align 8, !dbg !109
  %streq637 = call i64 @str_eq(i64 %input_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !109
  %cond638 = trunc i64 %streq637 to i1, !dbg !109
  br i1 %cond638, label %then639, label %else640, !dbg !109

or.rhs600:                                        ; preds = %then595
  %streq602 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !108
  br label %or.merge601, !dbg !108

or.merge601:                                      ; preds = %or.rhs600, %then595
  %or603 = phi i64 [ 1, %then595 ], [ %streq602, %or.rhs600 ], !dbg !108
  %or.l604 = trunc i64 %or603 to i1, !dbg !108
  br i1 %or.l604, label %or.merge606, label %or.rhs605, !dbg !108

or.rhs605:                                        ; preds = %or.merge601
  %streq607 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !108
  br label %or.merge606, !dbg !108

or.merge606:                                      ; preds = %or.rhs605, %or.merge601
  %or608 = phi i64 [ 1, %or.merge601 ], [ %streq607, %or.rhs605 ], !dbg !108
  %cond609 = trunc i64 %or608 to i1, !dbg !108
  br i1 %cond609, label %then610, label %else611, !dbg !108

then610:                                          ; preds = %or.merge606
  %i613 = load i64, ptr %i, align 8, !dbg !108
  %add614 = add i64 %i613, 1, !dbg !108
  %argc615 = load i64, ptr %argc, align 8, !dbg !108
  %ge616 = icmp sge i64 %add614, %argc615, !dbg !108
  %ge.i64617 = zext i1 %ge616 to i64, !dbg !108
  %cond618 = trunc i64 %ge.i64617 to i1, !dbg !108
  br i1 %cond618, label %then619, label %else620, !dbg !108

else611:                                          ; preds = %or.merge606
  br label %merge612, !dbg !109

merge612:                                         ; preds = %else611, %post.cont625
  %ifval626 = phi i64 [ 0, %post.cont625 ], [ 0, %else611 ], !dbg !109
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !109
  call void @__libc_exit(i32 1), !dbg !109
  br label %merge597, !dbg !109

then619:                                          ; preds = %then610
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !108
  call void @__libc_exit(i32 1), !dbg !108
  br label %merge621, !dbg !108

else620:                                          ; preds = %then610
  br label %merge621, !dbg !108

merge621:                                         ; preds = %else620, %then619
  %ifval622 = phi i64 [ 0, %then619 ], [ 0, %else620 ], !dbg !108
  %i623 = load i64, ptr %i, align 8, !dbg !110
  %add624 = add i64 %i623, 2, !dbg !110
  store i64 %add624, ptr %i, align 8, !dbg !110
  br label %while.cond, !dbg !109

post.cont625:                                     ; No predecessors!
  br label %merge612, !dbg !109

then639:                                          ; preds = %merge597
  %opts642 = load ptr, ptr %opts, align 8, !dbg !111
  %v.i64643 = ptrtoint ptr %opts642 to i64, !dbg !111
  %s.ptr644 = inttoptr i64 %v.i64643 to ptr, !dbg !111
  %field645 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr644, i32 0, i32 0, !dbg !111
  store i64 %r.nat, ptr %field645, align 8, !dbg !111
  %i646 = load i64, ptr %i, align 8, !dbg !112
  %a.i32647 = trunc i64 %i646 to i32, !dbg !112
  %call648 = call ptr @__vela_get_arg_cstr(i32 %a.i32647), !dbg !112
  %r.nat649 = ptrtoint ptr %call648 to i64, !dbg !112
  %opts650 = load ptr, ptr %opts, align 8, !dbg !112
  %v.i64651 = ptrtoint ptr %opts650 to i64, !dbg !112
  %s.ptr652 = inttoptr i64 %v.i64651 to ptr, !dbg !112
  %field653 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr652, i32 0, i32 1, !dbg !112
  store i64 %r.nat649, ptr %field653, align 8, !dbg !112
  br label %merge641, !dbg !112

else640:                                          ; preds = %merge597
  br label %merge641, !dbg !112

merge641:                                         ; preds = %else640, %then639
  %ifval654 = phi i64 [ %r.nat649, %then639 ], [ 0, %else640 ], !dbg !112
  %i655 = load i64, ptr %i, align 8, !dbg !113
  %add656 = add i64 %i655, 1, !dbg !113
  store i64 %add656, ptr %i, align 8, !dbg !113
  br label %while.cond, !dbg !113
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

declare i64 @str_eq(ptr, ptr)

declare i64 @List.push(i64, i64)

declare i64 @len(ptr)

define internal i1 @is_valued_flag(ptr %0) !dbg !114 {
entry:
  %arg = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %arg, align 8, !dbg !19
  %arg1 = load ptr, ptr %arg, align 8, !dbg !19
  %v.i64 = ptrtoint ptr %arg1 to i64, !dbg !19
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !19
  %cond = trunc i64 %streq to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret i1 true, !dbg !115

else:                                             ; preds = %entry
  br label %merge, !dbg !115

merge:                                            ; preds = %else
  %arg2 = load ptr, ptr %arg, align 8, !dbg !115
  %v.i643 = ptrtoint ptr %arg2 to i64, !dbg !115
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !115
  %cond5 = trunc i64 %streq4 to i1, !dbg !115
  br i1 %cond5, label %then6, label %else7, !dbg !115

then6:                                            ; preds = %merge
  ret i1 true, !dbg !116

else7:                                            ; preds = %merge
  br label %merge8, !dbg !116

merge8:                                           ; preds = %else7
  %arg9 = load ptr, ptr %arg, align 8, !dbg !116
  %v.i6410 = ptrtoint ptr %arg9 to i64, !dbg !116
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !116
  %cond12 = trunc i64 %streq11 to i1, !dbg !116
  br i1 %cond12, label %then13, label %else14, !dbg !116

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !117

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !117

merge15:                                          ; preds = %else14
  %arg16 = load ptr, ptr %arg, align 8, !dbg !117
  %v.i6417 = ptrtoint ptr %arg16 to i64, !dbg !117
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !117
  %cond19 = trunc i64 %streq18 to i1, !dbg !117
  br i1 %cond19, label %then20, label %else21, !dbg !117

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !118

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !118

merge22:                                          ; preds = %else21
  %arg23 = load ptr, ptr %arg, align 8, !dbg !118
  %v.i6424 = ptrtoint ptr %arg23 to i64, !dbg !118
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !118
  %cond26 = trunc i64 %streq25 to i1, !dbg !118
  br i1 %cond26, label %then27, label %else28, !dbg !118

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !119

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !119

merge29:                                          ; preds = %else28
  %arg30 = load ptr, ptr %arg, align 8, !dbg !119
  %v.i6431 = ptrtoint ptr %arg30 to i64, !dbg !119
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !119
  %cond33 = trunc i64 %streq32 to i1, !dbg !119
  br i1 %cond33, label %then34, label %else35, !dbg !119

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !120

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !120

merge36:                                          ; preds = %else35
  %arg37 = load ptr, ptr %arg, align 8, !dbg !120
  %v.i6438 = ptrtoint ptr %arg37 to i64, !dbg !120
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !120
  %cond40 = trunc i64 %streq39 to i1, !dbg !120
  br i1 %cond40, label %then41, label %else42, !dbg !120

then41:                                           ; preds = %merge36
  ret i1 true, !dbg !121

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !121

merge43:                                          ; preds = %else42
  %arg44 = load ptr, ptr %arg, align 8, !dbg !121
  %v.i6445 = ptrtoint ptr %arg44 to i64, !dbg !121
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !121
  %cond47 = trunc i64 %streq46 to i1, !dbg !121
  br i1 %cond47, label %then48, label %else49, !dbg !121

then48:                                           ; preds = %merge43
  ret i1 true, !dbg !122

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !122

merge50:                                          ; preds = %else49
  %arg51 = load ptr, ptr %arg, align 8, !dbg !122
  %v.i6452 = ptrtoint ptr %arg51 to i64, !dbg !122
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !122
  %cond54 = trunc i64 %streq53 to i1, !dbg !122
  br i1 %cond54, label %then55, label %else56, !dbg !122

then55:                                           ; preds = %merge50
  ret i1 true, !dbg !123

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !123

merge57:                                          ; preds = %else56
  %arg58 = load ptr, ptr %arg, align 8, !dbg !123
  %v.i6459 = ptrtoint ptr %arg58 to i64, !dbg !123
  %streq60 = call i64 @str_eq(i64 %v.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !123
  %cond61 = trunc i64 %streq60 to i1, !dbg !123
  br i1 %cond61, label %then62, label %else63, !dbg !123

then62:                                           ; preds = %merge57
  ret i1 true, !dbg !124

else63:                                           ; preds = %merge57
  br label %merge64, !dbg !124

merge64:                                          ; preds = %else63
  %arg65 = load ptr, ptr %arg, align 8, !dbg !124
  %v.i6466 = ptrtoint ptr %arg65 to i64, !dbg !124
  %streq67 = call i64 @str_eq(i64 %v.i6466, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !124
  %cond68 = trunc i64 %streq67 to i1, !dbg !124
  br i1 %cond68, label %then69, label %else70, !dbg !124

then69:                                           ; preds = %merge64
  ret i1 true, !dbg !125

else70:                                           ; preds = %merge64
  br label %merge71, !dbg !125

merge71:                                          ; preds = %else70
  %arg72 = load ptr, ptr %arg, align 8, !dbg !125
  %v.i6473 = ptrtoint ptr %arg72 to i64, !dbg !125
  %streq74 = call i64 @str_eq(i64 %v.i6473, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !125
  %cond75 = trunc i64 %streq74 to i1, !dbg !125
  br i1 %cond75, label %then76, label %else77, !dbg !125

then76:                                           ; preds = %merge71
  ret i1 true, !dbg !126

else77:                                           ; preds = %merge71
  br label %merge78, !dbg !126

merge78:                                          ; preds = %else77
  %arg79 = load ptr, ptr %arg, align 8, !dbg !126
  %v.i6480 = ptrtoint ptr %arg79 to i64, !dbg !126
  %streq81 = call i64 @str_eq(i64 %v.i6480, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !126
  %cond82 = trunc i64 %streq81 to i1, !dbg !126
  br i1 %cond82, label %then83, label %else84, !dbg !126

then83:                                           ; preds = %merge78
  ret i1 true, !dbg !127

else84:                                           ; preds = %merge78
  br label %merge85, !dbg !127

merge85:                                          ; preds = %else84
  %arg86 = load ptr, ptr %arg, align 8, !dbg !127
  %v.i6487 = ptrtoint ptr %arg86 to i64, !dbg !127
  %streq88 = call i64 @str_eq(i64 %v.i6487, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !127
  %cond89 = trunc i64 %streq88 to i1, !dbg !127
  br i1 %cond89, label %then90, label %else91, !dbg !127

then90:                                           ; preds = %merge85
  ret i1 true, !dbg !128

else91:                                           ; preds = %merge85
  br label %merge92, !dbg !128

merge92:                                          ; preds = %else91
  %arg93 = load ptr, ptr %arg, align 8, !dbg !128
  %v.i6494 = ptrtoint ptr %arg93 to i64, !dbg !128
  %streq95 = call i64 @str_eq(i64 %v.i6494, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !128
  %cond96 = trunc i64 %streq95 to i1, !dbg !128
  br i1 %cond96, label %then97, label %else98, !dbg !128

then97:                                           ; preds = %merge92
  ret i1 true, !dbg !129

else98:                                           ; preds = %merge92
  br label %merge99, !dbg !129

merge99:                                          ; preds = %else98
  ret i1 false, !dbg !130
}

define internal void @compile_multi(i32 %0, ptr %1, ptr %2, i1 %3, i1 %4, ptr %5, ptr %6, i64 %7, ptr %8, i64 %9, ptr %10, i64 %11, ptr %12, ptr %13, ptr %14) !dbg !131 {
entry:
  %argc = alloca i64, align 8, !dbg !130
  %p.nat = sext i32 %0 to i64, !dbg !130
  store i64 %p.nat, ptr %argc, align 8, !dbg !130
  %emit_dir = alloca ptr, align 8, !dbg !130
  store ptr %1, ptr %emit_dir, align 8, !dbg !130
  %triple = alloca ptr, align 8, !dbg !130
  store ptr %2, ptr %triple, align 8, !dbg !130
  %typed_abi = alloca i64, align 8, !dbg !130
  %p.nat1 = zext i1 %3 to i64, !dbg !130
  store i64 %p.nat1, ptr %typed_abi, align 8, !dbg !130
  %test_mode = alloca i64, align 8, !dbg !130
  %p.nat2 = zext i1 %4 to i64, !dbg !130
  store i64 %p.nat2, ptr %test_mode, align 8, !dbg !130
  %test_filter = alloca ptr, align 8, !dbg !130
  store ptr %5, ptr %test_filter, align 8, !dbg !130
  %struct_types_path = alloca ptr, align 8, !dbg !130
  store ptr %6, ptr %struct_types_path, align 8, !dbg !130
  %struct_types_cstr = alloca i64, align 8, !dbg !130
  store i64 %7, ptr %struct_types_cstr, align 8, !dbg !130
  %func_types_path = alloca ptr, align 8, !dbg !130
  store ptr %8, ptr %func_types_path, align 8, !dbg !130
  %func_types_cstr = alloca i64, align 8, !dbg !130
  store i64 %9, ptr %func_types_cstr, align 8, !dbg !130
  %enum_types_path = alloca ptr, align 8, !dbg !130
  store ptr %10, ptr %enum_types_path, align 8, !dbg !130
  %enum_types_cstr = alloca i64, align 8, !dbg !130
  store i64 %11, ptr %enum_types_cstr, align 8, !dbg !130
  %emit_meta_dir = alloca ptr, align 8, !dbg !130
  store ptr %12, ptr %emit_meta_dir, align 8, !dbg !130
  %dep_meta_paths = alloca ptr, align 8, !dbg !130
  store ptr %13, ptr %dep_meta_paths, align 8, !dbg !130
  %dep_meta_cstrs = alloca ptr, align 8, !dbg !130
  store ptr %14, ptr %dep_meta_cstrs, align 8, !dbg !130
  %typed_abi3 = load i64, ptr %typed_abi, align 8, !dbg !130
  %cond = trunc i64 %typed_abi3 to i1, !dbg !130
  br i1 %cond, label %then, label %else, !dbg !130

then:                                             ; preds = %entry
  call void @abi_set_typed(i64 1), !dbg !130
  br label %merge, !dbg !130

else:                                             ; preds = %entry
  br label %merge, !dbg !130

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !130
  %manifest_content = alloca ptr, align 8, !dbg !160
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64), ptr %manifest_content, align 8, !dbg !160
    #dbg_declare(ptr %manifest_content, !133, !DIExpression(), !161)
  %struct_types_path4 = load ptr, ptr %struct_types_path, align 8, !dbg !160
  %v.i64 = ptrtoint ptr %struct_types_path4 to i64, !dbg !160
  %call = call i64 @len(i64 %v.i64), !dbg !160
  %gt = icmp sgt i64 %call, 0, !dbg !160
  %gt.i64 = zext i1 %gt to i64, !dbg !160
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !160
  br i1 %cond5, label %then6, label %else7, !dbg !160

then6:                                            ; preds = %merge
  %struct_types_cstr9 = load i64, ptr %struct_types_cstr, align 8, !dbg !162
  %struct_types_path10 = load ptr, ptr %struct_types_path, align 8, !dbg !162
  %v.i6411 = ptrtoint ptr %struct_types_path10 to i64, !dbg !162
  %call12 = call i64 @read_struct_types_file(i64 %struct_types_cstr9, i64 %v.i6411), !dbg !162
  store i64 %call12, ptr %manifest_content, align 8, !dbg !162
  br label %merge8, !dbg !162

else7:                                            ; preds = %merge
  br label %merge8, !dbg !162

merge8:                                           ; preds = %else7, %then6
  %ifval13 = phi i64 [ %call12, %then6 ], [ 0, %else7 ], !dbg !162
  %func_manifest_content = alloca ptr, align 8, !dbg !163
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64), ptr %func_manifest_content, align 8, !dbg !163
    #dbg_declare(ptr %func_manifest_content, !134, !DIExpression(), !164)
  %func_types_path14 = load ptr, ptr %func_types_path, align 8, !dbg !163
  %v.i6415 = ptrtoint ptr %func_types_path14 to i64, !dbg !163
  %call16 = call i64 @len(i64 %v.i6415), !dbg !163
  %gt17 = icmp sgt i64 %call16, 0, !dbg !163
  %gt.i6418 = zext i1 %gt17 to i64, !dbg !163
  %cond19 = trunc i64 %gt.i6418 to i1, !dbg !163
  br i1 %cond19, label %then20, label %else21, !dbg !163

then20:                                           ; preds = %merge8
  %func_types_cstr23 = load i64, ptr %func_types_cstr, align 8, !dbg !165
  %func_types_path24 = load ptr, ptr %func_types_path, align 8, !dbg !165
  %v.i6425 = ptrtoint ptr %func_types_path24 to i64, !dbg !165
  %call26 = call i64 @read_func_types_file(i64 %func_types_cstr23, i64 %v.i6425), !dbg !165
  store i64 %call26, ptr %func_manifest_content, align 8, !dbg !165
  br label %merge22, !dbg !165

else21:                                           ; preds = %merge8
  br label %merge22, !dbg !165

merge22:                                          ; preds = %else21, %then20
  %ifval27 = phi i64 [ %call26, %then20 ], [ 0, %else21 ], !dbg !165
  %enum_manifest_content = alloca ptr, align 8, !dbg !166
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64), ptr %enum_manifest_content, align 8, !dbg !166
    #dbg_declare(ptr %enum_manifest_content, !135, !DIExpression(), !167)
  %enum_types_path28 = load ptr, ptr %enum_types_path, align 8, !dbg !166
  %v.i6429 = ptrtoint ptr %enum_types_path28 to i64, !dbg !166
  %call30 = call i64 @len(i64 %v.i6429), !dbg !166
  %gt31 = icmp sgt i64 %call30, 0, !dbg !166
  %gt.i6432 = zext i1 %gt31 to i64, !dbg !166
  %cond33 = trunc i64 %gt.i6432 to i1, !dbg !166
  br i1 %cond33, label %then34, label %else35, !dbg !166

then34:                                           ; preds = %merge22
  %enum_types_cstr37 = load i64, ptr %enum_types_cstr, align 8, !dbg !168
  %enum_types_path38 = load ptr, ptr %enum_types_path, align 8, !dbg !168
  %v.i6439 = ptrtoint ptr %enum_types_path38 to i64, !dbg !168
  %call40 = call i64 @read_enum_types_file(i64 %enum_types_cstr37, i64 %v.i6439), !dbg !168
  store i64 %call40, ptr %enum_manifest_content, align 8, !dbg !168
  br label %merge36, !dbg !168

else35:                                           ; preds = %merge22
  br label %merge36, !dbg !168

merge36:                                          ; preds = %else35, %then34
  %ifval41 = phi i64 [ %call40, %then34 ], [ 0, %else35 ], !dbg !168
  %dep_meta_count = alloca i64, align 8, !dbg !169
  %dep_meta_paths42 = load i64, ptr %dep_meta_paths, align 8, !dbg !169
  %call43 = call i64 @List.len(i64 %dep_meta_paths42), !dbg !169
  store i64 %call43, ptr %dep_meta_count, align 8, !dbg !169
    #dbg_declare(ptr %dep_meta_count, !136, !DIExpression(), !170)
  %dep_meta_contents = alloca i64, align 8, !dbg !171
  %call44 = call i64 @List.new(), !dbg !171
  store i64 %call44, ptr %dep_meta_contents, align 8, !dbg !171
    #dbg_declare(ptr %dep_meta_contents, !137, !DIExpression(), !172)
  %dmi = alloca i64, align 8, !dbg !173
  store i64 0, ptr %dmi, align 8, !dbg !173
    #dbg_declare(ptr %dmi, !138, !DIExpression(), !174)
  br label %while.cond, !dbg !175

while.cond:                                       ; preds = %while.body, %merge36
  %dmi45 = load i64, ptr %dmi, align 8, !dbg !175
  %dep_meta_count46 = load i64, ptr %dep_meta_count, align 8, !dbg !175
  %lt = icmp slt i64 %dmi45, %dep_meta_count46, !dbg !175
  %lt.i64 = zext i1 %lt to i64, !dbg !175
  %cond47 = trunc i64 %lt.i64 to i1, !dbg !175
  br i1 %cond47, label %while.body, label %while.end, !dbg !175

while.body:                                       ; preds = %while.cond
  %dep_meta_paths48 = load i64, ptr %dep_meta_paths, align 8, !dbg !176
  %dmi49 = load i64, ptr %dmi, align 8, !dbg !176
  %idx = call i64 @List.__index(i64 %dep_meta_paths48, i64 %dmi49), !dbg !176
  %dm_path = alloca i64, align 8, !dbg !176
  store i64 %idx, ptr %dm_path, align 8, !dbg !176
    #dbg_declare(ptr %dm_path, !139, !DIExpression(), !177)
  %dep_meta_cstrs50 = load i64, ptr %dep_meta_cstrs, align 8, !dbg !178
  %dmi51 = load i64, ptr %dmi, align 8, !dbg !178
  %idx52 = call i64 @List.__index(i64 %dep_meta_cstrs50, i64 %dmi51), !dbg !178
  %dm_cstr = alloca i64, align 8, !dbg !178
  store i64 %idx52, ptr %dm_cstr, align 8, !dbg !178
    #dbg_declare(ptr %dm_cstr, !140, !DIExpression(), !179)
  %call53 = call i64 @read_dep_meta_file(i64 %idx52, i64 %idx), !dbg !180
  %dm_content = alloca i64, align 8, !dbg !180
  store i64 %call53, ptr %dm_content, align 8, !dbg !180
    #dbg_declare(ptr %dm_content, !141, !DIExpression(), !181)
  %dep_meta_contents54 = load i64, ptr %dep_meta_contents, align 8, !dbg !180
  %call55 = call i64 @List.push(i64 %dep_meta_contents54, i64 %call53), !dbg !180
  %dmi56 = load i64, ptr %dmi, align 8, !dbg !182
  %add = add i64 %dmi56, 1, !dbg !182
  store i64 %add, ptr %dmi, align 8, !dbg !182
  br label %while.cond, !dbg !182

while.end:                                        ; preds = %while.cond
  %file_count = alloca i64, align 8, !dbg !183
  store i64 0, ptr %file_count, align 8, !dbg !183
    #dbg_declare(ptr %file_count, !142, !DIExpression(), !184)
  %error_count = alloca i64, align 8, !dbg !185
  store i64 0, ptr %error_count, align 8, !dbg !185
    #dbg_declare(ptr %error_count, !143, !DIExpression(), !186)
  %i = alloca i64, align 8, !dbg !187
  store i64 1, ptr %i, align 8, !dbg !187
    #dbg_declare(ptr %i, !144, !DIExpression(), !188)
  br label %while.cond57, !dbg !189

while.cond57:                                     ; preds = %merge249, %then109, %then80, %then70, %while.end
  %i60 = load i64, ptr %i, align 8, !dbg !189
  %argc61 = load i64, ptr %argc, align 8, !dbg !189
  %lt62 = icmp slt i64 %i60, %argc61, !dbg !189
  %lt.i6463 = zext i1 %lt62 to i64, !dbg !189
  %cond64 = trunc i64 %lt.i6463 to i1, !dbg !189
  br i1 %cond64, label %while.body58, label %while.end59, !dbg !189

while.body58:                                     ; preds = %while.cond57
  %i65 = load i64, ptr %i, align 8, !dbg !190
  %a.i32 = trunc i64 %i65 to i32, !dbg !190
  %call66 = call ptr @make_arg_string(i32 %a.i32), !dbg !190
  %r.nat = ptrtoint ptr %call66 to i64, !dbg !190
  %arg = alloca i64, align 8, !dbg !190
  store i64 %r.nat, ptr %arg, align 8, !dbg !190
    #dbg_declare(ptr %arg, !145, !DIExpression(), !191)
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !190
  %call67 = call i1 @is_valued_flag(ptr %a.ptr), !dbg !190
  %p.nat68 = zext i1 %call67 to i64, !dbg !190
  %cond69 = trunc i64 %p.nat68 to i1, !dbg !190
  br i1 %cond69, label %then70, label %else71, !dbg !190

while.end59:                                      ; preds = %while.cond57
  %file_count258 = load i64, ptr %file_count, align 8, !dbg !192
  %eq = icmp eq i64 %file_count258, 0, !dbg !192
  %eq.i64 = zext i1 %eq to i64, !dbg !192
  %cond259 = trunc i64 %eq.i64 to i1, !dbg !192
  br i1 %cond259, label %then260, label %else261, !dbg !192

then70:                                           ; preds = %while.body58
  %i73 = load i64, ptr %i, align 8, !dbg !193
  %add74 = add i64 %i73, 2, !dbg !193
  store i64 %add74, ptr %i, align 8, !dbg !193
  br label %while.cond57, !dbg !194

else71:                                           ; preds = %while.body58
  br label %merge72, !dbg !194

merge72:                                          ; preds = %else71, %post.cont
  %ifval75 = phi i64 [ 0, %post.cont ], [ 0, %else71 ], !dbg !194
  %a.ptr76 = inttoptr i64 %r.nat to ptr, !dbg !194
  %call77 = call i1 @starts_with(ptr %a.ptr76, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64) to ptr)), !dbg !194
  %p.nat78 = zext i1 %call77 to i64, !dbg !194
  %cond79 = trunc i64 %p.nat78 to i1, !dbg !194
  br i1 %cond79, label %then80, label %else81, !dbg !194

post.cont:                                        ; No predecessors!
  br label %merge72, !dbg !194

then80:                                           ; preds = %merge72
  %i83 = load i64, ptr %i, align 8, !dbg !195
  %add84 = add i64 %i83, 1, !dbg !195
  store i64 %add84, ptr %i, align 8, !dbg !195
  br label %while.cond57, !dbg !196

else81:                                           ; preds = %merge72
  br label %merge82, !dbg !196

merge82:                                          ; preds = %else81, %post.cont85
  %ifval86 = phi i64 [ 0, %post.cont85 ], [ 0, %else81 ], !dbg !196
  %fpath = alloca i64, align 8, !dbg !197
  store i64 %r.nat, ptr %fpath, align 8, !dbg !197
    #dbg_declare(ptr %fpath, !146, !DIExpression(), !198)
  %i87 = load i64, ptr %i, align 8, !dbg !199
  %a.i3288 = trunc i64 %i87 to i32, !dbg !199
  %call89 = call ptr @__vela_get_arg_cstr(i32 %a.i3288), !dbg !199
  %r.nat90 = ptrtoint ptr %call89 to i64, !dbg !199
  %fcstr = alloca i64, align 8, !dbg !199
  store i64 %r.nat90, ptr %fcstr, align 8, !dbg !199
    #dbg_declare(ptr %fcstr, !147, !DIExpression(), !200)
  %file_count91 = load i64, ptr %file_count, align 8, !dbg !201
  %add92 = add i64 %file_count91, 1, !dbg !201
  store i64 %add92, ptr %file_count, align 8, !dbg !201
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr)), !dbg !201
  %file_count93 = load i64, ptr %file_count, align 8, !dbg !201
  %call94 = call ptr @__vela_i64_to_string(i64 %file_count93), !dbg !201
  %r.nat95 = ptrtoint ptr %call94 to i64, !dbg !201
  %a.ptr96 = inttoptr i64 %r.nat95 to ptr, !dbg !201
  call void @eprint(ptr %a.ptr96), !dbg !201
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr)), !dbg !201
  %a.ptr97 = inttoptr i64 %r.nat to ptr, !dbg !201
  call void @eprintln(ptr %a.ptr97), !dbg !201
  %call98 = call i64 @read_file(i64 %r.nat90, i64 %r.nat), !dbg !202
  %fsource = alloca i64, align 8, !dbg !202
  store i64 %call98, ptr %fsource, align 8, !dbg !202
    #dbg_declare(ptr %fsource, !148, !DIExpression(), !203)
  %fparser = alloca i64, align 8, !dbg !204
  %call99 = call i64 @Parser.new(i64 %call98, i64 %r.nat), !dbg !204
  store i64 %call99, ptr %fparser, align 8, !dbg !204
    #dbg_declare(ptr %fparser, !149, !DIExpression(), !205)
  %fdecls = alloca i64, align 8, !dbg !206
  %call100 = call i64 @List.new(), !dbg !206
  store i64 %call100, ptr %fdecls, align 8, !dbg !206
    #dbg_declare(ptr %fdecls, !150, !DIExpression(), !207)
  %fparser101 = load i64, ptr %fparser, align 8, !dbg !206
  %fdecls102 = load i64, ptr %fdecls, align 8, !dbg !206
  %call103 = call i64 @Parser.parse_file(i64 %fparser101, i64 %r.nat, i64 %fdecls102), !dbg !206
  %fparser104 = load i64, ptr %fparser, align 8, !dbg !206
  %call105 = call i64 @Parser.error_count(i64 %fparser104), !dbg !206
  %gt106 = icmp sgt i64 %call105, 0, !dbg !206
  %gt.i64107 = zext i1 %gt106 to i64, !dbg !206
  %cond108 = trunc i64 %gt.i64107 to i1, !dbg !206
  br i1 %cond108, label %then109, label %else110, !dbg !206

post.cont85:                                      ; No predecessors!
  br label %merge82, !dbg !196

then109:                                          ; preds = %merge82
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr)), !dbg !206
  %a.ptr112 = inttoptr i64 %r.nat to ptr, !dbg !206
  call void @eprintln(ptr %a.ptr112), !dbg !206
  %error_count113 = load i64, ptr %error_count, align 8, !dbg !208
  %add114 = add i64 %error_count113, 1, !dbg !208
  store i64 %add114, ptr %error_count, align 8, !dbg !208
  %i115 = load i64, ptr %i, align 8, !dbg !209
  %add116 = add i64 %i115, 1, !dbg !209
  store i64 %add116, ptr %i, align 8, !dbg !209
  br label %while.cond57, !dbg !210

else110:                                          ; preds = %merge82
  br label %merge111, !dbg !210

merge111:                                         ; preds = %else110, %post.cont117
  %ifval118 = phi i64 [ 0, %post.cont117 ], [ 0, %else110 ], !dbg !210
  call void @reset_isolated_registry(), !dbg !210
  call void @reset_capabilities_registry(), !dbg !210
  %fctx = alloca i64, align 8, !dbg !211
  %triple119 = load ptr, ptr %triple, align 8, !dbg !211
  %v.i64120 = ptrtoint ptr %triple119 to i64, !dbg !211
  %call121 = call i64 @CodegenCtx.new(i64 %r.nat, i64 %v.i64120), !dbg !211
  store i64 %call121, ptr %fctx, align 8, !dbg !211
    #dbg_declare(ptr %fctx, !151, !DIExpression(), !212)
  %test_mode122 = load i64, ptr %test_mode, align 8, !dbg !211
  %cond123 = trunc i64 %test_mode122 to i1, !dbg !211
  br i1 %cond123, label %then124, label %else125, !dbg !211

post.cont117:                                     ; No predecessors!
  br label %merge111, !dbg !210

then124:                                          ; preds = %merge111
  %fctx127 = load i64, ptr %fctx, align 8, !dbg !213
  %xm.ptr = inttoptr i64 %fctx127 to ptr, !dbg !213
  %fset = call i64 @CodegenCtx.__field_set_test_mode(ptr %xm.ptr, i64 1), !dbg !213
  %test_filter128 = load ptr, ptr %test_filter, align 8, !dbg !214
  %v.i64129 = ptrtoint ptr %test_filter128 to i64, !dbg !214
  %fctx130 = load i64, ptr %fctx, align 8, !dbg !214
  %xm.ptr131 = inttoptr i64 %fctx130 to ptr, !dbg !214
  %fset132 = call i64 @CodegenCtx.__field_set_test_filter(ptr %xm.ptr131, i64 %v.i64129), !dbg !214
  br label %merge126, !dbg !214

else125:                                          ; preds = %merge111
  br label %merge126, !dbg !214

merge126:                                         ; preds = %else125, %then124
  %ifval133 = phi i64 [ %v.i64129, %then124 ], [ 0, %else125 ], !dbg !214
  %fctx134 = load i64, ptr %fctx, align 8, !dbg !214
  %call135 = call i64 @register_all_enum_types(i64 %fctx134), !dbg !214
  %manifest_content136 = load ptr, ptr %manifest_content, align 8, !dbg !214
  %v.i64137 = ptrtoint ptr %manifest_content136 to i64, !dbg !214
  %call138 = call i64 @len(i64 %v.i64137), !dbg !214
  %gt139 = icmp sgt i64 %call138, 0, !dbg !214
  %gt.i64140 = zext i1 %gt139 to i64, !dbg !214
  %cond141 = trunc i64 %gt.i64140 to i1, !dbg !214
  br i1 %cond141, label %then142, label %else143, !dbg !214

then142:                                          ; preds = %merge126
  %fctx145 = load i64, ptr %fctx, align 8, !dbg !214
  %manifest_content146 = load ptr, ptr %manifest_content, align 8, !dbg !214
  %v.i64147 = ptrtoint ptr %manifest_content146 to i64, !dbg !214
  %call148 = call i64 @load_struct_types_manifest(i64 %fctx145, i64 %v.i64147), !dbg !214
  br label %merge144, !dbg !214

else143:                                          ; preds = %merge126
  br label %merge144, !dbg !214

merge144:                                         ; preds = %else143, %then142
  %ifval149 = phi i64 [ %call148, %then142 ], [ 0, %else143 ], !dbg !214
  %func_manifest_content150 = load ptr, ptr %func_manifest_content, align 8, !dbg !214
  %v.i64151 = ptrtoint ptr %func_manifest_content150 to i64, !dbg !214
  %call152 = call i64 @len(i64 %v.i64151), !dbg !214
  %gt153 = icmp sgt i64 %call152, 0, !dbg !214
  %gt.i64154 = zext i1 %gt153 to i64, !dbg !214
  %cond155 = trunc i64 %gt.i64154 to i1, !dbg !214
  br i1 %cond155, label %then156, label %else157, !dbg !214

then156:                                          ; preds = %merge144
  %fctx159 = load i64, ptr %fctx, align 8, !dbg !214
  %func_manifest_content160 = load ptr, ptr %func_manifest_content, align 8, !dbg !214
  %v.i64161 = ptrtoint ptr %func_manifest_content160 to i64, !dbg !214
  %call162 = call i64 @load_func_types_manifest(i64 %fctx159, i64 %v.i64161), !dbg !214
  br label %merge158, !dbg !214

else157:                                          ; preds = %merge144
  br label %merge158, !dbg !214

merge158:                                         ; preds = %else157, %then156
  %ifval163 = phi i64 [ %call162, %then156 ], [ 0, %else157 ], !dbg !214
  %enum_manifest_content164 = load ptr, ptr %enum_manifest_content, align 8, !dbg !214
  %v.i64165 = ptrtoint ptr %enum_manifest_content164 to i64, !dbg !214
  %call166 = call i64 @len(i64 %v.i64165), !dbg !214
  %gt167 = icmp sgt i64 %call166, 0, !dbg !214
  %gt.i64168 = zext i1 %gt167 to i64, !dbg !214
  %cond169 = trunc i64 %gt.i64168 to i1, !dbg !214
  br i1 %cond169, label %then170, label %else171, !dbg !214

then170:                                          ; preds = %merge158
  %fctx173 = load i64, ptr %fctx, align 8, !dbg !214
  %enum_manifest_content174 = load ptr, ptr %enum_manifest_content, align 8, !dbg !214
  %v.i64175 = ptrtoint ptr %enum_manifest_content174 to i64, !dbg !214
  %call176 = call i64 @load_enum_types_manifest(i64 %fctx173, i64 %v.i64175), !dbg !214
  br label %merge172, !dbg !214

else171:                                          ; preds = %merge158
  br label %merge172, !dbg !214

merge172:                                         ; preds = %else171, %then170
  %ifval177 = phi i64 [ %call176, %then170 ], [ 0, %else171 ], !dbg !214
  %dmi2 = alloca i64, align 8, !dbg !215
  store i64 0, ptr %dmi2, align 8, !dbg !215
    #dbg_declare(ptr %dmi2, !152, !DIExpression(), !216)
  br label %while.cond178, !dbg !217

while.cond178:                                    ; preds = %merge195, %merge172
  %dmi2181 = load i64, ptr %dmi2, align 8, !dbg !217
  %dep_meta_count182 = load i64, ptr %dep_meta_count, align 8, !dbg !217
  %lt183 = icmp slt i64 %dmi2181, %dep_meta_count182, !dbg !217
  %lt.i64184 = zext i1 %lt183 to i64, !dbg !217
  %cond185 = trunc i64 %lt.i64184 to i1, !dbg !217
  br i1 %cond185, label %while.body179, label %while.end180, !dbg !217

while.body179:                                    ; preds = %while.cond178
  %dep_meta_contents186 = load i64, ptr %dep_meta_contents, align 8, !dbg !218
  %dmi2187 = load i64, ptr %dmi2, align 8, !dbg !218
  %idx188 = call i64 @List.__index(i64 %dep_meta_contents186, i64 %dmi2187), !dbg !218
  %dmc = alloca i64, align 8, !dbg !218
  store i64 %idx188, ptr %dmc, align 8, !dbg !218
    #dbg_declare(ptr %dmc, !153, !DIExpression(), !219)
  %call189 = call i64 @List.len(i64 %idx188), !dbg !218
  %gt190 = icmp sgt i64 %call189, 0, !dbg !218
  %gt.i64191 = zext i1 %gt190 to i64, !dbg !218
  %cond192 = trunc i64 %gt.i64191 to i1, !dbg !218
  br i1 %cond192, label %then193, label %else194, !dbg !218

while.end180:                                     ; preds = %while.cond178
  %fdecls201 = load i64, ptr %fdecls, align 8, !dbg !220
  %call202 = call i64 @run_async_synth(i64 %fdecls201), !dbg !220
  %fctx203 = load i64, ptr %fctx, align 8, !dbg !220
  %fdecls204 = load i64, ptr %fdecls, align 8, !dbg !220
  %call205 = call i64 @codegen_decls(i64 %fctx203, i64 %fdecls204), !dbg !220
  %fctx206 = load i64, ptr %fctx, align 8, !dbg !220
  %xm.ptr207 = inttoptr i64 %fctx206 to ptr, !dbg !220
  %fget = call i64 @CodegenCtx.__field_get_errors(ptr %xm.ptr207), !dbg !220
  %gt208 = icmp sgt i64 %fget, 0, !dbg !220
  %gt.i64209 = zext i1 %gt208 to i64, !dbg !220
  %cond210 = trunc i64 %gt.i64209 to i1, !dbg !220
  br i1 %cond210, label %then211, label %else212, !dbg !220

then193:                                          ; preds = %while.body179
  %fctx196 = load i64, ptr %fctx, align 8, !dbg !218
  %call197 = call i64 @load_vlmeta(i64 %fctx196, i64 %idx188), !dbg !218
  br label %merge195, !dbg !218

else194:                                          ; preds = %while.body179
  br label %merge195, !dbg !218

merge195:                                         ; preds = %else194, %then193
  %ifval198 = phi i64 [ %call197, %then193 ], [ 0, %else194 ], !dbg !218
  %dmi2199 = load i64, ptr %dmi2, align 8, !dbg !220
  %add200 = add i64 %dmi2199, 1, !dbg !220
  store i64 %add200, ptr %dmi2, align 8, !dbg !220
  br label %while.cond178, !dbg !220

then211:                                          ; preds = %while.end180
  %error_count214 = load i64, ptr %error_count, align 8, !dbg !221
  %add215 = add i64 %error_count214, 1, !dbg !221
  store i64 %add215, ptr %error_count, align 8, !dbg !221
  br label %merge213, !dbg !221

else212:                                          ; preds = %while.end180
  br label %merge213, !dbg !221

merge213:                                         ; preds = %else212, %then211
  %ifval216 = phi i64 [ %add215, %then211 ], [ 0, %else212 ], !dbg !221
  %emit_meta_dir217 = load ptr, ptr %emit_meta_dir, align 8, !dbg !221
  %v.i64218 = ptrtoint ptr %emit_meta_dir217 to i64, !dbg !221
  %call219 = call i64 @len(i64 %v.i64218), !dbg !221
  %gt220 = icmp sgt i64 %call219, 0, !dbg !221
  %gt.i64221 = zext i1 %gt220 to i64, !dbg !221
  %cond222 = trunc i64 %gt.i64221 to i1, !dbg !221
  br i1 %cond222, label %then223, label %else224, !dbg !221

then223:                                          ; preds = %merge213
  %emit_meta_dir226 = load ptr, ptr %emit_meta_dir, align 8, !dbg !222
  %v.i64227 = ptrtoint ptr %emit_meta_dir226 to i64, !dbg !222
  %call228 = call i64 @make_meta_path(i64 %v.i64227, i64 %r.nat), !dbg !222
  %meta_path = alloca i64, align 8, !dbg !222
  store i64 %call228, ptr %meta_path, align 8, !dbg !222
    #dbg_declare(ptr %meta_path, !154, !DIExpression(), !223)
  %fctx229 = load i64, ptr %fctx, align 8, !dbg !224
  %call230 = call i64 @codegen_target_is_bare_metal(i64 %fctx229), !dbg !224
  %is_bm = alloca i64, align 8, !dbg !224
  store i64 %call230, ptr %is_bm, align 8, !dbg !224
    #dbg_declare(ptr %is_bm, !155, !DIExpression(), !225)
  %fdecls231 = load i64, ptr %fdecls, align 8, !dbg !224
  %call232 = call i64 @emit_vlmeta(i64 %fdecls231, i64 %call228, i64 %call230), !dbg !224
  br label %merge225, !dbg !224

else224:                                          ; preds = %merge213
  br label %merge225, !dbg !224

merge225:                                         ; preds = %else224, %then223
  %ifval233 = phi i64 [ %call232, %then223 ], [ 0, %else224 ], !dbg !224
  %fctx234 = load i64, ptr %fctx, align 8, !dbg !224
  %call235 = call i64 @CodegenCtx.finalize_debug(i64 %fctx234), !dbg !224
  %emit_dir236 = load ptr, ptr %emit_dir, align 8, !dbg !226
  %v.i64237 = ptrtoint ptr %emit_dir236 to i64, !dbg !226
  %call238 = call i64 @make_output_path(i64 %v.i64237, i64 %r.nat), !dbg !226
  %fout = alloca i64, align 8, !dbg !226
  store i64 %call238, ptr %fout, align 8, !dbg !226
    #dbg_declare(ptr %fout, !156, !DIExpression(), !227)
  %fctx239 = load i64, ptr %fctx, align 8, !dbg !228
  %call240 = call i64 @CodegenCtx.get_module(i64 %fctx239), !dbg !228
  %fm = alloca i64, align 8, !dbg !228
  store i64 %call240, ptr %fm, align 8, !dbg !228
    #dbg_declare(ptr %fm, !157, !DIExpression(), !229)
  %call241 = call ptr @__vela_page_alloc(i64 8), !dbg !230
  %r.nat242 = ptrtoint ptr %call241 to i64, !dbg !230
  %ferr = alloca i64, align 8, !dbg !230
  store i64 %r.nat242, ptr %ferr, align 8, !dbg !230
    #dbg_declare(ptr %ferr, !158, !DIExpression(), !231)
  %a.ptr243 = inttoptr i64 %r.nat242 to ptr, !dbg !230
  call void @__vela_store_byte(ptr %a.ptr243, i64 0, i64 0), !dbg !230
  %a.ptr244 = inttoptr i64 %call238 to ptr, !dbg !232
  %call245 = call i64 @LLVMPrintModuleToFile(i64 %call240, ptr %a.ptr244, i64 %r.nat242), !dbg !232
  %frc = alloca i64, align 8, !dbg !232
  store i64 %call245, ptr %frc, align 8, !dbg !232
    #dbg_declare(ptr %frc, !159, !DIExpression(), !233)
  %ne = icmp ne i64 %call245, 0, !dbg !232
  %ne.i64 = zext i1 %ne to i64, !dbg !232
  %cond246 = trunc i64 %ne.i64 to i1, !dbg !232
  br i1 %cond246, label %then247, label %else248, !dbg !232

then247:                                          ; preds = %merge225
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr)), !dbg !232
  %a.ptr250 = inttoptr i64 %call238 to ptr, !dbg !232
  call void @eprintln(ptr %a.ptr250), !dbg !232
  %error_count251 = load i64, ptr %error_count, align 8, !dbg !234
  %add252 = add i64 %error_count251, 1, !dbg !234
  store i64 %add252, ptr %error_count, align 8, !dbg !234
  br label %merge249, !dbg !234

else248:                                          ; preds = %merge225
  br label %merge249, !dbg !234

merge249:                                         ; preds = %else248, %then247
  %ifval253 = phi i64 [ %add252, %then247 ], [ 0, %else248 ], !dbg !234
  %fctx254 = load i64, ptr %fctx, align 8, !dbg !234
  %call255 = call i64 @CodegenCtx.dispose(i64 %fctx254), !dbg !234
  %i256 = load i64, ptr %i, align 8, !dbg !192
  %add257 = add i64 %i256, 1, !dbg !192
  store i64 %add257, ptr %i, align 8, !dbg !192
  br label %while.cond57, !dbg !192

then260:                                          ; preds = %while.end59
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr)), !dbg !192
  call void @__libc_exit(i32 1), !dbg !192
  br label %merge262, !dbg !192

else261:                                          ; preds = %while.end59
  br label %merge262, !dbg !192

merge262:                                         ; preds = %else261, %then260
  %ifval263 = phi i64 [ 0, %then260 ], [ 0, %else261 ], !dbg !192
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64) to ptr)), !dbg !192
  %file_count264 = load i64, ptr %file_count, align 8, !dbg !192
  %call265 = call ptr @__vela_i64_to_string(i64 %file_count264), !dbg !192
  %r.nat266 = ptrtoint ptr %call265 to i64, !dbg !192
  %a.ptr267 = inttoptr i64 %r.nat266 to ptr, !dbg !192
  call void @eprint(ptr %a.ptr267), !dbg !192
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr)), !dbg !192
  %error_count268 = load i64, ptr %error_count, align 8, !dbg !192
  %gt269 = icmp sgt i64 %error_count268, 0, !dbg !192
  %gt.i64270 = zext i1 %gt269 to i64, !dbg !192
  %cond271 = trunc i64 %gt.i64270 to i1, !dbg !192
  br i1 %cond271, label %then272, label %else273, !dbg !192

then272:                                          ; preds = %merge262
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !192
  %error_count275 = load i64, ptr %error_count, align 8, !dbg !192
  %call276 = call ptr @__vela_i64_to_string(i64 %error_count275), !dbg !192
  %r.nat277 = ptrtoint ptr %call276 to i64, !dbg !192
  %a.ptr278 = inttoptr i64 %r.nat277 to ptr, !dbg !192
  call void @eprint(ptr %a.ptr278), !dbg !192
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr)), !dbg !192
  call void @__libc_exit(i32 1), !dbg !192
  br label %merge274, !dbg !192

else273:                                          ; preds = %merge262
  br label %merge274, !dbg !192

merge274:                                         ; preds = %else273, %then272
  %ifval279 = phi i64 [ 0, %then272 ], [ 0, %else273 ], !dbg !192
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !192
  ret void, !dbg !192
}

declare i64 @read_struct_types_file(i64, i64)

declare i64 @read_func_types_file(i64, i64)

declare i64 @read_enum_types_file(i64, i64)

declare i64 @List.len(i64)

declare i64 @List.__index(i64, i64)

declare i64 @read_dep_meta_file(i64, i64)

declare i64 @read_file(i64, i64)

declare i64 @Parser.new(i64, i64)

declare i64 @Parser.parse_file(i64, i64, i64)

declare i64 @Parser.error_count(i64)

declare i64 @CodegenCtx.new(i64, i64)

declare i64 @CodegenCtx.__field_set_test_mode(i64, i64)

declare i64 @CodegenCtx.__field_set_test_filter(i64, i64)

declare i64 @register_all_enum_types(i64)

declare i64 @load_struct_types_manifest(i64, i64)

declare i64 @load_func_types_manifest(i64, i64)

declare i64 @load_enum_types_manifest(i64, i64)

declare i64 @load_vlmeta(i64, i64)

declare i64 @run_async_synth(i64)

declare i64 @codegen_decls(i64, i64)

declare i64 @CodegenCtx.__field_get_errors(i64)

declare i64 @make_meta_path(i64, i64)

declare i64 @codegen_target_is_bare_metal(i64)

declare i64 @emit_vlmeta(i64, i64, i64)

declare i64 @CodegenCtx.finalize_debug(i64)

declare i64 @make_output_path(i64, i64)

declare i64 @CodegenCtx.get_module(i64)

declare i64 @CodegenCtx.dispose(i64)

define void @__vela_user_main() !dbg !235 {
entry:
  %call = call i32 @__vela_get_argc(), !dbg !335
  %p.nat = sext i32 %call to i64, !dbg !335
  %argc = alloca i64, align 8, !dbg !335
  store i64 %p.nat, ptr %argc, align 8, !dbg !335
    #dbg_declare(ptr %argc, !237, !DIExpression(), !336)
  %lt = icmp slt i64 %p.nat, 2, !dbg !335
  %lt.i64 = zext i1 %lt to i64, !dbg !335
  %cond = trunc i64 %lt.i64 to i1, !dbg !335
  br i1 %cond, label %then, label %else, !dbg !335

then:                                             ; preds = %entry
  %call1 = call i64 @print_usage(), !dbg !335
  call void @__libc_exit(i32 1), !dbg !335
  br label %merge, !dbg !335

else:                                             ; preds = %entry
  br label %merge, !dbg !335

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !335
  %call2 = call ptr @make_arg_string(i32 1), !dbg !337
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !337
  %first_arg = alloca i64, align 8, !dbg !337
  store i64 %r.nat, ptr %first_arg, align 8, !dbg !337
    #dbg_declare(ptr %first_arg, !238, !DIExpression(), !338)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !337
  %cond3 = trunc i64 %streq to i1, !dbg !337
  br i1 %cond3, label %then4, label %else5, !dbg !337

then4:                                            ; preds = %merge
  %a.i32 = trunc i64 %p.nat to i32, !dbg !337
  call void @run_fmt(i32 %a.i32), !dbg !337
  ret void, !dbg !339

else5:                                            ; preds = %merge
  br label %merge6, !dbg !339

merge6:                                           ; preds = %else5
  %streq7 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !339
  %cond8 = trunc i64 %streq7 to i1, !dbg !339
  br i1 %cond8, label %then9, label %else10, !dbg !339

then9:                                            ; preds = %merge6
  %a.i3212 = trunc i64 %p.nat to i32, !dbg !339
  call void @run_mod(i32 %a.i3212), !dbg !339
  ret void, !dbg !340

else10:                                           ; preds = %merge6
  br label %merge11, !dbg !340

merge11:                                          ; preds = %else10
  %streq13 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !340
  %cond14 = trunc i64 %streq13 to i1, !dbg !340
  br i1 %cond14, label %then15, label %else16, !dbg !340

then15:                                           ; preds = %merge11
  %a.i3218 = trunc i64 %p.nat to i32, !dbg !340
  call void @run_lint(i32 %a.i3218), !dbg !340
  ret void, !dbg !341

else16:                                           ; preds = %merge11
  br label %merge17, !dbg !341

merge17:                                          ; preds = %else16
  %streq19 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !341
  %cond20 = trunc i64 %streq19 to i1, !dbg !341
  br i1 %cond20, label %then21, label %else22, !dbg !341

then21:                                           ; preds = %merge17
  %a.i3224 = trunc i64 %p.nat to i32, !dbg !341
  call void @run_features(i32 %a.i3224), !dbg !341
  ret void, !dbg !342

else22:                                           ; preds = %merge17
  br label %merge23, !dbg !342

merge23:                                          ; preds = %else22
  %streq25 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !342
  %cond26 = trunc i64 %streq25 to i1, !dbg !342
  br i1 %cond26, label %then27, label %else28, !dbg !342

then27:                                           ; preds = %merge23
  %a.i3230 = trunc i64 %p.nat to i32, !dbg !342
  call void @run_configure(i32 %a.i3230), !dbg !342
  ret void, !dbg !343

else28:                                           ; preds = %merge23
  br label %merge29, !dbg !343

merge29:                                          ; preds = %else28
  %streq31 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !343
  %cond32 = trunc i64 %streq31 to i1, !dbg !343
  br i1 %cond32, label %then33, label %else34, !dbg !343

then33:                                           ; preds = %merge29
  call void @run_net_test(i64 %p.nat), !dbg !343
  ret void, !dbg !344

else34:                                           ; preds = %merge29
  br label %merge35, !dbg !344

merge35:                                          ; preds = %else34
  %streq36 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !344
  %cond37 = trunc i64 %streq36 to i1, !dbg !344
  br i1 %cond37, label %then38, label %else39, !dbg !344

then38:                                           ; preds = %merge35
  call void @run_lsp(), !dbg !344
  ret void, !dbg !345

else39:                                           ; preds = %merge35
  br label %merge40, !dbg !345

merge40:                                          ; preds = %else39
  %a.i3241 = trunc i64 %p.nat to i32, !dbg !346
  %call42 = call ptr @parse_cli(i32 %a.i3241), !dbg !346
  %r.nat43 = ptrtoint ptr %call42 to i64, !dbg !346
  %opts = alloca i64, align 8, !dbg !346
  store i64 %r.nat43, ptr %opts, align 8, !dbg !346
    #dbg_declare(ptr %opts, !239, !DIExpression(), !347)
  %s.ptr = inttoptr i64 %r.nat43 to ptr, !dbg !346
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !346
  %show_version = load i64, ptr %field, align 8, !dbg !346
  %cond44 = trunc i64 %show_version to i1, !dbg !346
  br i1 %cond44, label %then45, label %else46, !dbg !346

then45:                                           ; preds = %merge40
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr)), !dbg !346
  ret void, !dbg !348

else46:                                           ; preds = %merge40
  br label %merge47, !dbg !348

merge47:                                          ; preds = %else46
  %s.ptr48 = inttoptr i64 %r.nat43 to ptr, !dbg !348
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 10, !dbg !348
  %show_help = load i64, ptr %field49, align 8, !dbg !348
  %cond50 = trunc i64 %show_help to i1, !dbg !348
  br i1 %cond50, label %then51, label %else52, !dbg !348

then51:                                           ; preds = %merge47
  %call54 = call i64 @print_usage(), !dbg !348
  ret void, !dbg !349

else52:                                           ; preds = %merge47
  br label %merge53, !dbg !349

merge53:                                          ; preds = %else52
  %triple = alloca ptr, align 8, !dbg !350
  %s.ptr55 = inttoptr i64 %r.nat43 to ptr, !dbg !350
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 6, !dbg !350
  %target_triple = load i64, ptr %field56, align 8, !dbg !350
  store i64 %target_triple, ptr %triple, align 8, !dbg !350
    #dbg_declare(ptr %triple, !240, !DIExpression(), !351)
  %triple57 = load ptr, ptr %triple, align 8, !dbg !350
  %v.i64 = ptrtoint ptr %triple57 to i64, !dbg !350
  %streq58 = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !350
  %cond59 = trunc i64 %streq58 to i1, !dbg !350
  br i1 %cond59, label %then60, label %else61, !dbg !350

then60:                                           ; preds = %merge53
  %call63 = call i64 @default_target_triple(), !dbg !352
  store i64 %call63, ptr %triple, align 8, !dbg !352
  br label %merge62, !dbg !352

else61:                                           ; preds = %merge53
  br label %merge62, !dbg !352

merge62:                                          ; preds = %else61, %then60
  %ifval64 = phi i64 [ %call63, %then60 ], [ 0, %else61 ], !dbg !352
  %s.ptr65 = inttoptr i64 %r.nat43 to ptr, !dbg !352
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 3, !dbg !352
  %link_output = load i64, ptr %field66, align 8, !dbg !352
  %streq67 = call i64 @str_eq(i64 %link_output, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !352
  %strne.cmp = icmp eq i64 %streq67, 0, !dbg !352
  %strne = zext i1 %strne.cmp to i64, !dbg !352
  %cond68 = trunc i64 %strne to i1, !dbg !352
  br i1 %cond68, label %then69, label %else70, !dbg !352

then69:                                           ; preds = %merge62
  %triple72 = load ptr, ptr %triple, align 8, !dbg !353
  %v.i6473 = ptrtoint ptr %triple72 to i64, !dbg !353
  %s.ptr74 = inttoptr i64 %r.nat43 to ptr, !dbg !353
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 3, !dbg !353
  %link_output76 = load i64, ptr %field75, align 8, !dbg !353
  %s.ptr77 = inttoptr i64 %r.nat43 to ptr, !dbg !353
  %field78 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr77, i32 0, i32 5, !dbg !353
  %link_inputs = load i64, ptr %field78, align 8, !dbg !353
  %s.ptr79 = inttoptr i64 %r.nat43 to ptr, !dbg !353
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 4, !dbg !353
  %linker_script = load i64, ptr %field80, align 8, !dbg !353
  %a.ptr = inttoptr i64 %v.i6473 to ptr, !dbg !353
  %a.ptr81 = inttoptr i64 %link_output76 to ptr, !dbg !353
  %a.ptr82 = inttoptr i64 %link_inputs to ptr, !dbg !353
  %a.ptr83 = inttoptr i64 %linker_script to ptr, !dbg !353
  %call84 = call i32 @link_invoke(ptr %a.ptr, ptr %a.ptr81, ptr %a.ptr82, ptr %a.ptr83), !dbg !353
  %p.nat85 = sext i32 %call84 to i64, !dbg !353
  %rc = alloca i64, align 8, !dbg !353
  store i64 %p.nat85, ptr %rc, align 8, !dbg !353
    #dbg_declare(ptr %rc, !241, !DIExpression(), !354)
  %ne = icmp ne i64 %p.nat85, 0, !dbg !353
  %ne.i64 = zext i1 %ne to i64, !dbg !353
  %cond86 = trunc i64 %ne.i64 to i1, !dbg !353
  br i1 %cond86, label %then87, label %else88, !dbg !353

else70:                                           ; preds = %merge62
  br label %merge71, !dbg !355

merge71:                                          ; preds = %else70
  %s.ptr92 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field93 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr92, i32 0, i32 0, !dbg !355
  %input_path = load i64, ptr %field93, align 8, !dbg !355
  %streq94 = call i64 @str_eq(i64 %input_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !355
  %cond95 = trunc i64 %streq94 to i1, !dbg !355
  br i1 %cond95, label %then96, label %else97, !dbg !355

then87:                                           ; preds = %then69
  %a.i3290 = trunc i64 %p.nat85 to i32, !dbg !353
  call void @__libc_exit(i32 %a.i3290), !dbg !353
  br label %merge89, !dbg !353

else88:                                           ; preds = %then69
  br label %merge89, !dbg !353

merge89:                                          ; preds = %else88, %then87
  %ifval91 = phi i64 [ 0, %then87 ], [ 0, %else88 ], !dbg !353
  ret void, !dbg !355

then96:                                           ; preds = %merge71
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr)), !dbg !355
  %call99 = call i64 @print_usage(), !dbg !355
  call void @__libc_exit(i32 1), !dbg !355
  br label %merge98, !dbg !355

else97:                                           ; preds = %merge71
  br label %merge98, !dbg !355

merge98:                                          ; preds = %else97, %then96
  %ifval100 = phi i64 [ 0, %then96 ], [ 0, %else97 ], !dbg !355
  %s.ptr101 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 12, !dbg !355
  %test_filter = load i64, ptr %field102, align 8, !dbg !355
  %streq103 = call i64 @str_eq(i64 %test_filter, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !355
  %strne.cmp104 = icmp eq i64 %streq103, 0, !dbg !355
  %strne105 = zext i1 %strne.cmp104 to i64, !dbg !355
  %cond106 = trunc i64 %strne105 to i1, !dbg !355
  br i1 %cond106, label %then107, label %else108, !dbg !355

then107:                                          ; preds = %merge98
  %s.ptr110 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr110, i32 0, i32 11, !dbg !355
  %test_mode = load i64, ptr %field111, align 8, !dbg !355
  %not.cmp = icmp eq i64 %test_mode, 0, !dbg !355
  %not = zext i1 %not.cmp to i64, !dbg !355
  %cond112 = trunc i64 %not to i1, !dbg !355
  br i1 %cond112, label %then113, label %else114, !dbg !355

else108:                                          ; preds = %merge98
  br label %merge109, !dbg !355

merge109:                                         ; preds = %else108, %merge115
  %ifval117 = phi i64 [ %ifval116, %merge115 ], [ 0, %else108 ], !dbg !355
  %s.ptr118 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 7, !dbg !355
  %emit_mode = load i64, ptr %field119, align 8, !dbg !355
  %streq120 = call i64 @str_eq(i64 %emit_mode, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !355
  %strne.cmp121 = icmp eq i64 %streq120, 0, !dbg !355
  %strne122 = zext i1 %strne.cmp121 to i64, !dbg !355
  %cond123 = trunc i64 %strne122 to i1, !dbg !355
  br i1 %cond123, label %then124, label %else125, !dbg !355

then113:                                          ; preds = %then107
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr)), !dbg !355
  call void @__libc_exit(i32 1), !dbg !355
  br label %merge115, !dbg !355

else114:                                          ; preds = %then107
  br label %merge115, !dbg !355

merge115:                                         ; preds = %else114, %then113
  %ifval116 = phi i64 [ 0, %then113 ], [ 0, %else114 ], !dbg !355
  br label %merge109, !dbg !355

then124:                                          ; preds = %merge109
  %s.ptr127 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr127, i32 0, i32 7, !dbg !355
  %emit_mode129 = load i64, ptr %field128, align 8, !dbg !355
  %streq130 = call i64 @str_eq(i64 %emit_mode129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !355
  %strne.cmp131 = icmp eq i64 %streq130, 0, !dbg !355
  %strne132 = zext i1 %strne.cmp131 to i64, !dbg !355
  %cond133 = trunc i64 %strne132 to i1, !dbg !355
  br i1 %cond133, label %then134, label %else135, !dbg !355

else125:                                          ; preds = %merge109
  br label %merge126, !dbg !355

merge126:                                         ; preds = %else125, %merge136
  %ifval171 = phi i64 [ %ifval170, %merge136 ], [ 0, %else125 ], !dbg !355
  %s.ptr172 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 8, !dbg !355
  %emit_dir = load i64, ptr %field173, align 8, !dbg !355
  %streq174 = call i64 @str_eq(i64 %emit_dir, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !355
  %strne.cmp175 = icmp eq i64 %streq174, 0, !dbg !355
  %strne176 = zext i1 %strne.cmp175 to i64, !dbg !355
  %cond177 = trunc i64 %strne176 to i1, !dbg !355
  br i1 %cond177, label %then178, label %else179, !dbg !355

then134:                                          ; preds = %then124
  %s.ptr137 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 7, !dbg !355
  %emit_mode139 = load i64, ptr %field138, align 8, !dbg !355
  %streq140 = call i64 @str_eq(i64 %emit_mode139, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !355
  %strne.cmp141 = icmp eq i64 %streq140, 0, !dbg !355
  %strne142 = zext i1 %strne.cmp141 to i64, !dbg !355
  %cond143 = trunc i64 %strne142 to i1, !dbg !355
  br i1 %cond143, label %then144, label %else145, !dbg !355

else135:                                          ; preds = %then124
  br label %merge136, !dbg !355

merge136:                                         ; preds = %else135, %merge146
  %ifval170 = phi i64 [ %ifval169, %merge146 ], [ 0, %else135 ], !dbg !355
  br label %merge126, !dbg !355

then144:                                          ; preds = %then134
  %s.ptr147 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr147, i32 0, i32 7, !dbg !355
  %emit_mode149 = load i64, ptr %field148, align 8, !dbg !355
  %streq150 = call i64 @str_eq(i64 %emit_mode149, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !355
  %strne.cmp151 = icmp eq i64 %streq150, 0, !dbg !355
  %strne152 = zext i1 %strne.cmp151 to i64, !dbg !355
  %cond153 = trunc i64 %strne152 to i1, !dbg !355
  br i1 %cond153, label %then154, label %else155, !dbg !355

else145:                                          ; preds = %then134
  br label %merge146, !dbg !355

merge146:                                         ; preds = %else145, %merge156
  %ifval169 = phi i64 [ %ifval168, %merge156 ], [ 0, %else145 ], !dbg !355
  br label %merge136, !dbg !355

then154:                                          ; preds = %then144
  %s.ptr157 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 7, !dbg !355
  %emit_mode159 = load i64, ptr %field158, align 8, !dbg !355
  %streq160 = call i64 @str_eq(i64 %emit_mode159, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !355
  %strne.cmp161 = icmp eq i64 %streq160, 0, !dbg !355
  %strne162 = zext i1 %strne.cmp161 to i64, !dbg !355
  %cond163 = trunc i64 %strne162 to i1, !dbg !355
  br i1 %cond163, label %then164, label %else165, !dbg !355

else155:                                          ; preds = %then144
  br label %merge156, !dbg !355

merge156:                                         ; preds = %else155, %merge166
  %ifval168 = phi i64 [ %ifval167, %merge166 ], [ 0, %else155 ], !dbg !355
  br label %merge146, !dbg !355

then164:                                          ; preds = %then154
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [76 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64) to ptr)), !dbg !355
  call void @__libc_exit(i32 1), !dbg !355
  br label %merge166, !dbg !355

else165:                                          ; preds = %then154
  br label %merge166, !dbg !355

merge166:                                         ; preds = %else165, %then164
  %ifval167 = phi i64 [ 0, %then164 ], [ 0, %else165 ], !dbg !355
  br label %merge156, !dbg !355

then178:                                          ; preds = %merge126
  %s.ptr181 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field182 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr181, i32 0, i32 8, !dbg !355
  %emit_dir183 = load i64, ptr %field182, align 8, !dbg !355
  %triple184 = load ptr, ptr %triple, align 8, !dbg !355
  %v.i64185 = ptrtoint ptr %triple184 to i64, !dbg !355
  %s.ptr186 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field187 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr186, i32 0, i32 16, !dbg !355
  %typed_abi = load i64, ptr %field187, align 8, !dbg !355
  %s.ptr188 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr188, i32 0, i32 11, !dbg !355
  %test_mode190 = load i64, ptr %field189, align 8, !dbg !355
  %s.ptr191 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr191, i32 0, i32 12, !dbg !355
  %test_filter193 = load i64, ptr %field192, align 8, !dbg !355
  %s.ptr194 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field195 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr194, i32 0, i32 20, !dbg !355
  %struct_types_path = load i64, ptr %field195, align 8, !dbg !355
  %s.ptr196 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr196, i32 0, i32 21, !dbg !355
  %struct_types_cstr = load i64, ptr %field197, align 8, !dbg !355
  %s.ptr198 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field199 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr198, i32 0, i32 22, !dbg !355
  %func_types_path = load i64, ptr %field199, align 8, !dbg !355
  %s.ptr200 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr200, i32 0, i32 23, !dbg !355
  %func_types_cstr = load i64, ptr %field201, align 8, !dbg !355
  %s.ptr202 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field203 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr202, i32 0, i32 24, !dbg !355
  %enum_types_path = load i64, ptr %field203, align 8, !dbg !355
  %s.ptr204 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr204, i32 0, i32 25, !dbg !355
  %enum_types_cstr = load i64, ptr %field205, align 8, !dbg !355
  %s.ptr206 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr206, i32 0, i32 27, !dbg !355
  %emit_meta_dir = load i64, ptr %field207, align 8, !dbg !355
  %s.ptr208 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr208, i32 0, i32 28, !dbg !355
  %dep_meta_paths = load i64, ptr %field209, align 8, !dbg !355
  %s.ptr210 = inttoptr i64 %r.nat43 to ptr, !dbg !355
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr210, i32 0, i32 29, !dbg !355
  %dep_meta_cstrs = load i64, ptr %field211, align 8, !dbg !355
  %a.i32212 = trunc i64 %p.nat to i32, !dbg !355
  %a.ptr213 = inttoptr i64 %emit_dir183 to ptr, !dbg !355
  %a.ptr214 = inttoptr i64 %v.i64185 to ptr, !dbg !355
  %a.i1 = trunc i64 %typed_abi to i1, !dbg !355
  %a.i1215 = trunc i64 %test_mode190 to i1, !dbg !355
  %a.ptr216 = inttoptr i64 %test_filter193 to ptr, !dbg !355
  %a.ptr217 = inttoptr i64 %struct_types_path to ptr, !dbg !355
  %a.ptr218 = inttoptr i64 %func_types_path to ptr, !dbg !355
  call void @compile_multi(i32 %a.i32212, ptr %a.ptr213, ptr %a.ptr214, i1 %a.i1, i1 %a.i1215, ptr %a.ptr216, ptr %a.ptr217, i64 %struct_types_cstr, ptr %a.ptr218, i64 %func_types_cstr, i64 %enum_types_path, i64 %enum_types_cstr, i64 %emit_meta_dir, i64 %dep_meta_paths, i64 %dep_meta_cstrs), !dbg !355
  ret void, !dbg !356

else179:                                          ; preds = %merge126
  br label %merge180, !dbg !356

merge180:                                         ; preds = %else179
  %s.ptr219 = inttoptr i64 %r.nat43 to ptr, !dbg !357
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr219, i32 0, i32 0, !dbg !357
  %input_path221 = load i64, ptr %field220, align 8, !dbg !357
  %path = alloca i64, align 8, !dbg !357
  store i64 %input_path221, ptr %path, align 8, !dbg !357
    #dbg_declare(ptr %path, !242, !DIExpression(), !358)
  %s.ptr222 = inttoptr i64 %r.nat43 to ptr, !dbg !359
  %field223 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr222, i32 0, i32 1, !dbg !359
  %input_cstr = load i64, ptr %field223, align 8, !dbg !359
  %call224 = call i64 @read_file(i64 %input_cstr, i64 %input_path221), !dbg !359
  %source = alloca i64, align 8, !dbg !359
  store i64 %call224, ptr %source, align 8, !dbg !359
    #dbg_declare(ptr %source, !243, !DIExpression(), !360)
  %parse_total = alloca i64, align 8, !dbg !361
  store i64 2, ptr %parse_total, align 8, !dbg !361
    #dbg_declare(ptr %parse_total, !244, !DIExpression(), !362)
  %s.ptr225 = inttoptr i64 %r.nat43 to ptr, !dbg !361
  %field226 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr225, i32 0, i32 7, !dbg !361
  %emit_mode227 = load i64, ptr %field226, align 8, !dbg !361
  %streq228 = call i64 @str_eq(i64 %emit_mode227, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !361
  %or.l = trunc i64 %streq228 to i1, !dbg !361
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !361

or.rhs:                                           ; preds = %merge180
  %s.ptr229 = inttoptr i64 %r.nat43 to ptr, !dbg !361
  %field230 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr229, i32 0, i32 7, !dbg !361
  %emit_mode231 = load i64, ptr %field230, align 8, !dbg !361
  %streq232 = call i64 @str_eq(i64 %emit_mode231, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !361
  br label %or.merge, !dbg !361

or.merge:                                         ; preds = %or.rhs, %merge180
  %or = phi i64 [ 1, %merge180 ], [ %streq232, %or.rhs ], !dbg !361
  %cond233 = trunc i64 %or to i1, !dbg !361
  br i1 %cond233, label %then234, label %else235, !dbg !361

then234:                                          ; preds = %or.merge
  %s.ptr237 = inttoptr i64 %r.nat43 to ptr, !dbg !361
  %field238 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr237, i32 0, i32 7, !dbg !361
  %emit_mode239 = load i64, ptr %field238, align 8, !dbg !361
  %streq240 = call i64 @str_eq(i64 %emit_mode239, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !361
  %cond241 = trunc i64 %streq240 to i1, !dbg !361
  br i1 %cond241, label %then242, label %else243, !dbg !361

else235:                                          ; preds = %or.merge
  %s.ptr255 = inttoptr i64 %r.nat43 to ptr, !dbg !363
  %field256 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr255, i32 0, i32 13, !dbg !363
  %check_only = load i64, ptr %field256, align 8, !dbg !363
  %cond257 = trunc i64 %check_only to i1, !dbg !363
  br i1 %cond257, label %then258, label %else259, !dbg !363

merge236:                                         ; preds = %merge260, %merge253
  %ifval276 = phi i64 [ %ifval254, %merge253 ], [ %ifval275, %merge260 ], !dbg !364
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64) to ptr)), !dbg !364
  %parse_total277 = load i64, ptr %parse_total, align 8, !dbg !364
  %call278 = call ptr @__vela_i64_to_string(i64 %parse_total277), !dbg !364
  %r.nat279 = ptrtoint ptr %call278 to i64, !dbg !364
  %a.ptr280 = inttoptr i64 %r.nat279 to ptr, !dbg !364
  call void @eprint(ptr %a.ptr280), !dbg !364
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64) to ptr)), !dbg !364
  %parser = alloca i64, align 8, !dbg !365
  %call281 = call i64 @Parser.new(i64 %call224, i64 %input_path221), !dbg !365
  store i64 %call281, ptr %parser, align 8, !dbg !365
    #dbg_declare(ptr %parser, !245, !DIExpression(), !366)
  %decls = alloca i64, align 8, !dbg !367
  %call282 = call i64 @List.new(), !dbg !367
  store i64 %call282, ptr %decls, align 8, !dbg !367
    #dbg_declare(ptr %decls, !246, !DIExpression(), !368)
  %parser283 = load i64, ptr %parser, align 8, !dbg !367
  %decls284 = load i64, ptr %decls, align 8, !dbg !367
  %call285 = call i64 @Parser.parse_file(i64 %parser283, i64 %input_path221, i64 %decls284), !dbg !367
  %parser286 = load i64, ptr %parser, align 8, !dbg !367
  %call287 = call i64 @Parser.error_count(i64 %parser286), !dbg !367
  %gt = icmp sgt i64 %call287, 0, !dbg !367
  %gt.i64 = zext i1 %gt to i64, !dbg !367
  %cond288 = trunc i64 %gt.i64 to i1, !dbg !367
  br i1 %cond288, label %then289, label %else290, !dbg !367

then242:                                          ; preds = %then234
  store i64 2, ptr %parse_total, align 8, !dbg !369
  br label %merge244, !dbg !369

else243:                                          ; preds = %then234
  br label %merge244, !dbg !369

merge244:                                         ; preds = %else243, %then242
  %ifval245 = phi i64 [ 2, %then242 ], [ 0, %else243 ], !dbg !369
  %s.ptr246 = inttoptr i64 %r.nat43 to ptr, !dbg !369
  %field247 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr246, i32 0, i32 7, !dbg !369
  %emit_mode248 = load i64, ptr %field247, align 8, !dbg !369
  %streq249 = call i64 @str_eq(i64 %emit_mode248, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !369
  %cond250 = trunc i64 %streq249 to i1, !dbg !369
  br i1 %cond250, label %then251, label %else252, !dbg !369

then251:                                          ; preds = %merge244
  store i64 4, ptr %parse_total, align 8, !dbg !363
  br label %merge253, !dbg !363

else252:                                          ; preds = %merge244
  br label %merge253, !dbg !363

merge253:                                         ; preds = %else252, %then251
  %ifval254 = phi i64 [ 4, %then251 ], [ 0, %else252 ], !dbg !363
  br label %merge236, !dbg !363

then258:                                          ; preds = %else235
  store i64 2, ptr %parse_total, align 8, !dbg !370
  br label %merge260, !dbg !370

else259:                                          ; preds = %else235
  %s.ptr261 = inttoptr i64 %r.nat43 to ptr, !dbg !370
  %field262 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr261, i32 0, i32 17, !dbg !370
  %enable_hir = load i64, ptr %field262, align 8, !dbg !370
  %cond263 = trunc i64 %enable_hir to i1, !dbg !370
  br i1 %cond263, label %then264, label %else265, !dbg !370

merge260:                                         ; preds = %merge273, %then258
  %ifval275 = phi i64 [ 2, %then258 ], [ %ifval274, %merge273 ], !dbg !364
  br label %merge236, !dbg !364

then264:                                          ; preds = %else259
  store i64 3, ptr %parse_total, align 8, !dbg !371
  br label %merge266, !dbg !371

else265:                                          ; preds = %else259
  br label %merge266, !dbg !371

merge266:                                         ; preds = %else265, %then264
  %ifval267 = phi i64 [ 3, %then264 ], [ 0, %else265 ], !dbg !371
  %s.ptr268 = inttoptr i64 %r.nat43 to ptr, !dbg !371
  %field269 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr268, i32 0, i32 18, !dbg !371
  %enable_mir = load i64, ptr %field269, align 8, !dbg !371
  %cond270 = trunc i64 %enable_mir to i1, !dbg !371
  br i1 %cond270, label %then271, label %else272, !dbg !371

then271:                                          ; preds = %merge266
  store i64 4, ptr %parse_total, align 8, !dbg !364
  br label %merge273, !dbg !364

else272:                                          ; preds = %merge266
  br label %merge273, !dbg !364

merge273:                                         ; preds = %else272, %then271
  %ifval274 = phi i64 [ 4, %then271 ], [ 0, %else272 ], !dbg !364
  br label %merge260, !dbg !364

then289:                                          ; preds = %merge236
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64) to ptr)), !dbg !367
  call void @__libc_exit(i32 1), !dbg !367
  br label %merge291, !dbg !367

else290:                                          ; preds = %merge236
  br label %merge291, !dbg !367

merge291:                                         ; preds = %else290, %then289
  %ifval292 = phi i64 [ 0, %then289 ], [ 0, %else290 ], !dbg !367
  %decls293 = load i64, ptr %decls, align 8, !dbg !367
  %call294 = call i64 @List.len(i64 %decls293), !dbg !367
  %eq = icmp eq i64 %call294, 0, !dbg !367
  %eq.i64 = zext i1 %eq to i64, !dbg !367
  %cond295 = trunc i64 %eq.i64 to i1, !dbg !367
  br i1 %cond295, label %then296, label %else297, !dbg !367

then296:                                          ; preds = %merge291
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64) to ptr)), !dbg !367
  br label %merge298, !dbg !367

else297:                                          ; preds = %merge291
  br label %merge298, !dbg !367

merge298:                                         ; preds = %else297, %then296
  %ifval299 = phi i64 [ 0, %then296 ], [ 0, %else297 ], !dbg !367
  %decls300 = load i64, ptr %decls, align 8, !dbg !367
  %call301 = call i64 @run_async_synth(i64 %decls300), !dbg !367
  %s.ptr302 = inttoptr i64 %r.nat43 to ptr, !dbg !367
  %field303 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr302, i32 0, i32 7, !dbg !367
  %emit_mode304 = load i64, ptr %field303, align 8, !dbg !367
  %streq305 = call i64 @str_eq(i64 %emit_mode304, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !367
  %cond306 = trunc i64 %streq305 to i1, !dbg !367
  br i1 %cond306, label %then307, label %else308, !dbg !367

then307:                                          ; preds = %merge298
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !372
  %field310 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !372
  store i64 %input_path221, ptr %field310, align 8, !dbg !372
  %decls311 = load i64, ptr %decls, align 8, !dbg !372
  %field312 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !372
  store i64 %decls311, ptr %field312, align 8, !dbg !372
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !372
  %file = alloca i64, align 8, !dbg !372
  store i64 %struct.i64, ptr %file, align 8, !dbg !372
    #dbg_declare(ptr %file, !247, !DIExpression(), !373)
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64) to ptr)), !dbg !372
  %lowerer = alloca i64, align 8, !dbg !374
  %call313 = call i64 @Lowerer.new(), !dbg !374
  store i64 %call313, ptr %lowerer, align 8, !dbg !374
    #dbg_declare(ptr %lowerer, !248, !DIExpression(), !375)
  %hir = alloca i64, align 8, !dbg !376
  %lowerer314 = load i64, ptr %lowerer, align 8, !dbg !376
  %call315 = call i64 @Lowerer.lower_file(i64 %lowerer314, i64 %struct.i64), !dbg !376
  store i64 %call315, ptr %hir, align 8, !dbg !376
    #dbg_declare(ptr %hir, !249, !DIExpression(), !377)
  %lowerer316 = load i64, ptr %lowerer, align 8, !dbg !378
  %call317 = call i64 @Lowerer.get_errors(i64 %lowerer316), !dbg !378
  %low_errors = alloca i64, align 8, !dbg !378
  store i64 %call317, ptr %low_errors, align 8, !dbg !378
    #dbg_declare(ptr %low_errors, !250, !DIExpression(), !379)
  %call318 = call i64 @List.len(i64 %call317), !dbg !380
  %low_err_count = alloca i64, align 8, !dbg !380
  store i64 %call318, ptr %low_err_count, align 8, !dbg !380
    #dbg_declare(ptr %low_err_count, !251, !DIExpression(), !381)
  %gt319 = icmp sgt i64 %call318, 0, !dbg !380
  %gt.i64320 = zext i1 %gt319 to i64, !dbg !380
  %cond321 = trunc i64 %gt.i64320 to i1, !dbg !380
  br i1 %cond321, label %then322, label %else323, !dbg !380

else308:                                          ; preds = %merge298
  br label %merge309, !dbg !382

merge309:                                         ; preds = %else308
  %s.ptr356 = inttoptr i64 %r.nat43 to ptr, !dbg !382
  %field357 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr356, i32 0, i32 7, !dbg !382
  %emit_mode358 = load i64, ptr %field357, align 8, !dbg !382
  %streq359 = call i64 @str_eq(i64 %emit_mode358, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !382
  %cond360 = trunc i64 %streq359 to i1, !dbg !382
  br i1 %cond360, label %then361, label %else362, !dbg !382

then322:                                          ; preds = %then307
  %ei = alloca i64, align 8, !dbg !383
  store i64 0, ptr %ei, align 8, !dbg !383
    #dbg_declare(ptr %ei, !252, !DIExpression(), !384)
  br label %while.cond, !dbg !385

else323:                                          ; preds = %then307
  br label %merge324, !dbg !386

merge324:                                         ; preds = %else323, %while.end
  %ifval332 = phi i64 [ 0, %while.end ], [ 0, %else323 ], !dbg !386
  %ds = alloca i64, align 8, !dbg !387
  %call333 = call i64 @HirDesugar.new(), !dbg !387
  store i64 %call333, ptr %ds, align 8, !dbg !387
    #dbg_declare(ptr %ds, !253, !DIExpression(), !388)
  %ds334 = load i64, ptr %ds, align 8, !dbg !387
  %hir335 = load i64, ptr %hir, align 8, !dbg !387
  %call336 = call i64 @HirDesugar.run(i64 %ds334, i64 %hir335), !dbg !387
  %ds337 = load i64, ptr %ds, align 8, !dbg !389
  %call338 = call i64 @HirDesugar.changes(i64 %ds337), !dbg !389
  %n_changes = alloca i64, align 8, !dbg !389
  store i64 %call338, ptr %n_changes, align 8, !dbg !389
    #dbg_declare(ptr %n_changes, !254, !DIExpression(), !390)
  %lowerer339 = load i64, ptr %lowerer, align 8, !dbg !391
  %call340 = call i64 @Lowerer.get_decl_count(i64 %lowerer339), !dbg !391
  %n_decls = alloca i64, align 8, !dbg !391
  store i64 %call340, ptr %n_decls, align 8, !dbg !391
    #dbg_declare(ptr %n_decls, !255, !DIExpression(), !392)
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64) to ptr)), !dbg !391
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64) to ptr)), !dbg !391
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64) to ptr)), !dbg !391
  %call341 = call ptr @__vela_i64_to_string(i64 %call340), !dbg !391
  %r.nat342 = ptrtoint ptr %call341 to i64, !dbg !391
  %a.ptr343 = inttoptr i64 %r.nat342 to ptr, !dbg !391
  call void @println(ptr %a.ptr343), !dbg !391
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64) to ptr)), !dbg !391
  %call344 = call ptr @__vela_i64_to_string(i64 %call338), !dbg !391
  %r.nat345 = ptrtoint ptr %call344 to i64, !dbg !391
  %a.ptr346 = inttoptr i64 %r.nat345 to ptr, !dbg !391
  call void @println(ptr %a.ptr346), !dbg !391
  %s.ptr347 = inttoptr i64 %r.nat43 to ptr, !dbg !391
  %field348 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr347, i32 0, i32 14, !dbg !391
  %dump_hir = load i64, ptr %field348, align 8, !dbg !391
  %cond349 = trunc i64 %dump_hir to i1, !dbg !391
  br i1 %cond349, label %then350, label %else351, !dbg !391

while.cond:                                       ; preds = %while.body, %then322
  %ei325 = load i64, ptr %ei, align 8, !dbg !385
  %lt326 = icmp slt i64 %ei325, %call318, !dbg !385
  %lt.i64327 = zext i1 %lt326 to i64, !dbg !385
  %cond328 = trunc i64 %lt.i64327 to i1, !dbg !385
  br i1 %cond328, label %while.body, label %while.end, !dbg !385

while.body:                                       ; preds = %while.cond
  %ei329 = load i64, ptr %ei, align 8, !dbg !385
  %idx = call i64 @List.__index(i64 %call317, i64 %ei329), !dbg !385
  %a.ptr330 = inttoptr i64 %idx to ptr, !dbg !385
  call void @eprintln(ptr %a.ptr330), !dbg !385
  %ei331 = load i64, ptr %ei, align 8, !dbg !386
  %add = add i64 %ei331, 1, !dbg !386
  store i64 %add, ptr %ei, align 8, !dbg !386
  br label %while.cond, !dbg !386

while.end:                                        ; preds = %while.cond
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64) to ptr)), !dbg !386
  call void @__libc_exit(i32 1), !dbg !386
  br label %merge324, !dbg !386

then350:                                          ; preds = %merge324
  %lowerer353 = load i64, ptr %lowerer, align 8, !dbg !391
  %call354 = call i64 @print_hir_decl_names(i64 %lowerer353), !dbg !391
  br label %merge352, !dbg !391

else351:                                          ; preds = %merge324
  br label %merge352, !dbg !391

merge352:                                         ; preds = %else351, %then350
  %ifval355 = phi i64 [ %call354, %then350 ], [ 0, %else351 ], !dbg !391
  ret void, !dbg !382

then361:                                          ; preds = %merge309
  %struct364 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !393
  %field365 = getelementptr inbounds nuw { i64, i64 }, ptr %struct364, i32 0, i32 0, !dbg !393
  store i64 %input_path221, ptr %field365, align 8, !dbg !393
  %decls366 = load i64, ptr %decls, align 8, !dbg !393
  %field367 = getelementptr inbounds nuw { i64, i64 }, ptr %struct364, i32 0, i32 1, !dbg !393
  store i64 %decls366, ptr %field367, align 8, !dbg !393
  %struct.i64368 = ptrtoint ptr %struct364 to i64, !dbg !393
  %file369 = alloca i64, align 8, !dbg !393
  store i64 %struct.i64368, ptr %file369, align 8, !dbg !393
    #dbg_declare(ptr %file369, !256, !DIExpression(), !394)
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64) to ptr)), !dbg !393
  %lowerer370 = alloca i64, align 8, !dbg !395
  %call371 = call i64 @Lowerer.new(), !dbg !395
  store i64 %call371, ptr %lowerer370, align 8, !dbg !395
    #dbg_declare(ptr %lowerer370, !257, !DIExpression(), !396)
  %lowerer372 = load i64, ptr %lowerer370, align 8, !dbg !395
  %call373 = call i64 @Lowerer.lower_file(i64 %lowerer372, i64 %struct.i64368), !dbg !395
  %lowerer374 = load i64, ptr %lowerer370, align 8, !dbg !397
  %call375 = call i64 @Lowerer.get_errors(i64 %lowerer374), !dbg !397
  %low_errors376 = alloca i64, align 8, !dbg !397
  store i64 %call375, ptr %low_errors376, align 8, !dbg !397
    #dbg_declare(ptr %low_errors376, !258, !DIExpression(), !398)
  %call377 = call i64 @List.len(i64 %call375), !dbg !399
  %low_err_count378 = alloca i64, align 8, !dbg !399
  store i64 %call377, ptr %low_err_count378, align 8, !dbg !399
    #dbg_declare(ptr %low_err_count378, !259, !DIExpression(), !400)
  %gt379 = icmp sgt i64 %call377, 0, !dbg !399
  %gt.i64380 = zext i1 %gt379 to i64, !dbg !399
  %cond381 = trunc i64 %gt.i64380 to i1, !dbg !399
  br i1 %cond381, label %then382, label %else383, !dbg !399

else362:                                          ; preds = %merge309
  br label %merge363, !dbg !401

merge363:                                         ; preds = %else362
  %s.ptr606 = inttoptr i64 %r.nat43 to ptr, !dbg !401
  %field607 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr606, i32 0, i32 14, !dbg !401
  %dump_hir608 = load i64, ptr %field607, align 8, !dbg !401
  %cond609 = trunc i64 %dump_hir608 to i1, !dbg !401
  br i1 %cond609, label %then610, label %else611, !dbg !401

then382:                                          ; preds = %then361
  %ei385 = alloca i64, align 8, !dbg !402
  store i64 0, ptr %ei385, align 8, !dbg !402
    #dbg_declare(ptr %ei385, !260, !DIExpression(), !403)
  br label %while.cond386, !dbg !404

else383:                                          ; preds = %then361
  br label %merge384, !dbg !405

merge384:                                         ; preds = %else383, %while.end388
  %ifval398 = phi i64 [ 0, %while.end388 ], [ 0, %else383 ], !dbg !405
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64) to ptr)), !dbg !405
  %fn_count = alloca i64, align 8, !dbg !406
  store i64 0, ptr %fn_count, align 8, !dbg !406
    #dbg_declare(ptr %fn_count, !261, !DIExpression(), !407)
  %total_blocks = alloca i64, align 8, !dbg !408
  store i64 0, ptr %total_blocks, align 8, !dbg !408
    #dbg_declare(ptr %total_blocks, !262, !DIExpression(), !409)
  %total_stmts = alloca i64, align 8, !dbg !410
  store i64 0, ptr %total_stmts, align 8, !dbg !410
    #dbg_declare(ptr %total_stmts, !263, !DIExpression(), !411)
  %lowerer399 = load i64, ptr %lowerer370, align 8, !dbg !412
  %call400 = call i64 @Lowerer.get_decl_count(i64 %lowerer399), !dbg !412
  %n_decls401 = alloca i64, align 8, !dbg !412
  store i64 %call400, ptr %n_decls401, align 8, !dbg !412
    #dbg_declare(ptr %n_decls401, !264, !DIExpression(), !413)
  %di = alloca i64, align 8, !dbg !414
  store i64 0, ptr %di, align 8, !dbg !414
    #dbg_declare(ptr %di, !265, !DIExpression(), !415)
  br label %while.cond402, !dbg !416

while.cond386:                                    ; preds = %while.body387, %then382
  %ei389 = load i64, ptr %ei385, align 8, !dbg !404
  %lt390 = icmp slt i64 %ei389, %call377, !dbg !404
  %lt.i64391 = zext i1 %lt390 to i64, !dbg !404
  %cond392 = trunc i64 %lt.i64391 to i1, !dbg !404
  br i1 %cond392, label %while.body387, label %while.end388, !dbg !404

while.body387:                                    ; preds = %while.cond386
  %ei393 = load i64, ptr %ei385, align 8, !dbg !404
  %idx394 = call i64 @List.__index(i64 %call375, i64 %ei393), !dbg !404
  %a.ptr395 = inttoptr i64 %idx394 to ptr, !dbg !404
  call void @eprintln(ptr %a.ptr395), !dbg !404
  %ei396 = load i64, ptr %ei385, align 8, !dbg !405
  %add397 = add i64 %ei396, 1, !dbg !405
  store i64 %add397, ptr %ei385, align 8, !dbg !405
  br label %while.cond386, !dbg !405

while.end388:                                     ; preds = %while.cond386
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64) to ptr)), !dbg !405
  call void @__libc_exit(i32 1), !dbg !405
  br label %merge384, !dbg !405

while.cond402:                                    ; preds = %match.end, %merge384
  %di405 = load i64, ptr %di, align 8, !dbg !416
  %lt406 = icmp slt i64 %di405, %call400, !dbg !416
  %lt.i64407 = zext i1 %lt406 to i64, !dbg !416
  %cond408 = trunc i64 %lt.i64407 to i1, !dbg !416
  br i1 %cond408, label %while.body403, label %while.end404, !dbg !416

while.body403:                                    ; preds = %while.cond402
  %lowerer409 = load i64, ptr %lowerer370, align 8, !dbg !417
  %di410 = load i64, ptr %di, align 8, !dbg !417
  %call411 = call i64 @Lowerer.get_decl(i64 %lowerer409, i64 %di410), !dbg !417
  %d = alloca i64, align 8, !dbg !417
  store i64 %call411, ptr %d, align 8, !dbg !417
    #dbg_declare(ptr %d, !266, !DIExpression(), !418)
  %match.res = alloca i64, align 8, !dbg !417
  store i64 0, ptr %match.res, align 8, !dbg !417
  %is.null = icmp eq i64 %call411, 0, !dbg !417
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !417

while.end404:                                     ; preds = %while.cond402
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64) to ptr)), !dbg !419
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64) to ptr)), !dbg !419
  %cfg_total_loops = alloca i64, align 8, !dbg !420
  store i64 0, ptr %cfg_total_loops, align 8, !dbg !420
    #dbg_declare(ptr %cfg_total_loops, !269, !DIExpression(), !421)
  %cfg_total_reachable = alloca i64, align 8, !dbg !422
  store i64 0, ptr %cfg_total_reachable, align 8, !dbg !422
    #dbg_declare(ptr %cfg_total_reachable, !270, !DIExpression(), !423)
  store i64 0, ptr %di, align 8, !dbg !424
  br label %while.cond482, !dbg !425

tag.gep:                                          ; preds = %while.body403
  %subj.ptr = inttoptr i64 %call411 to ptr, !dbg !417
  %tag.ptr = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr, i32 0, i32 0, !dbg !417
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !417
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !417
  br label %tag.done, !dbg !417

tag.null:                                         ; preds = %while.body403
  %tag.mask = and i64 %call411, 255, !dbg !417
  br label %tag.done, !dbg !417

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !417
  %ctor.ptr = call ptr @HirDecl.Fn(), !dbg !417
  %ctag.ptr = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr, i32 0, i32 0, !dbg !417
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !417
  %ctag = zext i8 %ctag.i8 to i64, !dbg !417
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !417
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !417

match.end:                                        ; preds = %match.arm471, %match.next467, %match.arm461, %match.arm451, %match.arm441, %merge427
  %match.val = load i64, ptr %match.res, align 8, !dbg !426
  %di480 = load i64, ptr %di, align 8, !dbg !419
  %add481 = add i64 %di480, 1, !dbg !419
  store i64 %add481, ptr %di, align 8, !dbg !419
  br label %while.cond402, !dbg !419

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call411 to ptr, !dbg !417
  %pay.ptr = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2, i32 0, i32 1, !dbg !417
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !417
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64) to ptr)), !dbg !417
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !417
  %fget = call i64 @FnHirDecl.__field_get_name(ptr %xm.ptr), !dbg !417
  %a.ptr412 = inttoptr i64 %fget to ptr, !dbg !417
  call void @eprintln(ptr %a.ptr412), !dbg !417
  %call413 = call i64 @mir_build(i64 %payload), !dbg !417
  %call414 = call i64 @mir_result_blocks(), !dbg !427
  %bcount = alloca i64, align 8, !dbg !427
  store i64 %call414, ptr %bcount, align 8, !dbg !427
    #dbg_declare(ptr %bcount, !267, !DIExpression(), !428)
  %call415 = call i64 @mir_result_stmts(), !dbg !429
  %scount = alloca i64, align 8, !dbg !429
  store i64 %call415, ptr %scount, align 8, !dbg !429
    #dbg_declare(ptr %scount, !268, !DIExpression(), !430)
  %fn_count416 = load i64, ptr %fn_count, align 8, !dbg !431
  %add417 = add i64 %fn_count416, 1, !dbg !431
  store i64 %add417, ptr %fn_count, align 8, !dbg !431
  %total_blocks418 = load i64, ptr %total_blocks, align 8, !dbg !432
  %add419 = add i64 %total_blocks418, %call414, !dbg !432
  store i64 %add419, ptr %total_blocks, align 8, !dbg !432
  %total_stmts420 = load i64, ptr %total_stmts, align 8, !dbg !426
  %add421 = add i64 %total_stmts420, %call415, !dbg !426
  store i64 %add421, ptr %total_stmts, align 8, !dbg !426
  %s.ptr422 = inttoptr i64 %r.nat43 to ptr, !dbg !426
  %field423 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr422, i32 0, i32 15, !dbg !426
  %dump_mir = load i64, ptr %field423, align 8, !dbg !426
  %cond424 = trunc i64 %dump_mir to i1, !dbg !426
  br i1 %cond424, label %then425, label %else426, !dbg !426

match.next:                                       ; preds = %tag.done
  %ctor.ptr442 = call ptr @HirDecl.Struct(), !dbg !426
  %ctag.ptr443 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr442, i32 0, i32 0, !dbg !426
  %ctag.i8444 = load i8, ptr %ctag.ptr443, align 1, !dbg !426
  %ctag445 = zext i8 %ctag.i8444 to i64, !dbg !426
  %match.cmp446 = icmp eq i64 %tag, %ctag445, !dbg !426
  br i1 %match.cmp446, label %match.arm441, label %match.next447, !dbg !426

then425:                                          ; preds = %match.arm
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64) to ptr)), !dbg !426
  %call428 = call i64 @mir_result_fn_name(), !dbg !426
  %a.ptr429 = inttoptr i64 %call428 to ptr, !dbg !426
  call void @eprint(ptr %a.ptr429), !dbg !426
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64) to ptr)), !dbg !426
  %call430 = call ptr @__vela_i64_to_string(i64 %call414), !dbg !426
  %r.nat431 = ptrtoint ptr %call430 to i64, !dbg !426
  %a.ptr432 = inttoptr i64 %r.nat431 to ptr, !dbg !426
  call void @eprint(ptr %a.ptr432), !dbg !426
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64) to ptr)), !dbg !426
  %call433 = call i64 @mir_result_locals(), !dbg !426
  %call434 = call ptr @__vela_i64_to_string(i64 %call433), !dbg !426
  %r.nat435 = ptrtoint ptr %call434 to i64, !dbg !426
  %a.ptr436 = inttoptr i64 %r.nat435 to ptr, !dbg !426
  call void @eprint(ptr %a.ptr436), !dbg !426
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64) to ptr)), !dbg !426
  %call437 = call ptr @__vela_i64_to_string(i64 %call415), !dbg !426
  %r.nat438 = ptrtoint ptr %call437 to i64, !dbg !426
  %a.ptr439 = inttoptr i64 %r.nat438 to ptr, !dbg !426
  call void @eprintln(ptr %a.ptr439), !dbg !426
  br label %merge427, !dbg !426

else426:                                          ; preds = %match.arm
  br label %merge427, !dbg !426

merge427:                                         ; preds = %else426, %then425
  %ifval440 = phi i64 [ 0, %then425 ], [ 0, %else426 ], !dbg !426
  store i64 %ifval440, ptr %match.res, align 8, !dbg !426
  br label %match.end, !dbg !426

match.arm441:                                     ; preds = %match.next
  %subj.ptr2448 = inttoptr i64 %call411 to ptr, !dbg !426
  %pay.ptr449 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2448, i32 0, i32 1, !dbg !426
  %payload450 = load i64, ptr %pay.ptr449, align 8, !dbg !426
  br label %match.end, !dbg !426

match.next447:                                    ; preds = %match.next
  %ctor.ptr452 = call ptr @HirDecl.Enum(), !dbg !426
  %ctag.ptr453 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr452, i32 0, i32 0, !dbg !426
  %ctag.i8454 = load i8, ptr %ctag.ptr453, align 1, !dbg !426
  %ctag455 = zext i8 %ctag.i8454 to i64, !dbg !426
  %match.cmp456 = icmp eq i64 %tag, %ctag455, !dbg !426
  br i1 %match.cmp456, label %match.arm451, label %match.next457, !dbg !426

match.arm451:                                     ; preds = %match.next447
  %subj.ptr2458 = inttoptr i64 %call411 to ptr, !dbg !426
  %pay.ptr459 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2458, i32 0, i32 1, !dbg !426
  %payload460 = load i64, ptr %pay.ptr459, align 8, !dbg !426
  br label %match.end, !dbg !426

match.next457:                                    ; preds = %match.next447
  %ctor.ptr462 = call ptr @HirDecl.Impl(), !dbg !426
  %ctag.ptr463 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr462, i32 0, i32 0, !dbg !426
  %ctag.i8464 = load i8, ptr %ctag.ptr463, align 1, !dbg !426
  %ctag465 = zext i8 %ctag.i8464 to i64, !dbg !426
  %match.cmp466 = icmp eq i64 %tag, %ctag465, !dbg !426
  br i1 %match.cmp466, label %match.arm461, label %match.next467, !dbg !426

match.arm461:                                     ; preds = %match.next457
  %subj.ptr2468 = inttoptr i64 %call411 to ptr, !dbg !426
  %pay.ptr469 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2468, i32 0, i32 1, !dbg !426
  %payload470 = load i64, ptr %pay.ptr469, align 8, !dbg !426
  br label %match.end, !dbg !426

match.next467:                                    ; preds = %match.next457
  %ctor.ptr472 = call ptr @HirDecl.Trait(), !dbg !426
  %ctag.ptr473 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr472, i32 0, i32 0, !dbg !426
  %ctag.i8474 = load i8, ptr %ctag.ptr473, align 1, !dbg !426
  %ctag475 = zext i8 %ctag.i8474 to i64, !dbg !426
  %match.cmp476 = icmp eq i64 %tag, %ctag475, !dbg !426
  br i1 %match.cmp476, label %match.arm471, label %match.end, !dbg !426

match.arm471:                                     ; preds = %match.next467
  %subj.ptr2477 = inttoptr i64 %call411 to ptr, !dbg !426
  %pay.ptr478 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2477, i32 0, i32 1, !dbg !426
  %payload479 = load i64, ptr %pay.ptr478, align 8, !dbg !426
  br label %match.end, !dbg !426

while.cond482:                                    ; preds = %match.end504, %while.end404
  %di485 = load i64, ptr %di, align 8, !dbg !425
  %lt486 = icmp slt i64 %di485, %call400, !dbg !425
  %lt.i64487 = zext i1 %lt486 to i64, !dbg !425
  %cond488 = trunc i64 %lt.i64487 to i1, !dbg !425
  br i1 %cond488, label %while.body483, label %while.end484, !dbg !425

while.body483:                                    ; preds = %while.cond482
  %lowerer489 = load i64, ptr %lowerer370, align 8, !dbg !433
  %di490 = load i64, ptr %di, align 8, !dbg !433
  %call491 = call i64 @Lowerer.get_decl(i64 %lowerer489, i64 %di490), !dbg !433
  %d492 = alloca i64, align 8, !dbg !433
  store i64 %call491, ptr %d492, align 8, !dbg !433
    #dbg_declare(ptr %d492, !271, !DIExpression(), !434)
  %match.res493 = alloca i64, align 8, !dbg !433
  store i64 0, ptr %match.res493, align 8, !dbg !433
  %is.null494 = icmp eq i64 %call491, 0, !dbg !433
  br i1 %is.null494, label %tag.null496, label %tag.gep495, !dbg !433

while.end484:                                     ; preds = %while.cond482
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64) to ptr)), !dbg !435
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64) to ptr)), !dbg !435
  %fn_count586 = load i64, ptr %fn_count, align 8, !dbg !435
  %call587 = call ptr @__vela_i64_to_string(i64 %fn_count586), !dbg !435
  %r.nat588 = ptrtoint ptr %call587 to i64, !dbg !435
  %a.ptr589 = inttoptr i64 %r.nat588 to ptr, !dbg !435
  call void @println(ptr %a.ptr589), !dbg !435
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64) to ptr)), !dbg !435
  %total_blocks590 = load i64, ptr %total_blocks, align 8, !dbg !435
  %call591 = call ptr @__vela_i64_to_string(i64 %total_blocks590), !dbg !435
  %r.nat592 = ptrtoint ptr %call591 to i64, !dbg !435
  %a.ptr593 = inttoptr i64 %r.nat592 to ptr, !dbg !435
  call void @println(ptr %a.ptr593), !dbg !435
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64) to ptr)), !dbg !435
  %total_stmts594 = load i64, ptr %total_stmts, align 8, !dbg !435
  %call595 = call ptr @__vela_i64_to_string(i64 %total_stmts594), !dbg !435
  %r.nat596 = ptrtoint ptr %call595 to i64, !dbg !435
  %a.ptr597 = inttoptr i64 %r.nat596 to ptr, !dbg !435
  call void @println(ptr %a.ptr597), !dbg !435
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64) to ptr)), !dbg !435
  %cfg_total_loops598 = load i64, ptr %cfg_total_loops, align 8, !dbg !435
  %call599 = call ptr @__vela_i64_to_string(i64 %cfg_total_loops598), !dbg !435
  %r.nat600 = ptrtoint ptr %call599 to i64, !dbg !435
  %a.ptr601 = inttoptr i64 %r.nat600 to ptr, !dbg !435
  call void @println(ptr %a.ptr601), !dbg !435
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64) to ptr)), !dbg !435
  %cfg_total_reachable602 = load i64, ptr %cfg_total_reachable, align 8, !dbg !435
  %call603 = call ptr @__vela_i64_to_string(i64 %cfg_total_reachable602), !dbg !435
  %r.nat604 = ptrtoint ptr %call603 to i64, !dbg !435
  %a.ptr605 = inttoptr i64 %r.nat604 to ptr, !dbg !435
  call void @println(ptr %a.ptr605), !dbg !435
  ret void, !dbg !401

tag.gep495:                                       ; preds = %while.body483
  %subj.ptr498 = inttoptr i64 %call491 to ptr, !dbg !433
  %tag.ptr499 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr498, i32 0, i32 0, !dbg !433
  %tag.i8500 = load i8, ptr %tag.ptr499, align 1, !dbg !433
  %tag.ext501 = zext i8 %tag.i8500 to i64, !dbg !433
  br label %tag.done497, !dbg !433

tag.null496:                                      ; preds = %while.body483
  %tag.mask502 = and i64 %call491, 255, !dbg !433
  br label %tag.done497, !dbg !433

tag.done497:                                      ; preds = %tag.null496, %tag.gep495
  %tag503 = phi i64 [ %tag.ext501, %tag.gep495 ], [ %tag.mask502, %tag.null496 ], !dbg !433
  %ctor.ptr506 = call ptr @HirDecl.Fn(), !dbg !433
  %ctag.ptr507 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr506, i32 0, i32 0, !dbg !433
  %ctag.i8508 = load i8, ptr %ctag.ptr507, align 1, !dbg !433
  %ctag509 = zext i8 %ctag.i8508 to i64, !dbg !433
  %match.cmp510 = icmp eq i64 %tag503, %ctag509, !dbg !433
  br i1 %match.cmp510, label %match.arm505, label %match.next511, !dbg !433

match.end504:                                     ; preds = %match.arm574, %match.next570, %match.arm564, %match.arm554, %match.arm544, %merge528
  %match.val583 = load i64, ptr %match.res493, align 8, !dbg !436
  %di584 = load i64, ptr %di, align 8, !dbg !435
  %add585 = add i64 %di584, 1, !dbg !435
  store i64 %add585, ptr %di, align 8, !dbg !435
  br label %while.cond482, !dbg !435

match.arm505:                                     ; preds = %tag.done497
  %subj.ptr2512 = inttoptr i64 %call491 to ptr, !dbg !433
  %pay.ptr513 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2512, i32 0, i32 1, !dbg !433
  %payload514 = load i64, ptr %pay.ptr513, align 8, !dbg !433
  %call515 = call i64 @mir_build_and_cfg(i64 %payload514), !dbg !433
  %cfg_total_loops516 = load i64, ptr %cfg_total_loops, align 8, !dbg !437
  %call517 = call i64 @cfg_result_loops(), !dbg !437
  %add518 = add i64 %cfg_total_loops516, %call517, !dbg !437
  store i64 %add518, ptr %cfg_total_loops, align 8, !dbg !437
  %cfg_total_reachable519 = load i64, ptr %cfg_total_reachable, align 8, !dbg !436
  %call520 = call i64 @cfg_result_reachable(), !dbg !436
  %add521 = add i64 %cfg_total_reachable519, %call520, !dbg !436
  store i64 %add521, ptr %cfg_total_reachable, align 8, !dbg !436
  %s.ptr522 = inttoptr i64 %r.nat43 to ptr, !dbg !436
  %field523 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr522, i32 0, i32 15, !dbg !436
  %dump_mir524 = load i64, ptr %field523, align 8, !dbg !436
  %cond525 = trunc i64 %dump_mir524 to i1, !dbg !436
  br i1 %cond525, label %then526, label %else527, !dbg !436

match.next511:                                    ; preds = %tag.done497
  %ctor.ptr545 = call ptr @HirDecl.Struct(), !dbg !436
  %ctag.ptr546 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr545, i32 0, i32 0, !dbg !436
  %ctag.i8547 = load i8, ptr %ctag.ptr546, align 1, !dbg !436
  %ctag548 = zext i8 %ctag.i8547 to i64, !dbg !436
  %match.cmp549 = icmp eq i64 %tag503, %ctag548, !dbg !436
  br i1 %match.cmp549, label %match.arm544, label %match.next550, !dbg !436

then526:                                          ; preds = %match.arm505
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64) to ptr)), !dbg !436
  %call529 = call i64 @mir_result_fn_name(), !dbg !436
  %a.ptr530 = inttoptr i64 %call529 to ptr, !dbg !436
  call void @eprint(ptr %a.ptr530), !dbg !436
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64) to ptr)), !dbg !436
  %call531 = call i64 @cfg_result_reachable(), !dbg !436
  %call532 = call ptr @__vela_i64_to_string(i64 %call531), !dbg !436
  %r.nat533 = ptrtoint ptr %call532 to i64, !dbg !436
  %a.ptr534 = inttoptr i64 %r.nat533 to ptr, !dbg !436
  call void @eprint(ptr %a.ptr534), !dbg !436
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64) to ptr)), !dbg !436
  %call535 = call i64 @cfg_result_blocks(), !dbg !436
  %call536 = call ptr @__vela_i64_to_string(i64 %call535), !dbg !436
  %r.nat537 = ptrtoint ptr %call536 to i64, !dbg !436
  %a.ptr538 = inttoptr i64 %r.nat537 to ptr, !dbg !436
  call void @eprint(ptr %a.ptr538), !dbg !436
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64) to ptr)), !dbg !436
  %call539 = call i64 @cfg_result_loops(), !dbg !436
  %call540 = call ptr @__vela_i64_to_string(i64 %call539), !dbg !436
  %r.nat541 = ptrtoint ptr %call540 to i64, !dbg !436
  %a.ptr542 = inttoptr i64 %r.nat541 to ptr, !dbg !436
  call void @eprintln(ptr %a.ptr542), !dbg !436
  br label %merge528, !dbg !436

else527:                                          ; preds = %match.arm505
  br label %merge528, !dbg !436

merge528:                                         ; preds = %else527, %then526
  %ifval543 = phi i64 [ 0, %then526 ], [ 0, %else527 ], !dbg !436
  store i64 %ifval543, ptr %match.res493, align 8, !dbg !436
  br label %match.end504, !dbg !436

match.arm544:                                     ; preds = %match.next511
  %subj.ptr2551 = inttoptr i64 %call491 to ptr, !dbg !436
  %pay.ptr552 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2551, i32 0, i32 1, !dbg !436
  %payload553 = load i64, ptr %pay.ptr552, align 8, !dbg !436
  br label %match.end504, !dbg !436

match.next550:                                    ; preds = %match.next511
  %ctor.ptr555 = call ptr @HirDecl.Enum(), !dbg !436
  %ctag.ptr556 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr555, i32 0, i32 0, !dbg !436
  %ctag.i8557 = load i8, ptr %ctag.ptr556, align 1, !dbg !436
  %ctag558 = zext i8 %ctag.i8557 to i64, !dbg !436
  %match.cmp559 = icmp eq i64 %tag503, %ctag558, !dbg !436
  br i1 %match.cmp559, label %match.arm554, label %match.next560, !dbg !436

match.arm554:                                     ; preds = %match.next550
  %subj.ptr2561 = inttoptr i64 %call491 to ptr, !dbg !436
  %pay.ptr562 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2561, i32 0, i32 1, !dbg !436
  %payload563 = load i64, ptr %pay.ptr562, align 8, !dbg !436
  br label %match.end504, !dbg !436

match.next560:                                    ; preds = %match.next550
  %ctor.ptr565 = call ptr @HirDecl.Impl(), !dbg !436
  %ctag.ptr566 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr565, i32 0, i32 0, !dbg !436
  %ctag.i8567 = load i8, ptr %ctag.ptr566, align 1, !dbg !436
  %ctag568 = zext i8 %ctag.i8567 to i64, !dbg !436
  %match.cmp569 = icmp eq i64 %tag503, %ctag568, !dbg !436
  br i1 %match.cmp569, label %match.arm564, label %match.next570, !dbg !436

match.arm564:                                     ; preds = %match.next560
  %subj.ptr2571 = inttoptr i64 %call491 to ptr, !dbg !436
  %pay.ptr572 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2571, i32 0, i32 1, !dbg !436
  %payload573 = load i64, ptr %pay.ptr572, align 8, !dbg !436
  br label %match.end504, !dbg !436

match.next570:                                    ; preds = %match.next560
  %ctor.ptr575 = call ptr @HirDecl.Trait(), !dbg !436
  %ctag.ptr576 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr575, i32 0, i32 0, !dbg !436
  %ctag.i8577 = load i8, ptr %ctag.ptr576, align 1, !dbg !436
  %ctag578 = zext i8 %ctag.i8577 to i64, !dbg !436
  %match.cmp579 = icmp eq i64 %tag503, %ctag578, !dbg !436
  br i1 %match.cmp579, label %match.arm574, label %match.end504, !dbg !436

match.arm574:                                     ; preds = %match.next570
  %subj.ptr2580 = inttoptr i64 %call491 to ptr, !dbg !436
  %pay.ptr581 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2580, i32 0, i32 1, !dbg !436
  %payload582 = load i64, ptr %pay.ptr581, align 8, !dbg !436
  br label %match.end504, !dbg !436

then610:                                          ; preds = %merge363
  %struct613 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !438
  %field614 = getelementptr inbounds nuw { i64, i64 }, ptr %struct613, i32 0, i32 0, !dbg !438
  store i64 %input_path221, ptr %field614, align 8, !dbg !438
  %decls615 = load i64, ptr %decls, align 8, !dbg !438
  %field616 = getelementptr inbounds nuw { i64, i64 }, ptr %struct613, i32 0, i32 1, !dbg !438
  store i64 %decls615, ptr %field616, align 8, !dbg !438
  %struct.i64617 = ptrtoint ptr %struct613 to i64, !dbg !438
  %file618 = alloca i64, align 8, !dbg !438
  store i64 %struct.i64617, ptr %file618, align 8, !dbg !438
    #dbg_declare(ptr %file618, !272, !DIExpression(), !439)
  %lowerer619 = alloca i64, align 8, !dbg !440
  %call620 = call i64 @Lowerer.new(), !dbg !440
  store i64 %call620, ptr %lowerer619, align 8, !dbg !440
    #dbg_declare(ptr %lowerer619, !273, !DIExpression(), !441)
  %lowerer621 = load i64, ptr %lowerer619, align 8, !dbg !440
  %call622 = call i64 @Lowerer.lower_file(i64 %lowerer621, i64 %struct.i64617), !dbg !440
  %lowerer623 = load i64, ptr %lowerer619, align 8, !dbg !440
  %call624 = call i64 @print_hir_decl_names(i64 %lowerer623), !dbg !440
  br label %merge612, !dbg !440

else611:                                          ; preds = %merge363
  br label %merge612, !dbg !440

merge612:                                         ; preds = %else611, %then610
  %ifval625 = phi i64 [ %call624, %then610 ], [ 0, %else611 ], !dbg !440
  %s.ptr626 = inttoptr i64 %r.nat43 to ptr, !dbg !440
  %field627 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr626, i32 0, i32 15, !dbg !440
  %dump_mir628 = load i64, ptr %field627, align 8, !dbg !440
  %cond629 = trunc i64 %dump_mir628 to i1, !dbg !440
  br i1 %cond629, label %then630, label %else631, !dbg !440

then630:                                          ; preds = %merge612
  %struct633 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !442
  %field634 = getelementptr inbounds nuw { i64, i64 }, ptr %struct633, i32 0, i32 0, !dbg !442
  store i64 %input_path221, ptr %field634, align 8, !dbg !442
  %decls635 = load i64, ptr %decls, align 8, !dbg !442
  %field636 = getelementptr inbounds nuw { i64, i64 }, ptr %struct633, i32 0, i32 1, !dbg !442
  store i64 %decls635, ptr %field636, align 8, !dbg !442
  %struct.i64637 = ptrtoint ptr %struct633 to i64, !dbg !442
  %file638 = alloca i64, align 8, !dbg !442
  store i64 %struct.i64637, ptr %file638, align 8, !dbg !442
    #dbg_declare(ptr %file638, !274, !DIExpression(), !443)
  %lowerer639 = alloca i64, align 8, !dbg !444
  %call640 = call i64 @Lowerer.new(), !dbg !444
  store i64 %call640, ptr %lowerer639, align 8, !dbg !444
    #dbg_declare(ptr %lowerer639, !275, !DIExpression(), !445)
  %lowerer641 = load i64, ptr %lowerer639, align 8, !dbg !444
  %call642 = call i64 @Lowerer.lower_file(i64 %lowerer641, i64 %struct.i64637), !dbg !444
  %lowerer643 = load i64, ptr %lowerer639, align 8, !dbg !446
  %call644 = call i64 @Lowerer.get_decl_count(i64 %lowerer643), !dbg !446
  %n_decls645 = alloca i64, align 8, !dbg !446
  store i64 %call644, ptr %n_decls645, align 8, !dbg !446
    #dbg_declare(ptr %n_decls645, !276, !DIExpression(), !447)
  %di646 = alloca i64, align 8, !dbg !448
  store i64 0, ptr %di646, align 8, !dbg !448
    #dbg_declare(ptr %di646, !277, !DIExpression(), !449)
  br label %while.cond647, !dbg !450

else631:                                          ; preds = %merge612
  br label %merge632, !dbg !451

merge632:                                         ; preds = %else631, %while.end649
  %ifval737 = phi i64 [ 0, %while.end649 ], [ 0, %else631 ], !dbg !451
  %s.ptr738 = inttoptr i64 %r.nat43 to ptr, !dbg !451
  %field739 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr738, i32 0, i32 13, !dbg !451
  %check_only740 = load i64, ptr %field739, align 8, !dbg !451
  %cond741 = trunc i64 %check_only740 to i1, !dbg !451
  br i1 %cond741, label %then742, label %else743, !dbg !451

while.cond647:                                    ; preds = %match.end669, %then630
  %di650 = load i64, ptr %di646, align 8, !dbg !450
  %lt651 = icmp slt i64 %di650, %call644, !dbg !450
  %lt.i64652 = zext i1 %lt651 to i64, !dbg !450
  %cond653 = trunc i64 %lt.i64652 to i1, !dbg !450
  br i1 %cond653, label %while.body648, label %while.end649, !dbg !450

while.body648:                                    ; preds = %while.cond647
  %lowerer654 = load i64, ptr %lowerer639, align 8, !dbg !452
  %di655 = load i64, ptr %di646, align 8, !dbg !452
  %call656 = call i64 @Lowerer.get_decl(i64 %lowerer654, i64 %di655), !dbg !452
  %d657 = alloca i64, align 8, !dbg !452
  store i64 %call656, ptr %d657, align 8, !dbg !452
    #dbg_declare(ptr %d657, !278, !DIExpression(), !453)
  %match.res658 = alloca i64, align 8, !dbg !452
  store i64 0, ptr %match.res658, align 8, !dbg !452
  %is.null659 = icmp eq i64 %call656, 0, !dbg !452
  br i1 %is.null659, label %tag.null661, label %tag.gep660, !dbg !452

while.end649:                                     ; preds = %while.cond647
  br label %merge632, !dbg !451

tag.gep660:                                       ; preds = %while.body648
  %subj.ptr663 = inttoptr i64 %call656 to ptr, !dbg !452
  %tag.ptr664 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr663, i32 0, i32 0, !dbg !452
  %tag.i8665 = load i8, ptr %tag.ptr664, align 1, !dbg !452
  %tag.ext666 = zext i8 %tag.i8665 to i64, !dbg !452
  br label %tag.done662, !dbg !452

tag.null661:                                      ; preds = %while.body648
  %tag.mask667 = and i64 %call656, 255, !dbg !452
  br label %tag.done662, !dbg !452

tag.done662:                                      ; preds = %tag.null661, %tag.gep660
  %tag668 = phi i64 [ %tag.ext666, %tag.gep660 ], [ %tag.mask667, %tag.null661 ], !dbg !452
  %ctor.ptr671 = call ptr @HirDecl.Fn(), !dbg !452
  %ctag.ptr672 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr671, i32 0, i32 0, !dbg !452
  %ctag.i8673 = load i8, ptr %ctag.ptr672, align 1, !dbg !452
  %ctag674 = zext i8 %ctag.i8673 to i64, !dbg !452
  %match.cmp675 = icmp eq i64 %tag668, %ctag674, !dbg !452
  br i1 %match.cmp675, label %match.arm670, label %match.next676, !dbg !452

match.end669:                                     ; preds = %match.arm725, %match.next721, %match.arm715, %match.arm705, %match.arm695, %match.arm670
  %match.val734 = load i64, ptr %match.res658, align 8, !dbg !452
  %di735 = load i64, ptr %di646, align 8, !dbg !451
  %add736 = add i64 %di735, 1, !dbg !451
  store i64 %add736, ptr %di646, align 8, !dbg !451
  br label %while.cond647, !dbg !451

match.arm670:                                     ; preds = %tag.done662
  %subj.ptr2677 = inttoptr i64 %call656 to ptr, !dbg !452
  %pay.ptr678 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2677, i32 0, i32 1, !dbg !452
  %payload679 = load i64, ptr %pay.ptr678, align 8, !dbg !452
  %call680 = call i64 @mir_build(i64 %payload679), !dbg !452
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64) to ptr)), !dbg !452
  %call681 = call i64 @mir_result_fn_name(), !dbg !452
  %a.ptr682 = inttoptr i64 %call681 to ptr, !dbg !452
  call void @eprint(ptr %a.ptr682), !dbg !452
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64) to ptr)), !dbg !452
  %call683 = call i64 @mir_result_blocks(), !dbg !452
  %call684 = call ptr @__vela_i64_to_string(i64 %call683), !dbg !452
  %r.nat685 = ptrtoint ptr %call684 to i64, !dbg !452
  %a.ptr686 = inttoptr i64 %r.nat685 to ptr, !dbg !452
  call void @eprint(ptr %a.ptr686), !dbg !452
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64) to ptr)), !dbg !452
  %call687 = call i64 @mir_result_locals(), !dbg !452
  %call688 = call ptr @__vela_i64_to_string(i64 %call687), !dbg !452
  %r.nat689 = ptrtoint ptr %call688 to i64, !dbg !452
  %a.ptr690 = inttoptr i64 %r.nat689 to ptr, !dbg !452
  call void @eprint(ptr %a.ptr690), !dbg !452
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64) to ptr)), !dbg !452
  %call691 = call i64 @mir_result_stmts(), !dbg !452
  %call692 = call ptr @__vela_i64_to_string(i64 %call691), !dbg !452
  %r.nat693 = ptrtoint ptr %call692 to i64, !dbg !452
  %a.ptr694 = inttoptr i64 %r.nat693 to ptr, !dbg !452
  call void @eprintln(ptr %a.ptr694), !dbg !452
  store i64 0, ptr %match.res658, align 8, !dbg !452
  br label %match.end669, !dbg !452

match.next676:                                    ; preds = %tag.done662
  %ctor.ptr696 = call ptr @HirDecl.Struct(), !dbg !452
  %ctag.ptr697 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr696, i32 0, i32 0, !dbg !452
  %ctag.i8698 = load i8, ptr %ctag.ptr697, align 1, !dbg !452
  %ctag699 = zext i8 %ctag.i8698 to i64, !dbg !452
  %match.cmp700 = icmp eq i64 %tag668, %ctag699, !dbg !452
  br i1 %match.cmp700, label %match.arm695, label %match.next701, !dbg !452

match.arm695:                                     ; preds = %match.next676
  %subj.ptr2702 = inttoptr i64 %call656 to ptr, !dbg !452
  %pay.ptr703 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2702, i32 0, i32 1, !dbg !452
  %payload704 = load i64, ptr %pay.ptr703, align 8, !dbg !452
  br label %match.end669, !dbg !452

match.next701:                                    ; preds = %match.next676
  %ctor.ptr706 = call ptr @HirDecl.Enum(), !dbg !452
  %ctag.ptr707 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr706, i32 0, i32 0, !dbg !452
  %ctag.i8708 = load i8, ptr %ctag.ptr707, align 1, !dbg !452
  %ctag709 = zext i8 %ctag.i8708 to i64, !dbg !452
  %match.cmp710 = icmp eq i64 %tag668, %ctag709, !dbg !452
  br i1 %match.cmp710, label %match.arm705, label %match.next711, !dbg !452

match.arm705:                                     ; preds = %match.next701
  %subj.ptr2712 = inttoptr i64 %call656 to ptr, !dbg !452
  %pay.ptr713 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2712, i32 0, i32 1, !dbg !452
  %payload714 = load i64, ptr %pay.ptr713, align 8, !dbg !452
  br label %match.end669, !dbg !452

match.next711:                                    ; preds = %match.next701
  %ctor.ptr716 = call ptr @HirDecl.Impl(), !dbg !452
  %ctag.ptr717 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr716, i32 0, i32 0, !dbg !452
  %ctag.i8718 = load i8, ptr %ctag.ptr717, align 1, !dbg !452
  %ctag719 = zext i8 %ctag.i8718 to i64, !dbg !452
  %match.cmp720 = icmp eq i64 %tag668, %ctag719, !dbg !452
  br i1 %match.cmp720, label %match.arm715, label %match.next721, !dbg !452

match.arm715:                                     ; preds = %match.next711
  %subj.ptr2722 = inttoptr i64 %call656 to ptr, !dbg !452
  %pay.ptr723 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2722, i32 0, i32 1, !dbg !452
  %payload724 = load i64, ptr %pay.ptr723, align 8, !dbg !452
  br label %match.end669, !dbg !452

match.next721:                                    ; preds = %match.next711
  %ctor.ptr726 = call ptr @HirDecl.Trait(), !dbg !452
  %ctag.ptr727 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr726, i32 0, i32 0, !dbg !452
  %ctag.i8728 = load i8, ptr %ctag.ptr727, align 1, !dbg !452
  %ctag729 = zext i8 %ctag.i8728 to i64, !dbg !452
  %match.cmp730 = icmp eq i64 %tag668, %ctag729, !dbg !452
  br i1 %match.cmp730, label %match.arm725, label %match.end669, !dbg !452

match.arm725:                                     ; preds = %match.next721
  %subj.ptr2731 = inttoptr i64 %call656 to ptr, !dbg !452
  %pay.ptr732 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2731, i32 0, i32 1, !dbg !452
  %payload733 = load i64, ptr %pay.ptr732, align 8, !dbg !452
  br label %match.end669, !dbg !452

then742:                                          ; preds = %merge632
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64) to ptr)), !dbg !451
  %parse_total745 = load i64, ptr %parse_total, align 8, !dbg !451
  %call746 = call ptr @__vela_i64_to_string(i64 %parse_total745), !dbg !451
  %r.nat747 = ptrtoint ptr %call746 to i64, !dbg !451
  %a.ptr748 = inttoptr i64 %r.nat747 to ptr, !dbg !451
  call void @eprint(ptr %a.ptr748), !dbg !451
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64) to ptr)), !dbg !451
  %struct749 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !454
  %field750 = getelementptr inbounds nuw { i64, i64 }, ptr %struct749, i32 0, i32 0, !dbg !454
  store i64 %input_path221, ptr %field750, align 8, !dbg !454
  %decls751 = load i64, ptr %decls, align 8, !dbg !454
  %field752 = getelementptr inbounds nuw { i64, i64 }, ptr %struct749, i32 0, i32 1, !dbg !454
  store i64 %decls751, ptr %field752, align 8, !dbg !454
  %struct.i64753 = ptrtoint ptr %struct749 to i64, !dbg !454
  %file754 = alloca i64, align 8, !dbg !454
  store i64 %struct.i64753, ptr %file754, align 8, !dbg !454
    #dbg_declare(ptr %file754, !279, !DIExpression(), !455)
  %chk = alloca i64, align 8, !dbg !456
  %call755 = call i64 @Checker.new(), !dbg !456
  store i64 %call755, ptr %chk, align 8, !dbg !456
    #dbg_declare(ptr %chk, !280, !DIExpression(), !457)
  %chk756 = load i64, ptr %chk, align 8, !dbg !456
  %call757 = call i64 @Checker.check(i64 %chk756, i64 %struct.i64753), !dbg !456
  %chk758 = load i64, ptr %chk, align 8, !dbg !458
  %call759 = call i64 @Checker.get_warnings(i64 %chk758), !dbg !458
  %warnings = alloca i64, align 8, !dbg !458
  store i64 %call759, ptr %warnings, align 8, !dbg !458
    #dbg_declare(ptr %warnings, !281, !DIExpression(), !459)
  %call760 = call i64 @List.len(i64 %call759), !dbg !460
  %warn_count = alloca i64, align 8, !dbg !460
  store i64 %call760, ptr %warn_count, align 8, !dbg !460
    #dbg_declare(ptr %warn_count, !282, !DIExpression(), !461)
  %gt761 = icmp sgt i64 %call760, 0, !dbg !460
  %gt.i64762 = zext i1 %gt761 to i64, !dbg !460
  %cond763 = trunc i64 %gt.i64762 to i1, !dbg !460
  br i1 %cond763, label %then764, label %else765, !dbg !460

else743:                                          ; preds = %merge632
  br label %merge744, !dbg !462

merge744:                                         ; preds = %else743
  %total_phases = alloca i64, align 8, !dbg !463
  store i64 2, ptr %total_phases, align 8, !dbg !463
    #dbg_declare(ptr %total_phases, !289, !DIExpression(), !464)
  %run_hir = alloca i64, align 8, !dbg !465
  store i64 0, ptr %run_hir, align 8, !dbg !465
    #dbg_declare(ptr %run_hir, !290, !DIExpression(), !466)
  %s.ptr803 = inttoptr i64 %r.nat43 to ptr, !dbg !465
  %field804 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr803, i32 0, i32 17, !dbg !465
  %enable_hir805 = load i64, ptr %field804, align 8, !dbg !465
  %cond806 = trunc i64 %enable_hir805 to i1, !dbg !465
  br i1 %cond806, label %then807, label %else808, !dbg !465

then764:                                          ; preds = %then742
  %wi = alloca i64, align 8, !dbg !467
  store i64 0, ptr %wi, align 8, !dbg !467
    #dbg_declare(ptr %wi, !283, !DIExpression(), !468)
  br label %while.cond767, !dbg !469

else765:                                          ; preds = %then742
  br label %merge766, !dbg !470

merge766:                                         ; preds = %else765, %while.end769
  %ifval779 = phi i64 [ 0, %while.end769 ], [ 0, %else765 ], !dbg !470
  %chk780 = load i64, ptr %chk, align 8, !dbg !471
  %call781 = call i64 @Checker.get_errors(i64 %chk780), !dbg !471
  %errors = alloca i64, align 8, !dbg !471
  store i64 %call781, ptr %errors, align 8, !dbg !471
    #dbg_declare(ptr %errors, !285, !DIExpression(), !472)
  %call782 = call i64 @List.len(i64 %call781), !dbg !473
  %err_count = alloca i64, align 8, !dbg !473
  store i64 %call782, ptr %err_count, align 8, !dbg !473
    #dbg_declare(ptr %err_count, !286, !DIExpression(), !474)
  %gt783 = icmp sgt i64 %call782, 0, !dbg !473
  %gt.i64784 = zext i1 %gt783 to i64, !dbg !473
  %cond785 = trunc i64 %gt.i64784 to i1, !dbg !473
  br i1 %cond785, label %then786, label %else787, !dbg !473

while.cond767:                                    ; preds = %while.body768, %then764
  %wi770 = load i64, ptr %wi, align 8, !dbg !469
  %lt771 = icmp slt i64 %wi770, %call760, !dbg !469
  %lt.i64772 = zext i1 %lt771 to i64, !dbg !469
  %cond773 = trunc i64 %lt.i64772 to i1, !dbg !469
  br i1 %cond773, label %while.body768, label %while.end769, !dbg !469

while.body768:                                    ; preds = %while.cond767
  %wi774 = load i64, ptr %wi, align 8, !dbg !475
  %idx775 = call i64 @List.__index(i64 %call759, i64 %wi774), !dbg !475
  %wmsg = alloca i64, align 8, !dbg !475
  store i64 %idx775, ptr %wmsg, align 8, !dbg !475
    #dbg_declare(ptr %wmsg, !284, !DIExpression(), !476)
  %a.ptr776 = inttoptr i64 %idx775 to ptr, !dbg !475
  call void @eprintln(ptr %a.ptr776), !dbg !475
  %wi777 = load i64, ptr %wi, align 8, !dbg !470
  %add778 = add i64 %wi777, 1, !dbg !470
  store i64 %add778, ptr %wi, align 8, !dbg !470
  br label %while.cond767, !dbg !470

while.end769:                                     ; preds = %while.cond767
  br label %merge766, !dbg !470

then786:                                          ; preds = %merge766
  %ei789 = alloca i64, align 8, !dbg !477
  store i64 0, ptr %ei789, align 8, !dbg !477
    #dbg_declare(ptr %ei789, !287, !DIExpression(), !478)
  br label %while.cond790, !dbg !479

else787:                                          ; preds = %merge766
  br label %merge788, !dbg !480

merge788:                                         ; preds = %else787, %while.end792
  %ifval802 = phi i64 [ 0, %while.end792 ], [ 0, %else787 ], !dbg !480
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64) to ptr)), !dbg !480
  ret void, !dbg !462

while.cond790:                                    ; preds = %while.body791, %then786
  %ei793 = load i64, ptr %ei789, align 8, !dbg !479
  %lt794 = icmp slt i64 %ei793, %call782, !dbg !479
  %lt.i64795 = zext i1 %lt794 to i64, !dbg !479
  %cond796 = trunc i64 %lt.i64795 to i1, !dbg !479
  br i1 %cond796, label %while.body791, label %while.end792, !dbg !479

while.body791:                                    ; preds = %while.cond790
  %ei797 = load i64, ptr %ei789, align 8, !dbg !481
  %idx798 = call i64 @List.__index(i64 %call781, i64 %ei797), !dbg !481
  %msg = alloca i64, align 8, !dbg !481
  store i64 %idx798, ptr %msg, align 8, !dbg !481
    #dbg_declare(ptr %msg, !288, !DIExpression(), !482)
  %a.ptr799 = inttoptr i64 %idx798 to ptr, !dbg !481
  call void @eprintln(ptr %a.ptr799), !dbg !481
  %ei800 = load i64, ptr %ei789, align 8, !dbg !480
  %add801 = add i64 %ei800, 1, !dbg !480
  store i64 %add801, ptr %ei789, align 8, !dbg !480
  br label %while.cond790, !dbg !480

while.end792:                                     ; preds = %while.cond790
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64) to ptr)), !dbg !480
  call void @__libc_exit(i32 1), !dbg !480
  br label %merge788, !dbg !480

then807:                                          ; preds = %merge744
  store i64 1, ptr %run_hir, align 8, !dbg !483
  store i64 3, ptr %total_phases, align 8, !dbg !484
  br label %merge809, !dbg !484

else808:                                          ; preds = %merge744
  br label %merge809, !dbg !484

merge809:                                         ; preds = %else808, %then807
  %ifval810 = phi i64 [ 3, %then807 ], [ 0, %else808 ], !dbg !484
  %s.ptr811 = inttoptr i64 %r.nat43 to ptr, !dbg !484
  %field812 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr811, i32 0, i32 18, !dbg !484
  %enable_mir813 = load i64, ptr %field812, align 8, !dbg !484
  %cond814 = trunc i64 %enable_mir813 to i1, !dbg !484
  br i1 %cond814, label %then815, label %else816, !dbg !484

then815:                                          ; preds = %merge809
  store i64 1, ptr %run_hir, align 8, !dbg !485
  store i64 4, ptr %total_phases, align 8, !dbg !486
  br label %merge817, !dbg !486

else816:                                          ; preds = %merge809
  br label %merge817, !dbg !486

merge817:                                         ; preds = %else816, %then815
  %ifval818 = phi i64 [ 4, %then815 ], [ 0, %else816 ], !dbg !486
  %run_hir819 = load i64, ptr %run_hir, align 8, !dbg !486
  %eq820 = icmp eq i64 %run_hir819, 1, !dbg !486
  %eq.i64821 = zext i1 %eq820 to i64, !dbg !486
  %cond822 = trunc i64 %eq.i64821 to i1, !dbg !486
  br i1 %cond822, label %then823, label %else824, !dbg !486

then823:                                          ; preds = %merge817
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64) to ptr)), !dbg !486
  %total_phases826 = load i64, ptr %total_phases, align 8, !dbg !486
  %call827 = call ptr @__vela_i64_to_string(i64 %total_phases826), !dbg !486
  %r.nat828 = ptrtoint ptr %call827 to i64, !dbg !486
  %a.ptr829 = inttoptr i64 %r.nat828 to ptr, !dbg !486
  call void @eprint(ptr %a.ptr829), !dbg !486
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64) to ptr)), !dbg !486
  %struct830 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !487
  %field831 = getelementptr inbounds nuw { i64, i64 }, ptr %struct830, i32 0, i32 0, !dbg !487
  store i64 %input_path221, ptr %field831, align 8, !dbg !487
  %decls832 = load i64, ptr %decls, align 8, !dbg !487
  %field833 = getelementptr inbounds nuw { i64, i64 }, ptr %struct830, i32 0, i32 1, !dbg !487
  store i64 %decls832, ptr %field833, align 8, !dbg !487
  %struct.i64834 = ptrtoint ptr %struct830 to i64, !dbg !487
  %hir_file = alloca i64, align 8, !dbg !487
  store i64 %struct.i64834, ptr %hir_file, align 8, !dbg !487
    #dbg_declare(ptr %hir_file, !291, !DIExpression(), !488)
  %lowerer835 = alloca i64, align 8, !dbg !489
  %call836 = call i64 @Lowerer.new(), !dbg !489
  store i64 %call836, ptr %lowerer835, align 8, !dbg !489
    #dbg_declare(ptr %lowerer835, !292, !DIExpression(), !490)
  %lowerer837 = load i64, ptr %lowerer835, align 8, !dbg !489
  %call838 = call i64 @Lowerer.lower_file(i64 %lowerer837, i64 %struct.i64834), !dbg !489
  %lowerer839 = load i64, ptr %lowerer835, align 8, !dbg !491
  %call840 = call i64 @Lowerer.get_errors(i64 %lowerer839), !dbg !491
  %low_errors841 = alloca i64, align 8, !dbg !491
  store i64 %call840, ptr %low_errors841, align 8, !dbg !491
    #dbg_declare(ptr %low_errors841, !293, !DIExpression(), !492)
  %call842 = call i64 @List.len(i64 %call840), !dbg !493
  %low_err_count843 = alloca i64, align 8, !dbg !493
  store i64 %call842, ptr %low_err_count843, align 8, !dbg !493
    #dbg_declare(ptr %low_err_count843, !294, !DIExpression(), !494)
  %gt844 = icmp sgt i64 %call842, 0, !dbg !493
  %gt.i64845 = zext i1 %gt844 to i64, !dbg !493
  %cond846 = trunc i64 %gt.i64845 to i1, !dbg !493
  br i1 %cond846, label %then847, label %else848, !dbg !493

else824:                                          ; preds = %merge817
  br label %merge825, !dbg !495

merge825:                                         ; preds = %else824, %merge870
  %ifval1045 = phi i64 [ %ifval1044, %merge870 ], [ 0, %else824 ], !dbg !495
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.176, i32 0, i32 1) to i64) to ptr)), !dbg !495
  %total_phases1046 = load i64, ptr %total_phases, align 8, !dbg !495
  %call1047 = call ptr @__vela_i64_to_string(i64 %total_phases1046), !dbg !495
  %r.nat1048 = ptrtoint ptr %call1047 to i64, !dbg !495
  %a.ptr1049 = inttoptr i64 %r.nat1048 to ptr, !dbg !495
  call void @eprint(ptr %a.ptr1049), !dbg !495
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.177, i32 0, i32 1) to i64) to ptr)), !dbg !495
  %total_phases1050 = load i64, ptr %total_phases, align 8, !dbg !495
  %call1051 = call ptr @__vela_i64_to_string(i64 %total_phases1050), !dbg !495
  %r.nat1052 = ptrtoint ptr %call1051 to i64, !dbg !495
  %a.ptr1053 = inttoptr i64 %r.nat1052 to ptr, !dbg !495
  call void @eprint(ptr %a.ptr1053), !dbg !495
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.178, i32 0, i32 1) to i64) to ptr)), !dbg !495
  %struct1054 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !496
  %field1055 = getelementptr inbounds nuw { i64, i64 }, ptr %struct1054, i32 0, i32 0, !dbg !496
  store i64 %input_path221, ptr %field1055, align 8, !dbg !496
  %decls1056 = load i64, ptr %decls, align 8, !dbg !496
  %field1057 = getelementptr inbounds nuw { i64, i64 }, ptr %struct1054, i32 0, i32 1, !dbg !496
  store i64 %decls1056, ptr %field1057, align 8, !dbg !496
  %struct.i641058 = ptrtoint ptr %struct1054 to i64, !dbg !496
  %file1059 = alloca i64, align 8, !dbg !496
  store i64 %struct.i641058, ptr %file1059, align 8, !dbg !496
    #dbg_declare(ptr %file1059, !314, !DIExpression(), !497)
  %ctx = alloca i64, align 8, !dbg !498
  %triple1060 = load ptr, ptr %triple, align 8, !dbg !498
  %v.i641061 = ptrtoint ptr %triple1060 to i64, !dbg !498
  %call1062 = call i64 @CodegenCtx.new(i64 %input_path221, i64 %v.i641061), !dbg !498
  store i64 %call1062, ptr %ctx, align 8, !dbg !498
    #dbg_declare(ptr %ctx, !315, !DIExpression(), !499)
  %s.ptr1063 = inttoptr i64 %r.nat43 to ptr, !dbg !498
  %field1064 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1063, i32 0, i32 11, !dbg !498
  %test_mode1065 = load i64, ptr %field1064, align 8, !dbg !498
  %cond1066 = trunc i64 %test_mode1065 to i1, !dbg !498
  br i1 %cond1066, label %then1067, label %else1068, !dbg !498

then847:                                          ; preds = %then823
  %ei850 = alloca i64, align 8, !dbg !500
  store i64 0, ptr %ei850, align 8, !dbg !500
    #dbg_declare(ptr %ei850, !295, !DIExpression(), !501)
  br label %while.cond851, !dbg !502

else848:                                          ; preds = %then823
  br label %merge849, !dbg !503

merge849:                                         ; preds = %else848, %while.end853
  %ifval863 = phi i64 [ 0, %while.end853 ], [ 0, %else848 ], !dbg !503
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.156, i32 0, i32 1) to i64) to ptr)), !dbg !503
  %s.ptr864 = inttoptr i64 %r.nat43 to ptr, !dbg !503
  %field865 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr864, i32 0, i32 18, !dbg !503
  %enable_mir866 = load i64, ptr %field865, align 8, !dbg !503
  %cond867 = trunc i64 %enable_mir866 to i1, !dbg !503
  br i1 %cond867, label %then868, label %else869, !dbg !503

while.cond851:                                    ; preds = %while.body852, %then847
  %ei854 = load i64, ptr %ei850, align 8, !dbg !502
  %lt855 = icmp slt i64 %ei854, %call842, !dbg !502
  %lt.i64856 = zext i1 %lt855 to i64, !dbg !502
  %cond857 = trunc i64 %lt.i64856 to i1, !dbg !502
  br i1 %cond857, label %while.body852, label %while.end853, !dbg !502

while.body852:                                    ; preds = %while.cond851
  %ei858 = load i64, ptr %ei850, align 8, !dbg !502
  %idx859 = call i64 @List.__index(i64 %call840, i64 %ei858), !dbg !502
  %a.ptr860 = inttoptr i64 %idx859 to ptr, !dbg !502
  call void @eprintln(ptr %a.ptr860), !dbg !502
  %ei861 = load i64, ptr %ei850, align 8, !dbg !503
  %add862 = add i64 %ei861, 1, !dbg !503
  store i64 %add862, ptr %ei850, align 8, !dbg !503
  br label %while.cond851, !dbg !503

while.end853:                                     ; preds = %while.cond851
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.155, i32 0, i32 1) to i64) to ptr)), !dbg !503
  call void @__libc_exit(i32 1), !dbg !503
  br label %merge849, !dbg !503

then868:                                          ; preds = %merge849
  %s.ptr871 = inttoptr i64 %r.nat43 to ptr, !dbg !503
  %field872 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr871, i32 0, i32 15, !dbg !503
  %dump_mir873 = load i64, ptr %field872, align 8, !dbg !503
  %cond874 = trunc i64 %dump_mir873 to i1, !dbg !503
  br i1 %cond874, label %then875, label %else876, !dbg !503

else869:                                          ; preds = %merge849
  br label %merge870, !dbg !495

merge870:                                         ; preds = %else869, %while.end890
  %ifval1044 = phi i64 [ 0, %while.end890 ], [ 0, %else869 ], !dbg !495
  br label %merge825, !dbg !495

then875:                                          ; preds = %then868
  %call878 = call i64 @mir_set_verbose(i64 1), !dbg !503
  br label %merge877, !dbg !503

else876:                                          ; preds = %then868
  br label %merge877, !dbg !503

merge877:                                         ; preds = %else876, %then875
  %ifval879 = phi i64 [ %call878, %then875 ], [ 0, %else876 ], !dbg !503
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.157, i32 0, i32 1) to i64) to ptr)), !dbg !503
  %total_phases880 = load i64, ptr %total_phases, align 8, !dbg !503
  %call881 = call ptr @__vela_i64_to_string(i64 %total_phases880), !dbg !503
  %r.nat882 = ptrtoint ptr %call881 to i64, !dbg !503
  %a.ptr883 = inttoptr i64 %r.nat882 to ptr, !dbg !503
  call void @eprint(ptr %a.ptr883), !dbg !503
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.158, i32 0, i32 1) to i64) to ptr)), !dbg !503
  %mir_fn_count = alloca i64, align 8, !dbg !504
  store i64 0, ptr %mir_fn_count, align 8, !dbg !504
    #dbg_declare(ptr %mir_fn_count, !296, !DIExpression(), !505)
  %mir_total_blocks = alloca i64, align 8, !dbg !506
  store i64 0, ptr %mir_total_blocks, align 8, !dbg !506
    #dbg_declare(ptr %mir_total_blocks, !297, !DIExpression(), !507)
  %mir_total_reachable = alloca i64, align 8, !dbg !508
  store i64 0, ptr %mir_total_reachable, align 8, !dbg !508
    #dbg_declare(ptr %mir_total_reachable, !298, !DIExpression(), !509)
  %mir_total_loops = alloca i64, align 8, !dbg !510
  store i64 0, ptr %mir_total_loops, align 8, !dbg !510
    #dbg_declare(ptr %mir_total_loops, !299, !DIExpression(), !511)
  %mir_borrow_conflicts = alloca i64, align 8, !dbg !512
  store i64 0, ptr %mir_borrow_conflicts, align 8, !dbg !512
    #dbg_declare(ptr %mir_borrow_conflicts, !300, !DIExpression(), !513)
  %mir_borrow_packed = alloca i64, align 8, !dbg !514
  store i64 0, ptr %mir_borrow_packed, align 8, !dbg !514
    #dbg_declare(ptr %mir_borrow_packed, !301, !DIExpression(), !515)
  %mir_escape_packed = alloca i64, align 8, !dbg !516
  store i64 0, ptr %mir_escape_packed, align 8, !dbg !516
    #dbg_declare(ptr %mir_escape_packed, !302, !DIExpression(), !517)
  %mir_scope_violations = alloca i64, align 8, !dbg !518
  store i64 0, ptr %mir_scope_violations, align 8, !dbg !518
    #dbg_declare(ptr %mir_scope_violations, !303, !DIExpression(), !519)
  %mir_num_arenas = alloca i64, align 8, !dbg !520
  store i64 0, ptr %mir_num_arenas, align 8, !dbg !520
    #dbg_declare(ptr %mir_num_arenas, !304, !DIExpression(), !521)
  %lowerer884 = load i64, ptr %lowerer835, align 8, !dbg !522
  %call885 = call i64 @Lowerer.get_decl_count(i64 %lowerer884), !dbg !522
  %n_decls886 = alloca i64, align 8, !dbg !522
  store i64 %call885, ptr %n_decls886, align 8, !dbg !522
    #dbg_declare(ptr %n_decls886, !305, !DIExpression(), !523)
  %di887 = alloca i64, align 8, !dbg !524
  store i64 0, ptr %di887, align 8, !dbg !524
    #dbg_declare(ptr %di887, !306, !DIExpression(), !525)
  br label %while.cond888, !dbg !526

while.cond888:                                    ; preds = %match.end910, %merge877
  %di891 = load i64, ptr %di887, align 8, !dbg !526
  %lt892 = icmp slt i64 %di891, %call885, !dbg !526
  %lt.i64893 = zext i1 %lt892 to i64, !dbg !526
  %cond894 = trunc i64 %lt.i64893 to i1, !dbg !526
  br i1 %cond894, label %while.body889, label %while.end890, !dbg !526

while.body889:                                    ; preds = %while.cond888
  %lowerer895 = load i64, ptr %lowerer835, align 8, !dbg !527
  %di896 = load i64, ptr %di887, align 8, !dbg !527
  %call897 = call i64 @Lowerer.get_decl(i64 %lowerer895, i64 %di896), !dbg !527
  %d898 = alloca i64, align 8, !dbg !527
  store i64 %call897, ptr %d898, align 8, !dbg !527
    #dbg_declare(ptr %d898, !307, !DIExpression(), !528)
  %match.res899 = alloca i64, align 8, !dbg !527
  store i64 0, ptr %match.res899, align 8, !dbg !527
  %is.null900 = icmp eq i64 %call897, 0, !dbg !527
  br i1 %is.null900, label %tag.null902, label %tag.gep901, !dbg !527

while.end890:                                     ; preds = %while.cond888
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.159, i32 0, i32 1) to i64) to ptr)), !dbg !529
  %mir_fn_count991 = load i64, ptr %mir_fn_count, align 8, !dbg !529
  %call992 = call ptr @__vela_i64_to_string(i64 %mir_fn_count991), !dbg !529
  %r.nat993 = ptrtoint ptr %call992 to i64, !dbg !529
  %a.ptr994 = inttoptr i64 %r.nat993 to ptr, !dbg !529
  call void @eprint(ptr %a.ptr994), !dbg !529
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.160, i32 0, i32 1) to i64) to ptr)), !dbg !529
  %mir_total_blocks995 = load i64, ptr %mir_total_blocks, align 8, !dbg !529
  %call996 = call ptr @__vela_i64_to_string(i64 %mir_total_blocks995), !dbg !529
  %r.nat997 = ptrtoint ptr %call996 to i64, !dbg !529
  %a.ptr998 = inttoptr i64 %r.nat997 to ptr, !dbg !529
  call void @eprint(ptr %a.ptr998), !dbg !529
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.161, i32 0, i32 1) to i64) to ptr)), !dbg !529
  %mir_total_loops999 = load i64, ptr %mir_total_loops, align 8, !dbg !529
  %call1000 = call ptr @__vela_i64_to_string(i64 %mir_total_loops999), !dbg !529
  %r.nat1001 = ptrtoint ptr %call1000 to i64, !dbg !529
  %a.ptr1002 = inttoptr i64 %r.nat1001 to ptr, !dbg !529
  call void @eprint(ptr %a.ptr1002), !dbg !529
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.162, i32 0, i32 1) to i64) to ptr)), !dbg !529
  %mir_total_blocks1003 = load i64, ptr %mir_total_blocks, align 8, !dbg !529
  %mir_total_reachable1004 = load i64, ptr %mir_total_reachable, align 8, !dbg !529
  %sub = sub i64 %mir_total_blocks1003, %mir_total_reachable1004, !dbg !529
  %call1005 = call ptr @__vela_i64_to_string(i64 %sub), !dbg !529
  %r.nat1006 = ptrtoint ptr %call1005 to i64, !dbg !529
  %a.ptr1007 = inttoptr i64 %r.nat1006 to ptr, !dbg !529
  call void @eprint(ptr %a.ptr1007), !dbg !529
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.163, i32 0, i32 1) to i64) to ptr)), !dbg !529
  %mir_borrow_packed1008 = load i64, ptr %mir_borrow_packed, align 8, !dbg !530
  %and = and i64 %mir_borrow_packed1008, 4294967295, !dbg !530
  %borrow_total = alloca i64, align 8, !dbg !530
  store i64 %and, ptr %borrow_total, align 8, !dbg !530
    #dbg_declare(ptr %borrow_total, !308, !DIExpression(), !531)
  %mir_borrow_packed1009 = load i64, ptr %mir_borrow_packed, align 8, !dbg !532
  %shr = ashr i64 %mir_borrow_packed1009, 32, !dbg !532
  %borrow_mut = alloca i64, align 8, !dbg !532
  store i64 %shr, ptr %borrow_mut, align 8, !dbg !532
    #dbg_declare(ptr %borrow_mut, !309, !DIExpression(), !533)
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.164, i32 0, i32 1) to i64) to ptr)), !dbg !532
  %call1010 = call ptr @__vela_i64_to_string(i64 %and), !dbg !532
  %r.nat1011 = ptrtoint ptr %call1010 to i64, !dbg !532
  %a.ptr1012 = inttoptr i64 %r.nat1011 to ptr, !dbg !532
  call void @eprint(ptr %a.ptr1012), !dbg !532
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.165, i32 0, i32 1) to i64) to ptr)), !dbg !532
  %call1013 = call ptr @__vela_i64_to_string(i64 %shr), !dbg !532
  %r.nat1014 = ptrtoint ptr %call1013 to i64, !dbg !532
  %a.ptr1015 = inttoptr i64 %r.nat1014 to ptr, !dbg !532
  call void @eprint(ptr %a.ptr1015), !dbg !532
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.166, i32 0, i32 1) to i64) to ptr)), !dbg !532
  %mir_borrow_conflicts1016 = load i64, ptr %mir_borrow_conflicts, align 8, !dbg !534
  %and1017 = and i64 %mir_borrow_conflicts1016, 4294967295, !dbg !534
  %borrow_conflicts = alloca i64, align 8, !dbg !534
  store i64 %and1017, ptr %borrow_conflicts, align 8, !dbg !534
    #dbg_declare(ptr %borrow_conflicts, !310, !DIExpression(), !535)
  %mir_borrow_conflicts1018 = load i64, ptr %mir_borrow_conflicts, align 8, !dbg !536
  %shr1019 = ashr i64 %mir_borrow_conflicts1018, 32, !dbg !536
  %lifetime_violations = alloca i64, align 8, !dbg !536
  store i64 %shr1019, ptr %lifetime_violations, align 8, !dbg !536
    #dbg_declare(ptr %lifetime_violations, !311, !DIExpression(), !537)
  %call1020 = call ptr @__vela_i64_to_string(i64 %and1017), !dbg !536
  %r.nat1021 = ptrtoint ptr %call1020 to i64, !dbg !536
  %a.ptr1022 = inttoptr i64 %r.nat1021 to ptr, !dbg !536
  call void @eprint(ptr %a.ptr1022), !dbg !536
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.167, i32 0, i32 1) to i64) to ptr)), !dbg !536
  %mir_escape_packed1023 = load i64, ptr %mir_escape_packed, align 8, !dbg !538
  %shr1024 = ashr i64 %mir_escape_packed1023, 32, !dbg !538
  %escape_total = alloca i64, align 8, !dbg !538
  store i64 %shr1024, ptr %escape_total, align 8, !dbg !538
    #dbg_declare(ptr %escape_total, !312, !DIExpression(), !539)
  %mir_escape_packed1025 = load i64, ptr %mir_escape_packed, align 8, !dbg !495
  %and1026 = and i64 %mir_escape_packed1025, 4294967295, !dbg !495
  %escape_promotable = alloca i64, align 8, !dbg !495
  store i64 %and1026, ptr %escape_promotable, align 8, !dbg !495
    #dbg_declare(ptr %escape_promotable, !313, !DIExpression(), !540)
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.168, i32 0, i32 1) to i64) to ptr)), !dbg !495
  %call1027 = call ptr @__vela_i64_to_string(i64 %shr1024), !dbg !495
  %r.nat1028 = ptrtoint ptr %call1027 to i64, !dbg !495
  %a.ptr1029 = inttoptr i64 %r.nat1028 to ptr, !dbg !495
  call void @eprint(ptr %a.ptr1029), !dbg !495
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.169, i32 0, i32 1) to i64) to ptr)), !dbg !495
  %call1030 = call ptr @__vela_i64_to_string(i64 %and1026), !dbg !495
  %r.nat1031 = ptrtoint ptr %call1030 to i64, !dbg !495
  %a.ptr1032 = inttoptr i64 %r.nat1031 to ptr, !dbg !495
  call void @eprint(ptr %a.ptr1032), !dbg !495
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.170, i32 0, i32 1) to i64) to ptr)), !dbg !495
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.171, i32 0, i32 1) to i64) to ptr)), !dbg !495
  %call1033 = call ptr @__vela_i64_to_string(i64 %shr1019), !dbg !495
  %r.nat1034 = ptrtoint ptr %call1033 to i64, !dbg !495
  %a.ptr1035 = inttoptr i64 %r.nat1034 to ptr, !dbg !495
  call void @eprint(ptr %a.ptr1035), !dbg !495
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.172, i32 0, i32 1) to i64) to ptr)), !dbg !495
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.173, i32 0, i32 1) to i64) to ptr)), !dbg !495
  %mir_scope_violations1036 = load i64, ptr %mir_scope_violations, align 8, !dbg !495
  %call1037 = call ptr @__vela_i64_to_string(i64 %mir_scope_violations1036), !dbg !495
  %r.nat1038 = ptrtoint ptr %call1037 to i64, !dbg !495
  %a.ptr1039 = inttoptr i64 %r.nat1038 to ptr, !dbg !495
  call void @eprint(ptr %a.ptr1039), !dbg !495
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.174, i32 0, i32 1) to i64) to ptr)), !dbg !495
  %mir_num_arenas1040 = load i64, ptr %mir_num_arenas, align 8, !dbg !495
  %call1041 = call ptr @__vela_i64_to_string(i64 %mir_num_arenas1040), !dbg !495
  %r.nat1042 = ptrtoint ptr %call1041 to i64, !dbg !495
  %a.ptr1043 = inttoptr i64 %r.nat1042 to ptr, !dbg !495
  call void @eprint(ptr %a.ptr1043), !dbg !495
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.175, i32 0, i32 1) to i64) to ptr)), !dbg !495
  br label %merge870, !dbg !495

tag.gep901:                                       ; preds = %while.body889
  %subj.ptr904 = inttoptr i64 %call897 to ptr, !dbg !527
  %tag.ptr905 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr904, i32 0, i32 0, !dbg !527
  %tag.i8906 = load i8, ptr %tag.ptr905, align 1, !dbg !527
  %tag.ext907 = zext i8 %tag.i8906 to i64, !dbg !527
  br label %tag.done903, !dbg !527

tag.null902:                                      ; preds = %while.body889
  %tag.mask908 = and i64 %call897, 255, !dbg !527
  br label %tag.done903, !dbg !527

tag.done903:                                      ; preds = %tag.null902, %tag.gep901
  %tag909 = phi i64 [ %tag.ext907, %tag.gep901 ], [ %tag.mask908, %tag.null902 ], !dbg !527
  %ctor.ptr912 = call ptr @HirDecl.Fn(), !dbg !527
  %ctag.ptr913 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr912, i32 0, i32 0, !dbg !527
  %ctag.i8914 = load i8, ptr %ctag.ptr913, align 1, !dbg !527
  %ctag915 = zext i8 %ctag.i8914 to i64, !dbg !527
  %match.cmp916 = icmp eq i64 %tag909, %ctag915, !dbg !527
  br i1 %match.cmp916, label %match.arm911, label %match.next917, !dbg !527

match.end910:                                     ; preds = %match.arm979, %match.next975, %match.arm969, %match.arm959, %match.arm949, %match.arm911
  %match.val988 = load i64, ptr %match.res899, align 8, !dbg !541
  %di989 = load i64, ptr %di887, align 8, !dbg !529
  %add990 = add i64 %di989, 1, !dbg !529
  store i64 %add990, ptr %di887, align 8, !dbg !529
  br label %while.cond888, !dbg !529

match.arm911:                                     ; preds = %tag.done903
  %subj.ptr2918 = inttoptr i64 %call897 to ptr, !dbg !527
  %pay.ptr919 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2918, i32 0, i32 1, !dbg !527
  %payload920 = load i64, ptr %pay.ptr919, align 8, !dbg !527
  %call921 = call i64 @mir_build_and_cfg(i64 %payload920), !dbg !527
  %call922 = call i64 @mir_run_passes(), !dbg !527
  %mir_fn_count923 = load i64, ptr %mir_fn_count, align 8, !dbg !542
  %add924 = add i64 %mir_fn_count923, 1, !dbg !542
  store i64 %add924, ptr %mir_fn_count, align 8, !dbg !542
  %mir_total_blocks925 = load i64, ptr %mir_total_blocks, align 8, !dbg !543
  %call926 = call i64 @mir_result_blocks(), !dbg !543
  %add927 = add i64 %mir_total_blocks925, %call926, !dbg !543
  store i64 %add927, ptr %mir_total_blocks, align 8, !dbg !543
  %mir_total_loops928 = load i64, ptr %mir_total_loops, align 8, !dbg !544
  %call929 = call i64 @cfg_result_loops(), !dbg !544
  %add930 = add i64 %mir_total_loops928, %call929, !dbg !544
  store i64 %add930, ptr %mir_total_loops, align 8, !dbg !544
  %mir_total_reachable931 = load i64, ptr %mir_total_reachable, align 8, !dbg !545
  %call932 = call i64 @cfg_result_reachable(), !dbg !545
  %add933 = add i64 %mir_total_reachable931, %call932, !dbg !545
  store i64 %add933, ptr %mir_total_reachable, align 8, !dbg !545
  %mir_borrow_conflicts934 = load i64, ptr %mir_borrow_conflicts, align 8, !dbg !546
  %call935 = call i64 @pass_borrow_errors(), !dbg !546
  %add936 = add i64 %mir_borrow_conflicts934, %call935, !dbg !546
  store i64 %add936, ptr %mir_borrow_conflicts, align 8, !dbg !546
  %mir_borrow_packed937 = load i64, ptr %mir_borrow_packed, align 8, !dbg !547
  %call938 = call i64 @pass_lifetime_errors(), !dbg !547
  %add939 = add i64 %mir_borrow_packed937, %call938, !dbg !547
  store i64 %add939, ptr %mir_borrow_packed, align 8, !dbg !547
  %mir_escape_packed940 = load i64, ptr %mir_escape_packed, align 8, !dbg !548
  %call941 = call i64 @pass_escape_promotable(), !dbg !548
  %add942 = add i64 %mir_escape_packed940, %call941, !dbg !548
  store i64 %add942, ptr %mir_escape_packed, align 8, !dbg !548
  %mir_scope_violations943 = load i64, ptr %mir_scope_violations, align 8, !dbg !549
  %call944 = call i64 @pass_scope_violations(), !dbg !549
  %add945 = add i64 %mir_scope_violations943, %call944, !dbg !549
  store i64 %add945, ptr %mir_scope_violations, align 8, !dbg !549
  %mir_num_arenas946 = load i64, ptr %mir_num_arenas, align 8, !dbg !541
  %call947 = call i64 @pass_num_arenas(), !dbg !541
  %add948 = add i64 %mir_num_arenas946, %call947, !dbg !541
  store i64 %add948, ptr %mir_num_arenas, align 8, !dbg !541
  store i64 %add948, ptr %match.res899, align 8, !dbg !541
  br label %match.end910, !dbg !541

match.next917:                                    ; preds = %tag.done903
  %ctor.ptr950 = call ptr @HirDecl.Struct(), !dbg !541
  %ctag.ptr951 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr950, i32 0, i32 0, !dbg !541
  %ctag.i8952 = load i8, ptr %ctag.ptr951, align 1, !dbg !541
  %ctag953 = zext i8 %ctag.i8952 to i64, !dbg !541
  %match.cmp954 = icmp eq i64 %tag909, %ctag953, !dbg !541
  br i1 %match.cmp954, label %match.arm949, label %match.next955, !dbg !541

match.arm949:                                     ; preds = %match.next917
  %subj.ptr2956 = inttoptr i64 %call897 to ptr, !dbg !541
  %pay.ptr957 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2956, i32 0, i32 1, !dbg !541
  %payload958 = load i64, ptr %pay.ptr957, align 8, !dbg !541
  br label %match.end910, !dbg !541

match.next955:                                    ; preds = %match.next917
  %ctor.ptr960 = call ptr @HirDecl.Enum(), !dbg !541
  %ctag.ptr961 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr960, i32 0, i32 0, !dbg !541
  %ctag.i8962 = load i8, ptr %ctag.ptr961, align 1, !dbg !541
  %ctag963 = zext i8 %ctag.i8962 to i64, !dbg !541
  %match.cmp964 = icmp eq i64 %tag909, %ctag963, !dbg !541
  br i1 %match.cmp964, label %match.arm959, label %match.next965, !dbg !541

match.arm959:                                     ; preds = %match.next955
  %subj.ptr2966 = inttoptr i64 %call897 to ptr, !dbg !541
  %pay.ptr967 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2966, i32 0, i32 1, !dbg !541
  %payload968 = load i64, ptr %pay.ptr967, align 8, !dbg !541
  br label %match.end910, !dbg !541

match.next965:                                    ; preds = %match.next955
  %ctor.ptr970 = call ptr @HirDecl.Impl(), !dbg !541
  %ctag.ptr971 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr970, i32 0, i32 0, !dbg !541
  %ctag.i8972 = load i8, ptr %ctag.ptr971, align 1, !dbg !541
  %ctag973 = zext i8 %ctag.i8972 to i64, !dbg !541
  %match.cmp974 = icmp eq i64 %tag909, %ctag973, !dbg !541
  br i1 %match.cmp974, label %match.arm969, label %match.next975, !dbg !541

match.arm969:                                     ; preds = %match.next965
  %subj.ptr2976 = inttoptr i64 %call897 to ptr, !dbg !541
  %pay.ptr977 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2976, i32 0, i32 1, !dbg !541
  %payload978 = load i64, ptr %pay.ptr977, align 8, !dbg !541
  br label %match.end910, !dbg !541

match.next975:                                    ; preds = %match.next965
  %ctor.ptr980 = call ptr @HirDecl.Trait(), !dbg !541
  %ctag.ptr981 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr980, i32 0, i32 0, !dbg !541
  %ctag.i8982 = load i8, ptr %ctag.ptr981, align 1, !dbg !541
  %ctag983 = zext i8 %ctag.i8982 to i64, !dbg !541
  %match.cmp984 = icmp eq i64 %tag909, %ctag983, !dbg !541
  br i1 %match.cmp984, label %match.arm979, label %match.end910, !dbg !541

match.arm979:                                     ; preds = %match.next975
  %subj.ptr2985 = inttoptr i64 %call897 to ptr, !dbg !541
  %pay.ptr986 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2985, i32 0, i32 1, !dbg !541
  %payload987 = load i64, ptr %pay.ptr986, align 8, !dbg !541
  br label %match.end910, !dbg !541

then1067:                                         ; preds = %merge825
  %ctx1070 = load i64, ptr %ctx, align 8, !dbg !550
  %xm.ptr1071 = inttoptr i64 %ctx1070 to ptr, !dbg !550
  %fset = call i64 @CodegenCtx.__field_set_test_mode(ptr %xm.ptr1071, i64 1), !dbg !550
  %s.ptr1072 = inttoptr i64 %r.nat43 to ptr, !dbg !551
  %field1073 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1072, i32 0, i32 12, !dbg !551
  %test_filter1074 = load i64, ptr %field1073, align 8, !dbg !551
  %ctx1075 = load i64, ptr %ctx, align 8, !dbg !551
  %xm.ptr1076 = inttoptr i64 %ctx1075 to ptr, !dbg !551
  %fset1077 = call i64 @CodegenCtx.__field_set_test_filter(ptr %xm.ptr1076, i64 %test_filter1074), !dbg !551
  br label %merge1069, !dbg !551

else1068:                                         ; preds = %merge825
  br label %merge1069, !dbg !551

merge1069:                                        ; preds = %else1068, %then1067
  %ifval1078 = phi i64 [ %test_filter1074, %then1067 ], [ 0, %else1068 ], !dbg !551
  %s.ptr1079 = inttoptr i64 %r.nat43 to ptr, !dbg !551
  %field1080 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1079, i32 0, i32 16, !dbg !551
  %typed_abi1081 = load i64, ptr %field1080, align 8, !dbg !551
  %cond1082 = trunc i64 %typed_abi1081 to i1, !dbg !551
  br i1 %cond1082, label %then1083, label %else1084, !dbg !551

then1083:                                         ; preds = %merge1069
  call void @abi_set_typed(i64 1), !dbg !551
  br label %merge1085, !dbg !551

else1084:                                         ; preds = %merge1069
  br label %merge1085, !dbg !551

merge1085:                                        ; preds = %else1084, %then1083
  %ifval1086 = phi i64 [ 0, %then1083 ], [ 0, %else1084 ], !dbg !551
  %ctx1087 = load i64, ptr %ctx, align 8, !dbg !551
  %call1088 = call i64 @register_all_enum_types(i64 %ctx1087), !dbg !551
  %s.ptr1089 = inttoptr i64 %r.nat43 to ptr, !dbg !551
  %field1090 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1089, i32 0, i32 20, !dbg !551
  %struct_types_path1091 = load i64, ptr %field1090, align 8, !dbg !551
  %call1092 = call i64 @len(i64 %struct_types_path1091), !dbg !551
  %gt1093 = icmp sgt i64 %call1092, 0, !dbg !551
  %gt.i641094 = zext i1 %gt1093 to i64, !dbg !551
  %cond1095 = trunc i64 %gt.i641094 to i1, !dbg !551
  br i1 %cond1095, label %then1096, label %else1097, !dbg !551

then1096:                                         ; preds = %merge1085
  %s.ptr1099 = inttoptr i64 %r.nat43 to ptr, !dbg !552
  %field1100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1099, i32 0, i32 21, !dbg !552
  %struct_types_cstr1101 = load i64, ptr %field1100, align 8, !dbg !552
  %s.ptr1102 = inttoptr i64 %r.nat43 to ptr, !dbg !552
  %field1103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1102, i32 0, i32 20, !dbg !552
  %struct_types_path1104 = load i64, ptr %field1103, align 8, !dbg !552
  %call1105 = call i64 @read_struct_types_file(i64 %struct_types_cstr1101, i64 %struct_types_path1104), !dbg !552
  %_st_content = alloca i64, align 8, !dbg !552
  store i64 %call1105, ptr %_st_content, align 8, !dbg !552
    #dbg_declare(ptr %_st_content, !316, !DIExpression(), !553)
  %call1106 = call i64 @List.len(i64 %call1105), !dbg !552
  %gt1107 = icmp sgt i64 %call1106, 0, !dbg !552
  %gt.i641108 = zext i1 %gt1107 to i64, !dbg !552
  %cond1109 = trunc i64 %gt.i641108 to i1, !dbg !552
  br i1 %cond1109, label %then1110, label %else1111, !dbg !552

else1097:                                         ; preds = %merge1085
  br label %merge1098, !dbg !552

merge1098:                                        ; preds = %else1097, %merge1112
  %ifval1116 = phi i64 [ %ifval1115, %merge1112 ], [ 0, %else1097 ], !dbg !552
  %s.ptr1117 = inttoptr i64 %r.nat43 to ptr, !dbg !552
  %field1118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1117, i32 0, i32 22, !dbg !552
  %func_types_path1119 = load i64, ptr %field1118, align 8, !dbg !552
  %call1120 = call i64 @len(i64 %func_types_path1119), !dbg !552
  %gt1121 = icmp sgt i64 %call1120, 0, !dbg !552
  %gt.i641122 = zext i1 %gt1121 to i64, !dbg !552
  %cond1123 = trunc i64 %gt.i641122 to i1, !dbg !552
  br i1 %cond1123, label %then1124, label %else1125, !dbg !552

then1110:                                         ; preds = %then1096
  %ctx1113 = load i64, ptr %ctx, align 8, !dbg !552
  %call1114 = call i64 @load_struct_types_manifest(i64 %ctx1113, i64 %call1105), !dbg !552
  br label %merge1112, !dbg !552

else1111:                                         ; preds = %then1096
  br label %merge1112, !dbg !552

merge1112:                                        ; preds = %else1111, %then1110
  %ifval1115 = phi i64 [ %call1114, %then1110 ], [ 0, %else1111 ], !dbg !552
  br label %merge1098, !dbg !552

then1124:                                         ; preds = %merge1098
  %s.ptr1127 = inttoptr i64 %r.nat43 to ptr, !dbg !554
  %field1128 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1127, i32 0, i32 23, !dbg !554
  %func_types_cstr1129 = load i64, ptr %field1128, align 8, !dbg !554
  %s.ptr1130 = inttoptr i64 %r.nat43 to ptr, !dbg !554
  %field1131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1130, i32 0, i32 22, !dbg !554
  %func_types_path1132 = load i64, ptr %field1131, align 8, !dbg !554
  %call1133 = call i64 @read_func_types_file(i64 %func_types_cstr1129, i64 %func_types_path1132), !dbg !554
  %_ft_content = alloca i64, align 8, !dbg !554
  store i64 %call1133, ptr %_ft_content, align 8, !dbg !554
    #dbg_declare(ptr %_ft_content, !317, !DIExpression(), !555)
  %call1134 = call i64 @List.len(i64 %call1133), !dbg !554
  %gt1135 = icmp sgt i64 %call1134, 0, !dbg !554
  %gt.i641136 = zext i1 %gt1135 to i64, !dbg !554
  %cond1137 = trunc i64 %gt.i641136 to i1, !dbg !554
  br i1 %cond1137, label %then1138, label %else1139, !dbg !554

else1125:                                         ; preds = %merge1098
  br label %merge1126, !dbg !554

merge1126:                                        ; preds = %else1125, %merge1140
  %ifval1144 = phi i64 [ %ifval1143, %merge1140 ], [ 0, %else1125 ], !dbg !554
  %s.ptr1145 = inttoptr i64 %r.nat43 to ptr, !dbg !554
  %field1146 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1145, i32 0, i32 24, !dbg !554
  %enum_types_path1147 = load i64, ptr %field1146, align 8, !dbg !554
  %call1148 = call i64 @len(i64 %enum_types_path1147), !dbg !554
  %gt1149 = icmp sgt i64 %call1148, 0, !dbg !554
  %gt.i641150 = zext i1 %gt1149 to i64, !dbg !554
  %cond1151 = trunc i64 %gt.i641150 to i1, !dbg !554
  br i1 %cond1151, label %then1152, label %else1153, !dbg !554

then1138:                                         ; preds = %then1124
  %ctx1141 = load i64, ptr %ctx, align 8, !dbg !554
  %call1142 = call i64 @load_func_types_manifest(i64 %ctx1141, i64 %call1133), !dbg !554
  br label %merge1140, !dbg !554

else1139:                                         ; preds = %then1124
  br label %merge1140, !dbg !554

merge1140:                                        ; preds = %else1139, %then1138
  %ifval1143 = phi i64 [ %call1142, %then1138 ], [ 0, %else1139 ], !dbg !554
  br label %merge1126, !dbg !554

then1152:                                         ; preds = %merge1126
  %s.ptr1155 = inttoptr i64 %r.nat43 to ptr, !dbg !556
  %field1156 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1155, i32 0, i32 25, !dbg !556
  %enum_types_cstr1157 = load i64, ptr %field1156, align 8, !dbg !556
  %s.ptr1158 = inttoptr i64 %r.nat43 to ptr, !dbg !556
  %field1159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1158, i32 0, i32 24, !dbg !556
  %enum_types_path1160 = load i64, ptr %field1159, align 8, !dbg !556
  %call1161 = call i64 @read_enum_types_file(i64 %enum_types_cstr1157, i64 %enum_types_path1160), !dbg !556
  %_et_content = alloca i64, align 8, !dbg !556
  store i64 %call1161, ptr %_et_content, align 8, !dbg !556
    #dbg_declare(ptr %_et_content, !318, !DIExpression(), !557)
  %call1162 = call i64 @List.len(i64 %call1161), !dbg !556
  %gt1163 = icmp sgt i64 %call1162, 0, !dbg !556
  %gt.i641164 = zext i1 %gt1163 to i64, !dbg !556
  %cond1165 = trunc i64 %gt.i641164 to i1, !dbg !556
  br i1 %cond1165, label %then1166, label %else1167, !dbg !556

else1153:                                         ; preds = %merge1126
  br label %merge1154, !dbg !556

merge1154:                                        ; preds = %else1153, %merge1168
  %ifval1172 = phi i64 [ %ifval1171, %merge1168 ], [ 0, %else1153 ], !dbg !556
  %s.ptr1173 = inttoptr i64 %r.nat43 to ptr, !dbg !558
  %field1174 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1173, i32 0, i32 28, !dbg !558
  %dep_meta_paths1175 = load i64, ptr %field1174, align 8, !dbg !558
  %call1176 = call i64 @List.len(i64 %dep_meta_paths1175), !dbg !558
  %dm_count_sf = alloca i64, align 8, !dbg !558
  store i64 %call1176, ptr %dm_count_sf, align 8, !dbg !558
    #dbg_declare(ptr %dm_count_sf, !319, !DIExpression(), !559)
  %dmi_sf = alloca i64, align 8, !dbg !560
  store i64 0, ptr %dmi_sf, align 8, !dbg !560
    #dbg_declare(ptr %dmi_sf, !320, !DIExpression(), !561)
  br label %while.cond1177, !dbg !562

then1166:                                         ; preds = %then1152
  %ctx1169 = load i64, ptr %ctx, align 8, !dbg !556
  %call1170 = call i64 @load_enum_types_manifest(i64 %ctx1169, i64 %call1161), !dbg !556
  br label %merge1168, !dbg !556

else1167:                                         ; preds = %then1152
  br label %merge1168, !dbg !556

merge1168:                                        ; preds = %else1167, %then1166
  %ifval1171 = phi i64 [ %call1170, %then1166 ], [ 0, %else1167 ], !dbg !556
  br label %merge1154, !dbg !556

while.cond1177:                                   ; preds = %merge1201, %merge1154
  %dmi_sf1180 = load i64, ptr %dmi_sf, align 8, !dbg !562
  %lt1181 = icmp slt i64 %dmi_sf1180, %call1176, !dbg !562
  %lt.i641182 = zext i1 %lt1181 to i64, !dbg !562
  %cond1183 = trunc i64 %lt.i641182 to i1, !dbg !562
  br i1 %cond1183, label %while.body1178, label %while.end1179, !dbg !562

while.body1178:                                   ; preds = %while.cond1177
  %s.ptr1184 = inttoptr i64 %r.nat43 to ptr, !dbg !563
  %field1185 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1184, i32 0, i32 28, !dbg !563
  %dep_meta_paths1186 = load i64, ptr %field1185, align 8, !dbg !563
  %dmi_sf1187 = load i64, ptr %dmi_sf, align 8, !dbg !563
  %idx1188 = call i64 @List.__index(i64 %dep_meta_paths1186, i64 %dmi_sf1187), !dbg !563
  %dm_path = alloca i64, align 8, !dbg !563
  store i64 %idx1188, ptr %dm_path, align 8, !dbg !563
    #dbg_declare(ptr %dm_path, !321, !DIExpression(), !564)
  %s.ptr1189 = inttoptr i64 %r.nat43 to ptr, !dbg !565
  %field1190 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1189, i32 0, i32 29, !dbg !565
  %dep_meta_cstrs1191 = load i64, ptr %field1190, align 8, !dbg !565
  %dmi_sf1192 = load i64, ptr %dmi_sf, align 8, !dbg !565
  %idx1193 = call i64 @List.__index(i64 %dep_meta_cstrs1191, i64 %dmi_sf1192), !dbg !565
  %dm_cstr = alloca i64, align 8, !dbg !565
  store i64 %idx1193, ptr %dm_cstr, align 8, !dbg !565
    #dbg_declare(ptr %dm_cstr, !322, !DIExpression(), !566)
  %call1194 = call i64 @read_dep_meta_file(i64 %idx1193, i64 %idx1188), !dbg !567
  %dm_content = alloca i64, align 8, !dbg !567
  store i64 %call1194, ptr %dm_content, align 8, !dbg !567
    #dbg_declare(ptr %dm_content, !323, !DIExpression(), !568)
  %call1195 = call i64 @List.len(i64 %call1194), !dbg !567
  %gt1196 = icmp sgt i64 %call1195, 0, !dbg !567
  %gt.i641197 = zext i1 %gt1196 to i64, !dbg !567
  %cond1198 = trunc i64 %gt.i641197 to i1, !dbg !567
  br i1 %cond1198, label %then1199, label %else1200, !dbg !567

while.end1179:                                    ; preds = %while.cond1177
  %ctx1207 = load i64, ptr %ctx, align 8, !dbg !569
  %decls1208 = load i64, ptr %decls, align 8, !dbg !569
  %call1209 = call i64 @codegen_decls(i64 %ctx1207, i64 %decls1208), !dbg !569
  %ctx1210 = load i64, ptr %ctx, align 8, !dbg !569
  %xm.ptr1211 = inttoptr i64 %ctx1210 to ptr, !dbg !569
  %fget1212 = call i64 @CodegenCtx.__field_get_errors(ptr %xm.ptr1211), !dbg !569
  %gt1213 = icmp sgt i64 %fget1212, 0, !dbg !569
  %gt.i641214 = zext i1 %gt1213 to i64, !dbg !569
  %and.l = trunc i64 %gt.i641214 to i1, !dbg !569
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !569

then1199:                                         ; preds = %while.body1178
  %ctx1202 = load i64, ptr %ctx, align 8, !dbg !567
  %call1203 = call i64 @load_vlmeta(i64 %ctx1202, i64 %call1194), !dbg !567
  br label %merge1201, !dbg !567

else1200:                                         ; preds = %while.body1178
  br label %merge1201, !dbg !567

merge1201:                                        ; preds = %else1200, %then1199
  %ifval1204 = phi i64 [ %call1203, %then1199 ], [ 0, %else1200 ], !dbg !567
  %dmi_sf1205 = load i64, ptr %dmi_sf, align 8, !dbg !569
  %add1206 = add i64 %dmi_sf1205, 1, !dbg !569
  store i64 %add1206, ptr %dmi_sf, align 8, !dbg !569
  br label %while.cond1177, !dbg !569

and.rhs:                                          ; preds = %while.end1179
  %s.ptr1215 = inttoptr i64 %r.nat43 to ptr, !dbg !569
  %field1216 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1215, i32 0, i32 26, !dbg !569
  %p050_nonfatal = load i64, ptr %field1216, align 8, !dbg !569
  %not.cmp1217 = icmp eq i64 %p050_nonfatal, 0, !dbg !569
  %not1218 = zext i1 %not.cmp1217 to i64, !dbg !569
  %and.r = trunc i64 %not1218 to i1, !dbg !569
  br label %and.merge, !dbg !569

and.merge:                                        ; preds = %and.rhs, %while.end1179
  %and1219 = phi i64 [ 0, %while.end1179 ], [ %not1218, %and.rhs ], !dbg !569
  %cond1220 = trunc i64 %and1219 to i1, !dbg !569
  br i1 %cond1220, label %then1221, label %else1222, !dbg !569

then1221:                                         ; preds = %and.merge
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.179, i32 0, i32 1) to i64) to ptr)), !dbg !569
  %ctx1224 = load i64, ptr %ctx, align 8, !dbg !569
  %xm.ptr1225 = inttoptr i64 %ctx1224 to ptr, !dbg !569
  %fget1226 = call i64 @CodegenCtx.__field_get_errors(ptr %xm.ptr1225), !dbg !569
  %call1227 = call ptr @__vela_i64_to_string(i64 %fget1226), !dbg !569
  %r.nat1228 = ptrtoint ptr %call1227 to i64, !dbg !569
  %a.ptr1229 = inttoptr i64 %r.nat1228 to ptr, !dbg !569
  call void @eprint(ptr %a.ptr1229), !dbg !569
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.180, i32 0, i32 1) to i64) to ptr)), !dbg !569
  call void @__libc_exit(i32 1), !dbg !569
  br label %merge1223, !dbg !569

else1222:                                         ; preds = %and.merge
  br label %merge1223, !dbg !569

merge1223:                                        ; preds = %else1222, %then1221
  %ifval1230 = phi i64 [ 0, %then1221 ], [ 0, %else1222 ], !dbg !569
  %s.ptr1231 = inttoptr i64 %r.nat43 to ptr, !dbg !569
  %field1232 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1231, i32 0, i32 27, !dbg !569
  %emit_meta_dir1233 = load i64, ptr %field1232, align 8, !dbg !569
  %call1234 = call i64 @len(i64 %emit_meta_dir1233), !dbg !569
  %gt1235 = icmp sgt i64 %call1234, 0, !dbg !569
  %gt.i641236 = zext i1 %gt1235 to i64, !dbg !569
  %cond1237 = trunc i64 %gt.i641236 to i1, !dbg !569
  br i1 %cond1237, label %then1238, label %else1239, !dbg !569

then1238:                                         ; preds = %merge1223
  %s.ptr1241 = inttoptr i64 %r.nat43 to ptr, !dbg !570
  %field1242 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1241, i32 0, i32 27, !dbg !570
  %emit_meta_dir1243 = load i64, ptr %field1242, align 8, !dbg !570
  %call1244 = call i64 @make_meta_path(i64 %emit_meta_dir1243, i64 %input_path221), !dbg !570
  %meta_path = alloca i64, align 8, !dbg !570
  store i64 %call1244, ptr %meta_path, align 8, !dbg !570
    #dbg_declare(ptr %meta_path, !324, !DIExpression(), !571)
  %ctx1245 = load i64, ptr %ctx, align 8, !dbg !572
  %call1246 = call i64 @codegen_target_is_bare_metal(i64 %ctx1245), !dbg !572
  %is_bm = alloca i64, align 8, !dbg !572
  store i64 %call1246, ptr %is_bm, align 8, !dbg !572
    #dbg_declare(ptr %is_bm, !325, !DIExpression(), !573)
  %decls1247 = load i64, ptr %decls, align 8, !dbg !572
  %call1248 = call i64 @emit_vlmeta(i64 %decls1247, i64 %call1244, i64 %call1246), !dbg !572
  br label %merge1240, !dbg !572

else1239:                                         ; preds = %merge1223
  br label %merge1240, !dbg !572

merge1240:                                        ; preds = %else1239, %then1238
  %ifval1249 = phi i64 [ %call1248, %then1238 ], [ 0, %else1239 ], !dbg !572
  %ctx1250 = load i64, ptr %ctx, align 8, !dbg !572
  %call1251 = call i64 @CodegenCtx.finalize_debug(i64 %ctx1250), !dbg !572
  %ctx1252 = load i64, ptr %ctx, align 8, !dbg !574
  %call1253 = call i64 @CodegenCtx.get_module(i64 %ctx1252), !dbg !574
  %m = alloca i64, align 8, !dbg !574
  store i64 %call1253, ptr %m, align 8, !dbg !574
    #dbg_declare(ptr %m, !326, !DIExpression(), !575)
  %s.ptr1254 = inttoptr i64 %r.nat43 to ptr, !dbg !574
  %field1255 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1254, i32 0, i32 7, !dbg !574
  %emit_mode1256 = load i64, ptr %field1255, align 8, !dbg !574
  %streq1257 = call i64 @str_eq(i64 %emit_mode1256, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.181, i32 0, i32 1) to i64)), !dbg !574
  %cond1258 = trunc i64 %streq1257 to i1, !dbg !574
  br i1 %cond1258, label %then1259, label %else1260, !dbg !574

then1259:                                         ; preds = %merge1240
  %s.ptr1262 = inttoptr i64 %r.nat43 to ptr, !dbg !574
  %field1263 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1262, i32 0, i32 2, !dbg !574
  %output_path = load i64, ptr %field1263, align 8, !dbg !574
  %streq1264 = call i64 @str_eq(i64 %output_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.182, i32 0, i32 1) to i64)), !dbg !574
  %cond1265 = trunc i64 %streq1264 to i1, !dbg !574
  br i1 %cond1265, label %then1266, label %else1267, !dbg !574

else1260:                                         ; preds = %merge1240
  %s.ptr1292 = inttoptr i64 %r.nat43 to ptr, !dbg !576
  %field1293 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1292, i32 0, i32 7, !dbg !576
  %emit_mode1294 = load i64, ptr %field1293, align 8, !dbg !576
  %streq1295 = call i64 @str_eq(i64 %emit_mode1294, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.186, i32 0, i32 1) to i64)), !dbg !576
  %cond1296 = trunc i64 %streq1295 to i1, !dbg !576
  br i1 %cond1296, label %then1297, label %else1298, !dbg !576

merge1261:                                        ; preds = %merge1299, %merge1290
  %ifval1371 = phi i64 [ %ifval1291, %merge1290 ], [ %ifval1370, %merge1299 ], !dbg !577
  %ctx1372 = load i64, ptr %ctx, align 8, !dbg !577
  %call1373 = call i64 @CodegenCtx.dispose(i64 %ctx1372), !dbg !577
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.193, i32 0, i32 1) to i64) to ptr)), !dbg !577
  ret void, !dbg !577

then1266:                                         ; preds = %then1259
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.183, i32 0, i32 1) to i64) to ptr)), !dbg !574
  call void @__libc_exit(i32 1), !dbg !574
  br label %merge1268, !dbg !574

else1267:                                         ; preds = %then1259
  br label %merge1268, !dbg !574

merge1268:                                        ; preds = %else1267, %then1266
  %ifval1269 = phi i64 [ 0, %then1266 ], [ 0, %else1267 ], !dbg !574
  %ctx1270 = load i64, ptr %ctx, align 8, !dbg !578
  %call1271 = call i64 @CodegenCtx.get_target_machine(i64 %ctx1270), !dbg !578
  %tm = alloca i64, align 8, !dbg !578
  store i64 %call1271, ptr %tm, align 8, !dbg !578
    #dbg_declare(ptr %tm, !327, !DIExpression(), !579)
  %eq1272 = icmp eq i64 %call1271, 0, !dbg !578
  %eq.i641273 = zext i1 %eq1272 to i64, !dbg !578
  %cond1274 = trunc i64 %eq.i641273 to i1, !dbg !578
  br i1 %cond1274, label %then1275, label %else1276, !dbg !578

then1275:                                         ; preds = %merge1268
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.184, i32 0, i32 1) to i64) to ptr)), !dbg !578
  call void @__libc_exit(i32 1), !dbg !578
  br label %merge1277, !dbg !578

else1276:                                         ; preds = %merge1268
  br label %merge1277, !dbg !578

merge1277:                                        ; preds = %else1276, %then1275
  %ifval1278 = phi i64 [ 0, %then1275 ], [ 0, %else1276 ], !dbg !578
  %s.ptr1279 = inttoptr i64 %r.nat43 to ptr, !dbg !576
  %field1280 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1279, i32 0, i32 2, !dbg !576
  %output_path1281 = load i64, ptr %field1280, align 8, !dbg !576
  %a.ptr1282 = inttoptr i64 %output_path1281 to ptr, !dbg !576
  %call1283 = call i64 @emit_to_file(i64 %call1271, i64 %call1253, ptr %a.ptr1282, i64 1), !dbg !576
  %rc1284 = alloca i64, align 8, !dbg !576
  store i64 %call1283, ptr %rc1284, align 8, !dbg !576
    #dbg_declare(ptr %rc1284, !328, !DIExpression(), !580)
  %ne1285 = icmp ne i64 %call1283, 0, !dbg !576
  %ne.i641286 = zext i1 %ne1285 to i64, !dbg !576
  %cond1287 = trunc i64 %ne.i641286 to i1, !dbg !576
  br i1 %cond1287, label %then1288, label %else1289, !dbg !576

then1288:                                         ; preds = %merge1277
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.185, i32 0, i32 1) to i64) to ptr)), !dbg !576
  call void @__libc_exit(i32 1), !dbg !576
  br label %merge1290, !dbg !576

else1289:                                         ; preds = %merge1277
  br label %merge1290, !dbg !576

merge1290:                                        ; preds = %else1289, %then1288
  %ifval1291 = phi i64 [ 0, %then1288 ], [ 0, %else1289 ], !dbg !576
  br label %merge1261, !dbg !576

then1297:                                         ; preds = %else1260
  %s.ptr1300 = inttoptr i64 %r.nat43 to ptr, !dbg !576
  %field1301 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1300, i32 0, i32 2, !dbg !576
  %output_path1302 = load i64, ptr %field1301, align 8, !dbg !576
  %streq1303 = call i64 @str_eq(i64 %output_path1302, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.187, i32 0, i32 1) to i64)), !dbg !576
  %cond1304 = trunc i64 %streq1303 to i1, !dbg !576
  br i1 %cond1304, label %then1305, label %else1306, !dbg !576

else1298:                                         ; preds = %else1260
  %s.ptr1332 = inttoptr i64 %r.nat43 to ptr, !dbg !581
  %field1333 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1332, i32 0, i32 2, !dbg !581
  %output_path1334 = load i64, ptr %field1333, align 8, !dbg !581
  %streq1335 = call i64 @str_eq(i64 %output_path1334, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.191, i32 0, i32 1) to i64)), !dbg !581
  %strne.cmp1336 = icmp eq i64 %streq1335, 0, !dbg !581
  %strne1337 = zext i1 %strne.cmp1336 to i64, !dbg !581
  %cond1338 = trunc i64 %strne1337 to i1, !dbg !581
  br i1 %cond1338, label %then1339, label %else1340, !dbg !581

merge1299:                                        ; preds = %merge1341, %merge1330
  %ifval1370 = phi i64 [ %ifval1331, %merge1330 ], [ %ifval1369, %merge1341 ], !dbg !577
  br label %merge1261, !dbg !577

then1305:                                         ; preds = %then1297
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.188, i32 0, i32 1) to i64) to ptr)), !dbg !576
  call void @__libc_exit(i32 1), !dbg !576
  br label %merge1307, !dbg !576

else1306:                                         ; preds = %then1297
  br label %merge1307, !dbg !576

merge1307:                                        ; preds = %else1306, %then1305
  %ifval1308 = phi i64 [ 0, %then1305 ], [ 0, %else1306 ], !dbg !576
  %ctx1309 = load i64, ptr %ctx, align 8, !dbg !582
  %call1310 = call i64 @CodegenCtx.get_target_machine(i64 %ctx1309), !dbg !582
  %tm1311 = alloca i64, align 8, !dbg !582
  store i64 %call1310, ptr %tm1311, align 8, !dbg !582
    #dbg_declare(ptr %tm1311, !329, !DIExpression(), !583)
  %eq1312 = icmp eq i64 %call1310, 0, !dbg !582
  %eq.i641313 = zext i1 %eq1312 to i64, !dbg !582
  %cond1314 = trunc i64 %eq.i641313 to i1, !dbg !582
  br i1 %cond1314, label %then1315, label %else1316, !dbg !582

then1315:                                         ; preds = %merge1307
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.189, i32 0, i32 1) to i64) to ptr)), !dbg !582
  call void @__libc_exit(i32 1), !dbg !582
  br label %merge1317, !dbg !582

else1316:                                         ; preds = %merge1307
  br label %merge1317, !dbg !582

merge1317:                                        ; preds = %else1316, %then1315
  %ifval1318 = phi i64 [ 0, %then1315 ], [ 0, %else1316 ], !dbg !582
  %s.ptr1319 = inttoptr i64 %r.nat43 to ptr, !dbg !581
  %field1320 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1319, i32 0, i32 2, !dbg !581
  %output_path1321 = load i64, ptr %field1320, align 8, !dbg !581
  %a.ptr1322 = inttoptr i64 %output_path1321 to ptr, !dbg !581
  %call1323 = call i64 @emit_to_file(i64 %call1310, i64 %call1253, ptr %a.ptr1322, i64 0), !dbg !581
  %rc1324 = alloca i64, align 8, !dbg !581
  store i64 %call1323, ptr %rc1324, align 8, !dbg !581
    #dbg_declare(ptr %rc1324, !330, !DIExpression(), !584)
  %ne1325 = icmp ne i64 %call1323, 0, !dbg !581
  %ne.i641326 = zext i1 %ne1325 to i64, !dbg !581
  %cond1327 = trunc i64 %ne.i641326 to i1, !dbg !581
  br i1 %cond1327, label %then1328, label %else1329, !dbg !581

then1328:                                         ; preds = %merge1317
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.190, i32 0, i32 1) to i64) to ptr)), !dbg !581
  call void @__libc_exit(i32 1), !dbg !581
  br label %merge1330, !dbg !581

else1329:                                         ; preds = %merge1317
  br label %merge1330, !dbg !581

merge1330:                                        ; preds = %else1329, %then1328
  %ifval1331 = phi i64 [ 0, %then1328 ], [ 0, %else1329 ], !dbg !581
  br label %merge1299, !dbg !581

then1339:                                         ; preds = %else1298
  %call1342 = call ptr @__vela_page_alloc(i64 8), !dbg !585
  %r.nat1343 = ptrtoint ptr %call1342 to i64, !dbg !585
  %err_buf = alloca i64, align 8, !dbg !585
  store i64 %r.nat1343, ptr %err_buf, align 8, !dbg !585
    #dbg_declare(ptr %err_buf, !331, !DIExpression(), !586)
  %a.ptr1344 = inttoptr i64 %r.nat1343 to ptr, !dbg !585
  call void @__vela_store_byte(ptr %a.ptr1344, i64 0, i64 0), !dbg !585
  %s.ptr1345 = inttoptr i64 %r.nat43 to ptr, !dbg !587
  %field1346 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1345, i32 0, i32 2, !dbg !587
  %output_path1347 = load i64, ptr %field1346, align 8, !dbg !587
  %a.ptr1348 = inttoptr i64 %output_path1347 to ptr, !dbg !587
  %call1349 = call i64 @LLVMPrintModuleToFile(i64 %call1253, ptr %a.ptr1348, i64 %r.nat1343), !dbg !587
  %result = alloca i64, align 8, !dbg !587
  store i64 %call1349, ptr %result, align 8, !dbg !587
    #dbg_declare(ptr %result, !332, !DIExpression(), !588)
  %ne1350 = icmp ne i64 %call1349, 0, !dbg !587
  %ne.i641351 = zext i1 %ne1350 to i64, !dbg !587
  %cond1352 = trunc i64 %ne.i641351 to i1, !dbg !587
  br i1 %cond1352, label %then1353, label %else1354, !dbg !587

else1340:                                         ; preds = %else1298
  %ctx1357 = load i64, ptr %ctx, align 8, !dbg !589
  %call1358 = call i64 @CodegenCtx.print_ir(i64 %ctx1357), !dbg !589
  %ir_msg = alloca i64, align 8, !dbg !589
  store i64 %call1358, ptr %ir_msg, align 8, !dbg !589
    #dbg_declare(ptr %ir_msg, !333, !DIExpression(), !590)
  %ne1359 = icmp ne i64 %call1358, 0, !dbg !589
  %ne.i641360 = zext i1 %ne1359 to i64, !dbg !589
  %cond1361 = trunc i64 %ne.i641360 to i1, !dbg !589
  br i1 %cond1361, label %then1362, label %else1363, !dbg !589

merge1341:                                        ; preds = %merge1364, %merge1355
  %ifval1369 = phi i64 [ %ifval1356, %merge1355 ], [ %ifval1368, %merge1364 ], !dbg !577
  br label %merge1299, !dbg !577

then1353:                                         ; preds = %then1339
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.192, i32 0, i32 1) to i64) to ptr)), !dbg !587
  call void @__libc_exit(i32 1), !dbg !587
  br label %merge1355, !dbg !587

else1354:                                         ; preds = %then1339
  br label %merge1355, !dbg !587

merge1355:                                        ; preds = %else1354, %then1353
  %ifval1356 = phi i64 [ 0, %then1353 ], [ 0, %else1354 ], !dbg !587
  br label %merge1341, !dbg !587

then1362:                                         ; preds = %else1340
  %call1365 = call ptr @__vela_raw_cstr(i64 %call1358), !dbg !577
  %r.nat1366 = ptrtoint ptr %call1365 to i64, !dbg !577
  %ir_str = alloca i64, align 8, !dbg !577
  store i64 %r.nat1366, ptr %ir_str, align 8, !dbg !577
    #dbg_declare(ptr %ir_str, !334, !DIExpression(), !591)
  %a.ptr1367 = inttoptr i64 %r.nat1366 to ptr, !dbg !577
  call void @print(ptr %a.ptr1367), !dbg !577
  call void @LLVMDisposeMessage(i64 %call1358), !dbg !577
  br label %merge1364, !dbg !577

else1363:                                         ; preds = %else1340
  br label %merge1364, !dbg !577

merge1364:                                        ; preds = %else1363, %then1362
  %ifval1368 = phi i64 [ 0, %then1362 ], [ 0, %else1363 ], !dbg !577
  br label %merge1341, !dbg !577
}

declare i64 @print_usage()

declare i64 @default_target_triple()

declare i64 @Lowerer.new()

declare i64 @Lowerer.lower_file(i64, i64)

declare i64 @Lowerer.get_errors(i64)

declare i64 @HirDesugar.new()

declare i64 @HirDesugar.run(i64, i64)

declare i64 @HirDesugar.changes(i64)

declare i64 @Lowerer.get_decl_count(i64)

declare i64 @print_hir_decl_names(i64)

declare i64 @Lowerer.get_decl(i64, i64)

declare ptr @HirDecl.Fn(i64)

declare i64 @FnHirDecl.__field_get_name(i64)

declare i64 @mir_build(i64)

declare i64 @mir_result_blocks()

declare i64 @mir_result_stmts()

declare i64 @mir_result_fn_name()

declare i64 @mir_result_locals()

declare ptr @HirDecl.Struct(i64)

declare ptr @HirDecl.Enum(i64)

declare ptr @HirDecl.Impl(i64)

declare ptr @HirDecl.Trait(i64)

declare i64 @mir_build_and_cfg(i64)

declare i64 @cfg_result_loops()

declare i64 @cfg_result_reachable()

declare i64 @cfg_result_blocks()

declare i64 @Checker.new()

declare i64 @Checker.check(i64, i64)

declare i64 @Checker.get_warnings(i64)

declare i64 @Checker.get_errors(i64)

declare i64 @mir_set_verbose(i64)

declare i64 @mir_run_passes()

declare i64 @pass_borrow_errors()

declare i64 @pass_lifetime_errors()

declare i64 @pass_escape_promotable()

declare i64 @pass_scope_violations()

declare i64 @pass_num_arenas()

declare i64 @CodegenCtx.get_target_machine(i64)

declare i64 @CodegenCtx.print_ir(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/main.vl", directory: ".")
!2 = distinct !DISubprogram(name: "make_arg_string", linkageName: "make_arg_string", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 122, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "parse_cli", linkageName: "parse_cli", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11}
!8 = !DILocalVariable(name: "opts", scope: !6, file: !1, line: 126, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 159, type: !9)
!11 = !DILocalVariable(name: "arg", scope: !6, file: !1, line: 161, type: !9)
!12 = !DILocation(line: 126, column: 5, scope: !6)
!13 = !DILocation(line: 126, scope: !6)
!14 = !DILocation(line: 159, column: 5, scope: !6)
!15 = !DILocation(line: 159, scope: !6)
!16 = !DILocation(line: 160, column: 5, scope: !6)
!17 = !DILocation(line: 161, column: 9, scope: !6)
!18 = !DILocation(line: 161, scope: !6)
!19 = !DILocation(line: 398, column: 5, scope: !6)
!20 = !DILocation(line: 164, column: 31, scope: !6)
!21 = !DILocation(line: 165, column: 13, scope: !6)
!22 = !DILocation(line: 168, column: 28, scope: !6)
!23 = !DILocation(line: 169, column: 13, scope: !6)
!24 = !DILocation(line: 172, column: 15, scope: !6)
!25 = !DILocation(line: 179, column: 13, scope: !6)
!26 = !DILocation(line: 177, column: 30, scope: !6)
!27 = !DILocation(line: 178, column: 15, scope: !6)
!28 = !DILocation(line: 182, column: 15, scope: !6)
!29 = !DILocation(line: 189, column: 13, scope: !6)
!30 = !DILocation(line: 187, column: 32, scope: !6)
!31 = !DILocation(line: 188, column: 15, scope: !6)
!32 = !DILocation(line: 192, column: 15, scope: !6)
!33 = !DILocation(line: 199, column: 13, scope: !6)
!34 = !DILocation(line: 197, column: 30, scope: !6)
!35 = !DILocation(line: 198, column: 15, scope: !6)
!36 = !DILocation(line: 202, column: 15, scope: !6)
!37 = !DILocation(line: 209, column: 13, scope: !6)
!38 = !DILocation(line: 207, column: 32, scope: !6)
!39 = !DILocation(line: 208, column: 15, scope: !6)
!40 = !DILocation(line: 212, column: 15, scope: !6)
!41 = !DILocation(line: 219, column: 13, scope: !6)
!42 = !DILocation(line: 217, column: 28, scope: !6)
!43 = !DILocation(line: 218, column: 15, scope: !6)
!44 = !DILocation(line: 222, column: 28, scope: !6)
!45 = !DILocation(line: 223, column: 15, scope: !6)
!46 = !DILocation(line: 224, column: 13, scope: !6)
!47 = !DILocation(line: 227, column: 29, scope: !6)
!48 = !DILocation(line: 228, column: 15, scope: !6)
!49 = !DILocation(line: 229, column: 13, scope: !6)
!50 = !DILocation(line: 232, column: 27, scope: !6)
!51 = !DILocation(line: 233, column: 15, scope: !6)
!52 = !DILocation(line: 234, column: 13, scope: !6)
!53 = !DILocation(line: 237, column: 27, scope: !6)
!54 = !DILocation(line: 238, column: 15, scope: !6)
!55 = !DILocation(line: 239, column: 13, scope: !6)
!56 = !DILocation(line: 242, column: 28, scope: !6)
!57 = !DILocation(line: 243, column: 15, scope: !6)
!58 = !DILocation(line: 244, column: 13, scope: !6)
!59 = !DILocation(line: 247, column: 28, scope: !6)
!60 = !DILocation(line: 248, column: 15, scope: !6)
!61 = !DILocation(line: 249, column: 13, scope: !6)
!62 = !DILocation(line: 252, column: 29, scope: !6)
!63 = !DILocation(line: 253, column: 29, scope: !6)
!64 = !DILocation(line: 254, column: 15, scope: !6)
!65 = !DILocation(line: 255, column: 13, scope: !6)
!66 = !DILocation(line: 258, column: 29, scope: !6)
!67 = !DILocation(line: 259, column: 15, scope: !6)
!68 = !DILocation(line: 260, column: 13, scope: !6)
!69 = !DILocation(line: 263, column: 25, scope: !6)
!70 = !DILocation(line: 264, column: 29, scope: !6)
!71 = !DILocation(line: 265, column: 15, scope: !6)
!72 = !DILocation(line: 266, column: 13, scope: !6)
!73 = !DILocation(line: 269, column: 29, scope: !6)
!74 = !DILocation(line: 270, column: 15, scope: !6)
!75 = !DILocation(line: 271, column: 13, scope: !6)
!76 = !DILocation(line: 274, column: 15, scope: !6)
!77 = !DILocation(line: 281, column: 13, scope: !6)
!78 = !DILocation(line: 279, column: 30, scope: !6)
!79 = !DILocation(line: 280, column: 15, scope: !6)
!80 = !DILocation(line: 284, column: 15, scope: !6)
!81 = !DILocation(line: 291, column: 13, scope: !6)
!82 = !DILocation(line: 289, column: 27, scope: !6)
!83 = !DILocation(line: 290, column: 15, scope: !6)
!84 = !DILocation(line: 298, column: 15, scope: !6)
!85 = !DILocation(line: 305, column: 13, scope: !6)
!86 = !DILocation(line: 303, column: 32, scope: !6)
!87 = !DILocation(line: 304, column: 15, scope: !6)
!88 = !DILocation(line: 314, column: 15, scope: !6)
!89 = !DILocation(line: 322, column: 13, scope: !6)
!90 = !DILocation(line: 321, column: 15, scope: !6)
!91 = !DILocation(line: 325, column: 15, scope: !6)
!92 = !DILocation(line: 333, column: 13, scope: !6)
!93 = !DILocation(line: 330, column: 36, scope: !6)
!94 = !DILocation(line: 331, column: 36, scope: !6)
!95 = !DILocation(line: 332, column: 15, scope: !6)
!96 = !DILocation(line: 336, column: 15, scope: !6)
!97 = !DILocation(line: 348, column: 13, scope: !6)
!98 = !DILocation(line: 345, column: 34, scope: !6)
!99 = !DILocation(line: 346, column: 34, scope: !6)
!100 = !DILocation(line: 347, column: 15, scope: !6)
!101 = !DILocation(line: 351, column: 15, scope: !6)
!102 = !DILocation(line: 363, column: 13, scope: !6)
!103 = !DILocation(line: 360, column: 34, scope: !6)
!104 = !DILocation(line: 361, column: 34, scope: !6)
!105 = !DILocation(line: 362, column: 15, scope: !6)
!106 = !DILocation(line: 371, column: 32, scope: !6)
!107 = !DILocation(line: 372, column: 15, scope: !6)
!108 = !DILocation(line: 373, column: 13, scope: !6)
!109 = !DILocation(line: 383, column: 17, scope: !6)
!110 = !DILocation(line: 382, column: 19, scope: !6)
!111 = !DILocation(line: 391, column: 29, scope: !6)
!112 = !DILocation(line: 392, column: 29, scope: !6)
!113 = !DILocation(line: 396, column: 11, scope: !6)
!114 = distinct !DISubprogram(name: "is_valued_flag", linkageName: "is_valued_flag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!115 = !DILocation(line: 409, column: 22, scope: !114)
!116 = !DILocation(line: 410, column: 26, scope: !114)
!117 = !DILocation(line: 411, column: 35, scope: !114)
!118 = !DILocation(line: 412, column: 28, scope: !114)
!119 = !DILocation(line: 413, column: 26, scope: !114)
!120 = !DILocation(line: 414, column: 33, scope: !114)
!121 = !DILocation(line: 415, column: 30, scope: !114)
!122 = !DILocation(line: 416, column: 35, scope: !114)
!123 = !DILocation(line: 417, column: 28, scope: !114)
!124 = !DILocation(line: 418, column: 29, scope: !114)
!125 = !DILocation(line: 419, column: 28, scope: !114)
!126 = !DILocation(line: 420, column: 34, scope: !114)
!127 = !DILocation(line: 421, column: 32, scope: !114)
!128 = !DILocation(line: 422, column: 32, scope: !114)
!129 = !DILocation(line: 423, column: 30, scope: !114)
!130 = !DILocation(line: 424, column: 5, scope: !114)
!131 = distinct !DISubprogram(name: "compile_multi", linkageName: "compile_multi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !132)
!132 = !{!133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159}
!133 = !DILocalVariable(name: "manifest_content", scope: !131, file: !1, line: 431, type: !9)
!134 = !DILocalVariable(name: "func_manifest_content", scope: !131, file: !1, line: 435, type: !9)
!135 = !DILocalVariable(name: "enum_manifest_content", scope: !131, file: !1, line: 439, type: !9)
!136 = !DILocalVariable(name: "dep_meta_count", scope: !131, file: !1, line: 446, type: !9)
!137 = !DILocalVariable(name: "dep_meta_contents", scope: !131, file: !1, line: 447, type: !9)
!138 = !DILocalVariable(name: "dmi", scope: !131, file: !1, line: 448, type: !9)
!139 = !DILocalVariable(name: "dm_path", scope: !131, file: !1, line: 450, type: !9)
!140 = !DILocalVariable(name: "dm_cstr", scope: !131, file: !1, line: 451, type: !9)
!141 = !DILocalVariable(name: "dm_content", scope: !131, file: !1, line: 452, type: !9)
!142 = !DILocalVariable(name: "file_count", scope: !131, file: !1, line: 456, type: !9)
!143 = !DILocalVariable(name: "error_count", scope: !131, file: !1, line: 457, type: !9)
!144 = !DILocalVariable(name: "i", scope: !131, file: !1, line: 458, type: !9)
!145 = !DILocalVariable(name: "arg", scope: !131, file: !1, line: 460, type: !9)
!146 = !DILocalVariable(name: "fpath", scope: !131, file: !1, line: 470, type: !9)
!147 = !DILocalVariable(name: "fcstr", scope: !131, file: !1, line: 471, type: !9)
!148 = !DILocalVariable(name: "fsource", scope: !131, file: !1, line: 477, type: !9)
!149 = !DILocalVariable(name: "fparser", scope: !131, file: !1, line: 478, type: !9)
!150 = !DILocalVariable(name: "fdecls", scope: !131, file: !1, line: 479, type: !9)
!151 = !DILocalVariable(name: "fctx", scope: !131, file: !1, line: 494, type: !9)
!152 = !DILocalVariable(name: "dmi2", scope: !131, file: !1, line: 520, type: !9)
!153 = !DILocalVariable(name: "dmc", scope: !131, file: !1, line: 522, type: !9)
!154 = !DILocalVariable(name: "meta_path", scope: !131, file: !1, line: 541, type: !9)
!155 = !DILocalVariable(name: "is_bm", scope: !131, file: !1, line: 542, type: !9)
!156 = !DILocalVariable(name: "fout", scope: !131, file: !1, line: 546, type: !9)
!157 = !DILocalVariable(name: "fm", scope: !131, file: !1, line: 547, type: !9)
!158 = !DILocalVariable(name: "ferr", scope: !131, file: !1, line: 548, type: !9)
!159 = !DILocalVariable(name: "frc", scope: !131, file: !1, line: 550, type: !9)
!160 = !DILocation(line: 431, column: 5, scope: !131)
!161 = !DILocation(line: 431, scope: !131)
!162 = !DILocation(line: 433, column: 26, scope: !131)
!163 = !DILocation(line: 435, column: 5, scope: !131)
!164 = !DILocation(line: 435, scope: !131)
!165 = !DILocation(line: 437, column: 31, scope: !131)
!166 = !DILocation(line: 439, column: 5, scope: !131)
!167 = !DILocation(line: 439, scope: !131)
!168 = !DILocation(line: 441, column: 31, scope: !131)
!169 = !DILocation(line: 446, column: 5, scope: !131)
!170 = !DILocation(line: 446, scope: !131)
!171 = !DILocation(line: 447, column: 5, scope: !131)
!172 = !DILocation(line: 447, scope: !131)
!173 = !DILocation(line: 448, column: 5, scope: !131)
!174 = !DILocation(line: 448, scope: !131)
!175 = !DILocation(line: 449, column: 5, scope: !131)
!176 = !DILocation(line: 450, column: 9, scope: !131)
!177 = !DILocation(line: 450, scope: !131)
!178 = !DILocation(line: 451, column: 9, scope: !131)
!179 = !DILocation(line: 451, scope: !131)
!180 = !DILocation(line: 452, column: 9, scope: !131)
!181 = !DILocation(line: 452, scope: !131)
!182 = !DILocation(line: 454, column: 13, scope: !131)
!183 = !DILocation(line: 456, column: 5, scope: !131)
!184 = !DILocation(line: 456, scope: !131)
!185 = !DILocation(line: 457, column: 5, scope: !131)
!186 = !DILocation(line: 457, scope: !131)
!187 = !DILocation(line: 458, column: 5, scope: !131)
!188 = !DILocation(line: 458, scope: !131)
!189 = !DILocation(line: 459, column: 5, scope: !131)
!190 = !DILocation(line: 460, column: 9, scope: !131)
!191 = !DILocation(line: 460, scope: !131)
!192 = !DILocation(line: 557, column: 11, scope: !131)
!193 = !DILocation(line: 462, column: 15, scope: !131)
!194 = !DILocation(line: 463, column: 13, scope: !131)
!195 = !DILocation(line: 466, column: 15, scope: !131)
!196 = !DILocation(line: 467, column: 13, scope: !131)
!197 = !DILocation(line: 470, column: 9, scope: !131)
!198 = !DILocation(line: 470, scope: !131)
!199 = !DILocation(line: 471, column: 9, scope: !131)
!200 = !DILocation(line: 471, scope: !131)
!201 = !DILocation(line: 472, column: 20, scope: !131)
!202 = !DILocation(line: 477, column: 9, scope: !131)
!203 = !DILocation(line: 477, scope: !131)
!204 = !DILocation(line: 478, column: 9, scope: !131)
!205 = !DILocation(line: 478, scope: !131)
!206 = !DILocation(line: 479, column: 9, scope: !131)
!207 = !DILocation(line: 479, scope: !131)
!208 = !DILocation(line: 484, column: 25, scope: !131)
!209 = !DILocation(line: 485, column: 15, scope: !131)
!210 = !DILocation(line: 486, column: 13, scope: !131)
!211 = !DILocation(line: 494, column: 9, scope: !131)
!212 = !DILocation(line: 494, scope: !131)
!213 = !DILocation(line: 496, column: 28, scope: !131)
!214 = !DILocation(line: 497, column: 30, scope: !131)
!215 = !DILocation(line: 520, column: 9, scope: !131)
!216 = !DILocation(line: 520, scope: !131)
!217 = !DILocation(line: 521, column: 9, scope: !131)
!218 = !DILocation(line: 522, column: 13, scope: !131)
!219 = !DILocation(line: 522, scope: !131)
!220 = !DILocation(line: 526, column: 18, scope: !131)
!221 = !DILocation(line: 535, column: 25, scope: !131)
!222 = !DILocation(line: 541, column: 13, scope: !131)
!223 = !DILocation(line: 541, scope: !131)
!224 = !DILocation(line: 542, column: 13, scope: !131)
!225 = !DILocation(line: 542, scope: !131)
!226 = !DILocation(line: 546, column: 9, scope: !131)
!227 = !DILocation(line: 546, scope: !131)
!228 = !DILocation(line: 547, column: 9, scope: !131)
!229 = !DILocation(line: 547, scope: !131)
!230 = !DILocation(line: 548, column: 9, scope: !131)
!231 = !DILocation(line: 548, scope: !131)
!232 = !DILocation(line: 550, column: 9, scope: !131)
!233 = !DILocation(line: 550, scope: !131)
!234 = !DILocation(line: 554, column: 25, scope: !131)
!235 = distinct !DISubprogram(name: "__vela_user_main", linkageName: "__vela_user_main", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !236)
!236 = !{!237, !238, !239, !240, !241, !242, !243, !244, !245, !246, !247, !248, !249, !250, !251, !252, !253, !254, !255, !256, !257, !258, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269, !270, !271, !272, !273, !274, !275, !276, !277, !278, !279, !280, !281, !282, !283, !284, !285, !286, !287, !288, !289, !290, !291, !292, !293, !294, !295, !296, !297, !298, !299, !300, !301, !302, !303, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313, !314, !315, !316, !317, !318, !319, !320, !321, !322, !323, !324, !325, !326, !327, !328, !329, !330, !331, !332, !333, !334}
!237 = !DILocalVariable(name: "argc", scope: !235, file: !1, line: 580, type: !9)
!238 = !DILocalVariable(name: "first_arg", scope: !235, file: !1, line: 587, type: !9)
!239 = !DILocalVariable(name: "opts", scope: !235, file: !1, line: 617, type: !9)
!240 = !DILocalVariable(name: "triple", scope: !235, file: !1, line: 629, type: !9)
!241 = !DILocalVariable(name: "rc", scope: !235, file: !1, line: 635, type: !9)
!242 = !DILocalVariable(name: "path", scope: !235, file: !1, line: 676, type: !9)
!243 = !DILocalVariable(name: "source", scope: !235, file: !1, line: 677, type: !9)
!244 = !DILocalVariable(name: "parse_total", scope: !235, file: !1, line: 681, type: !9)
!245 = !DILocalVariable(name: "parser", scope: !235, file: !1, line: 705, type: !9)
!246 = !DILocalVariable(name: "decls", scope: !235, file: !1, line: 706, type: !9)
!247 = !DILocalVariable(name: "file", scope: !235, file: !1, line: 727, type: !9)
!248 = !DILocalVariable(name: "lowerer", scope: !235, file: !1, line: 729, type: !9)
!249 = !DILocalVariable(name: "hir", scope: !235, file: !1, line: 730, type: !9)
!250 = !DILocalVariable(name: "low_errors", scope: !235, file: !1, line: 731, type: !9)
!251 = !DILocalVariable(name: "low_err_count", scope: !235, file: !1, line: 732, type: !9)
!252 = !DILocalVariable(name: "ei", scope: !235, file: !1, line: 734, type: !9)
!253 = !DILocalVariable(name: "ds", scope: !235, file: !1, line: 743, type: !9)
!254 = !DILocalVariable(name: "n_changes", scope: !235, file: !1, line: 745, type: !9)
!255 = !DILocalVariable(name: "n_decls", scope: !235, file: !1, line: 747, type: !9)
!256 = !DILocalVariable(name: "file", scope: !235, file: !1, line: 762, type: !9)
!257 = !DILocalVariable(name: "lowerer", scope: !235, file: !1, line: 764, type: !9)
!258 = !DILocalVariable(name: "low_errors", scope: !235, file: !1, line: 766, type: !9)
!259 = !DILocalVariable(name: "low_err_count", scope: !235, file: !1, line: 767, type: !9)
!260 = !DILocalVariable(name: "ei", scope: !235, file: !1, line: 769, type: !9)
!261 = !DILocalVariable(name: "fn_count", scope: !235, file: !1, line: 779, type: !9)
!262 = !DILocalVariable(name: "total_blocks", scope: !235, file: !1, line: 780, type: !9)
!263 = !DILocalVariable(name: "total_stmts", scope: !235, file: !1, line: 781, type: !9)
!264 = !DILocalVariable(name: "n_decls", scope: !235, file: !1, line: 782, type: !9)
!265 = !DILocalVariable(name: "di", scope: !235, file: !1, line: 783, type: !9)
!266 = !DILocalVariable(name: "d", scope: !235, file: !1, line: 785, type: !9)
!267 = !DILocalVariable(name: "bcount", scope: !235, file: !1, line: 791, type: !9)
!268 = !DILocalVariable(name: "scount", scope: !235, file: !1, line: 792, type: !9)
!269 = !DILocalVariable(name: "cfg_total_loops", scope: !235, file: !1, line: 818, type: !9)
!270 = !DILocalVariable(name: "cfg_total_reachable", scope: !235, file: !1, line: 819, type: !9)
!271 = !DILocalVariable(name: "d", scope: !235, file: !1, line: 822, type: !9)
!272 = !DILocalVariable(name: "file", scope: !235, file: !1, line: 862, type: !9)
!273 = !DILocalVariable(name: "lowerer", scope: !235, file: !1, line: 863, type: !9)
!274 = !DILocalVariable(name: "file", scope: !235, file: !1, line: 871, type: !9)
!275 = !DILocalVariable(name: "lowerer", scope: !235, file: !1, line: 872, type: !9)
!276 = !DILocalVariable(name: "n_decls", scope: !235, file: !1, line: 874, type: !9)
!277 = !DILocalVariable(name: "di", scope: !235, file: !1, line: 875, type: !9)
!278 = !DILocalVariable(name: "d", scope: !235, file: !1, line: 877, type: !9)
!279 = !DILocalVariable(name: "file", scope: !235, file: !1, line: 905, type: !9)
!280 = !DILocalVariable(name: "chk", scope: !235, file: !1, line: 906, type: !9)
!281 = !DILocalVariable(name: "warnings", scope: !235, file: !1, line: 909, type: !9)
!282 = !DILocalVariable(name: "warn_count", scope: !235, file: !1, line: 910, type: !9)
!283 = !DILocalVariable(name: "wi", scope: !235, file: !1, line: 912, type: !9)
!284 = !DILocalVariable(name: "wmsg", scope: !235, file: !1, line: 914, type: !9)
!285 = !DILocalVariable(name: "errors", scope: !235, file: !1, line: 919, type: !9)
!286 = !DILocalVariable(name: "err_count", scope: !235, file: !1, line: 920, type: !9)
!287 = !DILocalVariable(name: "ei", scope: !235, file: !1, line: 922, type: !9)
!288 = !DILocalVariable(name: "msg", scope: !235, file: !1, line: 924, type: !9)
!289 = !DILocalVariable(name: "total_phases", scope: !235, file: !1, line: 940, type: !9)
!290 = !DILocalVariable(name: "run_hir", scope: !235, file: !1, line: 941, type: !9)
!291 = !DILocalVariable(name: "hir_file", scope: !235, file: !1, line: 957, type: !9)
!292 = !DILocalVariable(name: "lowerer", scope: !235, file: !1, line: 958, type: !9)
!293 = !DILocalVariable(name: "low_errors", scope: !235, file: !1, line: 960, type: !9)
!294 = !DILocalVariable(name: "low_err_count", scope: !235, file: !1, line: 961, type: !9)
!295 = !DILocalVariable(name: "ei", scope: !235, file: !1, line: 963, type: !9)
!296 = !DILocalVariable(name: "mir_fn_count", scope: !235, file: !1, line: 982, type: !9)
!297 = !DILocalVariable(name: "mir_total_blocks", scope: !235, file: !1, line: 983, type: !9)
!298 = !DILocalVariable(name: "mir_total_reachable", scope: !235, file: !1, line: 984, type: !9)
!299 = !DILocalVariable(name: "mir_total_loops", scope: !235, file: !1, line: 985, type: !9)
!300 = !DILocalVariable(name: "mir_borrow_conflicts", scope: !235, file: !1, line: 986, type: !9)
!301 = !DILocalVariable(name: "mir_borrow_packed", scope: !235, file: !1, line: 987, type: !9)
!302 = !DILocalVariable(name: "mir_escape_packed", scope: !235, file: !1, line: 988, type: !9)
!303 = !DILocalVariable(name: "mir_scope_violations", scope: !235, file: !1, line: 989, type: !9)
!304 = !DILocalVariable(name: "mir_num_arenas", scope: !235, file: !1, line: 990, type: !9)
!305 = !DILocalVariable(name: "n_decls", scope: !235, file: !1, line: 991, type: !9)
!306 = !DILocalVariable(name: "di", scope: !235, file: !1, line: 992, type: !9)
!307 = !DILocalVariable(name: "d", scope: !235, file: !1, line: 994, type: !9)
!308 = !DILocalVariable(name: "borrow_total", scope: !235, file: !1, line: 1027, type: !9)
!309 = !DILocalVariable(name: "borrow_mut", scope: !235, file: !1, line: 1028, type: !9)
!310 = !DILocalVariable(name: "borrow_conflicts", scope: !235, file: !1, line: 1035, type: !9)
!311 = !DILocalVariable(name: "lifetime_violations", scope: !235, file: !1, line: 1036, type: !9)
!312 = !DILocalVariable(name: "escape_total", scope: !235, file: !1, line: 1040, type: !9)
!313 = !DILocalVariable(name: "escape_promotable", scope: !235, file: !1, line: 1041, type: !9)
!314 = !DILocalVariable(name: "file", scope: !235, file: !1, line: 1065, type: !9)
!315 = !DILocalVariable(name: "ctx", scope: !235, file: !1, line: 1066, type: !9)
!316 = !DILocalVariable(name: "_st_content", scope: !235, file: !1, line: 1076, type: !9)
!317 = !DILocalVariable(name: "_ft_content", scope: !235, file: !1, line: 1082, type: !9)
!318 = !DILocalVariable(name: "_et_content", scope: !235, file: !1, line: 1088, type: !9)
!319 = !DILocalVariable(name: "dm_count_sf", scope: !235, file: !1, line: 1096, type: !9)
!320 = !DILocalVariable(name: "dmi_sf", scope: !235, file: !1, line: 1097, type: !9)
!321 = !DILocalVariable(name: "dm_path", scope: !235, file: !1, line: 1099, type: !9)
!322 = !DILocalVariable(name: "dm_cstr", scope: !235, file: !1, line: 1100, type: !9)
!323 = !DILocalVariable(name: "dm_content", scope: !235, file: !1, line: 1101, type: !9)
!324 = !DILocalVariable(name: "meta_path", scope: !235, file: !1, line: 1123, type: !9)
!325 = !DILocalVariable(name: "is_bm", scope: !235, file: !1, line: 1124, type: !9)
!326 = !DILocalVariable(name: "m", scope: !235, file: !1, line: 1131, type: !9)
!327 = !DILocalVariable(name: "tm", scope: !235, file: !1, line: 1139, type: !9)
!328 = !DILocalVariable(name: "rc", scope: !235, file: !1, line: 1145, type: !9)
!329 = !DILocalVariable(name: "tm", scope: !235, file: !1, line: 1155, type: !9)
!330 = !DILocalVariable(name: "rc", scope: !235, file: !1, line: 1161, type: !9)
!331 = !DILocalVariable(name: "err_buf", scope: !235, file: !1, line: 1168, type: !9)
!332 = !DILocalVariable(name: "result", scope: !235, file: !1, line: 1170, type: !9)
!333 = !DILocalVariable(name: "ir_msg", scope: !235, file: !1, line: 1177, type: !9)
!334 = !DILocalVariable(name: "ir_str", scope: !235, file: !1, line: 1179, type: !9)
!335 = !DILocation(line: 580, column: 5, scope: !235)
!336 = !DILocation(line: 580, scope: !235)
!337 = !DILocation(line: 587, column: 5, scope: !235)
!338 = !DILocation(line: 587, scope: !235)
!339 = !DILocation(line: 590, column: 9, scope: !235)
!340 = !DILocation(line: 594, column: 9, scope: !235)
!341 = !DILocation(line: 598, column: 9, scope: !235)
!342 = !DILocation(line: 602, column: 9, scope: !235)
!343 = !DILocation(line: 606, column: 9, scope: !235)
!344 = !DILocation(line: 610, column: 9, scope: !235)
!345 = !DILocation(line: 614, column: 9, scope: !235)
!346 = !DILocation(line: 617, column: 5, scope: !235)
!347 = !DILocation(line: 617, scope: !235)
!348 = !DILocation(line: 621, column: 9, scope: !235)
!349 = !DILocation(line: 625, column: 9, scope: !235)
!350 = !DILocation(line: 629, column: 5, scope: !235)
!351 = !DILocation(line: 629, scope: !235)
!352 = !DILocation(line: 631, column: 16, scope: !235)
!353 = !DILocation(line: 635, column: 9, scope: !235)
!354 = !DILocation(line: 635, scope: !235)
!355 = !DILocation(line: 639, column: 9, scope: !235)
!356 = !DILocation(line: 673, column: 9, scope: !235)
!357 = !DILocation(line: 676, column: 5, scope: !235)
!358 = !DILocation(line: 676, scope: !235)
!359 = !DILocation(line: 677, column: 5, scope: !235)
!360 = !DILocation(line: 677, scope: !235)
!361 = !DILocation(line: 681, column: 5, scope: !235)
!362 = !DILocation(line: 681, scope: !235)
!363 = !DILocation(line: 688, column: 25, scope: !235)
!364 = !DILocation(line: 698, column: 29, scope: !235)
!365 = !DILocation(line: 705, column: 5, scope: !235)
!366 = !DILocation(line: 705, scope: !235)
!367 = !DILocation(line: 706, column: 5, scope: !235)
!368 = !DILocation(line: 706, scope: !235)
!369 = !DILocation(line: 685, column: 25, scope: !235)
!370 = !DILocation(line: 692, column: 25, scope: !235)
!371 = !DILocation(line: 695, column: 29, scope: !235)
!372 = !DILocation(line: 727, column: 9, scope: !235)
!373 = !DILocation(line: 727, scope: !235)
!374 = !DILocation(line: 729, column: 9, scope: !235)
!375 = !DILocation(line: 729, scope: !235)
!376 = !DILocation(line: 730, column: 9, scope: !235)
!377 = !DILocation(line: 730, scope: !235)
!378 = !DILocation(line: 731, column: 9, scope: !235)
!379 = !DILocation(line: 731, scope: !235)
!380 = !DILocation(line: 732, column: 9, scope: !235)
!381 = !DILocation(line: 732, scope: !235)
!382 = !DILocation(line: 757, column: 9, scope: !235)
!383 = !DILocation(line: 734, column: 13, scope: !235)
!384 = !DILocation(line: 734, scope: !235)
!385 = !DILocation(line: 735, column: 13, scope: !235)
!386 = !DILocation(line: 737, column: 20, scope: !235)
!387 = !DILocation(line: 743, column: 9, scope: !235)
!388 = !DILocation(line: 743, scope: !235)
!389 = !DILocation(line: 745, column: 9, scope: !235)
!390 = !DILocation(line: 745, scope: !235)
!391 = !DILocation(line: 747, column: 9, scope: !235)
!392 = !DILocation(line: 747, scope: !235)
!393 = !DILocation(line: 762, column: 9, scope: !235)
!394 = !DILocation(line: 762, scope: !235)
!395 = !DILocation(line: 764, column: 9, scope: !235)
!396 = !DILocation(line: 764, scope: !235)
!397 = !DILocation(line: 766, column: 9, scope: !235)
!398 = !DILocation(line: 766, scope: !235)
!399 = !DILocation(line: 767, column: 9, scope: !235)
!400 = !DILocation(line: 767, scope: !235)
!401 = !DILocation(line: 858, column: 9, scope: !235)
!402 = !DILocation(line: 769, column: 13, scope: !235)
!403 = !DILocation(line: 769, scope: !235)
!404 = !DILocation(line: 770, column: 13, scope: !235)
!405 = !DILocation(line: 772, column: 20, scope: !235)
!406 = !DILocation(line: 779, column: 9, scope: !235)
!407 = !DILocation(line: 779, scope: !235)
!408 = !DILocation(line: 780, column: 9, scope: !235)
!409 = !DILocation(line: 780, scope: !235)
!410 = !DILocation(line: 781, column: 9, scope: !235)
!411 = !DILocation(line: 781, scope: !235)
!412 = !DILocation(line: 782, column: 9, scope: !235)
!413 = !DILocation(line: 782, scope: !235)
!414 = !DILocation(line: 783, column: 9, scope: !235)
!415 = !DILocation(line: 783, scope: !235)
!416 = !DILocation(line: 784, column: 9, scope: !235)
!417 = !DILocation(line: 785, column: 13, scope: !235)
!418 = !DILocation(line: 785, scope: !235)
!419 = !DILocation(line: 812, column: 16, scope: !235)
!420 = !DILocation(line: 818, column: 9, scope: !235)
!421 = !DILocation(line: 818, scope: !235)
!422 = !DILocation(line: 819, column: 9, scope: !235)
!423 = !DILocation(line: 819, scope: !235)
!424 = !DILocation(line: 820, column: 12, scope: !235)
!425 = !DILocation(line: 821, column: 9, scope: !235)
!426 = !DILocation(line: 795, column: 33, scope: !235)
!427 = !DILocation(line: 791, column: 21, scope: !235)
!428 = !DILocation(line: 791, scope: !235)
!429 = !DILocation(line: 792, column: 21, scope: !235)
!430 = !DILocation(line: 792, scope: !235)
!431 = !DILocation(line: 793, column: 30, scope: !235)
!432 = !DILocation(line: 794, column: 34, scope: !235)
!433 = !DILocation(line: 822, column: 13, scope: !235)
!434 = !DILocation(line: 822, scope: !235)
!435 = !DILocation(line: 844, column: 16, scope: !235)
!436 = !DILocation(line: 827, column: 41, scope: !235)
!437 = !DILocation(line: 826, column: 37, scope: !235)
!438 = !DILocation(line: 862, column: 9, scope: !235)
!439 = !DILocation(line: 862, scope: !235)
!440 = !DILocation(line: 863, column: 9, scope: !235)
!441 = !DILocation(line: 863, scope: !235)
!442 = !DILocation(line: 871, column: 9, scope: !235)
!443 = !DILocation(line: 871, scope: !235)
!444 = !DILocation(line: 872, column: 9, scope: !235)
!445 = !DILocation(line: 872, scope: !235)
!446 = !DILocation(line: 874, column: 9, scope: !235)
!447 = !DILocation(line: 874, scope: !235)
!448 = !DILocation(line: 875, column: 9, scope: !235)
!449 = !DILocation(line: 875, scope: !235)
!450 = !DILocation(line: 876, column: 9, scope: !235)
!451 = !DILocation(line: 895, column: 16, scope: !235)
!452 = !DILocation(line: 877, column: 13, scope: !235)
!453 = !DILocation(line: 877, scope: !235)
!454 = !DILocation(line: 905, column: 9, scope: !235)
!455 = !DILocation(line: 905, scope: !235)
!456 = !DILocation(line: 906, column: 9, scope: !235)
!457 = !DILocation(line: 906, scope: !235)
!458 = !DILocation(line: 909, column: 9, scope: !235)
!459 = !DILocation(line: 909, scope: !235)
!460 = !DILocation(line: 910, column: 9, scope: !235)
!461 = !DILocation(line: 910, scope: !235)
!462 = !DILocation(line: 932, column: 9, scope: !235)
!463 = !DILocation(line: 940, column: 5, scope: !235)
!464 = !DILocation(line: 940, scope: !235)
!465 = !DILocation(line: 941, column: 5, scope: !235)
!466 = !DILocation(line: 941, scope: !235)
!467 = !DILocation(line: 912, column: 13, scope: !235)
!468 = !DILocation(line: 912, scope: !235)
!469 = !DILocation(line: 913, column: 13, scope: !235)
!470 = !DILocation(line: 916, column: 20, scope: !235)
!471 = !DILocation(line: 919, column: 9, scope: !235)
!472 = !DILocation(line: 919, scope: !235)
!473 = !DILocation(line: 920, column: 9, scope: !235)
!474 = !DILocation(line: 920, scope: !235)
!475 = !DILocation(line: 914, column: 17, scope: !235)
!476 = !DILocation(line: 914, scope: !235)
!477 = !DILocation(line: 922, column: 13, scope: !235)
!478 = !DILocation(line: 922, scope: !235)
!479 = !DILocation(line: 923, column: 13, scope: !235)
!480 = !DILocation(line: 926, column: 20, scope: !235)
!481 = !DILocation(line: 924, column: 17, scope: !235)
!482 = !DILocation(line: 924, scope: !235)
!483 = !DILocation(line: 943, column: 17, scope: !235)
!484 = !DILocation(line: 944, column: 22, scope: !235)
!485 = !DILocation(line: 947, column: 17, scope: !235)
!486 = !DILocation(line: 948, column: 22, scope: !235)
!487 = !DILocation(line: 957, column: 9, scope: !235)
!488 = !DILocation(line: 957, scope: !235)
!489 = !DILocation(line: 958, column: 9, scope: !235)
!490 = !DILocation(line: 958, scope: !235)
!491 = !DILocation(line: 960, column: 9, scope: !235)
!492 = !DILocation(line: 960, scope: !235)
!493 = !DILocation(line: 961, column: 9, scope: !235)
!494 = !DILocation(line: 961, scope: !235)
!495 = !DILocation(line: 1041, column: 13, scope: !235)
!496 = !DILocation(line: 1065, column: 5, scope: !235)
!497 = !DILocation(line: 1065, scope: !235)
!498 = !DILocation(line: 1066, column: 5, scope: !235)
!499 = !DILocation(line: 1066, scope: !235)
!500 = !DILocation(line: 963, column: 13, scope: !235)
!501 = !DILocation(line: 963, scope: !235)
!502 = !DILocation(line: 964, column: 13, scope: !235)
!503 = !DILocation(line: 966, column: 20, scope: !235)
!504 = !DILocation(line: 982, column: 13, scope: !235)
!505 = !DILocation(line: 982, scope: !235)
!506 = !DILocation(line: 983, column: 13, scope: !235)
!507 = !DILocation(line: 983, scope: !235)
!508 = !DILocation(line: 984, column: 13, scope: !235)
!509 = !DILocation(line: 984, scope: !235)
!510 = !DILocation(line: 985, column: 13, scope: !235)
!511 = !DILocation(line: 985, scope: !235)
!512 = !DILocation(line: 986, column: 13, scope: !235)
!513 = !DILocation(line: 986, scope: !235)
!514 = !DILocation(line: 987, column: 13, scope: !235)
!515 = !DILocation(line: 987, scope: !235)
!516 = !DILocation(line: 988, column: 13, scope: !235)
!517 = !DILocation(line: 988, scope: !235)
!518 = !DILocation(line: 989, column: 13, scope: !235)
!519 = !DILocation(line: 989, scope: !235)
!520 = !DILocation(line: 990, column: 13, scope: !235)
!521 = !DILocation(line: 990, scope: !235)
!522 = !DILocation(line: 991, column: 13, scope: !235)
!523 = !DILocation(line: 991, scope: !235)
!524 = !DILocation(line: 992, column: 13, scope: !235)
!525 = !DILocation(line: 992, scope: !235)
!526 = !DILocation(line: 993, column: 13, scope: !235)
!527 = !DILocation(line: 994, column: 17, scope: !235)
!528 = !DILocation(line: 994, scope: !235)
!529 = !DILocation(line: 1014, column: 20, scope: !235)
!530 = !DILocation(line: 1027, column: 13, scope: !235)
!531 = !DILocation(line: 1027, scope: !235)
!532 = !DILocation(line: 1028, column: 13, scope: !235)
!533 = !DILocation(line: 1028, scope: !235)
!534 = !DILocation(line: 1035, column: 13, scope: !235)
!535 = !DILocation(line: 1035, scope: !235)
!536 = !DILocation(line: 1036, column: 13, scope: !235)
!537 = !DILocation(line: 1036, scope: !235)
!538 = !DILocation(line: 1040, column: 13, scope: !235)
!539 = !DILocation(line: 1040, scope: !235)
!540 = !DILocation(line: 1041, scope: !235)
!541 = !DILocation(line: 1007, column: 40, scope: !235)
!542 = !DILocation(line: 999, column: 38, scope: !235)
!543 = !DILocation(line: 1000, column: 42, scope: !235)
!544 = !DILocation(line: 1001, column: 41, scope: !235)
!545 = !DILocation(line: 1002, column: 45, scope: !235)
!546 = !DILocation(line: 1003, column: 46, scope: !235)
!547 = !DILocation(line: 1004, column: 43, scope: !235)
!548 = !DILocation(line: 1005, column: 43, scope: !235)
!549 = !DILocation(line: 1006, column: 46, scope: !235)
!550 = !DILocation(line: 1068, column: 23, scope: !235)
!551 = !DILocation(line: 1069, column: 25, scope: !235)
!552 = !DILocation(line: 1076, column: 9, scope: !235)
!553 = !DILocation(line: 1076, scope: !235)
!554 = !DILocation(line: 1082, column: 9, scope: !235)
!555 = !DILocation(line: 1082, scope: !235)
!556 = !DILocation(line: 1088, column: 9, scope: !235)
!557 = !DILocation(line: 1088, scope: !235)
!558 = !DILocation(line: 1096, column: 5, scope: !235)
!559 = !DILocation(line: 1096, scope: !235)
!560 = !DILocation(line: 1097, column: 5, scope: !235)
!561 = !DILocation(line: 1097, scope: !235)
!562 = !DILocation(line: 1098, column: 5, scope: !235)
!563 = !DILocation(line: 1099, column: 9, scope: !235)
!564 = !DILocation(line: 1099, scope: !235)
!565 = !DILocation(line: 1100, column: 9, scope: !235)
!566 = !DILocation(line: 1100, scope: !235)
!567 = !DILocation(line: 1101, column: 9, scope: !235)
!568 = !DILocation(line: 1101, scope: !235)
!569 = !DILocation(line: 1105, column: 16, scope: !235)
!570 = !DILocation(line: 1123, column: 9, scope: !235)
!571 = !DILocation(line: 1123, scope: !235)
!572 = !DILocation(line: 1124, column: 9, scope: !235)
!573 = !DILocation(line: 1124, scope: !235)
!574 = !DILocation(line: 1131, column: 5, scope: !235)
!575 = !DILocation(line: 1131, scope: !235)
!576 = !DILocation(line: 1145, column: 9, scope: !235)
!577 = !DILocation(line: 1179, column: 13, scope: !235)
!578 = !DILocation(line: 1139, column: 9, scope: !235)
!579 = !DILocation(line: 1139, scope: !235)
!580 = !DILocation(line: 1145, scope: !235)
!581 = !DILocation(line: 1161, column: 9, scope: !235)
!582 = !DILocation(line: 1155, column: 9, scope: !235)
!583 = !DILocation(line: 1155, scope: !235)
!584 = !DILocation(line: 1161, scope: !235)
!585 = !DILocation(line: 1168, column: 9, scope: !235)
!586 = !DILocation(line: 1168, scope: !235)
!587 = !DILocation(line: 1170, column: 9, scope: !235)
!588 = !DILocation(line: 1170, scope: !235)
!589 = !DILocation(line: 1177, column: 9, scope: !235)
!590 = !DILocation(line: 1177, scope: !235)
!591 = !DILocation(line: 1179, scope: !235)

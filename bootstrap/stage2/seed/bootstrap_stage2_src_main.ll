; ModuleID = 'bootstrap/stage2/src/main.vl'
source_filename = "bootstrap/stage2/src/main.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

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
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--version\00" }>
@.vstr.14 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--help\00" }>
@.vstr.15 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-h\00" }>
@.vstr.16 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"--show-profile\00" }>
@.vstr.17 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-o\00" }>
@.vstr.18 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela: error: -o requires an argument\00" }>
@.vstr.19 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--target\00" }>
@.vstr.20 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --target requires an argument\00" }>
@.vstr.21 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--link\00" }>
@.vstr.22 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela: error: --link requires an argument\00" }>
@.vstr.23 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"--linker-script\00" }>
@.vstr.24 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"vela: error: --linker-script requires an argument\00" }>
@.vstr.25 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--emit\00" }>
@.vstr.26 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela: error: --emit requires an argument\00" }>
@.vstr.27 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--test\00" }>
@.vstr.28 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"--check\00" }>
@.vstr.29 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--dump-hir\00" }>
@.vstr.30 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--dump-mir\00" }>
@.vstr.31 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"--typed-abi\00" }>
@.vstr.32 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"--no-typed-abi\00" }>
@.vstr.33 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--no-hir\00" }>
@.vstr.34 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"--hir\00" }>
@.vstr.35 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--no-mir\00" }>
@.vstr.36 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"--mir\00" }>
@.vstr.37 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"--test-filter\00" }>
@.vstr.38 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"vela: error: --test-filter requires an argument\00" }>
@.vstr.39 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--emit-dir\00" }>
@.vstr.40 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"vela: error: --emit-dir requires an argument\00" }>
@.vstr.41 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"--emit-meta-dir\00" }>
@.vstr.42 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"vela: error: --emit-meta-dir requires an argument\00" }>
@.vstr.43 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"--cache\00" }>
@.vstr.44 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"vela: error: --cache requires an argument\00" }>
@.vstr.45 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--dep-meta\00" }>
@.vstr.46 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"vela: error: --dep-meta requires an argument\00" }>
@.vstr.47 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"--struct-types\00" }>
@.vstr.48 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"vela: error: --struct-types requires an argument\00" }>
@.vstr.49 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"--func-types\00" }>
@.vstr.50 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"vela: error: --func-types requires an argument\00" }>
@.vstr.51 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"vela: error: --func-types specified more than once\00" }>
@.vstr.52 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"--enum-types\00" }>
@.vstr.53 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"vela: error: --enum-types requires an argument\00" }>
@.vstr.54 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"vela: error: --enum-types specified more than once\00" }>
@.vstr.55 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"--p050-nonfatal\00" }>
@.vstr.56 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.57 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--enable\00" }>
@.vstr.58 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--disable\00" }>
@.vstr.59 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--config\00" }>
@.vstr.60 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"vela: error: flag requires a value\00" }>
@.vstr.61 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"vela: error: unknown flag\00" }>
@.vstr.62 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.63 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-o\00" }>
@.vstr.64 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--link\00" }>
@.vstr.65 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"--linker-script\00" }>
@.vstr.66 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--target\00" }>
@.vstr.67 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--emit\00" }>
@.vstr.68 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"--test-filter\00" }>
@.vstr.69 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--emit-dir\00" }>
@.vstr.70 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"--emit-meta-dir\00" }>
@.vstr.71 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"--cache\00" }>
@.vstr.72 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--enable\00" }>
@.vstr.73 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--disable\00" }>
@.vstr.74 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--config\00" }>
@.vstr.75 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"--struct-types\00" }>
@.vstr.76 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"--func-types\00" }>
@.vstr.77 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"--enum-types\00" }>
@.vstr.78 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--dep-meta\00" }>
@.vstr.79 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.80 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.81 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.82 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.83 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"vela: [\00" }>
@.vstr.84 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"] compiling \00" }>
@.vstr.85 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.86 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"vela: cache hit \00" }>
@.vstr.87 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"vela: parse error in \00" }>
@.vstr.88 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"vela: error writing \00" }>
@.vstr.89 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"vela: error: --emit-dir requires input files\00" }>
@.vstr.90 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"vela: compiled \00" }>
@.vstr.91 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" files\00" }>
@.vstr.92 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"vela: \00" }>
@.vstr.93 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" errors\00" }>
@.vstr.94 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"vela: done\00" }>
@.vstr.95 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fmt\00" }>
@.vstr.96 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mod\00" }>
@.vstr.97 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"lint\00" }>
@.vstr.98 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"features\00" }>
@.vstr.99 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"configure\00" }>
@.vstr.100 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"net-test\00" }>
@.vstr.101 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"lsp\00" }>
@.vstr.102 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"worker\00" }>
@.vstr.103 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"registry\00" }>
@.vstr.104 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela 0.11.0 (stage2-t7)\00" }>
@.vstr.105 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.106 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"target: \00" }>
@.vstr.107 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"profile: \00" }>
@.vstr.108 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"platform: \00" }>
@.vstr.109 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"io_backend: \00" }>
@.vstr.110 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"panic_strategy: \00" }>
@.vstr.111 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.112 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.113 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela: error: no input file specified\00" }>
@.vstr.114 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.115 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --test-filter requires --test\00" }>
@.vstr.116 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"llvm-ir\00" }>
@.vstr.117 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"obj\00" }>
@.vstr.118 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"asm\00" }>
@.vstr.119 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.120 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.121 = internal constant <{ i64, [76 x i8] }> <{ i64 75, [76 x i8] c"vela: error: unsupported emit mode (supported: llvm-ir, obj, asm, hir, mir)\00" }>
@.vstr.122 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.123 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.124 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.125 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.126 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.127 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [1/\00" }>
@.vstr.128 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"] parsing...\00" }>
@.vstr.129 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"vela: parse failed\00" }>
@.vstr.130 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela: warning: no declarations found\00" }>
@.vstr.131 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.132 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"vela: [2/2] lowering to HIR...\00" }>
@.vstr.133 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"vela: HIR lowering failed\00" }>
@.vstr.134 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: HIR lowering complete\00" }>
@.vstr.135 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"HIR summary:\00" }>
@.vstr.136 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"  declarations: \00" }>
@.vstr.137 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"  desugar changes: \00" }>
@.vstr.138 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.139 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"vela: [2/4] lowering to HIR...\00" }>
@.vstr.140 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"vela: HIR lowering failed\00" }>
@.vstr.141 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: [3/4] building MIR...\00" }>
@.vstr.142 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela: mir: building fn \00" }>
@.vstr.143 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  mir fn \00" }>
@.vstr.144 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c": blocks=\00" }>
@.vstr.145 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" locals=\00" }>
@.vstr.146 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" stmts=\00" }>
@.vstr.147 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"vela: MIR build complete\00" }>
@.vstr.148 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"vela: [4/4] analyzing CFG...\00" }>
@.vstr.149 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  cfg fn \00" }>
@.vstr.150 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c": reachable=\00" }>
@.vstr.151 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.152 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" loops=\00" }>
@.vstr.153 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"MIR summary:\00" }>
@.vstr.154 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"  functions: \00" }>
@.vstr.155 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"  total blocks: \00" }>
@.vstr.156 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"  total statements: \00" }>
@.vstr.157 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"  total loops: \00" }>
@.vstr.158 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"  reachable blocks: \00" }>
@.vstr.159 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  mir fn \00" }>
@.vstr.160 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c": blocks=\00" }>
@.vstr.161 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" locals=\00" }>
@.vstr.162 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" stmts=\00" }>
@.vstr.163 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [2/\00" }>
@.vstr.164 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"] type checking...\00" }>
@.vstr.165 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.166 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela: type check failed\00" }>
@.vstr.167 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela: type check passed\00" }>
@.vstr.168 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [2/\00" }>
@.vstr.169 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"] validating HIR...\00" }>
@.vstr.170 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: HIR validation failed\00" }>
@.vstr.171 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: HIR validation passed\00" }>
@.vstr.172 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [3/\00" }>
@.vstr.173 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"] analyzing MIR...\00" }>
@.vstr.174 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: MIR analysis passed (\00" }>
@.vstr.175 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" fns, \00" }>
@.vstr.176 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" blocks, \00" }>
@.vstr.177 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" loops, \00" }>
@.vstr.178 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" dead)\00" }>
@.vstr.179 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"vela: MIR borrows: \00" }>
@.vstr.180 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" total, \00" }>
@.vstr.181 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" mut, \00" }>
@.vstr.182 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" conflicts\00" }>
@.vstr.183 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"vela: MIR escapes: \00" }>
@.vstr.184 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" escaping, \00" }>
@.vstr.185 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c" stack-promotable\00" }>
@.vstr.186 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"vela: MIR lifetime: \00" }>
@.vstr.187 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" violations\00" }>
@.vstr.188 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"vela: MIR scope: \00" }>
@.vstr.189 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c" cross-scope, \00" }>
@.vstr.190 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" arena locals\00" }>
@.vstr.191 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"vela: [\00" }>
@.vstr.192 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.193 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"] generating IR...\00" }>
@.vstr.194 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"vela: error: codegen failed (\00" }>
@.vstr.195 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" errors)\00" }>
@.vstr.196 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"obj\00" }>
@.vstr.197 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.198 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --emit obj requires -o <file>\00" }>
@.vstr.199 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"vela: error: no target machine for object emission\00" }>
@.vstr.200 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"vela: error: failed to emit object file\00" }>
@.vstr.201 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"asm\00" }>
@.vstr.202 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.203 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --emit asm requires -o <file>\00" }>
@.vstr.204 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"vela: error: no target machine for assembly emission\00" }>
@.vstr.205 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"vela: error: failed to emit assembly file\00" }>
@.vstr.206 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.207 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela: error: failed to write output file\00" }>
@.vstr.208 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"vela: done\00" }>

declare i64 @__vela_get_argc()

declare i64 @__vela_get_arg_cstr(i64)

declare i64 @__libc_exit(i64)

declare i64 @eprintln(i64)

declare i64 @eprint(i64)

declare i64 @println(i64)

declare i64 @print(i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @LLVMDisposeMessage(i64)

declare i64 @LLVMPrintModuleToFile(i64, i64, i64)

declare i64 @__vela_raw_cstr(i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @__vela_store_byte(i64, i64, i64)

declare i64 @emit_to_file(i64, i64, i64, i64)

declare i64 @starts_with(i64, i64)

declare i64 @byte_at(i64, i64)

declare i64 @reset_isolated_registry()

declare i64 @reset_capabilities_registry()

declare i64 @run_fmt(i64)

declare i64 @run_mod(i64)

declare i64 @run_lint(i64)

declare i64 @run_features(i64)

declare i64 @run_configure(i64)

declare i64 @run_net_test(i64)

declare i64 @run_worker(i64)

declare i64 @run_registry(i64)

declare i64 @run_lsp()

declare i64 @abi_set_typed(i64)

declare i64 @link_invoke(i64, i64, i64, i64)

declare i64 @triple_to_tier_target(i64)

declare i64 @runtime_profile_for_target(i64)

declare i64 @runtime_profile_name(i64)

declare i64 @runtime_platform_name(i64)

declare i64 @runtime_io_backend_name(i64)

declare i64 @runtime_panic_mode_name(i64)

declare i64 @runtime_profile_config_profile(i64)

declare i64 @runtime_profile_config_platform(i64)

declare i64 @runtime_profile_config_io_backend(i64)

declare i64 @runtime_profile_config_panic_strategy(i64)

declare i64 @finalize_debug(i64)

define i64 @CliOptions.__field_get_input_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %input_path = load i64, ptr %f.ptr, align 8
  ret i64 %input_path
}

define i64 @CliOptions.__field_set_input_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_input_cstr(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %input_cstr = load i64, ptr %f.ptr, align 8
  ret i64 %input_cstr
}

define i64 @CliOptions.__field_set_input_cstr(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_output_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %output_path = load i64, ptr %f.ptr, align 8
  ret i64 %output_path
}

define i64 @CliOptions.__field_set_output_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_link_output(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %link_output = load i64, ptr %f.ptr, align 8
  ret i64 %link_output
}

define i64 @CliOptions.__field_set_link_output(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_linker_script(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %linker_script = load i64, ptr %f.ptr, align 8
  ret i64 %linker_script
}

define i64 @CliOptions.__field_set_linker_script(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_link_inputs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %link_inputs = load i64, ptr %f.ptr, align 8
  ret i64 %link_inputs
}

define i64 @CliOptions.__field_set_link_inputs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_target_triple(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %target_triple = load i64, ptr %f.ptr, align 8
  ret i64 %target_triple
}

define i64 @CliOptions.__field_set_target_triple(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_emit_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  %emit_mode = load i64, ptr %f.ptr, align 8
  ret i64 %emit_mode
}

define i64 @CliOptions.__field_set_emit_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_emit_dir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  %emit_dir = load i64, ptr %f.ptr, align 8
  ret i64 %emit_dir
}

define i64 @CliOptions.__field_set_emit_dir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_show_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  %show_version = load i64, ptr %f.ptr, align 8
  ret i64 %show_version
}

define i64 @CliOptions.__field_set_show_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_show_help(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  %show_help = load i64, ptr %f.ptr, align 8
  ret i64 %show_help
}

define i64 @CliOptions.__field_set_show_help(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_show_profile(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  %show_profile = load i64, ptr %f.ptr, align 8
  ret i64 %show_profile
}

define i64 @CliOptions.__field_set_show_profile(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_test_mode(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  %test_mode = load i64, ptr %f.ptr, align 8
  ret i64 %test_mode
}

define i64 @CliOptions.__field_set_test_mode(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_test_filter(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  %test_filter = load i64, ptr %f.ptr, align 8
  ret i64 %test_filter
}

define i64 @CliOptions.__field_set_test_filter(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_check_only(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  %check_only = load i64, ptr %f.ptr, align 8
  ret i64 %check_only
}

define i64 @CliOptions.__field_set_check_only(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_dump_hir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15
  %dump_hir = load i64, ptr %f.ptr, align 8
  ret i64 %dump_hir
}

define i64 @CliOptions.__field_set_dump_hir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 15
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_dump_mir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16
  %dump_mir = load i64, ptr %f.ptr, align 8
  ret i64 %dump_mir
}

define i64 @CliOptions.__field_set_dump_mir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 16
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_typed_abi(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 17
  %typed_abi = load i64, ptr %f.ptr, align 8
  ret i64 %typed_abi
}

define i64 @CliOptions.__field_set_typed_abi(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 17
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_enable_hir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 18
  %enable_hir = load i64, ptr %f.ptr, align 8
  ret i64 %enable_hir
}

define i64 @CliOptions.__field_set_enable_hir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 18
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_enable_mir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 19
  %enable_mir = load i64, ptr %f.ptr, align 8
  ret i64 %enable_mir
}

define i64 @CliOptions.__field_set_enable_mir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 19
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_no_mir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 20
  %no_mir = load i64, ptr %f.ptr, align 8
  ret i64 %no_mir
}

define i64 @CliOptions.__field_set_no_mir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 20
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_struct_types_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21
  %struct_types_path = load i64, ptr %f.ptr, align 8
  ret i64 %struct_types_path
}

define i64 @CliOptions.__field_set_struct_types_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 21
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_struct_types_cstr(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 22
  %struct_types_cstr = load i64, ptr %f.ptr, align 8
  ret i64 %struct_types_cstr
}

define i64 @CliOptions.__field_set_struct_types_cstr(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 22
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_func_types_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 23
  %func_types_path = load i64, ptr %f.ptr, align 8
  ret i64 %func_types_path
}

define i64 @CliOptions.__field_set_func_types_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 23
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_func_types_cstr(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24
  %func_types_cstr = load i64, ptr %f.ptr, align 8
  ret i64 %func_types_cstr
}

define i64 @CliOptions.__field_set_func_types_cstr(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 24
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_enum_types_path(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 25
  %enum_types_path = load i64, ptr %f.ptr, align 8
  ret i64 %enum_types_path
}

define i64 @CliOptions.__field_set_enum_types_path(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 25
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_enum_types_cstr(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 26
  %enum_types_cstr = load i64, ptr %f.ptr, align 8
  ret i64 %enum_types_cstr
}

define i64 @CliOptions.__field_set_enum_types_cstr(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 26
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_p050_nonfatal(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 27
  %p050_nonfatal = load i64, ptr %f.ptr, align 8
  ret i64 %p050_nonfatal
}

define i64 @CliOptions.__field_set_p050_nonfatal(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 27
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_emit_meta_dir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 28
  %emit_meta_dir = load i64, ptr %f.ptr, align 8
  ret i64 %emit_meta_dir
}

define i64 @CliOptions.__field_set_emit_meta_dir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 28
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_dep_meta_paths(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 29
  %dep_meta_paths = load i64, ptr %f.ptr, align 8
  ret i64 %dep_meta_paths
}

define i64 @CliOptions.__field_set_dep_meta_paths(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 29
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_dep_meta_cstrs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 30
  %dep_meta_cstrs = load i64, ptr %f.ptr, align 8
  ret i64 %dep_meta_cstrs
}

define i64 @CliOptions.__field_set_dep_meta_cstrs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 30
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_cache_dir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 31
  %cache_dir = load i64, ptr %f.ptr, align 8
  ret i64 %cache_dir
}

define i64 @CliOptions.__field_set_cache_dir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 31
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define internal i64 @make_arg_string(i64 %0) !dbg !2 {
entry:
  %i = alloca i64, align 8
  store i64 %0, ptr %i, align 8
  %i1 = load i64, ptr %i, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_get_arg_cstr(i64 %i1), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @parse_cli(i64 %0) !dbg !10 {
entry:
  %argc = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %argc, align 8, !dbg !5
  %opts = alloca i64, align 8, !dbg !16
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !16
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !16
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !16
  store i64 0, ptr %field1, align 8, !dbg !16
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !16
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !16
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !16
  %call = call i64 @List.new(), !dbg !16
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !16
  store i64 %call, ptr %field5, align 8, !dbg !16
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !16
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !16
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !16
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !16
  store i64 0, ptr %field9, align 8, !dbg !16
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !16
  store i64 0, ptr %field10, align 8, !dbg !16
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !16
  store i64 0, ptr %field11, align 8, !dbg !16
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !16
  store i64 0, ptr %field12, align 8, !dbg !16
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), ptr %field13, align 8, !dbg !16
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !16
  store i64 0, ptr %field14, align 8, !dbg !16
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !16
  store i64 0, ptr %field15, align 8, !dbg !16
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !16
  store i64 0, ptr %field16, align 8, !dbg !16
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 17, !dbg !16
  store i64 1, ptr %field17, align 8, !dbg !16
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 18, !dbg !16
  store i64 1, ptr %field18, align 8, !dbg !16
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 19, !dbg !16
  store i64 1, ptr %field19, align 8, !dbg !16
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 20, !dbg !16
  store i64 0, ptr %field20, align 8, !dbg !16
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 21, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), ptr %field21, align 8, !dbg !16
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 22, !dbg !16
  store i64 0, ptr %field22, align 8, !dbg !16
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 23, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), ptr %field23, align 8, !dbg !16
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 24, !dbg !16
  store i64 0, ptr %field24, align 8, !dbg !16
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 25, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %field25, align 8, !dbg !16
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 26, !dbg !16
  store i64 0, ptr %field26, align 8, !dbg !16
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 27, !dbg !16
  store i64 0, ptr %field27, align 8, !dbg !16
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 28, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), ptr %field28, align 8, !dbg !16
  %call29 = call i64 @List.new(), !dbg !16
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 29, !dbg !16
  store i64 %call29, ptr %field30, align 8, !dbg !16
  %call31 = call i64 @List.new(), !dbg !16
  %field32 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 30, !dbg !16
  store i64 %call31, ptr %field32, align 8, !dbg !16
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 31, !dbg !16
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), ptr %field33, align 8, !dbg !16
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !16
  store i64 %struct.i64, ptr %opts, align 8, !dbg !16, !tbaa !6
    #dbg_declare(ptr %opts, !12, !DIExpression(), !17)
  %i = alloca i64, align 8, !dbg !18
  store i64 1, ptr %i, align 8, !dbg !18, !tbaa !6
    #dbg_declare(ptr %i, !14, !DIExpression(), !19)
  br label %while.cond, !dbg !20

while.cond:                                       ; preds = %merge644, %merge622, %then584, %merge564, %merge519, %merge476, %merge442, %merge415, %merge388, %merge361, %merge334, %then310, %then295, %then283, %then268, %then256, %then244, %then232, %then220, %then208, %then196, %merge181, %merge154, %merge127, %merge100, %merge73, %then54, %entry
  %i34 = load i64, ptr %i, align 8, !dbg !20, !tbaa !6
  %argc35 = load i64, ptr %argc, align 8, !dbg !20, !tbaa !6
  %lt = icmp slt i64 %i34, %argc35, !dbg !20
  %lt.i64 = zext i1 %lt to i64, !dbg !20
  %cond = trunc i64 %lt.i64 to i1, !dbg !20
  br i1 %cond, label %while.body, label %while.end, !dbg !20

while.body:                                       ; preds = %while.cond
  %i36 = load i64, ptr %i, align 8, !dbg !21, !tbaa !6
  %call37 = call i64 @make_arg_string(i64 %i36), !dbg !21
  %arg = alloca i64, align 8, !dbg !21
  store i64 %call37, ptr %arg, align 8, !dbg !21
    #dbg_declare(ptr %arg, !15, !DIExpression(), !22)
  %streq = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !21
  %cond38 = trunc i64 %streq to i1, !dbg !21
  br i1 %cond38, label %then, label %else, !dbg !21

while.end:                                        ; preds = %while.cond
  %opts656 = load i64, ptr %opts, align 8, !dbg !23, !tbaa !6
  ret i64 %opts656, !dbg !23

then:                                             ; preds = %while.body
  %opts39 = load i64, ptr %opts, align 8, !dbg !24, !tbaa !6
  %s.ptr = inttoptr i64 %opts39 to ptr, !dbg !24
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !24
  store i64 1, ptr %field40, align 8, !dbg !24
  %opts41 = load i64, ptr %opts, align 8, !dbg !25, !tbaa !6
  ret i64 %opts41, !dbg !25

else:                                             ; preds = %while.body
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  %streq42 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !25
  %or.l = trunc i64 %streq42 to i1, !dbg !25
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !25

or.rhs:                                           ; preds = %merge
  %streq43 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !25
  br label %or.merge, !dbg !25

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %streq43, %or.rhs ], !dbg !25
  %cond44 = trunc i64 %or to i1, !dbg !25
  br i1 %cond44, label %then45, label %else46, !dbg !25

then45:                                           ; preds = %or.merge
  %opts48 = load i64, ptr %opts, align 8, !dbg !26, !tbaa !6
  %s.ptr49 = inttoptr i64 %opts48 to ptr, !dbg !26
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 10, !dbg !26
  store i64 1, ptr %field50, align 8, !dbg !26
  %opts51 = load i64, ptr %opts, align 8, !dbg !27, !tbaa !6
  ret i64 %opts51, !dbg !27

else46:                                           ; preds = %or.merge
  br label %merge47, !dbg !27

merge47:                                          ; preds = %else46
  %streq52 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !27
  %cond53 = trunc i64 %streq52 to i1, !dbg !27
  br i1 %cond53, label %then54, label %else55, !dbg !27

then54:                                           ; preds = %merge47
  %opts57 = load i64, ptr %opts, align 8, !dbg !28, !tbaa !6
  %s.ptr58 = inttoptr i64 %opts57 to ptr, !dbg !28
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 11, !dbg !28
  store i64 1, ptr %field59, align 8, !dbg !28
  %i60 = load i64, ptr %i, align 8, !dbg !29, !tbaa !6
  %add = add i64 %i60, 1, !dbg !29
  store i64 %add, ptr %i, align 8, !dbg !29, !tbaa !6
  br label %while.cond, !dbg !30

else55:                                           ; preds = %merge47
  br label %merge56, !dbg !30

merge56:                                          ; preds = %else55, %post.cont
  %ifval = phi i64 [ 0, %post.cont ], [ 0, %else55 ], !dbg !30
  %streq61 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !30
  %cond62 = trunc i64 %streq61 to i1, !dbg !30
  br i1 %cond62, label %then63, label %else64, !dbg !30

post.cont:                                        ; No predecessors!
  br label %merge56, !dbg !30

then63:                                           ; preds = %merge56
  %i66 = load i64, ptr %i, align 8, !dbg !31, !tbaa !6
  %add67 = add i64 %i66, 1, !dbg !31
  store i64 %add67, ptr %i, align 8, !dbg !31, !tbaa !6
  %i68 = load i64, ptr %i, align 8, !dbg !31, !tbaa !6
  %argc69 = load i64, ptr %argc, align 8, !dbg !31, !tbaa !6
  %ge = icmp sge i64 %i68, %argc69, !dbg !31
  %ge.i64 = zext i1 %ge to i64, !dbg !31
  %cond70 = trunc i64 %ge.i64 to i1, !dbg !31
  br i1 %cond70, label %then71, label %else72, !dbg !31

else64:                                           ; preds = %merge56
  br label %merge65, !dbg !32

merge65:                                          ; preds = %else64, %post.cont84
  %ifval85 = phi i64 [ 0, %post.cont84 ], [ 0, %else64 ], !dbg !32
  %streq86 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !32
  %cond87 = trunc i64 %streq86 to i1, !dbg !32
  br i1 %cond87, label %then88, label %else89, !dbg !32

then71:                                           ; preds = %then63
  %call74 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !31
  %call75 = call i64 @__libc_exit(i64 1), !dbg !31
  br label %merge73, !dbg !31

else72:                                           ; preds = %then63
  br label %merge73, !dbg !31

merge73:                                          ; preds = %else72, %then71
  %ifval76 = phi i64 [ %call75, %then71 ], [ 0, %else72 ], !dbg !31
  %i77 = load i64, ptr %i, align 8, !dbg !33, !tbaa !6
  %call78 = call i64 @make_arg_string(i64 %i77), !dbg !33
  %opts79 = load i64, ptr %opts, align 8, !dbg !33, !tbaa !6
  %s.ptr80 = inttoptr i64 %opts79 to ptr, !dbg !33
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 2, !dbg !33
  store i64 %call78, ptr %field81, align 8, !dbg !33
  %i82 = load i64, ptr %i, align 8, !dbg !34, !tbaa !6
  %add83 = add i64 %i82, 1, !dbg !34
  store i64 %add83, ptr %i, align 8, !dbg !34, !tbaa !6
  br label %while.cond, !dbg !32

post.cont84:                                      ; No predecessors!
  br label %merge65, !dbg !32

then88:                                           ; preds = %merge65
  %i91 = load i64, ptr %i, align 8, !dbg !35, !tbaa !6
  %add92 = add i64 %i91, 1, !dbg !35
  store i64 %add92, ptr %i, align 8, !dbg !35, !tbaa !6
  %i93 = load i64, ptr %i, align 8, !dbg !35, !tbaa !6
  %argc94 = load i64, ptr %argc, align 8, !dbg !35, !tbaa !6
  %ge95 = icmp sge i64 %i93, %argc94, !dbg !35
  %ge.i6496 = zext i1 %ge95 to i64, !dbg !35
  %cond97 = trunc i64 %ge.i6496 to i1, !dbg !35
  br i1 %cond97, label %then98, label %else99, !dbg !35

else89:                                           ; preds = %merge65
  br label %merge90, !dbg !36

merge90:                                          ; preds = %else89, %post.cont111
  %ifval112 = phi i64 [ 0, %post.cont111 ], [ 0, %else89 ], !dbg !36
  %streq113 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !36
  %cond114 = trunc i64 %streq113 to i1, !dbg !36
  br i1 %cond114, label %then115, label %else116, !dbg !36

then98:                                           ; preds = %then88
  %call101 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !35
  %call102 = call i64 @__libc_exit(i64 1), !dbg !35
  br label %merge100, !dbg !35

else99:                                           ; preds = %then88
  br label %merge100, !dbg !35

merge100:                                         ; preds = %else99, %then98
  %ifval103 = phi i64 [ %call102, %then98 ], [ 0, %else99 ], !dbg !35
  %i104 = load i64, ptr %i, align 8, !dbg !37, !tbaa !6
  %call105 = call i64 @make_arg_string(i64 %i104), !dbg !37
  %opts106 = load i64, ptr %opts, align 8, !dbg !37, !tbaa !6
  %s.ptr107 = inttoptr i64 %opts106 to ptr, !dbg !37
  %field108 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr107, i32 0, i32 6, !dbg !37
  store i64 %call105, ptr %field108, align 8, !dbg !37
  %i109 = load i64, ptr %i, align 8, !dbg !38, !tbaa !6
  %add110 = add i64 %i109, 1, !dbg !38
  store i64 %add110, ptr %i, align 8, !dbg !38, !tbaa !6
  br label %while.cond, !dbg !36

post.cont111:                                     ; No predecessors!
  br label %merge90, !dbg !36

then115:                                          ; preds = %merge90
  %i118 = load i64, ptr %i, align 8, !dbg !39, !tbaa !6
  %add119 = add i64 %i118, 1, !dbg !39
  store i64 %add119, ptr %i, align 8, !dbg !39, !tbaa !6
  %i120 = load i64, ptr %i, align 8, !dbg !39, !tbaa !6
  %argc121 = load i64, ptr %argc, align 8, !dbg !39, !tbaa !6
  %ge122 = icmp sge i64 %i120, %argc121, !dbg !39
  %ge.i64123 = zext i1 %ge122 to i64, !dbg !39
  %cond124 = trunc i64 %ge.i64123 to i1, !dbg !39
  br i1 %cond124, label %then125, label %else126, !dbg !39

else116:                                          ; preds = %merge90
  br label %merge117, !dbg !40

merge117:                                         ; preds = %else116, %post.cont138
  %ifval139 = phi i64 [ 0, %post.cont138 ], [ 0, %else116 ], !dbg !40
  %streq140 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !40
  %cond141 = trunc i64 %streq140 to i1, !dbg !40
  br i1 %cond141, label %then142, label %else143, !dbg !40

then125:                                          ; preds = %then115
  %call128 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !39
  %call129 = call i64 @__libc_exit(i64 1), !dbg !39
  br label %merge127, !dbg !39

else126:                                          ; preds = %then115
  br label %merge127, !dbg !39

merge127:                                         ; preds = %else126, %then125
  %ifval130 = phi i64 [ %call129, %then125 ], [ 0, %else126 ], !dbg !39
  %i131 = load i64, ptr %i, align 8, !dbg !41, !tbaa !6
  %call132 = call i64 @make_arg_string(i64 %i131), !dbg !41
  %opts133 = load i64, ptr %opts, align 8, !dbg !41, !tbaa !6
  %s.ptr134 = inttoptr i64 %opts133 to ptr, !dbg !41
  %field135 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr134, i32 0, i32 3, !dbg !41
  store i64 %call132, ptr %field135, align 8, !dbg !41
  %i136 = load i64, ptr %i, align 8, !dbg !42, !tbaa !6
  %add137 = add i64 %i136, 1, !dbg !42
  store i64 %add137, ptr %i, align 8, !dbg !42, !tbaa !6
  br label %while.cond, !dbg !40

post.cont138:                                     ; No predecessors!
  br label %merge117, !dbg !40

then142:                                          ; preds = %merge117
  %i145 = load i64, ptr %i, align 8, !dbg !43, !tbaa !6
  %add146 = add i64 %i145, 1, !dbg !43
  store i64 %add146, ptr %i, align 8, !dbg !43, !tbaa !6
  %i147 = load i64, ptr %i, align 8, !dbg !43, !tbaa !6
  %argc148 = load i64, ptr %argc, align 8, !dbg !43, !tbaa !6
  %ge149 = icmp sge i64 %i147, %argc148, !dbg !43
  %ge.i64150 = zext i1 %ge149 to i64, !dbg !43
  %cond151 = trunc i64 %ge.i64150 to i1, !dbg !43
  br i1 %cond151, label %then152, label %else153, !dbg !43

else143:                                          ; preds = %merge117
  br label %merge144, !dbg !44

merge144:                                         ; preds = %else143, %post.cont165
  %ifval166 = phi i64 [ 0, %post.cont165 ], [ 0, %else143 ], !dbg !44
  %streq167 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !44
  %cond168 = trunc i64 %streq167 to i1, !dbg !44
  br i1 %cond168, label %then169, label %else170, !dbg !44

then152:                                          ; preds = %then142
  %call155 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !43
  %call156 = call i64 @__libc_exit(i64 1), !dbg !43
  br label %merge154, !dbg !43

else153:                                          ; preds = %then142
  br label %merge154, !dbg !43

merge154:                                         ; preds = %else153, %then152
  %ifval157 = phi i64 [ %call156, %then152 ], [ 0, %else153 ], !dbg !43
  %i158 = load i64, ptr %i, align 8, !dbg !45, !tbaa !6
  %call159 = call i64 @make_arg_string(i64 %i158), !dbg !45
  %opts160 = load i64, ptr %opts, align 8, !dbg !45, !tbaa !6
  %s.ptr161 = inttoptr i64 %opts160 to ptr, !dbg !45
  %field162 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr161, i32 0, i32 4, !dbg !45
  store i64 %call159, ptr %field162, align 8, !dbg !45
  %i163 = load i64, ptr %i, align 8, !dbg !46, !tbaa !6
  %add164 = add i64 %i163, 1, !dbg !46
  store i64 %add164, ptr %i, align 8, !dbg !46, !tbaa !6
  br label %while.cond, !dbg !44

post.cont165:                                     ; No predecessors!
  br label %merge144, !dbg !44

then169:                                          ; preds = %merge144
  %i172 = load i64, ptr %i, align 8, !dbg !47, !tbaa !6
  %add173 = add i64 %i172, 1, !dbg !47
  store i64 %add173, ptr %i, align 8, !dbg !47, !tbaa !6
  %i174 = load i64, ptr %i, align 8, !dbg !47, !tbaa !6
  %argc175 = load i64, ptr %argc, align 8, !dbg !47, !tbaa !6
  %ge176 = icmp sge i64 %i174, %argc175, !dbg !47
  %ge.i64177 = zext i1 %ge176 to i64, !dbg !47
  %cond178 = trunc i64 %ge.i64177 to i1, !dbg !47
  br i1 %cond178, label %then179, label %else180, !dbg !47

else170:                                          ; preds = %merge144
  br label %merge171, !dbg !48

merge171:                                         ; preds = %else170, %post.cont192
  %ifval193 = phi i64 [ 0, %post.cont192 ], [ 0, %else170 ], !dbg !48
  %streq194 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !48
  %cond195 = trunc i64 %streq194 to i1, !dbg !48
  br i1 %cond195, label %then196, label %else197, !dbg !48

then179:                                          ; preds = %then169
  %call182 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !47
  %call183 = call i64 @__libc_exit(i64 1), !dbg !47
  br label %merge181, !dbg !47

else180:                                          ; preds = %then169
  br label %merge181, !dbg !47

merge181:                                         ; preds = %else180, %then179
  %ifval184 = phi i64 [ %call183, %then179 ], [ 0, %else180 ], !dbg !47
  %i185 = load i64, ptr %i, align 8, !dbg !49, !tbaa !6
  %call186 = call i64 @make_arg_string(i64 %i185), !dbg !49
  %opts187 = load i64, ptr %opts, align 8, !dbg !49, !tbaa !6
  %s.ptr188 = inttoptr i64 %opts187 to ptr, !dbg !49
  %field189 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr188, i32 0, i32 7, !dbg !49
  store i64 %call186, ptr %field189, align 8, !dbg !49
  %i190 = load i64, ptr %i, align 8, !dbg !50, !tbaa !6
  %add191 = add i64 %i190, 1, !dbg !50
  store i64 %add191, ptr %i, align 8, !dbg !50, !tbaa !6
  br label %while.cond, !dbg !48

post.cont192:                                     ; No predecessors!
  br label %merge171, !dbg !48

then196:                                          ; preds = %merge171
  %opts199 = load i64, ptr %opts, align 8, !dbg !51, !tbaa !6
  %s.ptr200 = inttoptr i64 %opts199 to ptr, !dbg !51
  %field201 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr200, i32 0, i32 12, !dbg !51
  store i64 1, ptr %field201, align 8, !dbg !51
  %i202 = load i64, ptr %i, align 8, !dbg !52, !tbaa !6
  %add203 = add i64 %i202, 1, !dbg !52
  store i64 %add203, ptr %i, align 8, !dbg !52, !tbaa !6
  br label %while.cond, !dbg !53

else197:                                          ; preds = %merge171
  br label %merge198, !dbg !53

merge198:                                         ; preds = %else197, %post.cont204
  %ifval205 = phi i64 [ 0, %post.cont204 ], [ 0, %else197 ], !dbg !53
  %streq206 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !53
  %cond207 = trunc i64 %streq206 to i1, !dbg !53
  br i1 %cond207, label %then208, label %else209, !dbg !53

post.cont204:                                     ; No predecessors!
  br label %merge198, !dbg !53

then208:                                          ; preds = %merge198
  %opts211 = load i64, ptr %opts, align 8, !dbg !54, !tbaa !6
  %s.ptr212 = inttoptr i64 %opts211 to ptr, !dbg !54
  %field213 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr212, i32 0, i32 14, !dbg !54
  store i64 1, ptr %field213, align 8, !dbg !54
  %i214 = load i64, ptr %i, align 8, !dbg !55, !tbaa !6
  %add215 = add i64 %i214, 1, !dbg !55
  store i64 %add215, ptr %i, align 8, !dbg !55, !tbaa !6
  br label %while.cond, !dbg !56

else209:                                          ; preds = %merge198
  br label %merge210, !dbg !56

merge210:                                         ; preds = %else209, %post.cont216
  %ifval217 = phi i64 [ 0, %post.cont216 ], [ 0, %else209 ], !dbg !56
  %streq218 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !56
  %cond219 = trunc i64 %streq218 to i1, !dbg !56
  br i1 %cond219, label %then220, label %else221, !dbg !56

post.cont216:                                     ; No predecessors!
  br label %merge210, !dbg !56

then220:                                          ; preds = %merge210
  %opts223 = load i64, ptr %opts, align 8, !dbg !57, !tbaa !6
  %s.ptr224 = inttoptr i64 %opts223 to ptr, !dbg !57
  %field225 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr224, i32 0, i32 15, !dbg !57
  store i64 1, ptr %field225, align 8, !dbg !57
  %i226 = load i64, ptr %i, align 8, !dbg !58, !tbaa !6
  %add227 = add i64 %i226, 1, !dbg !58
  store i64 %add227, ptr %i, align 8, !dbg !58, !tbaa !6
  br label %while.cond, !dbg !59

else221:                                          ; preds = %merge210
  br label %merge222, !dbg !59

merge222:                                         ; preds = %else221, %post.cont228
  %ifval229 = phi i64 [ 0, %post.cont228 ], [ 0, %else221 ], !dbg !59
  %streq230 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !59
  %cond231 = trunc i64 %streq230 to i1, !dbg !59
  br i1 %cond231, label %then232, label %else233, !dbg !59

post.cont228:                                     ; No predecessors!
  br label %merge222, !dbg !59

then232:                                          ; preds = %merge222
  %opts235 = load i64, ptr %opts, align 8, !dbg !60, !tbaa !6
  %s.ptr236 = inttoptr i64 %opts235 to ptr, !dbg !60
  %field237 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr236, i32 0, i32 16, !dbg !60
  store i64 1, ptr %field237, align 8, !dbg !60
  %i238 = load i64, ptr %i, align 8, !dbg !61, !tbaa !6
  %add239 = add i64 %i238, 1, !dbg !61
  store i64 %add239, ptr %i, align 8, !dbg !61, !tbaa !6
  br label %while.cond, !dbg !62

else233:                                          ; preds = %merge222
  br label %merge234, !dbg !62

merge234:                                         ; preds = %else233, %post.cont240
  %ifval241 = phi i64 [ 0, %post.cont240 ], [ 0, %else233 ], !dbg !62
  %streq242 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !62
  %cond243 = trunc i64 %streq242 to i1, !dbg !62
  br i1 %cond243, label %then244, label %else245, !dbg !62

post.cont240:                                     ; No predecessors!
  br label %merge234, !dbg !62

then244:                                          ; preds = %merge234
  %opts247 = load i64, ptr %opts, align 8, !dbg !63, !tbaa !6
  %s.ptr248 = inttoptr i64 %opts247 to ptr, !dbg !63
  %field249 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr248, i32 0, i32 17, !dbg !63
  store i64 1, ptr %field249, align 8, !dbg !63
  %i250 = load i64, ptr %i, align 8, !dbg !64, !tbaa !6
  %add251 = add i64 %i250, 1, !dbg !64
  store i64 %add251, ptr %i, align 8, !dbg !64, !tbaa !6
  br label %while.cond, !dbg !65

else245:                                          ; preds = %merge234
  br label %merge246, !dbg !65

merge246:                                         ; preds = %else245, %post.cont252
  %ifval253 = phi i64 [ 0, %post.cont252 ], [ 0, %else245 ], !dbg !65
  %streq254 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !65
  %cond255 = trunc i64 %streq254 to i1, !dbg !65
  br i1 %cond255, label %then256, label %else257, !dbg !65

post.cont252:                                     ; No predecessors!
  br label %merge246, !dbg !65

then256:                                          ; preds = %merge246
  %opts259 = load i64, ptr %opts, align 8, !dbg !66, !tbaa !6
  %s.ptr260 = inttoptr i64 %opts259 to ptr, !dbg !66
  %field261 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr260, i32 0, i32 17, !dbg !66
  store i64 0, ptr %field261, align 8, !dbg !66
  %i262 = load i64, ptr %i, align 8, !dbg !67, !tbaa !6
  %add263 = add i64 %i262, 1, !dbg !67
  store i64 %add263, ptr %i, align 8, !dbg !67, !tbaa !6
  br label %while.cond, !dbg !68

else257:                                          ; preds = %merge246
  br label %merge258, !dbg !68

merge258:                                         ; preds = %else257, %post.cont264
  %ifval265 = phi i64 [ 0, %post.cont264 ], [ 0, %else257 ], !dbg !68
  %streq266 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !68
  %cond267 = trunc i64 %streq266 to i1, !dbg !68
  br i1 %cond267, label %then268, label %else269, !dbg !68

post.cont264:                                     ; No predecessors!
  br label %merge258, !dbg !68

then268:                                          ; preds = %merge258
  %opts271 = load i64, ptr %opts, align 8, !dbg !69, !tbaa !6
  %s.ptr272 = inttoptr i64 %opts271 to ptr, !dbg !69
  %field273 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr272, i32 0, i32 18, !dbg !69
  store i64 0, ptr %field273, align 8, !dbg !69
  %opts274 = load i64, ptr %opts, align 8, !dbg !70, !tbaa !6
  %s.ptr275 = inttoptr i64 %opts274 to ptr, !dbg !70
  %field276 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr275, i32 0, i32 19, !dbg !70
  store i64 0, ptr %field276, align 8, !dbg !70
  %i277 = load i64, ptr %i, align 8, !dbg !71, !tbaa !6
  %add278 = add i64 %i277, 1, !dbg !71
  store i64 %add278, ptr %i, align 8, !dbg !71, !tbaa !6
  br label %while.cond, !dbg !72

else269:                                          ; preds = %merge258
  br label %merge270, !dbg !72

merge270:                                         ; preds = %else269, %post.cont279
  %ifval280 = phi i64 [ 0, %post.cont279 ], [ 0, %else269 ], !dbg !72
  %streq281 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !72
  %cond282 = trunc i64 %streq281 to i1, !dbg !72
  br i1 %cond282, label %then283, label %else284, !dbg !72

post.cont279:                                     ; No predecessors!
  br label %merge270, !dbg !72

then283:                                          ; preds = %merge270
  %opts286 = load i64, ptr %opts, align 8, !dbg !73, !tbaa !6
  %s.ptr287 = inttoptr i64 %opts286 to ptr, !dbg !73
  %field288 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr287, i32 0, i32 18, !dbg !73
  store i64 1, ptr %field288, align 8, !dbg !73
  %i289 = load i64, ptr %i, align 8, !dbg !74, !tbaa !6
  %add290 = add i64 %i289, 1, !dbg !74
  store i64 %add290, ptr %i, align 8, !dbg !74, !tbaa !6
  br label %while.cond, !dbg !75

else284:                                          ; preds = %merge270
  br label %merge285, !dbg !75

merge285:                                         ; preds = %else284, %post.cont291
  %ifval292 = phi i64 [ 0, %post.cont291 ], [ 0, %else284 ], !dbg !75
  %streq293 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !75
  %cond294 = trunc i64 %streq293 to i1, !dbg !75
  br i1 %cond294, label %then295, label %else296, !dbg !75

post.cont291:                                     ; No predecessors!
  br label %merge285, !dbg !75

then295:                                          ; preds = %merge285
  %opts298 = load i64, ptr %opts, align 8, !dbg !76, !tbaa !6
  %s.ptr299 = inttoptr i64 %opts298 to ptr, !dbg !76
  %field300 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr299, i32 0, i32 20, !dbg !76
  store i64 1, ptr %field300, align 8, !dbg !76
  %opts301 = load i64, ptr %opts, align 8, !dbg !77, !tbaa !6
  %s.ptr302 = inttoptr i64 %opts301 to ptr, !dbg !77
  %field303 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr302, i32 0, i32 19, !dbg !77
  store i64 0, ptr %field303, align 8, !dbg !77
  %i304 = load i64, ptr %i, align 8, !dbg !78, !tbaa !6
  %add305 = add i64 %i304, 1, !dbg !78
  store i64 %add305, ptr %i, align 8, !dbg !78, !tbaa !6
  br label %while.cond, !dbg !79

else296:                                          ; preds = %merge285
  br label %merge297, !dbg !79

merge297:                                         ; preds = %else296, %post.cont306
  %ifval307 = phi i64 [ 0, %post.cont306 ], [ 0, %else296 ], !dbg !79
  %streq308 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !79
  %cond309 = trunc i64 %streq308 to i1, !dbg !79
  br i1 %cond309, label %then310, label %else311, !dbg !79

post.cont306:                                     ; No predecessors!
  br label %merge297, !dbg !79

then310:                                          ; preds = %merge297
  %opts313 = load i64, ptr %opts, align 8, !dbg !80, !tbaa !6
  %s.ptr314 = inttoptr i64 %opts313 to ptr, !dbg !80
  %field315 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr314, i32 0, i32 19, !dbg !80
  store i64 1, ptr %field315, align 8, !dbg !80
  %i316 = load i64, ptr %i, align 8, !dbg !81, !tbaa !6
  %add317 = add i64 %i316, 1, !dbg !81
  store i64 %add317, ptr %i, align 8, !dbg !81, !tbaa !6
  br label %while.cond, !dbg !82

else311:                                          ; preds = %merge297
  br label %merge312, !dbg !82

merge312:                                         ; preds = %else311, %post.cont318
  %ifval319 = phi i64 [ 0, %post.cont318 ], [ 0, %else311 ], !dbg !82
  %streq320 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !82
  %cond321 = trunc i64 %streq320 to i1, !dbg !82
  br i1 %cond321, label %then322, label %else323, !dbg !82

post.cont318:                                     ; No predecessors!
  br label %merge312, !dbg !82

then322:                                          ; preds = %merge312
  %i325 = load i64, ptr %i, align 8, !dbg !83, !tbaa !6
  %add326 = add i64 %i325, 1, !dbg !83
  store i64 %add326, ptr %i, align 8, !dbg !83, !tbaa !6
  %i327 = load i64, ptr %i, align 8, !dbg !83, !tbaa !6
  %argc328 = load i64, ptr %argc, align 8, !dbg !83, !tbaa !6
  %ge329 = icmp sge i64 %i327, %argc328, !dbg !83
  %ge.i64330 = zext i1 %ge329 to i64, !dbg !83
  %cond331 = trunc i64 %ge.i64330 to i1, !dbg !83
  br i1 %cond331, label %then332, label %else333, !dbg !83

else323:                                          ; preds = %merge312
  br label %merge324, !dbg !84

merge324:                                         ; preds = %else323, %post.cont345
  %ifval346 = phi i64 [ 0, %post.cont345 ], [ 0, %else323 ], !dbg !84
  %streq347 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !84
  %cond348 = trunc i64 %streq347 to i1, !dbg !84
  br i1 %cond348, label %then349, label %else350, !dbg !84

then332:                                          ; preds = %then322
  %call335 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !83
  %call336 = call i64 @__libc_exit(i64 1), !dbg !83
  br label %merge334, !dbg !83

else333:                                          ; preds = %then322
  br label %merge334, !dbg !83

merge334:                                         ; preds = %else333, %then332
  %ifval337 = phi i64 [ %call336, %then332 ], [ 0, %else333 ], !dbg !83
  %i338 = load i64, ptr %i, align 8, !dbg !85, !tbaa !6
  %call339 = call i64 @make_arg_string(i64 %i338), !dbg !85
  %opts340 = load i64, ptr %opts, align 8, !dbg !85, !tbaa !6
  %s.ptr341 = inttoptr i64 %opts340 to ptr, !dbg !85
  %field342 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr341, i32 0, i32 13, !dbg !85
  store i64 %call339, ptr %field342, align 8, !dbg !85
  %i343 = load i64, ptr %i, align 8, !dbg !86, !tbaa !6
  %add344 = add i64 %i343, 1, !dbg !86
  store i64 %add344, ptr %i, align 8, !dbg !86, !tbaa !6
  br label %while.cond, !dbg !84

post.cont345:                                     ; No predecessors!
  br label %merge324, !dbg !84

then349:                                          ; preds = %merge324
  %i352 = load i64, ptr %i, align 8, !dbg !87, !tbaa !6
  %add353 = add i64 %i352, 1, !dbg !87
  store i64 %add353, ptr %i, align 8, !dbg !87, !tbaa !6
  %i354 = load i64, ptr %i, align 8, !dbg !87, !tbaa !6
  %argc355 = load i64, ptr %argc, align 8, !dbg !87, !tbaa !6
  %ge356 = icmp sge i64 %i354, %argc355, !dbg !87
  %ge.i64357 = zext i1 %ge356 to i64, !dbg !87
  %cond358 = trunc i64 %ge.i64357 to i1, !dbg !87
  br i1 %cond358, label %then359, label %else360, !dbg !87

else350:                                          ; preds = %merge324
  br label %merge351, !dbg !88

merge351:                                         ; preds = %else350, %post.cont372
  %ifval373 = phi i64 [ 0, %post.cont372 ], [ 0, %else350 ], !dbg !88
  %streq374 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !88
  %cond375 = trunc i64 %streq374 to i1, !dbg !88
  br i1 %cond375, label %then376, label %else377, !dbg !88

then359:                                          ; preds = %then349
  %call362 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !87
  %call363 = call i64 @__libc_exit(i64 1), !dbg !87
  br label %merge361, !dbg !87

else360:                                          ; preds = %then349
  br label %merge361, !dbg !87

merge361:                                         ; preds = %else360, %then359
  %ifval364 = phi i64 [ %call363, %then359 ], [ 0, %else360 ], !dbg !87
  %i365 = load i64, ptr %i, align 8, !dbg !89, !tbaa !6
  %call366 = call i64 @make_arg_string(i64 %i365), !dbg !89
  %opts367 = load i64, ptr %opts, align 8, !dbg !89, !tbaa !6
  %s.ptr368 = inttoptr i64 %opts367 to ptr, !dbg !89
  %field369 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr368, i32 0, i32 8, !dbg !89
  store i64 %call366, ptr %field369, align 8, !dbg !89
  %i370 = load i64, ptr %i, align 8, !dbg !90, !tbaa !6
  %add371 = add i64 %i370, 1, !dbg !90
  store i64 %add371, ptr %i, align 8, !dbg !90, !tbaa !6
  br label %while.cond, !dbg !88

post.cont372:                                     ; No predecessors!
  br label %merge351, !dbg !88

then376:                                          ; preds = %merge351
  %i379 = load i64, ptr %i, align 8, !dbg !91, !tbaa !6
  %add380 = add i64 %i379, 1, !dbg !91
  store i64 %add380, ptr %i, align 8, !dbg !91, !tbaa !6
  %i381 = load i64, ptr %i, align 8, !dbg !91, !tbaa !6
  %argc382 = load i64, ptr %argc, align 8, !dbg !91, !tbaa !6
  %ge383 = icmp sge i64 %i381, %argc382, !dbg !91
  %ge.i64384 = zext i1 %ge383 to i64, !dbg !91
  %cond385 = trunc i64 %ge.i64384 to i1, !dbg !91
  br i1 %cond385, label %then386, label %else387, !dbg !91

else377:                                          ; preds = %merge351
  br label %merge378, !dbg !92

merge378:                                         ; preds = %else377, %post.cont399
  %ifval400 = phi i64 [ 0, %post.cont399 ], [ 0, %else377 ], !dbg !92
  %streq401 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !92
  %cond402 = trunc i64 %streq401 to i1, !dbg !92
  br i1 %cond402, label %then403, label %else404, !dbg !92

then386:                                          ; preds = %then376
  %call389 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !91
  %call390 = call i64 @__libc_exit(i64 1), !dbg !91
  br label %merge388, !dbg !91

else387:                                          ; preds = %then376
  br label %merge388, !dbg !91

merge388:                                         ; preds = %else387, %then386
  %ifval391 = phi i64 [ %call390, %then386 ], [ 0, %else387 ], !dbg !91
  %i392 = load i64, ptr %i, align 8, !dbg !93, !tbaa !6
  %call393 = call i64 @make_arg_string(i64 %i392), !dbg !93
  %opts394 = load i64, ptr %opts, align 8, !dbg !93, !tbaa !6
  %s.ptr395 = inttoptr i64 %opts394 to ptr, !dbg !93
  %field396 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr395, i32 0, i32 28, !dbg !93
  store i64 %call393, ptr %field396, align 8, !dbg !93
  %i397 = load i64, ptr %i, align 8, !dbg !94, !tbaa !6
  %add398 = add i64 %i397, 1, !dbg !94
  store i64 %add398, ptr %i, align 8, !dbg !94, !tbaa !6
  br label %while.cond, !dbg !92

post.cont399:                                     ; No predecessors!
  br label %merge378, !dbg !92

then403:                                          ; preds = %merge378
  %i406 = load i64, ptr %i, align 8, !dbg !95, !tbaa !6
  %add407 = add i64 %i406, 1, !dbg !95
  store i64 %add407, ptr %i, align 8, !dbg !95, !tbaa !6
  %i408 = load i64, ptr %i, align 8, !dbg !95, !tbaa !6
  %argc409 = load i64, ptr %argc, align 8, !dbg !95, !tbaa !6
  %ge410 = icmp sge i64 %i408, %argc409, !dbg !95
  %ge.i64411 = zext i1 %ge410 to i64, !dbg !95
  %cond412 = trunc i64 %ge.i64411 to i1, !dbg !95
  br i1 %cond412, label %then413, label %else414, !dbg !95

else404:                                          ; preds = %merge378
  br label %merge405, !dbg !96

merge405:                                         ; preds = %else404, %post.cont426
  %ifval427 = phi i64 [ 0, %post.cont426 ], [ 0, %else404 ], !dbg !96
  %streq428 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !96
  %cond429 = trunc i64 %streq428 to i1, !dbg !96
  br i1 %cond429, label %then430, label %else431, !dbg !96

then413:                                          ; preds = %then403
  %call416 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !95
  %call417 = call i64 @__libc_exit(i64 1), !dbg !95
  br label %merge415, !dbg !95

else414:                                          ; preds = %then403
  br label %merge415, !dbg !95

merge415:                                         ; preds = %else414, %then413
  %ifval418 = phi i64 [ %call417, %then413 ], [ 0, %else414 ], !dbg !95
  %i419 = load i64, ptr %i, align 8, !dbg !97, !tbaa !6
  %call420 = call i64 @make_arg_string(i64 %i419), !dbg !97
  %opts421 = load i64, ptr %opts, align 8, !dbg !97, !tbaa !6
  %s.ptr422 = inttoptr i64 %opts421 to ptr, !dbg !97
  %field423 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr422, i32 0, i32 31, !dbg !97
  store i64 %call420, ptr %field423, align 8, !dbg !97
  %i424 = load i64, ptr %i, align 8, !dbg !98, !tbaa !6
  %add425 = add i64 %i424, 1, !dbg !98
  store i64 %add425, ptr %i, align 8, !dbg !98, !tbaa !6
  br label %while.cond, !dbg !96

post.cont426:                                     ; No predecessors!
  br label %merge405, !dbg !96

then430:                                          ; preds = %merge405
  %i433 = load i64, ptr %i, align 8, !dbg !99, !tbaa !6
  %add434 = add i64 %i433, 1, !dbg !99
  store i64 %add434, ptr %i, align 8, !dbg !99, !tbaa !6
  %i435 = load i64, ptr %i, align 8, !dbg !99, !tbaa !6
  %argc436 = load i64, ptr %argc, align 8, !dbg !99, !tbaa !6
  %ge437 = icmp sge i64 %i435, %argc436, !dbg !99
  %ge.i64438 = zext i1 %ge437 to i64, !dbg !99
  %cond439 = trunc i64 %ge.i64438 to i1, !dbg !99
  br i1 %cond439, label %then440, label %else441, !dbg !99

else431:                                          ; preds = %merge405
  br label %merge432, !dbg !100

merge432:                                         ; preds = %else431, %post.cont460
  %ifval461 = phi i64 [ 0, %post.cont460 ], [ 0, %else431 ], !dbg !100
  %streq462 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !100
  %cond463 = trunc i64 %streq462 to i1, !dbg !100
  br i1 %cond463, label %then464, label %else465, !dbg !100

then440:                                          ; preds = %then430
  %call443 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !99
  %call444 = call i64 @__libc_exit(i64 1), !dbg !99
  br label %merge442, !dbg !99

else441:                                          ; preds = %then430
  br label %merge442, !dbg !99

merge442:                                         ; preds = %else441, %then440
  %ifval445 = phi i64 [ %call444, %then440 ], [ 0, %else441 ], !dbg !99
  %opts446 = load i64, ptr %opts, align 8, !dbg !99, !tbaa !6
  %s.ptr447 = inttoptr i64 %opts446 to ptr, !dbg !99
  %field448 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr447, i32 0, i32 29, !dbg !99
  %dep_meta_paths = load i64, ptr %field448, align 8, !dbg !99
  %i449 = load i64, ptr %i, align 8, !dbg !99, !tbaa !6
  %call450 = call i64 @make_arg_string(i64 %i449), !dbg !99
  %call451 = call i64 @List.push(i64 %dep_meta_paths, i64 %call450), !dbg !99
  %opts452 = load i64, ptr %opts, align 8, !dbg !99, !tbaa !6
  %s.ptr453 = inttoptr i64 %opts452 to ptr, !dbg !99
  %field454 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr453, i32 0, i32 30, !dbg !99
  %dep_meta_cstrs = load i64, ptr %field454, align 8, !dbg !99
  %i455 = load i64, ptr %i, align 8, !dbg !99, !tbaa !6
  %call456 = call i64 @__vela_get_arg_cstr(i64 %i455), !dbg !99
  %call457 = call i64 @List.push(i64 %dep_meta_cstrs, i64 %call456), !dbg !99
  %i458 = load i64, ptr %i, align 8, !dbg !101, !tbaa !6
  %add459 = add i64 %i458, 1, !dbg !101
  store i64 %add459, ptr %i, align 8, !dbg !101, !tbaa !6
  br label %while.cond, !dbg !100

post.cont460:                                     ; No predecessors!
  br label %merge432, !dbg !100

then464:                                          ; preds = %merge432
  %i467 = load i64, ptr %i, align 8, !dbg !102, !tbaa !6
  %add468 = add i64 %i467, 1, !dbg !102
  store i64 %add468, ptr %i, align 8, !dbg !102, !tbaa !6
  %i469 = load i64, ptr %i, align 8, !dbg !102, !tbaa !6
  %argc470 = load i64, ptr %argc, align 8, !dbg !102, !tbaa !6
  %ge471 = icmp sge i64 %i469, %argc470, !dbg !102
  %ge.i64472 = zext i1 %ge471 to i64, !dbg !102
  %cond473 = trunc i64 %ge.i64472 to i1, !dbg !102
  br i1 %cond473, label %then474, label %else475, !dbg !102

else465:                                          ; preds = %merge432
  br label %merge466, !dbg !103

merge466:                                         ; preds = %else465, %post.cont492
  %ifval493 = phi i64 [ 0, %post.cont492 ], [ 0, %else465 ], !dbg !103
  %streq494 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !103
  %cond495 = trunc i64 %streq494 to i1, !dbg !103
  br i1 %cond495, label %then496, label %else497, !dbg !103

then474:                                          ; preds = %then464
  %call477 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !102
  %call478 = call i64 @__libc_exit(i64 1), !dbg !102
  br label %merge476, !dbg !102

else475:                                          ; preds = %then464
  br label %merge476, !dbg !102

merge476:                                         ; preds = %else475, %then474
  %ifval479 = phi i64 [ %call478, %then474 ], [ 0, %else475 ], !dbg !102
  %i480 = load i64, ptr %i, align 8, !dbg !104, !tbaa !6
  %call481 = call i64 @make_arg_string(i64 %i480), !dbg !104
  %opts482 = load i64, ptr %opts, align 8, !dbg !104, !tbaa !6
  %s.ptr483 = inttoptr i64 %opts482 to ptr, !dbg !104
  %field484 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr483, i32 0, i32 21, !dbg !104
  store i64 %call481, ptr %field484, align 8, !dbg !104
  %i485 = load i64, ptr %i, align 8, !dbg !105, !tbaa !6
  %call486 = call i64 @__vela_get_arg_cstr(i64 %i485), !dbg !105
  %opts487 = load i64, ptr %opts, align 8, !dbg !105, !tbaa !6
  %s.ptr488 = inttoptr i64 %opts487 to ptr, !dbg !105
  %field489 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr488, i32 0, i32 22, !dbg !105
  store i64 %call486, ptr %field489, align 8, !dbg !105
  %i490 = load i64, ptr %i, align 8, !dbg !106, !tbaa !6
  %add491 = add i64 %i490, 1, !dbg !106
  store i64 %add491, ptr %i, align 8, !dbg !106, !tbaa !6
  br label %while.cond, !dbg !103

post.cont492:                                     ; No predecessors!
  br label %merge466, !dbg !103

then496:                                          ; preds = %merge466
  %i499 = load i64, ptr %i, align 8, !dbg !107, !tbaa !6
  %add500 = add i64 %i499, 1, !dbg !107
  store i64 %add500, ptr %i, align 8, !dbg !107, !tbaa !6
  %i501 = load i64, ptr %i, align 8, !dbg !107, !tbaa !6
  %argc502 = load i64, ptr %argc, align 8, !dbg !107, !tbaa !6
  %ge503 = icmp sge i64 %i501, %argc502, !dbg !107
  %ge.i64504 = zext i1 %ge503 to i64, !dbg !107
  %cond505 = trunc i64 %ge.i64504 to i1, !dbg !107
  br i1 %cond505, label %then506, label %else507, !dbg !107

else497:                                          ; preds = %merge466
  br label %merge498, !dbg !108

merge498:                                         ; preds = %else497, %post.cont535
  %ifval536 = phi i64 [ 0, %post.cont535 ], [ 0, %else497 ], !dbg !108
  %streq537 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !108
  %cond538 = trunc i64 %streq537 to i1, !dbg !108
  br i1 %cond538, label %then539, label %else540, !dbg !108

then506:                                          ; preds = %then496
  %call509 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !107
  %call510 = call i64 @__libc_exit(i64 1), !dbg !107
  br label %merge508, !dbg !107

else507:                                          ; preds = %then496
  br label %merge508, !dbg !107

merge508:                                         ; preds = %else507, %then506
  %ifval511 = phi i64 [ %call510, %then506 ], [ 0, %else507 ], !dbg !107
  %opts512 = load i64, ptr %opts, align 8, !dbg !107, !tbaa !6
  %s.ptr513 = inttoptr i64 %opts512 to ptr, !dbg !107
  %field514 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr513, i32 0, i32 23, !dbg !107
  %func_types_path = load i64, ptr %field514, align 8, !dbg !107
  %call515 = call i64 @len(i64 %func_types_path), !dbg !107
  %gt = icmp sgt i64 %call515, 0, !dbg !107
  %gt.i64 = zext i1 %gt to i64, !dbg !107
  %cond516 = trunc i64 %gt.i64 to i1, !dbg !107
  br i1 %cond516, label %then517, label %else518, !dbg !107

then517:                                          ; preds = %merge508
  %call520 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !107
  %call521 = call i64 @__libc_exit(i64 1), !dbg !107
  br label %merge519, !dbg !107

else518:                                          ; preds = %merge508
  br label %merge519, !dbg !107

merge519:                                         ; preds = %else518, %then517
  %ifval522 = phi i64 [ %call521, %then517 ], [ 0, %else518 ], !dbg !107
  %i523 = load i64, ptr %i, align 8, !dbg !109, !tbaa !6
  %call524 = call i64 @make_arg_string(i64 %i523), !dbg !109
  %opts525 = load i64, ptr %opts, align 8, !dbg !109, !tbaa !6
  %s.ptr526 = inttoptr i64 %opts525 to ptr, !dbg !109
  %field527 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr526, i32 0, i32 23, !dbg !109
  store i64 %call524, ptr %field527, align 8, !dbg !109
  %i528 = load i64, ptr %i, align 8, !dbg !110, !tbaa !6
  %call529 = call i64 @__vela_get_arg_cstr(i64 %i528), !dbg !110
  %opts530 = load i64, ptr %opts, align 8, !dbg !110, !tbaa !6
  %s.ptr531 = inttoptr i64 %opts530 to ptr, !dbg !110
  %field532 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr531, i32 0, i32 24, !dbg !110
  store i64 %call529, ptr %field532, align 8, !dbg !110
  %i533 = load i64, ptr %i, align 8, !dbg !111, !tbaa !6
  %add534 = add i64 %i533, 1, !dbg !111
  store i64 %add534, ptr %i, align 8, !dbg !111, !tbaa !6
  br label %while.cond, !dbg !108

post.cont535:                                     ; No predecessors!
  br label %merge498, !dbg !108

then539:                                          ; preds = %merge498
  %i542 = load i64, ptr %i, align 8, !dbg !112, !tbaa !6
  %add543 = add i64 %i542, 1, !dbg !112
  store i64 %add543, ptr %i, align 8, !dbg !112, !tbaa !6
  %i544 = load i64, ptr %i, align 8, !dbg !112, !tbaa !6
  %argc545 = load i64, ptr %argc, align 8, !dbg !112, !tbaa !6
  %ge546 = icmp sge i64 %i544, %argc545, !dbg !112
  %ge.i64547 = zext i1 %ge546 to i64, !dbg !112
  %cond548 = trunc i64 %ge.i64547 to i1, !dbg !112
  br i1 %cond548, label %then549, label %else550, !dbg !112

else540:                                          ; preds = %merge498
  br label %merge541, !dbg !113

merge541:                                         ; preds = %else540, %post.cont580
  %ifval581 = phi i64 [ 0, %post.cont580 ], [ 0, %else540 ], !dbg !113
  %streq582 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !113
  %cond583 = trunc i64 %streq582 to i1, !dbg !113
  br i1 %cond583, label %then584, label %else585, !dbg !113

then549:                                          ; preds = %then539
  %call552 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !112
  %call553 = call i64 @__libc_exit(i64 1), !dbg !112
  br label %merge551, !dbg !112

else550:                                          ; preds = %then539
  br label %merge551, !dbg !112

merge551:                                         ; preds = %else550, %then549
  %ifval554 = phi i64 [ %call553, %then549 ], [ 0, %else550 ], !dbg !112
  %opts555 = load i64, ptr %opts, align 8, !dbg !112, !tbaa !6
  %s.ptr556 = inttoptr i64 %opts555 to ptr, !dbg !112
  %field557 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr556, i32 0, i32 25, !dbg !112
  %enum_types_path = load i64, ptr %field557, align 8, !dbg !112
  %call558 = call i64 @len(i64 %enum_types_path), !dbg !112
  %gt559 = icmp sgt i64 %call558, 0, !dbg !112
  %gt.i64560 = zext i1 %gt559 to i64, !dbg !112
  %cond561 = trunc i64 %gt.i64560 to i1, !dbg !112
  br i1 %cond561, label %then562, label %else563, !dbg !112

then562:                                          ; preds = %merge551
  %call565 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !112
  %call566 = call i64 @__libc_exit(i64 1), !dbg !112
  br label %merge564, !dbg !112

else563:                                          ; preds = %merge551
  br label %merge564, !dbg !112

merge564:                                         ; preds = %else563, %then562
  %ifval567 = phi i64 [ %call566, %then562 ], [ 0, %else563 ], !dbg !112
  %i568 = load i64, ptr %i, align 8, !dbg !114, !tbaa !6
  %call569 = call i64 @make_arg_string(i64 %i568), !dbg !114
  %opts570 = load i64, ptr %opts, align 8, !dbg !114, !tbaa !6
  %s.ptr571 = inttoptr i64 %opts570 to ptr, !dbg !114
  %field572 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr571, i32 0, i32 25, !dbg !114
  store i64 %call569, ptr %field572, align 8, !dbg !114
  %i573 = load i64, ptr %i, align 8, !dbg !115, !tbaa !6
  %call574 = call i64 @__vela_get_arg_cstr(i64 %i573), !dbg !115
  %opts575 = load i64, ptr %opts, align 8, !dbg !115, !tbaa !6
  %s.ptr576 = inttoptr i64 %opts575 to ptr, !dbg !115
  %field577 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr576, i32 0, i32 26, !dbg !115
  store i64 %call574, ptr %field577, align 8, !dbg !115
  %i578 = load i64, ptr %i, align 8, !dbg !116, !tbaa !6
  %add579 = add i64 %i578, 1, !dbg !116
  store i64 %add579, ptr %i, align 8, !dbg !116, !tbaa !6
  br label %while.cond, !dbg !113

post.cont580:                                     ; No predecessors!
  br label %merge541, !dbg !113

then584:                                          ; preds = %merge541
  %opts587 = load i64, ptr %opts, align 8, !dbg !117, !tbaa !6
  %s.ptr588 = inttoptr i64 %opts587 to ptr, !dbg !117
  %field589 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr588, i32 0, i32 27, !dbg !117
  store i64 1, ptr %field589, align 8, !dbg !117
  %i590 = load i64, ptr %i, align 8, !dbg !118, !tbaa !6
  %add591 = add i64 %i590, 1, !dbg !118
  store i64 %add591, ptr %i, align 8, !dbg !118, !tbaa !6
  br label %while.cond, !dbg !119

else585:                                          ; preds = %merge541
  br label %merge586, !dbg !119

merge586:                                         ; preds = %else585, %post.cont592
  %ifval593 = phi i64 [ 0, %post.cont592 ], [ 0, %else585 ], !dbg !119
  %call594 = call i64 @starts_with(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !119
  %cond595 = trunc i64 %call594 to i1, !dbg !119
  br i1 %cond595, label %then596, label %else597, !dbg !119

post.cont592:                                     ; No predecessors!
  br label %merge586, !dbg !119

then596:                                          ; preds = %merge586
  %streq599 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !119
  %or.l600 = trunc i64 %streq599 to i1, !dbg !119
  br i1 %or.l600, label %or.merge602, label %or.rhs601, !dbg !119

else597:                                          ; preds = %merge586
  br label %merge598, !dbg !120

merge598:                                         ; preds = %else597, %merge613
  %ifval632 = phi i64 [ %call631, %merge613 ], [ 0, %else597 ], !dbg !120
  %opts633 = load i64, ptr %opts, align 8, !dbg !120, !tbaa !6
  %s.ptr634 = inttoptr i64 %opts633 to ptr, !dbg !120
  %field635 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr634, i32 0, i32 5, !dbg !120
  %link_inputs = load i64, ptr %field635, align 8, !dbg !120
  %call636 = call i64 @List.push(i64 %link_inputs, i64 %call37), !dbg !120
  %opts637 = load i64, ptr %opts, align 8, !dbg !120, !tbaa !6
  %s.ptr638 = inttoptr i64 %opts637 to ptr, !dbg !120
  %field639 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr638, i32 0, i32 0, !dbg !120
  %input_path = load i64, ptr %field639, align 8, !dbg !120
  %streq640 = call i64 @str_eq(i64 %input_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !120
  %cond641 = trunc i64 %streq640 to i1, !dbg !120
  br i1 %cond641, label %then642, label %else643, !dbg !120

or.rhs601:                                        ; preds = %then596
  %streq603 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !119
  br label %or.merge602, !dbg !119

or.merge602:                                      ; preds = %or.rhs601, %then596
  %or604 = phi i64 [ 1, %then596 ], [ %streq603, %or.rhs601 ], !dbg !119
  %or.l605 = trunc i64 %or604 to i1, !dbg !119
  br i1 %or.l605, label %or.merge607, label %or.rhs606, !dbg !119

or.rhs606:                                        ; preds = %or.merge602
  %streq608 = call i64 @str_eq(i64 %call37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !119
  br label %or.merge607, !dbg !119

or.merge607:                                      ; preds = %or.rhs606, %or.merge602
  %or609 = phi i64 [ 1, %or.merge602 ], [ %streq608, %or.rhs606 ], !dbg !119
  %cond610 = trunc i64 %or609 to i1, !dbg !119
  br i1 %cond610, label %then611, label %else612, !dbg !119

then611:                                          ; preds = %or.merge607
  %i614 = load i64, ptr %i, align 8, !dbg !119, !tbaa !6
  %add615 = add i64 %i614, 1, !dbg !119
  %argc616 = load i64, ptr %argc, align 8, !dbg !119, !tbaa !6
  %ge617 = icmp sge i64 %add615, %argc616, !dbg !119
  %ge.i64618 = zext i1 %ge617 to i64, !dbg !119
  %cond619 = trunc i64 %ge.i64618 to i1, !dbg !119
  br i1 %cond619, label %then620, label %else621, !dbg !119

else612:                                          ; preds = %or.merge607
  br label %merge613, !dbg !120

merge613:                                         ; preds = %else612, %post.cont628
  %ifval629 = phi i64 [ 0, %post.cont628 ], [ 0, %else612 ], !dbg !120
  %call630 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !120
  %call631 = call i64 @__libc_exit(i64 1), !dbg !120
  br label %merge598, !dbg !120

then620:                                          ; preds = %then611
  %call623 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !119
  %call624 = call i64 @__libc_exit(i64 1), !dbg !119
  br label %merge622, !dbg !119

else621:                                          ; preds = %then611
  br label %merge622, !dbg !119

merge622:                                         ; preds = %else621, %then620
  %ifval625 = phi i64 [ %call624, %then620 ], [ 0, %else621 ], !dbg !119
  %i626 = load i64, ptr %i, align 8, !dbg !121, !tbaa !6
  %add627 = add i64 %i626, 2, !dbg !121
  store i64 %add627, ptr %i, align 8, !dbg !121, !tbaa !6
  br label %while.cond, !dbg !120

post.cont628:                                     ; No predecessors!
  br label %merge613, !dbg !120

then642:                                          ; preds = %merge598
  %opts645 = load i64, ptr %opts, align 8, !dbg !122, !tbaa !6
  %s.ptr646 = inttoptr i64 %opts645 to ptr, !dbg !122
  %field647 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr646, i32 0, i32 0, !dbg !122
  store i64 %call37, ptr %field647, align 8, !dbg !122
  %i648 = load i64, ptr %i, align 8, !dbg !123, !tbaa !6
  %call649 = call i64 @__vela_get_arg_cstr(i64 %i648), !dbg !123
  %opts650 = load i64, ptr %opts, align 8, !dbg !123, !tbaa !6
  %s.ptr651 = inttoptr i64 %opts650 to ptr, !dbg !123
  %field652 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr651, i32 0, i32 1, !dbg !123
  store i64 %call649, ptr %field652, align 8, !dbg !123
  br label %merge644, !dbg !123

else643:                                          ; preds = %merge598
  br label %merge644, !dbg !123

merge644:                                         ; preds = %else643, %then642
  %ifval653 = phi i64 [ %call649, %then642 ], [ 0, %else643 ], !dbg !123
  %i654 = load i64, ptr %i, align 8, !dbg !124, !tbaa !6
  %add655 = add i64 %i654, 1, !dbg !124
  store i64 %add655, ptr %i, align 8, !dbg !124, !tbaa !6
  br label %while.cond, !dbg !124
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

declare i64 @str_eq(i64, i64)

declare i64 @List.push(i64, i64)

declare i64 @len(i64)

define internal i64 @is_valued_flag(i64 %0) !dbg !125 {
entry:
  %arg = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %arg, align 8, !dbg !23
  %arg1 = load i64, ptr %arg, align 8, !dbg !23, !tbaa !6
  %streq = call i64 @str_eq(i64 %arg1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !23
  %cond = trunc i64 %streq to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %entry
  ret i64 1, !dbg !126

else:                                             ; preds = %entry
  br label %merge, !dbg !126

merge:                                            ; preds = %else
  %arg2 = load i64, ptr %arg, align 8, !dbg !126, !tbaa !6
  %streq3 = call i64 @str_eq(i64 %arg2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !126
  %cond4 = trunc i64 %streq3 to i1, !dbg !126
  br i1 %cond4, label %then5, label %else6, !dbg !126

then5:                                            ; preds = %merge
  ret i64 1, !dbg !127

else6:                                            ; preds = %merge
  br label %merge7, !dbg !127

merge7:                                           ; preds = %else6
  %arg8 = load i64, ptr %arg, align 8, !dbg !127, !tbaa !6
  %streq9 = call i64 @str_eq(i64 %arg8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !127
  %cond10 = trunc i64 %streq9 to i1, !dbg !127
  br i1 %cond10, label %then11, label %else12, !dbg !127

then11:                                           ; preds = %merge7
  ret i64 1, !dbg !128

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !128

merge13:                                          ; preds = %else12
  %arg14 = load i64, ptr %arg, align 8, !dbg !128, !tbaa !6
  %streq15 = call i64 @str_eq(i64 %arg14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !128
  %cond16 = trunc i64 %streq15 to i1, !dbg !128
  br i1 %cond16, label %then17, label %else18, !dbg !128

then17:                                           ; preds = %merge13
  ret i64 1, !dbg !129

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !129

merge19:                                          ; preds = %else18
  %arg20 = load i64, ptr %arg, align 8, !dbg !129, !tbaa !6
  %streq21 = call i64 @str_eq(i64 %arg20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !129
  %cond22 = trunc i64 %streq21 to i1, !dbg !129
  br i1 %cond22, label %then23, label %else24, !dbg !129

then23:                                           ; preds = %merge19
  ret i64 1, !dbg !130

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !130

merge25:                                          ; preds = %else24
  %arg26 = load i64, ptr %arg, align 8, !dbg !130, !tbaa !6
  %streq27 = call i64 @str_eq(i64 %arg26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !130
  %cond28 = trunc i64 %streq27 to i1, !dbg !130
  br i1 %cond28, label %then29, label %else30, !dbg !130

then29:                                           ; preds = %merge25
  ret i64 1, !dbg !131

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !131

merge31:                                          ; preds = %else30
  %arg32 = load i64, ptr %arg, align 8, !dbg !131, !tbaa !6
  %streq33 = call i64 @str_eq(i64 %arg32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !131
  %cond34 = trunc i64 %streq33 to i1, !dbg !131
  br i1 %cond34, label %then35, label %else36, !dbg !131

then35:                                           ; preds = %merge31
  ret i64 1, !dbg !132

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !132

merge37:                                          ; preds = %else36
  %arg38 = load i64, ptr %arg, align 8, !dbg !132, !tbaa !6
  %streq39 = call i64 @str_eq(i64 %arg38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !132
  %cond40 = trunc i64 %streq39 to i1, !dbg !132
  br i1 %cond40, label %then41, label %else42, !dbg !132

then41:                                           ; preds = %merge37
  ret i64 1, !dbg !133

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !133

merge43:                                          ; preds = %else42
  %arg44 = load i64, ptr %arg, align 8, !dbg !133, !tbaa !6
  %streq45 = call i64 @str_eq(i64 %arg44, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !133
  %cond46 = trunc i64 %streq45 to i1, !dbg !133
  br i1 %cond46, label %then47, label %else48, !dbg !133

then47:                                           ; preds = %merge43
  ret i64 1, !dbg !134

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !134

merge49:                                          ; preds = %else48
  %arg50 = load i64, ptr %arg, align 8, !dbg !134, !tbaa !6
  %streq51 = call i64 @str_eq(i64 %arg50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !134
  %cond52 = trunc i64 %streq51 to i1, !dbg !134
  br i1 %cond52, label %then53, label %else54, !dbg !134

then53:                                           ; preds = %merge49
  ret i64 1, !dbg !135

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !135

merge55:                                          ; preds = %else54
  %arg56 = load i64, ptr %arg, align 8, !dbg !135, !tbaa !6
  %streq57 = call i64 @str_eq(i64 %arg56, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !135
  %cond58 = trunc i64 %streq57 to i1, !dbg !135
  br i1 %cond58, label %then59, label %else60, !dbg !135

then59:                                           ; preds = %merge55
  ret i64 1, !dbg !136

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !136

merge61:                                          ; preds = %else60
  %arg62 = load i64, ptr %arg, align 8, !dbg !136, !tbaa !6
  %streq63 = call i64 @str_eq(i64 %arg62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !136
  %cond64 = trunc i64 %streq63 to i1, !dbg !136
  br i1 %cond64, label %then65, label %else66, !dbg !136

then65:                                           ; preds = %merge61
  ret i64 1, !dbg !137

else66:                                           ; preds = %merge61
  br label %merge67, !dbg !137

merge67:                                          ; preds = %else66
  %arg68 = load i64, ptr %arg, align 8, !dbg !137, !tbaa !6
  %streq69 = call i64 @str_eq(i64 %arg68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !137
  %cond70 = trunc i64 %streq69 to i1, !dbg !137
  br i1 %cond70, label %then71, label %else72, !dbg !137

then71:                                           ; preds = %merge67
  ret i64 1, !dbg !138

else72:                                           ; preds = %merge67
  br label %merge73, !dbg !138

merge73:                                          ; preds = %else72
  %arg74 = load i64, ptr %arg, align 8, !dbg !138, !tbaa !6
  %streq75 = call i64 @str_eq(i64 %arg74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !138
  %cond76 = trunc i64 %streq75 to i1, !dbg !138
  br i1 %cond76, label %then77, label %else78, !dbg !138

then77:                                           ; preds = %merge73
  ret i64 1, !dbg !139

else78:                                           ; preds = %merge73
  br label %merge79, !dbg !139

merge79:                                          ; preds = %else78
  %arg80 = load i64, ptr %arg, align 8, !dbg !139, !tbaa !6
  %streq81 = call i64 @str_eq(i64 %arg80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !139
  %cond82 = trunc i64 %streq81 to i1, !dbg !139
  br i1 %cond82, label %then83, label %else84, !dbg !139

then83:                                           ; preds = %merge79
  ret i64 1, !dbg !140

else84:                                           ; preds = %merge79
  br label %merge85, !dbg !140

merge85:                                          ; preds = %else84
  %arg86 = load i64, ptr %arg, align 8, !dbg !140, !tbaa !6
  %streq87 = call i64 @str_eq(i64 %arg86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !140
  %cond88 = trunc i64 %streq87 to i1, !dbg !140
  br i1 %cond88, label %then89, label %else90, !dbg !140

then89:                                           ; preds = %merge85
  ret i64 1, !dbg !141

else90:                                           ; preds = %merge85
  br label %merge91, !dbg !141

merge91:                                          ; preds = %else90
  ret i64 0, !dbg !142
}

define internal i64 @compile_multi(i64 %0, i64 %1, i64 %2, i64 %3, i64 %4, i64 %5, i64 %6, i64 %7, i64 %8, i64 %9, i64 %10, i64 %11, i64 %12, i64 %13, i64 %14, i64 %15, i64 %16, i64 %17, i64 %18, i64 %19) !dbg !143 {
entry:
  %argc = alloca i64, align 8, !dbg !142
  store i64 %0, ptr %argc, align 8, !dbg !142
  %emit_dir = alloca i64, align 8, !dbg !142
  store i64 %1, ptr %emit_dir, align 8, !dbg !142
  %triple = alloca i64, align 8, !dbg !142
  store i64 %2, ptr %triple, align 8, !dbg !142
  %typed_abi = alloca i64, align 8, !dbg !142
  store i64 %3, ptr %typed_abi, align 8, !dbg !142
  %test_mode = alloca i64, align 8, !dbg !142
  store i64 %4, ptr %test_mode, align 8, !dbg !142
  %test_filter = alloca i64, align 8, !dbg !142
  store i64 %5, ptr %test_filter, align 8, !dbg !142
  %struct_types_path = alloca i64, align 8, !dbg !142
  store i64 %6, ptr %struct_types_path, align 8, !dbg !142
  %struct_types_cstr = alloca i64, align 8, !dbg !142
  store i64 %7, ptr %struct_types_cstr, align 8, !dbg !142
  %func_types_path = alloca i64, align 8, !dbg !142
  store i64 %8, ptr %func_types_path, align 8, !dbg !142
  %func_types_cstr = alloca i64, align 8, !dbg !142
  store i64 %9, ptr %func_types_cstr, align 8, !dbg !142
  %enum_types_path = alloca i64, align 8, !dbg !142
  store i64 %10, ptr %enum_types_path, align 8, !dbg !142
  %enum_types_cstr = alloca i64, align 8, !dbg !142
  store i64 %11, ptr %enum_types_cstr, align 8, !dbg !142
  %emit_meta_dir = alloca i64, align 8, !dbg !142
  store i64 %12, ptr %emit_meta_dir, align 8, !dbg !142
  %dep_meta_paths = alloca i64, align 8, !dbg !142
  store i64 %13, ptr %dep_meta_paths, align 8, !dbg !142
  %dep_meta_cstrs = alloca i64, align 8, !dbg !142
  store i64 %14, ptr %dep_meta_cstrs, align 8, !dbg !142
  %cache_dir = alloca i64, align 8, !dbg !142
  store i64 %15, ptr %cache_dir, align 8, !dbg !142
  %enable_hir = alloca i64, align 8, !dbg !142
  store i64 %16, ptr %enable_hir, align 8, !dbg !142
  %enable_mir = alloca i64, align 8, !dbg !142
  store i64 %17, ptr %enable_mir, align 8, !dbg !142
  %no_mir = alloca i64, align 8, !dbg !142
  store i64 %18, ptr %no_mir, align 8, !dbg !142
  %p050_nonfatal = alloca i64, align 8, !dbg !142
  store i64 %19, ptr %p050_nonfatal, align 8, !dbg !142
  %typed_abi1 = load i64, ptr %typed_abi, align 8, !dbg !142, !tbaa !6
  %cond = trunc i64 %typed_abi1 to i1, !dbg !142
  br i1 %cond, label %then, label %else, !dbg !142

then:                                             ; preds = %entry
  %call = call i64 @abi_set_typed(i64 1), !dbg !142
  br label %merge, !dbg !142

else:                                             ; preds = %entry
  br label %merge, !dbg !142

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !142
  %manifest_content = alloca i64, align 8, !dbg !176
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64), ptr %manifest_content, align 8, !dbg !176, !tbaa !6
    #dbg_declare(ptr %manifest_content, !145, !DIExpression(), !177)
  %struct_types_path2 = load i64, ptr %struct_types_path, align 8, !dbg !176, !tbaa !6
  %call3 = call i64 @len(i64 %struct_types_path2), !dbg !176
  %gt = icmp sgt i64 %call3, 0, !dbg !176
  %gt.i64 = zext i1 %gt to i64, !dbg !176
  %cond4 = trunc i64 %gt.i64 to i1, !dbg !176
  br i1 %cond4, label %then5, label %else6, !dbg !176

then5:                                            ; preds = %merge
  %struct_types_cstr8 = load i64, ptr %struct_types_cstr, align 8, !dbg !178, !tbaa !6
  %struct_types_path9 = load i64, ptr %struct_types_path, align 8, !dbg !178, !tbaa !6
  %call10 = call i64 @read_struct_types_file(i64 %struct_types_cstr8, i64 %struct_types_path9), !dbg !178
  store i64 %call10, ptr %manifest_content, align 8, !dbg !178, !tbaa !6
  br label %merge7, !dbg !178

else6:                                            ; preds = %merge
  br label %merge7, !dbg !178

merge7:                                           ; preds = %else6, %then5
  %ifval11 = phi i64 [ %call10, %then5 ], [ 0, %else6 ], !dbg !178
  %func_manifest_content = alloca i64, align 8, !dbg !179
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), ptr %func_manifest_content, align 8, !dbg !179, !tbaa !6
    #dbg_declare(ptr %func_manifest_content, !146, !DIExpression(), !180)
  %func_types_path12 = load i64, ptr %func_types_path, align 8, !dbg !179, !tbaa !6
  %call13 = call i64 @len(i64 %func_types_path12), !dbg !179
  %gt14 = icmp sgt i64 %call13, 0, !dbg !179
  %gt.i6415 = zext i1 %gt14 to i64, !dbg !179
  %cond16 = trunc i64 %gt.i6415 to i1, !dbg !179
  br i1 %cond16, label %then17, label %else18, !dbg !179

then17:                                           ; preds = %merge7
  %func_types_cstr20 = load i64, ptr %func_types_cstr, align 8, !dbg !181, !tbaa !6
  %func_types_path21 = load i64, ptr %func_types_path, align 8, !dbg !181, !tbaa !6
  %call22 = call i64 @read_func_types_file(i64 %func_types_cstr20, i64 %func_types_path21), !dbg !181
  store i64 %call22, ptr %func_manifest_content, align 8, !dbg !181, !tbaa !6
  br label %merge19, !dbg !181

else18:                                           ; preds = %merge7
  br label %merge19, !dbg !181

merge19:                                          ; preds = %else18, %then17
  %ifval23 = phi i64 [ %call22, %then17 ], [ 0, %else18 ], !dbg !181
  %enum_manifest_content = alloca i64, align 8, !dbg !182
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), ptr %enum_manifest_content, align 8, !dbg !182, !tbaa !6
    #dbg_declare(ptr %enum_manifest_content, !147, !DIExpression(), !183)
  %enum_types_path24 = load i64, ptr %enum_types_path, align 8, !dbg !182, !tbaa !6
  %call25 = call i64 @len(i64 %enum_types_path24), !dbg !182
  %gt26 = icmp sgt i64 %call25, 0, !dbg !182
  %gt.i6427 = zext i1 %gt26 to i64, !dbg !182
  %cond28 = trunc i64 %gt.i6427 to i1, !dbg !182
  br i1 %cond28, label %then29, label %else30, !dbg !182

then29:                                           ; preds = %merge19
  %enum_types_cstr32 = load i64, ptr %enum_types_cstr, align 8, !dbg !184, !tbaa !6
  %enum_types_path33 = load i64, ptr %enum_types_path, align 8, !dbg !184, !tbaa !6
  %call34 = call i64 @read_enum_types_file(i64 %enum_types_cstr32, i64 %enum_types_path33), !dbg !184
  store i64 %call34, ptr %enum_manifest_content, align 8, !dbg !184, !tbaa !6
  br label %merge31, !dbg !184

else30:                                           ; preds = %merge19
  br label %merge31, !dbg !184

merge31:                                          ; preds = %else30, %then29
  %ifval35 = phi i64 [ %call34, %then29 ], [ 0, %else30 ], !dbg !184
  %dep_meta_count = alloca i64, align 8, !dbg !185
  %dep_meta_paths36 = load i64, ptr %dep_meta_paths, align 8, !dbg !185, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %dep_meta_paths36), !dbg !185
  store i64 %tlen, ptr %dep_meta_count, align 8, !dbg !185, !tbaa !6
    #dbg_declare(ptr %dep_meta_count, !148, !DIExpression(), !186)
  %dep_meta_contents = alloca i64, align 8, !dbg !187
  %call37 = call i64 @List.new(), !dbg !187
  store i64 %call37, ptr %dep_meta_contents, align 8, !dbg !187, !tbaa !6
    #dbg_declare(ptr %dep_meta_contents, !149, !DIExpression(), !188)
  %dmi = alloca i64, align 8, !dbg !189
  store i64 0, ptr %dmi, align 8, !dbg !189, !tbaa !6
    #dbg_declare(ptr %dmi, !150, !DIExpression(), !190)
  br label %while.cond, !dbg !191

while.cond:                                       ; preds = %while.body, %merge31
  %dmi38 = load i64, ptr %dmi, align 8, !dbg !191, !tbaa !6
  %dep_meta_count39 = load i64, ptr %dep_meta_count, align 8, !dbg !191, !tbaa !6
  %lt = icmp slt i64 %dmi38, %dep_meta_count39, !dbg !191
  %lt.i64 = zext i1 %lt to i64, !dbg !191
  %cond40 = trunc i64 %lt.i64 to i1, !dbg !191
  br i1 %cond40, label %while.body, label %while.end, !dbg !191

while.body:                                       ; preds = %while.cond
  %dep_meta_paths41 = load i64, ptr %dep_meta_paths, align 8, !dbg !192, !tbaa !6
  %dmi42 = load i64, ptr %dmi, align 8, !dbg !192, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %dep_meta_paths41, i64 %dmi42), !dbg !192
  %dm_path = alloca i64, align 8, !dbg !192
  store i64 %tget, ptr %dm_path, align 8, !dbg !192
    #dbg_declare(ptr %dm_path, !151, !DIExpression(), !193)
  %dep_meta_cstrs43 = load i64, ptr %dep_meta_cstrs, align 8, !dbg !194, !tbaa !6
  %dmi44 = load i64, ptr %dmi, align 8, !dbg !194, !tbaa !6
  %tget45 = call i64 @__typed_list_get_8(i64 %dep_meta_cstrs43, i64 %dmi44), !dbg !194
  %dm_cstr = alloca i64, align 8, !dbg !194
  store i64 %tget45, ptr %dm_cstr, align 8, !dbg !194
    #dbg_declare(ptr %dm_cstr, !152, !DIExpression(), !195)
  %call46 = call i64 @read_dep_meta_file(i64 %tget45, i64 %tget), !dbg !196
  %dm_content = alloca i64, align 8, !dbg !196
  store i64 %call46, ptr %dm_content, align 8, !dbg !196
    #dbg_declare(ptr %dm_content, !153, !DIExpression(), !197)
  %dep_meta_contents47 = load i64, ptr %dep_meta_contents, align 8, !dbg !196, !tbaa !6
  %call48 = call i64 @List.push(i64 %dep_meta_contents47, i64 %call46), !dbg !196
  %dmi49 = load i64, ptr %dmi, align 8, !dbg !198, !tbaa !6
  %add = add i64 %dmi49, 1, !dbg !198
  store i64 %add, ptr %dmi, align 8, !dbg !198, !tbaa !6
  br label %while.cond, !dbg !198

while.end:                                        ; preds = %while.cond
  %file_count = alloca i64, align 8, !dbg !199
  store i64 0, ptr %file_count, align 8, !dbg !199, !tbaa !6
    #dbg_declare(ptr %file_count, !154, !DIExpression(), !200)
  %error_count = alloca i64, align 8, !dbg !201
  store i64 0, ptr %error_count, align 8, !dbg !201, !tbaa !6
    #dbg_declare(ptr %error_count, !155, !DIExpression(), !202)
  %cache = alloca i64, align 8, !dbg !203
  %cache_dir50 = load i64, ptr %cache_dir, align 8, !dbg !203, !tbaa !6
  %triple51 = load i64, ptr %triple, align 8, !dbg !203, !tbaa !6
  %typed_abi52 = load i64, ptr %typed_abi, align 8, !dbg !203, !tbaa !6
  %test_mode53 = load i64, ptr %test_mode, align 8, !dbg !203, !tbaa !6
  %test_filter54 = load i64, ptr %test_filter, align 8, !dbg !203, !tbaa !6
  %enable_hir55 = load i64, ptr %enable_hir, align 8, !dbg !203, !tbaa !6
  %enable_mir56 = load i64, ptr %enable_mir, align 8, !dbg !203, !tbaa !6
  %no_mir57 = load i64, ptr %no_mir, align 8, !dbg !203, !tbaa !6
  %p050_nonfatal58 = load i64, ptr %p050_nonfatal, align 8, !dbg !203, !tbaa !6
  %manifest_content59 = load i64, ptr %manifest_content, align 8, !dbg !203, !tbaa !6
  %func_manifest_content60 = load i64, ptr %func_manifest_content, align 8, !dbg !203, !tbaa !6
  %enum_manifest_content61 = load i64, ptr %enum_manifest_content, align 8, !dbg !203, !tbaa !6
  %call62 = call i64 @cache_driver_init(i64 %cache_dir50, i64 %triple51, i64 %typed_abi52, i64 %test_mode53, i64 %test_filter54, i64 %enable_hir55, i64 %enable_mir56, i64 %no_mir57, i64 %p050_nonfatal58, i64 %manifest_content59, i64 %func_manifest_content60, i64 %enum_manifest_content61), !dbg !203
  store i64 %call62, ptr %cache, align 8, !dbg !203, !tbaa !6
    #dbg_declare(ptr %cache, !156, !DIExpression(), !204)
  %i = alloca i64, align 8, !dbg !205
  store i64 1, ptr %i, align 8, !dbg !205, !tbaa !6
    #dbg_declare(ptr %i, !157, !DIExpression(), !206)
  br label %while.cond63, !dbg !207

while.cond63:                                     ; preds = %merge292, %then152, %then131, %then83, %then75, %while.end
  %i66 = load i64, ptr %i, align 8, !dbg !207, !tbaa !6
  %argc67 = load i64, ptr %argc, align 8, !dbg !207, !tbaa !6
  %lt68 = icmp slt i64 %i66, %argc67, !dbg !207
  %lt.i6469 = zext i1 %lt68 to i64, !dbg !207
  %cond70 = trunc i64 %lt.i6469 to i1, !dbg !207
  br i1 %cond70, label %while.body64, label %while.end65, !dbg !207

while.body64:                                     ; preds = %while.cond63
  %i71 = load i64, ptr %i, align 8, !dbg !208, !tbaa !6
  %call72 = call i64 @make_arg_string(i64 %i71), !dbg !208
  %arg = alloca i64, align 8, !dbg !208
  store i64 %call72, ptr %arg, align 8, !dbg !208
    #dbg_declare(ptr %arg, !158, !DIExpression(), !209)
  %call73 = call i64 @is_valued_flag(i64 %call72), !dbg !208
  %cond74 = trunc i64 %call73 to i1, !dbg !208
  br i1 %cond74, label %then75, label %else76, !dbg !208

while.end65:                                      ; preds = %while.cond63
  %file_count330 = load i64, ptr %file_count, align 8, !dbg !210, !tbaa !6
  %eq331 = icmp eq i64 %file_count330, 0, !dbg !210
  %eq.i64332 = zext i1 %eq331 to i64, !dbg !210
  %cond333 = trunc i64 %eq.i64332 to i1, !dbg !210
  br i1 %cond333, label %then334, label %else335, !dbg !210

then75:                                           ; preds = %while.body64
  %i78 = load i64, ptr %i, align 8, !dbg !211, !tbaa !6
  %add79 = add i64 %i78, 2, !dbg !211
  store i64 %add79, ptr %i, align 8, !dbg !211, !tbaa !6
  br label %while.cond63, !dbg !212

else76:                                           ; preds = %while.body64
  br label %merge77, !dbg !212

merge77:                                          ; preds = %else76, %post.cont
  %ifval80 = phi i64 [ 0, %post.cont ], [ 0, %else76 ], !dbg !212
  %call81 = call i64 @starts_with(i64 %call72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !212
  %cond82 = trunc i64 %call81 to i1, !dbg !212
  br i1 %cond82, label %then83, label %else84, !dbg !212

post.cont:                                        ; No predecessors!
  br label %merge77, !dbg !212

then83:                                           ; preds = %merge77
  %i86 = load i64, ptr %i, align 8, !dbg !213, !tbaa !6
  %add87 = add i64 %i86, 1, !dbg !213
  store i64 %add87, ptr %i, align 8, !dbg !213, !tbaa !6
  br label %while.cond63, !dbg !214

else84:                                           ; preds = %merge77
  br label %merge85, !dbg !214

merge85:                                          ; preds = %else84, %post.cont88
  %ifval89 = phi i64 [ 0, %post.cont88 ], [ 0, %else84 ], !dbg !214
  %fpath = alloca i64, align 8, !dbg !215
  store i64 %call72, ptr %fpath, align 8, !dbg !215
    #dbg_declare(ptr %fpath, !159, !DIExpression(), !216)
  %i90 = load i64, ptr %i, align 8, !dbg !217, !tbaa !6
  %call91 = call i64 @__vela_get_arg_cstr(i64 %i90), !dbg !217
  %fcstr = alloca i64, align 8, !dbg !217
  store i64 %call91, ptr %fcstr, align 8, !dbg !217
    #dbg_declare(ptr %fcstr, !160, !DIExpression(), !218)
  %file_count92 = load i64, ptr %file_count, align 8, !dbg !219, !tbaa !6
  %add93 = add i64 %file_count92, 1, !dbg !219
  store i64 %add93, ptr %file_count, align 8, !dbg !219, !tbaa !6
  %call94 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !219
  %file_count95 = load i64, ptr %file_count, align 8, !dbg !219, !tbaa !6
  %call96 = call i64 @__vela_i64_to_string(i64 %file_count95), !dbg !219
  %call97 = call i64 @eprint(i64 %call96), !dbg !219
  %call98 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !219
  %call99 = call i64 @eprintln(i64 %call72), !dbg !219
  %call100 = call i64 @read_file(i64 %call91, i64 %call72), !dbg !220
  %fsource = alloca i64, align 8, !dbg !220
  store i64 %call100, ptr %fsource, align 8, !dbg !220
    #dbg_declare(ptr %fsource, !161, !DIExpression(), !221)
  %emit_dir101 = load i64, ptr %emit_dir, align 8, !dbg !222, !tbaa !6
  %call102 = call i64 @make_output_path(i64 %emit_dir101, i64 %call72), !dbg !222
  %fout = alloca i64, align 8, !dbg !222
  store i64 %call102, ptr %fout, align 8, !dbg !222
    #dbg_declare(ptr %fout, !162, !DIExpression(), !223)
  %fmeta_path = alloca i64, align 8, !dbg !224
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64), ptr %fmeta_path, align 8, !dbg !224, !tbaa !6
    #dbg_declare(ptr %fmeta_path, !163, !DIExpression(), !225)
  %emit_meta_dir103 = load i64, ptr %emit_meta_dir, align 8, !dbg !224, !tbaa !6
  %call104 = call i64 @len(i64 %emit_meta_dir103), !dbg !224
  %gt105 = icmp sgt i64 %call104, 0, !dbg !224
  %gt.i64106 = zext i1 %gt105 to i64, !dbg !224
  %cond107 = trunc i64 %gt.i64106 to i1, !dbg !224
  br i1 %cond107, label %then108, label %else109, !dbg !224

post.cont88:                                      ; No predecessors!
  br label %merge85, !dbg !214

then108:                                          ; preds = %merge85
  %emit_meta_dir111 = load i64, ptr %emit_meta_dir, align 8, !dbg !226, !tbaa !6
  %call112 = call i64 @make_meta_path(i64 %emit_meta_dir111, i64 %call72), !dbg !226
  store i64 %call112, ptr %fmeta_path, align 8, !dbg !226, !tbaa !6
  br label %merge110, !dbg !226

else109:                                          ; preds = %merge85
  br label %merge110, !dbg !226

merge110:                                         ; preds = %else109, %then108
  %ifval113 = phi i64 [ %call112, %then108 ], [ 0, %else109 ], !dbg !226
  %cache114 = load i64, ptr %cache, align 8, !dbg !226, !tbaa !6
  %ref = load ptr, ptr %cache, align 8, !dbg !226, !tbaa !227
  %call115 = call i64 @cache_driver_enabled(ptr %ref), !dbg !226
  %cond116 = trunc i64 %call115 to i1, !dbg !226
  br i1 %cond116, label %then117, label %else118, !dbg !226

then117:                                          ; preds = %merge110
  %cache120 = load i64, ptr %cache, align 8, !dbg !229, !tbaa !6
  %ref121 = load ptr, ptr %cache, align 8, !dbg !229, !tbaa !227
  %dep_meta_paths122 = load i64, ptr %dep_meta_paths, align 8, !dbg !229, !tbaa !6
  %dep_meta_contents123 = load i64, ptr %dep_meta_contents, align 8, !dbg !229, !tbaa !6
  %ref124 = load ptr, ptr %dep_meta_contents, align 8, !dbg !229, !tbaa !227
  %call125 = call i64 @cache_driver_compose_key(ptr %ref121, i64 %call72, i64 %call100, i64 %dep_meta_paths122, ptr %ref124), !dbg !229
  %ckey = alloca i64, align 8, !dbg !229
  store i64 %call125, ptr %ckey, align 8, !dbg !229
    #dbg_declare(ptr %ckey, !164, !DIExpression(), !230)
  %cache126 = load i64, ptr %cache, align 8, !dbg !229, !tbaa !6
  %ref127 = load ptr, ptr %cache, align 8, !dbg !229, !tbaa !227
  %fmeta_path128 = load i64, ptr %fmeta_path, align 8, !dbg !229, !tbaa !6
  %call129 = call i64 @cache_driver_try_hit(ptr %ref127, i64 %call125, i64 %call102, i64 %fmeta_path128), !dbg !229
  %cond130 = trunc i64 %call129 to i1, !dbg !229
  br i1 %cond130, label %then131, label %else132, !dbg !229

else118:                                          ; preds = %merge110
  br label %merge119, !dbg !231

merge119:                                         ; preds = %else118, %merge133
  %ifval140 = phi i64 [ %ifval139, %merge133 ], [ 0, %else118 ], !dbg !231
  %fparser = alloca i64, align 8, !dbg !232
  %call141 = call i64 @Parser.new(i64 %call100, i64 %call72), !dbg !232
  store i64 %call141, ptr %fparser, align 8, !dbg !232, !tbaa !6
    #dbg_declare(ptr %fparser, !165, !DIExpression(), !233)
  %fdecls = alloca i64, align 8, !dbg !234
  %call142 = call i64 @List.new(), !dbg !234
  store i64 %call142, ptr %fdecls, align 8, !dbg !234, !tbaa !6
    #dbg_declare(ptr %fdecls, !166, !DIExpression(), !235)
  %fparser143 = load i64, ptr %fparser, align 8, !dbg !234, !tbaa !6
  %fdecls144 = load i64, ptr %fdecls, align 8, !dbg !234, !tbaa !6
  %ref145 = load ptr, ptr %fdecls, align 8, !dbg !234, !tbaa !227
  %call146 = call i64 @Parser.parse_file(i64 %fparser143, i64 %call72, ptr %ref145), !dbg !234
  %fparser147 = load i64, ptr %fparser, align 8, !dbg !234, !tbaa !6
  %call148 = call i64 @Parser.error_count(i64 %fparser147), !dbg !234
  %gt149 = icmp sgt i64 %call148, 0, !dbg !234
  %gt.i64150 = zext i1 %gt149 to i64, !dbg !234
  %cond151 = trunc i64 %gt.i64150 to i1, !dbg !234
  br i1 %cond151, label %then152, label %else153, !dbg !234

then131:                                          ; preds = %then117
  %call134 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !229
  %call135 = call i64 @eprintln(i64 %call72), !dbg !229
  %i136 = load i64, ptr %i, align 8, !dbg !236, !tbaa !6
  %add137 = add i64 %i136, 1, !dbg !236
  store i64 %add137, ptr %i, align 8, !dbg !236, !tbaa !6
  br label %while.cond63, !dbg !231

else132:                                          ; preds = %then117
  br label %merge133, !dbg !231

merge133:                                         ; preds = %else132, %post.cont138
  %ifval139 = phi i64 [ 0, %post.cont138 ], [ 0, %else132 ], !dbg !231
  br label %merge119, !dbg !231

post.cont138:                                     ; No predecessors!
  br label %merge133, !dbg !231

then152:                                          ; preds = %merge119
  %call155 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !234
  %call156 = call i64 @eprintln(i64 %call72), !dbg !234
  %error_count157 = load i64, ptr %error_count, align 8, !dbg !237, !tbaa !6
  %add158 = add i64 %error_count157, 1, !dbg !237
  store i64 %add158, ptr %error_count, align 8, !dbg !237, !tbaa !6
  %i159 = load i64, ptr %i, align 8, !dbg !238, !tbaa !6
  %add160 = add i64 %i159, 1, !dbg !238
  store i64 %add160, ptr %i, align 8, !dbg !238, !tbaa !6
  br label %while.cond63, !dbg !239

else153:                                          ; preds = %merge119
  br label %merge154, !dbg !239

merge154:                                         ; preds = %else153, %post.cont161
  %ifval162 = phi i64 [ 0, %post.cont161 ], [ 0, %else153 ], !dbg !239
  %call163 = call i64 @reset_isolated_registry(), !dbg !239
  %call164 = call i64 @reset_capabilities_registry(), !dbg !239
  %fctx = alloca i64, align 8, !dbg !240
  %triple165 = load i64, ptr %triple, align 8, !dbg !240, !tbaa !6
  %call166 = call i64 @CodegenCtx.new(i64 %call72, i64 %triple165), !dbg !240
  store i64 %call166, ptr %fctx, align 8, !dbg !240, !tbaa !6
    #dbg_declare(ptr %fctx, !167, !DIExpression(), !241)
  %test_mode167 = load i64, ptr %test_mode, align 8, !dbg !240, !tbaa !6
  %cond168 = trunc i64 %test_mode167 to i1, !dbg !240
  br i1 %cond168, label %then169, label %else170, !dbg !240

post.cont161:                                     ; No predecessors!
  br label %merge154, !dbg !239

then169:                                          ; preds = %merge154
  %fctx172 = load i64, ptr %fctx, align 8, !dbg !242, !tbaa !6
  %s.ptr = inttoptr i64 %fctx172 to ptr, !dbg !242
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 70, !dbg !242
  store i64 1, ptr %field, align 8, !dbg !242
  %test_filter173 = load i64, ptr %test_filter, align 8, !dbg !243, !tbaa !6
  %fctx174 = load i64, ptr %fctx, align 8, !dbg !243, !tbaa !6
  %s.ptr175 = inttoptr i64 %fctx174 to ptr, !dbg !243
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 71, !dbg !243
  store i64 %test_filter173, ptr %field176, align 8, !dbg !243
  br label %merge171, !dbg !243

else170:                                          ; preds = %merge154
  br label %merge171, !dbg !243

merge171:                                         ; preds = %else170, %then169
  %ifval177 = phi i64 [ %test_filter173, %then169 ], [ 0, %else170 ], !dbg !243
  %fctx178 = load i64, ptr %fctx, align 8, !dbg !243, !tbaa !6
  %ref179 = load ptr, ptr %fctx, align 8, !dbg !243, !tbaa !227
  %call180 = call i64 @register_all_enum_types(ptr %ref179), !dbg !243
  %manifest_content181 = load i64, ptr %manifest_content, align 8, !dbg !243, !tbaa !6
  %call182 = call i64 @len(i64 %manifest_content181), !dbg !243
  %gt183 = icmp sgt i64 %call182, 0, !dbg !243
  %gt.i64184 = zext i1 %gt183 to i64, !dbg !243
  %cond185 = trunc i64 %gt.i64184 to i1, !dbg !243
  br i1 %cond185, label %then186, label %else187, !dbg !243

then186:                                          ; preds = %merge171
  %fctx189 = load i64, ptr %fctx, align 8, !dbg !243, !tbaa !6
  %ref190 = load ptr, ptr %fctx, align 8, !dbg !243, !tbaa !227
  %manifest_content191 = load i64, ptr %manifest_content, align 8, !dbg !243, !tbaa !6
  %call192 = call i64 @load_struct_types_manifest(ptr %ref190, i64 %manifest_content191), !dbg !243
  br label %merge188, !dbg !243

else187:                                          ; preds = %merge171
  br label %merge188, !dbg !243

merge188:                                         ; preds = %else187, %then186
  %ifval193 = phi i64 [ %call192, %then186 ], [ 0, %else187 ], !dbg !243
  %func_manifest_content194 = load i64, ptr %func_manifest_content, align 8, !dbg !243, !tbaa !6
  %call195 = call i64 @len(i64 %func_manifest_content194), !dbg !243
  %gt196 = icmp sgt i64 %call195, 0, !dbg !243
  %gt.i64197 = zext i1 %gt196 to i64, !dbg !243
  %cond198 = trunc i64 %gt.i64197 to i1, !dbg !243
  br i1 %cond198, label %then199, label %else200, !dbg !243

then199:                                          ; preds = %merge188
  %fctx202 = load i64, ptr %fctx, align 8, !dbg !243, !tbaa !6
  %ref203 = load ptr, ptr %fctx, align 8, !dbg !243, !tbaa !227
  %func_manifest_content204 = load i64, ptr %func_manifest_content, align 8, !dbg !243, !tbaa !6
  %call205 = call i64 @load_func_types_manifest(ptr %ref203, i64 %func_manifest_content204), !dbg !243
  br label %merge201, !dbg !243

else200:                                          ; preds = %merge188
  br label %merge201, !dbg !243

merge201:                                         ; preds = %else200, %then199
  %ifval206 = phi i64 [ %call205, %then199 ], [ 0, %else200 ], !dbg !243
  %enum_manifest_content207 = load i64, ptr %enum_manifest_content, align 8, !dbg !243, !tbaa !6
  %call208 = call i64 @len(i64 %enum_manifest_content207), !dbg !243
  %gt209 = icmp sgt i64 %call208, 0, !dbg !243
  %gt.i64210 = zext i1 %gt209 to i64, !dbg !243
  %cond211 = trunc i64 %gt.i64210 to i1, !dbg !243
  br i1 %cond211, label %then212, label %else213, !dbg !243

then212:                                          ; preds = %merge201
  %fctx215 = load i64, ptr %fctx, align 8, !dbg !243, !tbaa !6
  %ref216 = load ptr, ptr %fctx, align 8, !dbg !243, !tbaa !227
  %enum_manifest_content217 = load i64, ptr %enum_manifest_content, align 8, !dbg !243, !tbaa !6
  %call218 = call i64 @load_enum_types_manifest(ptr %ref216, i64 %enum_manifest_content217), !dbg !243
  br label %merge214, !dbg !243

else213:                                          ; preds = %merge201
  br label %merge214, !dbg !243

merge214:                                         ; preds = %else213, %then212
  %ifval219 = phi i64 [ %call218, %then212 ], [ 0, %else213 ], !dbg !243
  %dmi2 = alloca i64, align 8, !dbg !244
  store i64 0, ptr %dmi2, align 8, !dbg !244, !tbaa !6
    #dbg_declare(ptr %dmi2, !168, !DIExpression(), !245)
  br label %while.cond220, !dbg !246

while.cond220:                                    ; preds = %merge236, %merge214
  %dmi2223 = load i64, ptr %dmi2, align 8, !dbg !246, !tbaa !6
  %dep_meta_count224 = load i64, ptr %dep_meta_count, align 8, !dbg !246, !tbaa !6
  %lt225 = icmp slt i64 %dmi2223, %dep_meta_count224, !dbg !246
  %lt.i64226 = zext i1 %lt225 to i64, !dbg !246
  %cond227 = trunc i64 %lt.i64226 to i1, !dbg !246
  br i1 %cond227, label %while.body221, label %while.end222, !dbg !246

while.body221:                                    ; preds = %while.cond220
  %dep_meta_contents228 = load i64, ptr %dep_meta_contents, align 8, !dbg !247, !tbaa !6
  %dmi2229 = load i64, ptr %dmi2, align 8, !dbg !247, !tbaa !6
  %idx = call i64 @List.__index(i64 %dep_meta_contents228, i64 %dmi2229), !dbg !247
  %dmc = alloca i64, align 8, !dbg !247
  store i64 %idx, ptr %dmc, align 8, !dbg !247
    #dbg_declare(ptr %dmc, !169, !DIExpression(), !248)
  %call230 = call i64 @strlen(i64 %idx), !dbg !247
  %gt231 = icmp sgt i64 %call230, 0, !dbg !247
  %gt.i64232 = zext i1 %gt231 to i64, !dbg !247
  %cond233 = trunc i64 %gt.i64232 to i1, !dbg !247
  br i1 %cond233, label %then234, label %else235, !dbg !247

while.end222:                                     ; preds = %while.cond220
  %fdecls243 = load i64, ptr %fdecls, align 8, !dbg !249, !tbaa !6
  %ref244 = load ptr, ptr %fdecls, align 8, !dbg !249, !tbaa !227
  %call245 = call i64 @run_async_synth(ptr %ref244), !dbg !249
  %fctx246 = load i64, ptr %fctx, align 8, !dbg !249, !tbaa !6
  %ref247 = load ptr, ptr %fctx, align 8, !dbg !249, !tbaa !227
  %fdecls248 = load i64, ptr %fdecls, align 8, !dbg !249, !tbaa !6
  %ref249 = load ptr, ptr %fdecls, align 8, !dbg !249, !tbaa !227
  %call250 = call i64 @codegen_decls(ptr %ref247, ptr %ref249), !dbg !249
  %fctx251 = load i64, ptr %fctx, align 8, !dbg !249, !tbaa !6
  %s.ptr252 = inttoptr i64 %fctx251 to ptr, !dbg !249
  %field253 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr252, i32 0, i32 45, !dbg !249
  %errors = load i64, ptr %field253, align 8, !dbg !249
  %gt254 = icmp sgt i64 %errors, 0, !dbg !249
  %gt.i64255 = zext i1 %gt254 to i64, !dbg !249
  %cond256 = trunc i64 %gt.i64255 to i1, !dbg !249
  br i1 %cond256, label %then257, label %else258, !dbg !249

then234:                                          ; preds = %while.body221
  %fctx237 = load i64, ptr %fctx, align 8, !dbg !247, !tbaa !6
  %ref238 = load ptr, ptr %fctx, align 8, !dbg !247, !tbaa !227
  %call239 = call i64 @load_vlmeta(ptr %ref238, i64 %idx), !dbg !247
  br label %merge236, !dbg !247

else235:                                          ; preds = %while.body221
  br label %merge236, !dbg !247

merge236:                                         ; preds = %else235, %then234
  %ifval240 = phi i64 [ %call239, %then234 ], [ 0, %else235 ], !dbg !247
  %dmi2241 = load i64, ptr %dmi2, align 8, !dbg !249, !tbaa !6
  %add242 = add i64 %dmi2241, 1, !dbg !249
  store i64 %add242, ptr %dmi2, align 8, !dbg !249, !tbaa !6
  br label %while.cond220, !dbg !249

then257:                                          ; preds = %while.end222
  %error_count260 = load i64, ptr %error_count, align 8, !dbg !250, !tbaa !6
  %add261 = add i64 %error_count260, 1, !dbg !250
  store i64 %add261, ptr %error_count, align 8, !dbg !250, !tbaa !6
  br label %merge259, !dbg !250

else258:                                          ; preds = %while.end222
  br label %merge259, !dbg !250

merge259:                                         ; preds = %else258, %then257
  %ifval262 = phi i64 [ %add261, %then257 ], [ 0, %else258 ], !dbg !250
  %emit_meta_dir263 = load i64, ptr %emit_meta_dir, align 8, !dbg !250, !tbaa !6
  %call264 = call i64 @len(i64 %emit_meta_dir263), !dbg !250
  %gt265 = icmp sgt i64 %call264, 0, !dbg !250
  %gt.i64266 = zext i1 %gt265 to i64, !dbg !250
  %cond267 = trunc i64 %gt.i64266 to i1, !dbg !250
  br i1 %cond267, label %then268, label %else269, !dbg !250

then268:                                          ; preds = %merge259
  %emit_meta_dir271 = load i64, ptr %emit_meta_dir, align 8, !dbg !251, !tbaa !6
  %call272 = call i64 @make_meta_path(i64 %emit_meta_dir271, i64 %call72), !dbg !251
  %meta_path = alloca i64, align 8, !dbg !251
  store i64 %call272, ptr %meta_path, align 8, !dbg !251
    #dbg_declare(ptr %meta_path, !170, !DIExpression(), !252)
  %fctx273 = load i64, ptr %fctx, align 8, !dbg !253, !tbaa !6
  %ref274 = load ptr, ptr %fctx, align 8, !dbg !253, !tbaa !227
  %call275 = call i64 @codegen_target_is_bare_metal(ptr %ref274), !dbg !253
  %is_bm = alloca i64, align 8, !dbg !253
  store i64 %call275, ptr %is_bm, align 8, !dbg !253
    #dbg_declare(ptr %is_bm, !171, !DIExpression(), !254)
  %fdecls276 = load i64, ptr %fdecls, align 8, !dbg !253, !tbaa !6
  %ref277 = load ptr, ptr %fdecls, align 8, !dbg !253, !tbaa !227
  %call278 = call i64 @emit_vlmeta(ptr %ref277, i64 %call272, i64 %call275), !dbg !253
  br label %merge270, !dbg !253

else269:                                          ; preds = %merge259
  br label %merge270, !dbg !253

merge270:                                         ; preds = %else269, %then268
  %ifval279 = phi i64 [ %call278, %then268 ], [ 0, %else269 ], !dbg !253
  %fctx280 = load i64, ptr %fctx, align 8, !dbg !253, !tbaa !6
  %ref281 = load ptr, ptr %fctx, align 8, !dbg !253, !tbaa !227
  %call282 = call i64 @finalize_debug(ptr %ref281), !dbg !253
  %fctx283 = load i64, ptr %fctx, align 8, !dbg !255, !tbaa !6
  %ref284 = load ptr, ptr %fctx, align 8, !dbg !255, !tbaa !227
  %call285 = call i64 @CodegenCtx.get_module(ptr %ref284), !dbg !255
  %fm = alloca i64, align 8, !dbg !255
  store i64 %call285, ptr %fm, align 8, !dbg !255
    #dbg_declare(ptr %fm, !172, !DIExpression(), !256)
  %call286 = call i64 @__vela_page_alloc(i64 8), !dbg !257
  %ferr = alloca i64, align 8, !dbg !257
  store i64 %call286, ptr %ferr, align 8, !dbg !257
    #dbg_declare(ptr %ferr, !173, !DIExpression(), !258)
  %call287 = call i64 @__vela_store_byte(i64 %call286, i64 0, i64 0), !dbg !257
  %call288 = call i64 @LLVMPrintModuleToFile(i64 %call285, i64 %call102, i64 %call286), !dbg !259
  %frc = alloca i64, align 8, !dbg !259
  store i64 %call288, ptr %frc, align 8, !dbg !259
    #dbg_declare(ptr %frc, !174, !DIExpression(), !260)
  %ne = icmp ne i64 %call288, 0, !dbg !259
  %ne.i64 = zext i1 %ne to i64, !dbg !259
  %cond289 = trunc i64 %ne.i64 to i1, !dbg !259
  br i1 %cond289, label %then290, label %else291, !dbg !259

then290:                                          ; preds = %merge270
  %call293 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !259
  %call294 = call i64 @eprintln(i64 %call102), !dbg !259
  %error_count295 = load i64, ptr %error_count, align 8, !dbg !261, !tbaa !6
  %add296 = add i64 %error_count295, 1, !dbg !261
  store i64 %add296, ptr %error_count, align 8, !dbg !261, !tbaa !6
  br label %merge292, !dbg !261

else291:                                          ; preds = %merge270
  %fctx297 = load i64, ptr %fctx, align 8, !dbg !261, !tbaa !6
  %s.ptr298 = inttoptr i64 %fctx297 to ptr, !dbg !261
  %field299 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr298, i32 0, i32 45, !dbg !261
  %errors300 = load i64, ptr %field299, align 8, !dbg !261
  %eq = icmp eq i64 %errors300, 0, !dbg !261
  %eq.i64 = zext i1 %eq to i64, !dbg !261
  %cond301 = trunc i64 %eq.i64 to i1, !dbg !261
  br i1 %cond301, label %then302, label %else303, !dbg !261

merge292:                                         ; preds = %merge304, %then290
  %ifval324 = phi i64 [ %add296, %then290 ], [ %ifval323, %merge304 ], !dbg !262
  %fctx325 = load i64, ptr %fctx, align 8, !dbg !262, !tbaa !6
  %ref326 = load ptr, ptr %fctx, align 8, !dbg !262, !tbaa !227
  %call327 = call i64 @CodegenCtx.dispose(ptr %ref326), !dbg !262
  %i328 = load i64, ptr %i, align 8, !dbg !210, !tbaa !6
  %add329 = add i64 %i328, 1, !dbg !210
  store i64 %add329, ptr %i, align 8, !dbg !210, !tbaa !6
  br label %while.cond63, !dbg !210

then302:                                          ; preds = %else291
  %cache305 = load i64, ptr %cache, align 8, !dbg !261, !tbaa !6
  %ref306 = load ptr, ptr %cache, align 8, !dbg !261, !tbaa !227
  %call307 = call i64 @cache_driver_enabled(ptr %ref306), !dbg !261
  %cond308 = trunc i64 %call307 to i1, !dbg !261
  br i1 %cond308, label %then309, label %else310, !dbg !261

else303:                                          ; preds = %else291
  br label %merge304, !dbg !262

merge304:                                         ; preds = %else303, %merge311
  %ifval323 = phi i64 [ %ifval322, %merge311 ], [ 0, %else303 ], !dbg !262
  br label %merge292, !dbg !262

then309:                                          ; preds = %then302
  %cache312 = load i64, ptr %cache, align 8, !dbg !262, !tbaa !6
  %ref313 = load ptr, ptr %cache, align 8, !dbg !262, !tbaa !227
  %dep_meta_paths314 = load i64, ptr %dep_meta_paths, align 8, !dbg !262, !tbaa !6
  %dep_meta_contents315 = load i64, ptr %dep_meta_contents, align 8, !dbg !262, !tbaa !6
  %ref316 = load ptr, ptr %dep_meta_contents, align 8, !dbg !262, !tbaa !227
  %call317 = call i64 @cache_driver_compose_key(ptr %ref313, i64 %call72, i64 %call100, i64 %dep_meta_paths314, ptr %ref316), !dbg !262
  %ckey2 = alloca i64, align 8, !dbg !262
  store i64 %call317, ptr %ckey2, align 8, !dbg !262
    #dbg_declare(ptr %ckey2, !175, !DIExpression(), !263)
  %cache318 = load i64, ptr %cache, align 8, !dbg !262, !tbaa !6
  %ref319 = load ptr, ptr %cache, align 8, !dbg !262, !tbaa !227
  %fmeta_path320 = load i64, ptr %fmeta_path, align 8, !dbg !262, !tbaa !6
  %call321 = call i64 @cache_driver_store(ptr %ref319, i64 %call317, i64 %call72, i64 %call102, i64 %fmeta_path320), !dbg !262
  br label %merge311, !dbg !262

else310:                                          ; preds = %then302
  br label %merge311, !dbg !262

merge311:                                         ; preds = %else310, %then309
  %ifval322 = phi i64 [ %call321, %then309 ], [ 0, %else310 ], !dbg !262
  br label %merge304, !dbg !262

then334:                                          ; preds = %while.end65
  %call337 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !210
  %call338 = call i64 @__libc_exit(i64 1), !dbg !210
  br label %merge336, !dbg !210

else335:                                          ; preds = %while.end65
  br label %merge336, !dbg !210

merge336:                                         ; preds = %else335, %then334
  %ifval339 = phi i64 [ %call338, %then334 ], [ 0, %else335 ], !dbg !210
  %cache340 = load i64, ptr %cache, align 8, !dbg !210, !tbaa !6
  %ref341 = load ptr, ptr %cache, align 8, !dbg !210, !tbaa !227
  %call342 = call i64 @cache_driver_finalize(ptr %ref341), !dbg !210
  %call343 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !210
  %file_count344 = load i64, ptr %file_count, align 8, !dbg !210, !tbaa !6
  %call345 = call i64 @__vela_i64_to_string(i64 %file_count344), !dbg !210
  %call346 = call i64 @eprint(i64 %call345), !dbg !210
  %call347 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !210
  %error_count348 = load i64, ptr %error_count, align 8, !dbg !210, !tbaa !6
  %gt349 = icmp sgt i64 %error_count348, 0, !dbg !210
  %gt.i64350 = zext i1 %gt349 to i64, !dbg !210
  %cond351 = trunc i64 %gt.i64350 to i1, !dbg !210
  br i1 %cond351, label %then352, label %else353, !dbg !210

then352:                                          ; preds = %merge336
  %call355 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !210
  %error_count356 = load i64, ptr %error_count, align 8, !dbg !210, !tbaa !6
  %call357 = call i64 @__vela_i64_to_string(i64 %error_count356), !dbg !210
  %call358 = call i64 @eprint(i64 %call357), !dbg !210
  %call359 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !210
  %call360 = call i64 @__libc_exit(i64 1), !dbg !210
  br label %merge354, !dbg !210

else353:                                          ; preds = %merge336
  br label %merge354, !dbg !210

merge354:                                         ; preds = %else353, %then352
  %ifval361 = phi i64 [ %call360, %then352 ], [ 0, %else353 ], !dbg !210
  %call362 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !210
  ret i64 %call362, !dbg !210
}

declare i64 @read_struct_types_file(i64, i64)

declare i64 @read_func_types_file(i64, i64)

declare i64 @read_enum_types_file(i64, i64)

declare i64 @__typed_list_len(i64)

declare i64 @__typed_list_get_8(i64, i64)

declare i64 @read_dep_meta_file(i64, i64)

declare i64 @cache_driver_init(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @read_file(i64, i64)

declare i64 @make_output_path(i64, i64)

declare i64 @make_meta_path(i64, i64)

declare i64 @cache_driver_enabled(i64)

declare i64 @cache_driver_compose_key(i64, i64, i64, i64, i64)

declare i64 @cache_driver_try_hit(i64, i64, i64, i64)

declare i64 @Parser.new(i64, i64)

declare i64 @Parser.parse_file(i64, i64, i64)

declare i64 @Parser.error_count(i64)

declare i64 @CodegenCtx.new(i64, i64)

declare i64 @register_all_enum_types(i64)

declare i64 @load_struct_types_manifest(i64, i64)

declare i64 @load_func_types_manifest(i64, i64)

declare i64 @load_enum_types_manifest(i64, i64)

declare i64 @List.__index(i64, i64)

declare i64 @strlen(i64)

declare i64 @load_vlmeta(i64, i64)

declare i64 @run_async_synth(i64)

declare i64 @codegen_decls(i64, i64)

declare i64 @codegen_target_is_bare_metal(i64)

declare i64 @emit_vlmeta(i64, i64, i64)

declare i64 @CodegenCtx.get_module(i64)

declare i64 @cache_driver_store(i64, i64, i64, i64, i64)

declare i64 @CodegenCtx.dispose(i64)

declare i64 @cache_driver_finalize(i64)

define i64 @__vela_user_main() !dbg !264 {
entry:
  %call = call i64 @__vela_get_argc(), !dbg !370
  %argc = alloca i64, align 8, !dbg !370
  store i64 %call, ptr %argc, align 8, !dbg !370
    #dbg_declare(ptr %argc, !266, !DIExpression(), !371)
  %lt = icmp slt i64 %call, 2, !dbg !370
  %lt.i64 = zext i1 %lt to i64, !dbg !370
  %cond = trunc i64 %lt.i64 to i1, !dbg !370
  br i1 %cond, label %then, label %else, !dbg !370

then:                                             ; preds = %entry
  %call1 = call i64 @print_usage(), !dbg !370
  %call2 = call i64 @__libc_exit(i64 1), !dbg !370
  br label %merge, !dbg !370

else:                                             ; preds = %entry
  br label %merge, !dbg !370

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call2, %then ], [ 0, %else ], !dbg !370
  %call3 = call i64 @make_arg_string(i64 1), !dbg !372
  %first_arg = alloca i64, align 8, !dbg !372
  store i64 %call3, ptr %first_arg, align 8, !dbg !372
    #dbg_declare(ptr %first_arg, !267, !DIExpression(), !373)
  %streq = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !372
  %cond4 = trunc i64 %streq to i1, !dbg !372
  br i1 %cond4, label %then5, label %else6, !dbg !372

then5:                                            ; preds = %merge
  %call8 = call i64 @run_fmt(i64 %call), !dbg !372
  ret i64 0, !dbg !374

else6:                                            ; preds = %merge
  br label %merge7, !dbg !374

merge7:                                           ; preds = %else6
  %streq9 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !374
  %cond10 = trunc i64 %streq9 to i1, !dbg !374
  br i1 %cond10, label %then11, label %else12, !dbg !374

then11:                                           ; preds = %merge7
  %call14 = call i64 @run_mod(i64 %call), !dbg !374
  ret i64 0, !dbg !375

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !375

merge13:                                          ; preds = %else12
  %streq15 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !375
  %cond16 = trunc i64 %streq15 to i1, !dbg !375
  br i1 %cond16, label %then17, label %else18, !dbg !375

then17:                                           ; preds = %merge13
  %call20 = call i64 @run_lint(i64 %call), !dbg !375
  ret i64 0, !dbg !376

else18:                                           ; preds = %merge13
  br label %merge19, !dbg !376

merge19:                                          ; preds = %else18
  %streq21 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !376
  %cond22 = trunc i64 %streq21 to i1, !dbg !376
  br i1 %cond22, label %then23, label %else24, !dbg !376

then23:                                           ; preds = %merge19
  %call26 = call i64 @run_features(i64 %call), !dbg !376
  ret i64 0, !dbg !377

else24:                                           ; preds = %merge19
  br label %merge25, !dbg !377

merge25:                                          ; preds = %else24
  %streq27 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !377
  %cond28 = trunc i64 %streq27 to i1, !dbg !377
  br i1 %cond28, label %then29, label %else30, !dbg !377

then29:                                           ; preds = %merge25
  %call32 = call i64 @run_configure(i64 %call), !dbg !377
  ret i64 0, !dbg !378

else30:                                           ; preds = %merge25
  br label %merge31, !dbg !378

merge31:                                          ; preds = %else30
  %streq33 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !378
  %cond34 = trunc i64 %streq33 to i1, !dbg !378
  br i1 %cond34, label %then35, label %else36, !dbg !378

then35:                                           ; preds = %merge31
  %call38 = call i64 @run_net_test(i64 %call), !dbg !378
  ret i64 0, !dbg !379

else36:                                           ; preds = %merge31
  br label %merge37, !dbg !379

merge37:                                          ; preds = %else36
  %streq39 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !379
  %cond40 = trunc i64 %streq39 to i1, !dbg !379
  br i1 %cond40, label %then41, label %else42, !dbg !379

then41:                                           ; preds = %merge37
  %call44 = call i64 @run_lsp(), !dbg !379
  ret i64 0, !dbg !380

else42:                                           ; preds = %merge37
  br label %merge43, !dbg !380

merge43:                                          ; preds = %else42
  %streq45 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !380
  %cond46 = trunc i64 %streq45 to i1, !dbg !380
  br i1 %cond46, label %then47, label %else48, !dbg !380

then47:                                           ; preds = %merge43
  %call50 = call i64 @run_worker(i64 %call), !dbg !380
  ret i64 0, !dbg !381

else48:                                           ; preds = %merge43
  br label %merge49, !dbg !381

merge49:                                          ; preds = %else48
  %streq51 = call i64 @str_eq(i64 %call3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !381
  %cond52 = trunc i64 %streq51 to i1, !dbg !381
  br i1 %cond52, label %then53, label %else54, !dbg !381

then53:                                           ; preds = %merge49
  %call56 = call i64 @run_registry(i64 %call), !dbg !381
  ret i64 0, !dbg !382

else54:                                           ; preds = %merge49
  br label %merge55, !dbg !382

merge55:                                          ; preds = %else54
  %call57 = call i64 @parse_cli(i64 %call), !dbg !383
  %opts = alloca i64, align 8, !dbg !383
  store i64 %call57, ptr %opts, align 8, !dbg !383
    #dbg_declare(ptr %opts, !268, !DIExpression(), !384)
  %s.ptr = inttoptr i64 %call57 to ptr, !dbg !383
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 9, !dbg !383
  %show_version = load i64, ptr %field, align 8, !dbg !383
  %cond58 = trunc i64 %show_version to i1, !dbg !383
  br i1 %cond58, label %then59, label %else60, !dbg !383

then59:                                           ; preds = %merge55
  %call62 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !383
  ret i64 0, !dbg !385

else60:                                           ; preds = %merge55
  br label %merge61, !dbg !385

merge61:                                          ; preds = %else60
  %s.ptr63 = inttoptr i64 %call57 to ptr, !dbg !385
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 10, !dbg !385
  %show_help = load i64, ptr %field64, align 8, !dbg !385
  %cond65 = trunc i64 %show_help to i1, !dbg !385
  br i1 %cond65, label %then66, label %else67, !dbg !385

then66:                                           ; preds = %merge61
  %call69 = call i64 @print_usage(), !dbg !385
  ret i64 0, !dbg !386

else67:                                           ; preds = %merge61
  br label %merge68, !dbg !386

merge68:                                          ; preds = %else67
  %triple = alloca i64, align 8, !dbg !387
  %s.ptr70 = inttoptr i64 %call57 to ptr, !dbg !387
  %field71 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr70, i32 0, i32 6, !dbg !387
  %target_triple = load i64, ptr %field71, align 8, !dbg !387
  store i64 %target_triple, ptr %triple, align 8, !dbg !387, !tbaa !6
    #dbg_declare(ptr %triple, !269, !DIExpression(), !388)
  %triple72 = load i64, ptr %triple, align 8, !dbg !387, !tbaa !6
  %streq73 = call i64 @str_eq(i64 %triple72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !387
  %cond74 = trunc i64 %streq73 to i1, !dbg !387
  br i1 %cond74, label %then75, label %else76, !dbg !387

then75:                                           ; preds = %merge68
  %call78 = call i64 @default_target_triple(), !dbg !389
  store i64 %call78, ptr %triple, align 8, !dbg !389, !tbaa !6
  br label %merge77, !dbg !389

else76:                                           ; preds = %merge68
  br label %merge77, !dbg !389

merge77:                                          ; preds = %else76, %then75
  %ifval79 = phi i64 [ %call78, %then75 ], [ 0, %else76 ], !dbg !389
  %s.ptr80 = inttoptr i64 %call57 to ptr, !dbg !389
  %field81 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr80, i32 0, i32 11, !dbg !389
  %show_profile = load i64, ptr %field81, align 8, !dbg !389
  %cond82 = trunc i64 %show_profile to i1, !dbg !389
  br i1 %cond82, label %then83, label %else84, !dbg !389

then83:                                           ; preds = %merge77
  %triple86 = load i64, ptr %triple, align 8, !dbg !390, !tbaa !6
  %call87 = call i64 @triple_to_tier_target(i64 %triple86), !dbg !390
  %profile_target = alloca i64, align 8, !dbg !390
  store i64 %call87, ptr %profile_target, align 8, !dbg !390
    #dbg_declare(ptr %profile_target, !270, !DIExpression(), !391)
  %call88 = call i64 @runtime_profile_for_target(i64 %call87), !dbg !392
  %cfg = alloca i64, align 8, !dbg !392
  store i64 %call88, ptr %cfg, align 8, !dbg !392
    #dbg_declare(ptr %cfg, !271, !DIExpression(), !393)
  %call89 = call i64 @runtime_profile_config_profile(i64 %call88), !dbg !394
  %prof = alloca i64, align 8, !dbg !394
  store i64 %call89, ptr %prof, align 8, !dbg !394
    #dbg_declare(ptr %prof, !272, !DIExpression(), !395)
  %call90 = call i64 @runtime_profile_config_platform(i64 %call88), !dbg !396
  %plat = alloca i64, align 8, !dbg !396
  store i64 %call90, ptr %plat, align 8, !dbg !396
    #dbg_declare(ptr %plat, !273, !DIExpression(), !397)
  %call91 = call i64 @runtime_profile_config_io_backend(i64 %call88), !dbg !398
  %io = alloca i64, align 8, !dbg !398
  store i64 %call91, ptr %io, align 8, !dbg !398
    #dbg_declare(ptr %io, !274, !DIExpression(), !399)
  %call92 = call i64 @runtime_profile_config_panic_strategy(i64 %call88), !dbg !400
  %panic = alloca i64, align 8, !dbg !400
  store i64 %call92, ptr %panic, align 8, !dbg !400
    #dbg_declare(ptr %panic, !275, !DIExpression(), !401)
  %triple93 = load i64, ptr %triple, align 8, !dbg !400, !tbaa !6
  %call94 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64), i64 %triple93), !dbg !400
  %call95 = call i64 @println(i64 %call94), !dbg !400
  %call96 = call i64 @runtime_profile_name(i64 %call89), !dbg !400
  %call97 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64), i64 %call96), !dbg !400
  %call98 = call i64 @println(i64 %call97), !dbg !400
  %call99 = call i64 @runtime_platform_name(i64 %call90), !dbg !400
  %call100 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64), i64 %call99), !dbg !400
  %call101 = call i64 @println(i64 %call100), !dbg !400
  %call102 = call i64 @runtime_io_backend_name(i64 %call91), !dbg !400
  %call103 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64), i64 %call102), !dbg !400
  %call104 = call i64 @println(i64 %call103), !dbg !400
  %call105 = call i64 @runtime_panic_mode_name(i64 %call92), !dbg !400
  %call106 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64), i64 %call105), !dbg !400
  %call107 = call i64 @println(i64 %call106), !dbg !400
  ret i64 0, !dbg !402

else84:                                           ; preds = %merge77
  br label %merge85, !dbg !402

merge85:                                          ; preds = %else84
  %s.ptr108 = inttoptr i64 %call57 to ptr, !dbg !402
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 3, !dbg !402
  %link_output = load i64, ptr %field109, align 8, !dbg !402
  %streq110 = call i64 @str_eq(i64 %link_output, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !402
  %strne.cmp = icmp eq i64 %streq110, 0, !dbg !402
  %strne = zext i1 %strne.cmp to i64, !dbg !402
  %cond111 = trunc i64 %strne to i1, !dbg !402
  br i1 %cond111, label %then112, label %else113, !dbg !402

then112:                                          ; preds = %merge85
  %triple115 = load i64, ptr %triple, align 8, !dbg !403, !tbaa !6
  %s.ptr116 = inttoptr i64 %call57 to ptr, !dbg !403
  %field117 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr116, i32 0, i32 3, !dbg !403
  %link_output118 = load i64, ptr %field117, align 8, !dbg !403
  %s.ptr119 = inttoptr i64 %call57 to ptr, !dbg !403
  %field120 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr119, i32 0, i32 5, !dbg !403
  %link_inputs = load i64, ptr %field120, align 8, !dbg !403
  %s.ptr121 = inttoptr i64 %call57 to ptr, !dbg !403
  %field122 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr121, i32 0, i32 4, !dbg !403
  %linker_script = load i64, ptr %field122, align 8, !dbg !403
  %call123 = call i64 @link_invoke(i64 %triple115, i64 %link_output118, i64 %link_inputs, i64 %linker_script), !dbg !403
  %rc = alloca i64, align 8, !dbg !403
  store i64 %call123, ptr %rc, align 8, !dbg !403
    #dbg_declare(ptr %rc, !276, !DIExpression(), !404)
  %ne = icmp ne i64 %call123, 0, !dbg !403
  %ne.i64 = zext i1 %ne to i64, !dbg !403
  %cond124 = trunc i64 %ne.i64 to i1, !dbg !403
  br i1 %cond124, label %then125, label %else126, !dbg !403

else113:                                          ; preds = %merge85
  br label %merge114, !dbg !405

merge114:                                         ; preds = %else113
  %s.ptr130 = inttoptr i64 %call57 to ptr, !dbg !405
  %field131 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr130, i32 0, i32 0, !dbg !405
  %input_path = load i64, ptr %field131, align 8, !dbg !405
  %streq132 = call i64 @str_eq(i64 %input_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !405
  %cond133 = trunc i64 %streq132 to i1, !dbg !405
  br i1 %cond133, label %then134, label %else135, !dbg !405

then125:                                          ; preds = %then112
  %call128 = call i64 @__libc_exit(i64 %call123), !dbg !403
  br label %merge127, !dbg !403

else126:                                          ; preds = %then112
  br label %merge127, !dbg !403

merge127:                                         ; preds = %else126, %then125
  %ifval129 = phi i64 [ %call128, %then125 ], [ 0, %else126 ], !dbg !403
  ret i64 0, !dbg !405

then134:                                          ; preds = %merge114
  %call137 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !405
  %call138 = call i64 @print_usage(), !dbg !405
  %call139 = call i64 @__libc_exit(i64 1), !dbg !405
  br label %merge136, !dbg !405

else135:                                          ; preds = %merge114
  br label %merge136, !dbg !405

merge136:                                         ; preds = %else135, %then134
  %ifval140 = phi i64 [ %call139, %then134 ], [ 0, %else135 ], !dbg !405
  %s.ptr141 = inttoptr i64 %call57 to ptr, !dbg !405
  %field142 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr141, i32 0, i32 13, !dbg !405
  %test_filter = load i64, ptr %field142, align 8, !dbg !405
  %streq143 = call i64 @str_eq(i64 %test_filter, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64)), !dbg !405
  %strne.cmp144 = icmp eq i64 %streq143, 0, !dbg !405
  %strne145 = zext i1 %strne.cmp144 to i64, !dbg !405
  %cond146 = trunc i64 %strne145 to i1, !dbg !405
  br i1 %cond146, label %then147, label %else148, !dbg !405

then147:                                          ; preds = %merge136
  %s.ptr150 = inttoptr i64 %call57 to ptr, !dbg !405
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 12, !dbg !405
  %test_mode = load i64, ptr %field151, align 8, !dbg !405
  %not.cmp = icmp eq i64 %test_mode, 0, !dbg !405
  %not = zext i1 %not.cmp to i64, !dbg !405
  %cond152 = trunc i64 %not to i1, !dbg !405
  br i1 %cond152, label %then153, label %else154, !dbg !405

else148:                                          ; preds = %merge136
  br label %merge149, !dbg !405

merge149:                                         ; preds = %else148, %merge155
  %ifval159 = phi i64 [ %ifval158, %merge155 ], [ 0, %else148 ], !dbg !405
  %s.ptr160 = inttoptr i64 %call57 to ptr, !dbg !405
  %field161 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr160, i32 0, i32 7, !dbg !405
  %emit_mode = load i64, ptr %field161, align 8, !dbg !405
  %streq162 = call i64 @str_eq(i64 %emit_mode, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !405
  %strne.cmp163 = icmp eq i64 %streq162, 0, !dbg !405
  %strne164 = zext i1 %strne.cmp163 to i64, !dbg !405
  %cond165 = trunc i64 %strne164 to i1, !dbg !405
  br i1 %cond165, label %then166, label %else167, !dbg !405

then153:                                          ; preds = %then147
  %call156 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !405
  %call157 = call i64 @__libc_exit(i64 1), !dbg !405
  br label %merge155, !dbg !405

else154:                                          ; preds = %then147
  br label %merge155, !dbg !405

merge155:                                         ; preds = %else154, %then153
  %ifval158 = phi i64 [ %call157, %then153 ], [ 0, %else154 ], !dbg !405
  br label %merge149, !dbg !405

then166:                                          ; preds = %merge149
  %s.ptr169 = inttoptr i64 %call57 to ptr, !dbg !405
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr169, i32 0, i32 7, !dbg !405
  %emit_mode171 = load i64, ptr %field170, align 8, !dbg !405
  %streq172 = call i64 @str_eq(i64 %emit_mode171, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !405
  %strne.cmp173 = icmp eq i64 %streq172, 0, !dbg !405
  %strne174 = zext i1 %strne.cmp173 to i64, !dbg !405
  %cond175 = trunc i64 %strne174 to i1, !dbg !405
  br i1 %cond175, label %then176, label %else177, !dbg !405

else167:                                          ; preds = %merge149
  br label %merge168, !dbg !405

merge168:                                         ; preds = %else167, %merge178
  %ifval215 = phi i64 [ %ifval214, %merge178 ], [ 0, %else167 ], !dbg !405
  %s.ptr216 = inttoptr i64 %call57 to ptr, !dbg !405
  %field217 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr216, i32 0, i32 8, !dbg !405
  %emit_dir = load i64, ptr %field217, align 8, !dbg !405
  %streq218 = call i64 @str_eq(i64 %emit_dir, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !405
  %strne.cmp219 = icmp eq i64 %streq218, 0, !dbg !405
  %strne220 = zext i1 %strne.cmp219 to i64, !dbg !405
  %cond221 = trunc i64 %strne220 to i1, !dbg !405
  br i1 %cond221, label %then222, label %else223, !dbg !405

then176:                                          ; preds = %then166
  %s.ptr179 = inttoptr i64 %call57 to ptr, !dbg !405
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 7, !dbg !405
  %emit_mode181 = load i64, ptr %field180, align 8, !dbg !405
  %streq182 = call i64 @str_eq(i64 %emit_mode181, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !405
  %strne.cmp183 = icmp eq i64 %streq182, 0, !dbg !405
  %strne184 = zext i1 %strne.cmp183 to i64, !dbg !405
  %cond185 = trunc i64 %strne184 to i1, !dbg !405
  br i1 %cond185, label %then186, label %else187, !dbg !405

else177:                                          ; preds = %then166
  br label %merge178, !dbg !405

merge178:                                         ; preds = %else177, %merge188
  %ifval214 = phi i64 [ %ifval213, %merge188 ], [ 0, %else177 ], !dbg !405
  br label %merge168, !dbg !405

then186:                                          ; preds = %then176
  %s.ptr189 = inttoptr i64 %call57 to ptr, !dbg !405
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr189, i32 0, i32 7, !dbg !405
  %emit_mode191 = load i64, ptr %field190, align 8, !dbg !405
  %streq192 = call i64 @str_eq(i64 %emit_mode191, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !405
  %strne.cmp193 = icmp eq i64 %streq192, 0, !dbg !405
  %strne194 = zext i1 %strne.cmp193 to i64, !dbg !405
  %cond195 = trunc i64 %strne194 to i1, !dbg !405
  br i1 %cond195, label %then196, label %else197, !dbg !405

else187:                                          ; preds = %then176
  br label %merge188, !dbg !405

merge188:                                         ; preds = %else187, %merge198
  %ifval213 = phi i64 [ %ifval212, %merge198 ], [ 0, %else187 ], !dbg !405
  br label %merge178, !dbg !405

then196:                                          ; preds = %then186
  %s.ptr199 = inttoptr i64 %call57 to ptr, !dbg !405
  %field200 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr199, i32 0, i32 7, !dbg !405
  %emit_mode201 = load i64, ptr %field200, align 8, !dbg !405
  %streq202 = call i64 @str_eq(i64 %emit_mode201, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !405
  %strne.cmp203 = icmp eq i64 %streq202, 0, !dbg !405
  %strne204 = zext i1 %strne.cmp203 to i64, !dbg !405
  %cond205 = trunc i64 %strne204 to i1, !dbg !405
  br i1 %cond205, label %then206, label %else207, !dbg !405

else197:                                          ; preds = %then186
  br label %merge198, !dbg !405

merge198:                                         ; preds = %else197, %merge208
  %ifval212 = phi i64 [ %ifval211, %merge208 ], [ 0, %else197 ], !dbg !405
  br label %merge188, !dbg !405

then206:                                          ; preds = %then196
  %call209 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [76 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !405
  %call210 = call i64 @__libc_exit(i64 1), !dbg !405
  br label %merge208, !dbg !405

else207:                                          ; preds = %then196
  br label %merge208, !dbg !405

merge208:                                         ; preds = %else207, %then206
  %ifval211 = phi i64 [ %call210, %then206 ], [ 0, %else207 ], !dbg !405
  br label %merge198, !dbg !405

then222:                                          ; preds = %merge168
  %s.ptr225 = inttoptr i64 %call57 to ptr, !dbg !405
  %field226 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr225, i32 0, i32 8, !dbg !405
  %emit_dir227 = load i64, ptr %field226, align 8, !dbg !405
  %triple228 = load i64, ptr %triple, align 8, !dbg !405, !tbaa !6
  %s.ptr229 = inttoptr i64 %call57 to ptr, !dbg !405
  %field230 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr229, i32 0, i32 17, !dbg !405
  %typed_abi = load i64, ptr %field230, align 8, !dbg !405
  %s.ptr231 = inttoptr i64 %call57 to ptr, !dbg !405
  %field232 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr231, i32 0, i32 12, !dbg !405
  %test_mode233 = load i64, ptr %field232, align 8, !dbg !405
  %s.ptr234 = inttoptr i64 %call57 to ptr, !dbg !405
  %field235 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr234, i32 0, i32 13, !dbg !405
  %test_filter236 = load i64, ptr %field235, align 8, !dbg !405
  %s.ptr237 = inttoptr i64 %call57 to ptr, !dbg !405
  %field238 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr237, i32 0, i32 21, !dbg !405
  %struct_types_path = load i64, ptr %field238, align 8, !dbg !405
  %s.ptr239 = inttoptr i64 %call57 to ptr, !dbg !405
  %field240 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr239, i32 0, i32 22, !dbg !405
  %struct_types_cstr = load i64, ptr %field240, align 8, !dbg !405
  %s.ptr241 = inttoptr i64 %call57 to ptr, !dbg !405
  %field242 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr241, i32 0, i32 23, !dbg !405
  %func_types_path = load i64, ptr %field242, align 8, !dbg !405
  %s.ptr243 = inttoptr i64 %call57 to ptr, !dbg !405
  %field244 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr243, i32 0, i32 24, !dbg !405
  %func_types_cstr = load i64, ptr %field244, align 8, !dbg !405
  %s.ptr245 = inttoptr i64 %call57 to ptr, !dbg !405
  %field246 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr245, i32 0, i32 25, !dbg !405
  %enum_types_path = load i64, ptr %field246, align 8, !dbg !405
  %s.ptr247 = inttoptr i64 %call57 to ptr, !dbg !405
  %field248 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr247, i32 0, i32 26, !dbg !405
  %enum_types_cstr = load i64, ptr %field248, align 8, !dbg !405
  %s.ptr249 = inttoptr i64 %call57 to ptr, !dbg !405
  %field250 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr249, i32 0, i32 28, !dbg !405
  %emit_meta_dir = load i64, ptr %field250, align 8, !dbg !405
  %s.ptr251 = inttoptr i64 %call57 to ptr, !dbg !405
  %field252 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr251, i32 0, i32 29, !dbg !405
  %dep_meta_paths = load i64, ptr %field252, align 8, !dbg !405
  %s.ptr253 = inttoptr i64 %call57 to ptr, !dbg !405
  %field254 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr253, i32 0, i32 30, !dbg !405
  %dep_meta_cstrs = load i64, ptr %field254, align 8, !dbg !405
  %s.ptr255 = inttoptr i64 %call57 to ptr, !dbg !405
  %field256 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr255, i32 0, i32 31, !dbg !405
  %cache_dir = load i64, ptr %field256, align 8, !dbg !405
  %s.ptr257 = inttoptr i64 %call57 to ptr, !dbg !405
  %field258 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr257, i32 0, i32 18, !dbg !405
  %enable_hir = load i64, ptr %field258, align 8, !dbg !405
  %s.ptr259 = inttoptr i64 %call57 to ptr, !dbg !405
  %field260 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr259, i32 0, i32 19, !dbg !405
  %enable_mir = load i64, ptr %field260, align 8, !dbg !405
  %s.ptr261 = inttoptr i64 %call57 to ptr, !dbg !405
  %field262 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr261, i32 0, i32 20, !dbg !405
  %no_mir = load i64, ptr %field262, align 8, !dbg !405
  %s.ptr263 = inttoptr i64 %call57 to ptr, !dbg !405
  %field264 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr263, i32 0, i32 27, !dbg !405
  %p050_nonfatal = load i64, ptr %field264, align 8, !dbg !405
  %call265 = call i64 @compile_multi(i64 %call, i64 %emit_dir227, i64 %triple228, i64 %typed_abi, i64 %test_mode233, i64 %test_filter236, i64 %struct_types_path, i64 %struct_types_cstr, i64 %func_types_path, i64 %func_types_cstr, i64 %enum_types_path, i64 %enum_types_cstr, i64 %emit_meta_dir, i64 %dep_meta_paths, i64 %dep_meta_cstrs, i64 %cache_dir, i64 %enable_hir, i64 %enable_mir, i64 %no_mir, i64 %p050_nonfatal), !dbg !405
  ret i64 0, !dbg !406

else223:                                          ; preds = %merge168
  br label %merge224, !dbg !406

merge224:                                         ; preds = %else223
  %s.ptr266 = inttoptr i64 %call57 to ptr, !dbg !407
  %field267 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr266, i32 0, i32 0, !dbg !407
  %input_path268 = load i64, ptr %field267, align 8, !dbg !407
  %path = alloca i64, align 8, !dbg !407
  store i64 %input_path268, ptr %path, align 8, !dbg !407
    #dbg_declare(ptr %path, !277, !DIExpression(), !408)
  %s.ptr269 = inttoptr i64 %call57 to ptr, !dbg !409
  %field270 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr269, i32 0, i32 1, !dbg !409
  %input_cstr = load i64, ptr %field270, align 8, !dbg !409
  %call271 = call i64 @read_file(i64 %input_cstr, i64 %input_path268), !dbg !409
  %source = alloca i64, align 8, !dbg !409
  store i64 %call271, ptr %source, align 8, !dbg !409
    #dbg_declare(ptr %source, !278, !DIExpression(), !410)
  %parse_total = alloca i64, align 8, !dbg !411
  store i64 2, ptr %parse_total, align 8, !dbg !411, !tbaa !6
    #dbg_declare(ptr %parse_total, !279, !DIExpression(), !412)
  %s.ptr272 = inttoptr i64 %call57 to ptr, !dbg !411
  %field273 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr272, i32 0, i32 7, !dbg !411
  %emit_mode274 = load i64, ptr %field273, align 8, !dbg !411
  %streq275 = call i64 @str_eq(i64 %emit_mode274, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64)), !dbg !411
  %or.l = trunc i64 %streq275 to i1, !dbg !411
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !411

or.rhs:                                           ; preds = %merge224
  %s.ptr276 = inttoptr i64 %call57 to ptr, !dbg !411
  %field277 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr276, i32 0, i32 7, !dbg !411
  %emit_mode278 = load i64, ptr %field277, align 8, !dbg !411
  %streq279 = call i64 @str_eq(i64 %emit_mode278, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !411
  br label %or.merge, !dbg !411

or.merge:                                         ; preds = %or.rhs, %merge224
  %or = phi i64 [ 1, %merge224 ], [ %streq279, %or.rhs ], !dbg !411
  %cond280 = trunc i64 %or to i1, !dbg !411
  br i1 %cond280, label %then281, label %else282, !dbg !411

then281:                                          ; preds = %or.merge
  %s.ptr284 = inttoptr i64 %call57 to ptr, !dbg !411
  %field285 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr284, i32 0, i32 7, !dbg !411
  %emit_mode286 = load i64, ptr %field285, align 8, !dbg !411
  %streq287 = call i64 @str_eq(i64 %emit_mode286, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !411
  %cond288 = trunc i64 %streq287 to i1, !dbg !411
  br i1 %cond288, label %then289, label %else290, !dbg !411

else282:                                          ; preds = %or.merge
  %s.ptr302 = inttoptr i64 %call57 to ptr, !dbg !413
  %field303 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr302, i32 0, i32 14, !dbg !413
  %check_only = load i64, ptr %field303, align 8, !dbg !413
  %cond304 = trunc i64 %check_only to i1, !dbg !413
  br i1 %cond304, label %then305, label %else306, !dbg !413

merge283:                                         ; preds = %merge307, %merge300
  %ifval325 = phi i64 [ %ifval301, %merge300 ], [ %ifval324, %merge307 ], !dbg !414
  %call326 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !414
  %parse_total327 = load i64, ptr %parse_total, align 8, !dbg !414, !tbaa !6
  %call328 = call i64 @__vela_i64_to_string(i64 %parse_total327), !dbg !414
  %call329 = call i64 @eprint(i64 %call328), !dbg !414
  %call330 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !414
  %parser = alloca i64, align 8, !dbg !415
  %call331 = call i64 @Parser.new(i64 %call271, i64 %input_path268), !dbg !415
  store i64 %call331, ptr %parser, align 8, !dbg !415, !tbaa !6
    #dbg_declare(ptr %parser, !280, !DIExpression(), !416)
  %decls = alloca i64, align 8, !dbg !417
  %call332 = call i64 @List.new(), !dbg !417
  store i64 %call332, ptr %decls, align 8, !dbg !417, !tbaa !6
    #dbg_declare(ptr %decls, !281, !DIExpression(), !418)
  %parser333 = load i64, ptr %parser, align 8, !dbg !417, !tbaa !6
  %decls334 = load i64, ptr %decls, align 8, !dbg !417, !tbaa !6
  %ref = load ptr, ptr %decls, align 8, !dbg !417, !tbaa !227
  %call335 = call i64 @Parser.parse_file(i64 %parser333, i64 %input_path268, ptr %ref), !dbg !417
  %parser336 = load i64, ptr %parser, align 8, !dbg !417, !tbaa !6
  %call337 = call i64 @Parser.error_count(i64 %parser336), !dbg !417
  %gt = icmp sgt i64 %call337, 0, !dbg !417
  %gt.i64 = zext i1 %gt to i64, !dbg !417
  %cond338 = trunc i64 %gt.i64 to i1, !dbg !417
  br i1 %cond338, label %then339, label %else340, !dbg !417

then289:                                          ; preds = %then281
  store i64 2, ptr %parse_total, align 8, !dbg !419, !tbaa !6
  br label %merge291, !dbg !419

else290:                                          ; preds = %then281
  br label %merge291, !dbg !419

merge291:                                         ; preds = %else290, %then289
  %ifval292 = phi i64 [ 2, %then289 ], [ 0, %else290 ], !dbg !419
  %s.ptr293 = inttoptr i64 %call57 to ptr, !dbg !419
  %field294 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr293, i32 0, i32 7, !dbg !419
  %emit_mode295 = load i64, ptr %field294, align 8, !dbg !419
  %streq296 = call i64 @str_eq(i64 %emit_mode295, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !419
  %cond297 = trunc i64 %streq296 to i1, !dbg !419
  br i1 %cond297, label %then298, label %else299, !dbg !419

then298:                                          ; preds = %merge291
  store i64 4, ptr %parse_total, align 8, !dbg !413, !tbaa !6
  br label %merge300, !dbg !413

else299:                                          ; preds = %merge291
  br label %merge300, !dbg !413

merge300:                                         ; preds = %else299, %then298
  %ifval301 = phi i64 [ 4, %then298 ], [ 0, %else299 ], !dbg !413
  br label %merge283, !dbg !413

then305:                                          ; preds = %else282
  store i64 2, ptr %parse_total, align 8, !dbg !420, !tbaa !6
  br label %merge307, !dbg !420

else306:                                          ; preds = %else282
  %s.ptr308 = inttoptr i64 %call57 to ptr, !dbg !420
  %field309 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr308, i32 0, i32 18, !dbg !420
  %enable_hir310 = load i64, ptr %field309, align 8, !dbg !420
  %cond311 = trunc i64 %enable_hir310 to i1, !dbg !420
  br i1 %cond311, label %then312, label %else313, !dbg !420

merge307:                                         ; preds = %merge322, %then305
  %ifval324 = phi i64 [ 2, %then305 ], [ %ifval323, %merge322 ], !dbg !414
  br label %merge283, !dbg !414

then312:                                          ; preds = %else306
  store i64 3, ptr %parse_total, align 8, !dbg !421, !tbaa !6
  br label %merge314, !dbg !421

else313:                                          ; preds = %else306
  br label %merge314, !dbg !421

merge314:                                         ; preds = %else313, %then312
  %ifval315 = phi i64 [ 3, %then312 ], [ 0, %else313 ], !dbg !421
  %s.ptr316 = inttoptr i64 %call57 to ptr, !dbg !421
  %field317 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr316, i32 0, i32 19, !dbg !421
  %enable_mir318 = load i64, ptr %field317, align 8, !dbg !421
  %cond319 = trunc i64 %enable_mir318 to i1, !dbg !421
  br i1 %cond319, label %then320, label %else321, !dbg !421

then320:                                          ; preds = %merge314
  store i64 4, ptr %parse_total, align 8, !dbg !414, !tbaa !6
  br label %merge322, !dbg !414

else321:                                          ; preds = %merge314
  br label %merge322, !dbg !414

merge322:                                         ; preds = %else321, %then320
  %ifval323 = phi i64 [ 4, %then320 ], [ 0, %else321 ], !dbg !414
  br label %merge307, !dbg !414

then339:                                          ; preds = %merge283
  %call342 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !417
  %call343 = call i64 @__libc_exit(i64 1), !dbg !417
  br label %merge341, !dbg !417

else340:                                          ; preds = %merge283
  br label %merge341, !dbg !417

merge341:                                         ; preds = %else340, %then339
  %ifval344 = phi i64 [ %call343, %then339 ], [ 0, %else340 ], !dbg !417
  %decls345 = load i64, ptr %decls, align 8, !dbg !417, !tbaa !6
  %call346 = call i64 @List.len(i64 %decls345), !dbg !417
  %eq = icmp eq i64 %call346, 0, !dbg !417
  %eq.i64 = zext i1 %eq to i64, !dbg !417
  %cond347 = trunc i64 %eq.i64 to i1, !dbg !417
  br i1 %cond347, label %then348, label %else349, !dbg !417

then348:                                          ; preds = %merge341
  %call351 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !417
  br label %merge350, !dbg !417

else349:                                          ; preds = %merge341
  br label %merge350, !dbg !417

merge350:                                         ; preds = %else349, %then348
  %ifval352 = phi i64 [ %call351, %then348 ], [ 0, %else349 ], !dbg !417
  %decls353 = load i64, ptr %decls, align 8, !dbg !417, !tbaa !6
  %ref354 = load ptr, ptr %decls, align 8, !dbg !417, !tbaa !227
  %call355 = call i64 @run_async_synth(ptr %ref354), !dbg !417
  %s.ptr356 = inttoptr i64 %call57 to ptr, !dbg !417
  %field357 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr356, i32 0, i32 7, !dbg !417
  %emit_mode358 = load i64, ptr %field357, align 8, !dbg !417
  %streq359 = call i64 @str_eq(i64 %emit_mode358, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !417
  %cond360 = trunc i64 %streq359 to i1, !dbg !417
  br i1 %cond360, label %then361, label %else362, !dbg !417

then361:                                          ; preds = %merge350
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !422
  %field364 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !422
  store i64 %input_path268, ptr %field364, align 8, !dbg !422
  %decls365 = load i64, ptr %decls, align 8, !dbg !422, !tbaa !6
  %field366 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !422
  store i64 %decls365, ptr %field366, align 8, !dbg !422
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !422
  %file = alloca i64, align 8, !dbg !422
  store i64 %struct.i64, ptr %file, align 8, !dbg !422
    #dbg_declare(ptr %file, !282, !DIExpression(), !423)
  %call367 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64)), !dbg !422
  %lowerer = alloca i64, align 8, !dbg !424
  %call368 = call i64 @Lowerer.new(), !dbg !424
  store i64 %call368, ptr %lowerer, align 8, !dbg !424, !tbaa !6
    #dbg_declare(ptr %lowerer, !283, !DIExpression(), !425)
  %hir = alloca i64, align 8, !dbg !426
  %lowerer369 = load i64, ptr %lowerer, align 8, !dbg !426, !tbaa !6
  %call370 = call i64 @Lowerer.lower_file(i64 %lowerer369, i64 %struct.i64), !dbg !426
  store i64 %call370, ptr %hir, align 8, !dbg !426, !tbaa !6
    #dbg_declare(ptr %hir, !284, !DIExpression(), !427)
  %lowerer371 = load i64, ptr %lowerer, align 8, !dbg !428, !tbaa !6
  %call372 = call i64 @Lowerer.get_errors(i64 %lowerer371), !dbg !428
  %low_errors = alloca i64, align 8, !dbg !428
  store i64 %call372, ptr %low_errors, align 8, !dbg !428
    #dbg_declare(ptr %low_errors, !285, !DIExpression(), !429)
  %call373 = call i64 @List.len(i64 %call372), !dbg !430
  %low_err_count = alloca i64, align 8, !dbg !430
  store i64 %call373, ptr %low_err_count, align 8, !dbg !430
    #dbg_declare(ptr %low_err_count, !286, !DIExpression(), !431)
  %gt374 = icmp sgt i64 %call373, 0, !dbg !430
  %gt.i64375 = zext i1 %gt374 to i64, !dbg !430
  %cond376 = trunc i64 %gt.i64375 to i1, !dbg !430
  br i1 %cond376, label %then377, label %else378, !dbg !430

else362:                                          ; preds = %merge350
  br label %merge363, !dbg !432

merge363:                                         ; preds = %else362
  %s.ptr417 = inttoptr i64 %call57 to ptr, !dbg !432
  %field418 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr417, i32 0, i32 7, !dbg !432
  %emit_mode419 = load i64, ptr %field418, align 8, !dbg !432
  %streq420 = call i64 @str_eq(i64 %emit_mode419, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64)), !dbg !432
  %cond421 = trunc i64 %streq420 to i1, !dbg !432
  br i1 %cond421, label %then422, label %else423, !dbg !432

then377:                                          ; preds = %then361
  %ei = alloca i64, align 8, !dbg !433
  store i64 0, ptr %ei, align 8, !dbg !433, !tbaa !6
    #dbg_declare(ptr %ei, !287, !DIExpression(), !434)
  br label %while.cond, !dbg !435

else378:                                          ; preds = %then361
  br label %merge379, !dbg !436

merge379:                                         ; preds = %else378, %while.end
  %ifval389 = phi i64 [ %call388, %while.end ], [ 0, %else378 ], !dbg !436
  %ds = alloca i64, align 8, !dbg !437
  %call390 = call i64 @HirDesugar.new(), !dbg !437
  store i64 %call390, ptr %ds, align 8, !dbg !437, !tbaa !6
    #dbg_declare(ptr %ds, !288, !DIExpression(), !438)
  %ds391 = load i64, ptr %ds, align 8, !dbg !437, !tbaa !6
  %hir392 = load i64, ptr %hir, align 8, !dbg !437, !tbaa !6
  %ref393 = load ptr, ptr %hir, align 8, !dbg !437, !tbaa !227
  %call394 = call i64 @HirDesugar.run(i64 %ds391, ptr %ref393), !dbg !437
  %ds395 = load i64, ptr %ds, align 8, !dbg !439, !tbaa !6
  %call396 = call i64 @HirDesugar.changes(i64 %ds395), !dbg !439
  %n_changes = alloca i64, align 8, !dbg !439
  store i64 %call396, ptr %n_changes, align 8, !dbg !439
    #dbg_declare(ptr %n_changes, !289, !DIExpression(), !440)
  %lowerer397 = load i64, ptr %lowerer, align 8, !dbg !441, !tbaa !6
  %call398 = call i64 @Lowerer.get_decl_count(i64 %lowerer397), !dbg !441
  %n_decls = alloca i64, align 8, !dbg !441
  store i64 %call398, ptr %n_decls, align 8, !dbg !441
    #dbg_declare(ptr %n_decls, !290, !DIExpression(), !442)
  %call399 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !441
  %call400 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !441
  %call401 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64)), !dbg !441
  %call402 = call i64 @__vela_i64_to_string(i64 %call398), !dbg !441
  %call403 = call i64 @println(i64 %call402), !dbg !441
  %call404 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !441
  %call405 = call i64 @__vela_i64_to_string(i64 %call396), !dbg !441
  %call406 = call i64 @println(i64 %call405), !dbg !441
  %s.ptr407 = inttoptr i64 %call57 to ptr, !dbg !441
  %field408 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr407, i32 0, i32 15, !dbg !441
  %dump_hir = load i64, ptr %field408, align 8, !dbg !441
  %cond409 = trunc i64 %dump_hir to i1, !dbg !441
  br i1 %cond409, label %then410, label %else411, !dbg !441

while.cond:                                       ; preds = %while.body, %then377
  %ei380 = load i64, ptr %ei, align 8, !dbg !435, !tbaa !6
  %lt381 = icmp slt i64 %ei380, %call373, !dbg !435
  %lt.i64382 = zext i1 %lt381 to i64, !dbg !435
  %cond383 = trunc i64 %lt.i64382 to i1, !dbg !435
  br i1 %cond383, label %while.body, label %while.end, !dbg !435

while.body:                                       ; preds = %while.cond
  %ei384 = load i64, ptr %ei, align 8, !dbg !435, !tbaa !6
  %idx = call i64 @List.__index(i64 %call372, i64 %ei384), !dbg !435
  %call385 = call i64 @eprintln(i64 %idx), !dbg !435
  %ei386 = load i64, ptr %ei, align 8, !dbg !436, !tbaa !6
  %add = add i64 %ei386, 1, !dbg !436
  store i64 %add, ptr %ei, align 8, !dbg !436, !tbaa !6
  br label %while.cond, !dbg !436

while.end:                                        ; preds = %while.cond
  %call387 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !436
  %call388 = call i64 @__libc_exit(i64 1), !dbg !436
  br label %merge379, !dbg !436

then410:                                          ; preds = %merge379
  %lowerer413 = load i64, ptr %lowerer, align 8, !dbg !441, !tbaa !6
  %ref414 = load ptr, ptr %lowerer, align 8, !dbg !441, !tbaa !227
  %call415 = call i64 @print_hir_decl_names(ptr %ref414), !dbg !441
  br label %merge412, !dbg !441

else411:                                          ; preds = %merge379
  br label %merge412, !dbg !441

merge412:                                         ; preds = %else411, %then410
  %ifval416 = phi i64 [ %call415, %then410 ], [ 0, %else411 ], !dbg !441
  ret i64 0, !dbg !432

then422:                                          ; preds = %merge363
  %struct425 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !443
  %field426 = getelementptr inbounds nuw { i64, i64 }, ptr %struct425, i32 0, i32 0, !dbg !443
  store i64 %input_path268, ptr %field426, align 8, !dbg !443
  %decls427 = load i64, ptr %decls, align 8, !dbg !443, !tbaa !6
  %field428 = getelementptr inbounds nuw { i64, i64 }, ptr %struct425, i32 0, i32 1, !dbg !443
  store i64 %decls427, ptr %field428, align 8, !dbg !443
  %struct.i64429 = ptrtoint ptr %struct425 to i64, !dbg !443
  %file430 = alloca i64, align 8, !dbg !443
  store i64 %struct.i64429, ptr %file430, align 8, !dbg !443
    #dbg_declare(ptr %file430, !291, !DIExpression(), !444)
  %call431 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !443
  %lowerer432 = alloca i64, align 8, !dbg !445
  %call433 = call i64 @Lowerer.new(), !dbg !445
  store i64 %call433, ptr %lowerer432, align 8, !dbg !445, !tbaa !6
    #dbg_declare(ptr %lowerer432, !292, !DIExpression(), !446)
  %lowerer434 = load i64, ptr %lowerer432, align 8, !dbg !445, !tbaa !6
  %call435 = call i64 @Lowerer.lower_file(i64 %lowerer434, i64 %struct.i64429), !dbg !445
  %lowerer436 = load i64, ptr %lowerer432, align 8, !dbg !447, !tbaa !6
  %call437 = call i64 @Lowerer.get_errors(i64 %lowerer436), !dbg !447
  %low_errors438 = alloca i64, align 8, !dbg !447
  store i64 %call437, ptr %low_errors438, align 8, !dbg !447
    #dbg_declare(ptr %low_errors438, !293, !DIExpression(), !448)
  %call439 = call i64 @List.len(i64 %call437), !dbg !449
  %low_err_count440 = alloca i64, align 8, !dbg !449
  store i64 %call439, ptr %low_err_count440, align 8, !dbg !449
    #dbg_declare(ptr %low_err_count440, !294, !DIExpression(), !450)
  %gt441 = icmp sgt i64 %call439, 0, !dbg !449
  %gt.i64442 = zext i1 %gt441 to i64, !dbg !449
  %cond443 = trunc i64 %gt.i64442 to i1, !dbg !449
  br i1 %cond443, label %then444, label %else445, !dbg !449

else423:                                          ; preds = %merge363
  br label %merge424, !dbg !451

merge424:                                         ; preds = %else423
  %s.ptr616 = inttoptr i64 %call57 to ptr, !dbg !451
  %field617 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr616, i32 0, i32 15, !dbg !451
  %dump_hir618 = load i64, ptr %field617, align 8, !dbg !451
  %cond619 = trunc i64 %dump_hir618 to i1, !dbg !451
  br i1 %cond619, label %then620, label %else621, !dbg !451

then444:                                          ; preds = %then422
  %ei447 = alloca i64, align 8, !dbg !452
  store i64 0, ptr %ei447, align 8, !dbg !452, !tbaa !6
    #dbg_declare(ptr %ei447, !295, !DIExpression(), !453)
  br label %while.cond448, !dbg !454

else445:                                          ; preds = %then422
  br label %merge446, !dbg !455

merge446:                                         ; preds = %else445, %while.end450
  %ifval462 = phi i64 [ %call461, %while.end450 ], [ 0, %else445 ], !dbg !455
  %call463 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64)), !dbg !455
  %fn_count = alloca i64, align 8, !dbg !456
  store i64 0, ptr %fn_count, align 8, !dbg !456, !tbaa !6
    #dbg_declare(ptr %fn_count, !296, !DIExpression(), !457)
  %total_blocks = alloca i64, align 8, !dbg !458
  store i64 0, ptr %total_blocks, align 8, !dbg !458, !tbaa !6
    #dbg_declare(ptr %total_blocks, !297, !DIExpression(), !459)
  %total_stmts = alloca i64, align 8, !dbg !460
  store i64 0, ptr %total_stmts, align 8, !dbg !460, !tbaa !6
    #dbg_declare(ptr %total_stmts, !298, !DIExpression(), !461)
  %lowerer464 = load i64, ptr %lowerer432, align 8, !dbg !462, !tbaa !6
  %call465 = call i64 @Lowerer.get_decl_count(i64 %lowerer464), !dbg !462
  %n_decls466 = alloca i64, align 8, !dbg !462
  store i64 %call465, ptr %n_decls466, align 8, !dbg !462
    #dbg_declare(ptr %n_decls466, !299, !DIExpression(), !463)
  %di = alloca i64, align 8, !dbg !464
  store i64 0, ptr %di, align 8, !dbg !464, !tbaa !6
    #dbg_declare(ptr %di, !300, !DIExpression(), !465)
  br label %while.cond467, !dbg !466

while.cond448:                                    ; preds = %while.body449, %then444
  %ei451 = load i64, ptr %ei447, align 8, !dbg !454, !tbaa !6
  %lt452 = icmp slt i64 %ei451, %call439, !dbg !454
  %lt.i64453 = zext i1 %lt452 to i64, !dbg !454
  %cond454 = trunc i64 %lt.i64453 to i1, !dbg !454
  br i1 %cond454, label %while.body449, label %while.end450, !dbg !454

while.body449:                                    ; preds = %while.cond448
  %ei455 = load i64, ptr %ei447, align 8, !dbg !454, !tbaa !6
  %idx456 = call i64 @List.__index(i64 %call437, i64 %ei455), !dbg !454
  %call457 = call i64 @eprintln(i64 %idx456), !dbg !454
  %ei458 = load i64, ptr %ei447, align 8, !dbg !455, !tbaa !6
  %add459 = add i64 %ei458, 1, !dbg !455
  store i64 %add459, ptr %ei447, align 8, !dbg !455, !tbaa !6
  br label %while.cond448, !dbg !455

while.end450:                                     ; preds = %while.cond448
  %call460 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64)), !dbg !455
  %call461 = call i64 @__libc_exit(i64 1), !dbg !455
  br label %merge446, !dbg !455

while.cond467:                                    ; preds = %match.end, %merge446
  %di470 = load i64, ptr %di, align 8, !dbg !466, !tbaa !6
  %lt471 = icmp slt i64 %di470, %call465, !dbg !466
  %lt.i64472 = zext i1 %lt471 to i64, !dbg !466
  %cond473 = trunc i64 %lt.i64472 to i1, !dbg !466
  br i1 %cond473, label %while.body468, label %while.end469, !dbg !466

while.body468:                                    ; preds = %while.cond467
  %lowerer474 = load i64, ptr %lowerer432, align 8, !dbg !467, !tbaa !6
  %di475 = load i64, ptr %di, align 8, !dbg !467, !tbaa !6
  %call476 = call i64 @Lowerer.get_decl(i64 %lowerer474, i64 %di475), !dbg !467
  %d = alloca i64, align 8, !dbg !467
  store i64 %call476, ptr %d, align 8, !dbg !467
    #dbg_declare(ptr %d, !301, !DIExpression(), !468)
  %match.res = alloca i64, align 8, !dbg !467
  store i64 0, ptr %match.res, align 8, !dbg !467
  %tag = and i64 %call476, 255, !dbg !467
  %match.cmp = icmp eq i64 %tag, 0, !dbg !467
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !467

while.end469:                                     ; preds = %while.cond467
  %call527 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64)), !dbg !469
  %call528 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64)), !dbg !469
  %cfg_total_loops = alloca i64, align 8, !dbg !470
  store i64 0, ptr %cfg_total_loops, align 8, !dbg !470, !tbaa !6
    #dbg_declare(ptr %cfg_total_loops, !304, !DIExpression(), !471)
  %cfg_total_reachable = alloca i64, align 8, !dbg !472
  store i64 0, ptr %cfg_total_reachable, align 8, !dbg !472, !tbaa !6
    #dbg_declare(ptr %cfg_total_reachable, !305, !DIExpression(), !473)
  store i64 0, ptr %di, align 8, !dbg !474, !tbaa !6
  br label %while.cond529, !dbg !475

match.end:                                        ; preds = %match.arm522, %match.next520, %match.arm518, %match.arm514, %match.arm510, %merge495
  %match.val = load i64, ptr %match.res, align 8, !dbg !476
  %di525 = load i64, ptr %di, align 8, !dbg !469, !tbaa !6
  %add526 = add i64 %di525, 1, !dbg !469
  store i64 %add526, ptr %di, align 8, !dbg !469, !tbaa !6
  br label %while.cond467, !dbg !469

match.arm:                                        ; preds = %while.body468
  %payload = ashr i64 %call476, 8, !dbg !467
  %call477 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64)), !dbg !467
  %s.ptr478 = inttoptr i64 %payload to ptr, !dbg !467
  %field479 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr478, i32 0, i32 0, !dbg !467
  %name = load i64, ptr %field479, align 8, !dbg !467
  %call480 = call i64 @eprintln(i64 %name), !dbg !467
  %call481 = call i64 @mir_build(i64 %payload), !dbg !467
  %call482 = call i64 @mir_result_blocks(), !dbg !477
  %bcount = alloca i64, align 8, !dbg !477
  store i64 %call482, ptr %bcount, align 8, !dbg !477
    #dbg_declare(ptr %bcount, !302, !DIExpression(), !478)
  %call483 = call i64 @mir_result_stmts(), !dbg !479
  %scount = alloca i64, align 8, !dbg !479
  store i64 %call483, ptr %scount, align 8, !dbg !479
    #dbg_declare(ptr %scount, !303, !DIExpression(), !480)
  %fn_count484 = load i64, ptr %fn_count, align 8, !dbg !481, !tbaa !6
  %add485 = add i64 %fn_count484, 1, !dbg !481
  store i64 %add485, ptr %fn_count, align 8, !dbg !481, !tbaa !6
  %total_blocks486 = load i64, ptr %total_blocks, align 8, !dbg !482, !tbaa !6
  %add487 = add i64 %total_blocks486, %call482, !dbg !482
  store i64 %add487, ptr %total_blocks, align 8, !dbg !482, !tbaa !6
  %total_stmts488 = load i64, ptr %total_stmts, align 8, !dbg !476, !tbaa !6
  %add489 = add i64 %total_stmts488, %call483, !dbg !476
  store i64 %add489, ptr %total_stmts, align 8, !dbg !476, !tbaa !6
  %s.ptr490 = inttoptr i64 %call57 to ptr, !dbg !476
  %field491 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr490, i32 0, i32 16, !dbg !476
  %dump_mir = load i64, ptr %field491, align 8, !dbg !476
  %cond492 = trunc i64 %dump_mir to i1, !dbg !476
  br i1 %cond492, label %then493, label %else494, !dbg !476

match.next:                                       ; preds = %while.body468
  %match.cmp511 = icmp eq i64 %tag, 1, !dbg !476
  br i1 %match.cmp511, label %match.arm510, label %match.next512, !dbg !476

then493:                                          ; preds = %match.arm
  %call496 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64)), !dbg !476
  %call497 = call i64 @mir_result_fn_name(), !dbg !476
  %call498 = call i64 @eprint(i64 %call497), !dbg !476
  %call499 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64)), !dbg !476
  %call500 = call i64 @__vela_i64_to_string(i64 %call482), !dbg !476
  %call501 = call i64 @eprint(i64 %call500), !dbg !476
  %call502 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64)), !dbg !476
  %call503 = call i64 @mir_result_locals(), !dbg !476
  %call504 = call i64 @__vela_i64_to_string(i64 %call503), !dbg !476
  %call505 = call i64 @eprint(i64 %call504), !dbg !476
  %call506 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64)), !dbg !476
  %call507 = call i64 @__vela_i64_to_string(i64 %call483), !dbg !476
  %call508 = call i64 @eprintln(i64 %call507), !dbg !476
  br label %merge495, !dbg !476

else494:                                          ; preds = %match.arm
  br label %merge495, !dbg !476

merge495:                                         ; preds = %else494, %then493
  %ifval509 = phi i64 [ %call508, %then493 ], [ 0, %else494 ], !dbg !476
  store i64 %ifval509, ptr %match.res, align 8, !dbg !476
  br label %match.end, !dbg !476

match.arm510:                                     ; preds = %match.next
  %payload513 = ashr i64 %call476, 8, !dbg !476
  br label %match.end, !dbg !476

match.next512:                                    ; preds = %match.next
  %match.cmp515 = icmp eq i64 %tag, 2, !dbg !476
  br i1 %match.cmp515, label %match.arm514, label %match.next516, !dbg !476

match.arm514:                                     ; preds = %match.next512
  %payload517 = ashr i64 %call476, 8, !dbg !476
  br label %match.end, !dbg !476

match.next516:                                    ; preds = %match.next512
  %match.cmp519 = icmp eq i64 %tag, 3, !dbg !476
  br i1 %match.cmp519, label %match.arm518, label %match.next520, !dbg !476

match.arm518:                                     ; preds = %match.next516
  %payload521 = ashr i64 %call476, 8, !dbg !476
  br label %match.end, !dbg !476

match.next520:                                    ; preds = %match.next516
  %match.cmp523 = icmp eq i64 %tag, 4, !dbg !476
  br i1 %match.cmp523, label %match.arm522, label %match.end, !dbg !476

match.arm522:                                     ; preds = %match.next520
  %payload524 = ashr i64 %call476, 8, !dbg !476
  br label %match.end, !dbg !476

while.cond529:                                    ; preds = %match.end542, %while.end469
  %di532 = load i64, ptr %di, align 8, !dbg !475, !tbaa !6
  %lt533 = icmp slt i64 %di532, %call465, !dbg !475
  %lt.i64534 = zext i1 %lt533 to i64, !dbg !475
  %cond535 = trunc i64 %lt.i64534 to i1, !dbg !475
  br i1 %cond535, label %while.body530, label %while.end531, !dbg !475

while.body530:                                    ; preds = %while.cond529
  %lowerer536 = load i64, ptr %lowerer432, align 8, !dbg !483, !tbaa !6
  %di537 = load i64, ptr %di, align 8, !dbg !483, !tbaa !6
  %call538 = call i64 @Lowerer.get_decl(i64 %lowerer536, i64 %di537), !dbg !483
  %d539 = alloca i64, align 8, !dbg !483
  store i64 %call538, ptr %d539, align 8, !dbg !483
    #dbg_declare(ptr %d539, !306, !DIExpression(), !484)
  %match.res540 = alloca i64, align 8, !dbg !483
  store i64 0, ptr %match.res540, align 8, !dbg !483
  %tag541 = and i64 %call538, 255, !dbg !483
  %match.cmp544 = icmp eq i64 %tag541, 0, !dbg !483
  br i1 %match.cmp544, label %match.arm543, label %match.next545, !dbg !483

while.end531:                                     ; preds = %while.cond529
  %call595 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64)), !dbg !485
  %call596 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64)), !dbg !485
  %fn_count597 = load i64, ptr %fn_count, align 8, !dbg !485, !tbaa !6
  %call598 = call i64 @__vela_i64_to_string(i64 %fn_count597), !dbg !485
  %call599 = call i64 @println(i64 %call598), !dbg !485
  %call600 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.155, i32 0, i32 1) to i64)), !dbg !485
  %total_blocks601 = load i64, ptr %total_blocks, align 8, !dbg !485, !tbaa !6
  %call602 = call i64 @__vela_i64_to_string(i64 %total_blocks601), !dbg !485
  %call603 = call i64 @println(i64 %call602), !dbg !485
  %call604 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.156, i32 0, i32 1) to i64)), !dbg !485
  %total_stmts605 = load i64, ptr %total_stmts, align 8, !dbg !485, !tbaa !6
  %call606 = call i64 @__vela_i64_to_string(i64 %total_stmts605), !dbg !485
  %call607 = call i64 @println(i64 %call606), !dbg !485
  %call608 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.157, i32 0, i32 1) to i64)), !dbg !485
  %cfg_total_loops609 = load i64, ptr %cfg_total_loops, align 8, !dbg !485, !tbaa !6
  %call610 = call i64 @__vela_i64_to_string(i64 %cfg_total_loops609), !dbg !485
  %call611 = call i64 @println(i64 %call610), !dbg !485
  %call612 = call i64 @print(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.158, i32 0, i32 1) to i64)), !dbg !485
  %cfg_total_reachable613 = load i64, ptr %cfg_total_reachable, align 8, !dbg !485, !tbaa !6
  %call614 = call i64 @__vela_i64_to_string(i64 %cfg_total_reachable613), !dbg !485
  %call615 = call i64 @println(i64 %call614), !dbg !485
  ret i64 0, !dbg !451

match.end542:                                     ; preds = %match.arm589, %match.next587, %match.arm585, %match.arm581, %match.arm577, %merge560
  %match.val592 = load i64, ptr %match.res540, align 8, !dbg !486
  %di593 = load i64, ptr %di, align 8, !dbg !485, !tbaa !6
  %add594 = add i64 %di593, 1, !dbg !485
  store i64 %add594, ptr %di, align 8, !dbg !485, !tbaa !6
  br label %while.cond529, !dbg !485

match.arm543:                                     ; preds = %while.body530
  %payload546 = ashr i64 %call538, 8, !dbg !483
  %call547 = call i64 @mir_build_and_cfg(i64 %payload546), !dbg !483
  %cfg_total_loops548 = load i64, ptr %cfg_total_loops, align 8, !dbg !487, !tbaa !6
  %call549 = call i64 @cfg_result_loops(), !dbg !487
  %add550 = add i64 %cfg_total_loops548, %call549, !dbg !487
  store i64 %add550, ptr %cfg_total_loops, align 8, !dbg !487, !tbaa !6
  %cfg_total_reachable551 = load i64, ptr %cfg_total_reachable, align 8, !dbg !486, !tbaa !6
  %call552 = call i64 @cfg_result_reachable(), !dbg !486
  %add553 = add i64 %cfg_total_reachable551, %call552, !dbg !486
  store i64 %add553, ptr %cfg_total_reachable, align 8, !dbg !486, !tbaa !6
  %s.ptr554 = inttoptr i64 %call57 to ptr, !dbg !486
  %field555 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr554, i32 0, i32 16, !dbg !486
  %dump_mir556 = load i64, ptr %field555, align 8, !dbg !486
  %cond557 = trunc i64 %dump_mir556 to i1, !dbg !486
  br i1 %cond557, label %then558, label %else559, !dbg !486

match.next545:                                    ; preds = %while.body530
  %match.cmp578 = icmp eq i64 %tag541, 1, !dbg !486
  br i1 %match.cmp578, label %match.arm577, label %match.next579, !dbg !486

then558:                                          ; preds = %match.arm543
  %call561 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64)), !dbg !486
  %call562 = call i64 @mir_result_fn_name(), !dbg !486
  %call563 = call i64 @eprint(i64 %call562), !dbg !486
  %call564 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64)), !dbg !486
  %call565 = call i64 @cfg_result_reachable(), !dbg !486
  %call566 = call i64 @__vela_i64_to_string(i64 %call565), !dbg !486
  %call567 = call i64 @eprint(i64 %call566), !dbg !486
  %call568 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64)), !dbg !486
  %call569 = call i64 @cfg_result_blocks(), !dbg !486
  %call570 = call i64 @__vela_i64_to_string(i64 %call569), !dbg !486
  %call571 = call i64 @eprint(i64 %call570), !dbg !486
  %call572 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64)), !dbg !486
  %call573 = call i64 @cfg_result_loops(), !dbg !486
  %call574 = call i64 @__vela_i64_to_string(i64 %call573), !dbg !486
  %call575 = call i64 @eprintln(i64 %call574), !dbg !486
  br label %merge560, !dbg !486

else559:                                          ; preds = %match.arm543
  br label %merge560, !dbg !486

merge560:                                         ; preds = %else559, %then558
  %ifval576 = phi i64 [ %call575, %then558 ], [ 0, %else559 ], !dbg !486
  store i64 %ifval576, ptr %match.res540, align 8, !dbg !486
  br label %match.end542, !dbg !486

match.arm577:                                     ; preds = %match.next545
  %payload580 = ashr i64 %call538, 8, !dbg !486
  br label %match.end542, !dbg !486

match.next579:                                    ; preds = %match.next545
  %match.cmp582 = icmp eq i64 %tag541, 2, !dbg !486
  br i1 %match.cmp582, label %match.arm581, label %match.next583, !dbg !486

match.arm581:                                     ; preds = %match.next579
  %payload584 = ashr i64 %call538, 8, !dbg !486
  br label %match.end542, !dbg !486

match.next583:                                    ; preds = %match.next579
  %match.cmp586 = icmp eq i64 %tag541, 3, !dbg !486
  br i1 %match.cmp586, label %match.arm585, label %match.next587, !dbg !486

match.arm585:                                     ; preds = %match.next583
  %payload588 = ashr i64 %call538, 8, !dbg !486
  br label %match.end542, !dbg !486

match.next587:                                    ; preds = %match.next583
  %match.cmp590 = icmp eq i64 %tag541, 4, !dbg !486
  br i1 %match.cmp590, label %match.arm589, label %match.end542, !dbg !486

match.arm589:                                     ; preds = %match.next587
  %payload591 = ashr i64 %call538, 8, !dbg !486
  br label %match.end542, !dbg !486

then620:                                          ; preds = %merge424
  %struct623 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !488
  %field624 = getelementptr inbounds nuw { i64, i64 }, ptr %struct623, i32 0, i32 0, !dbg !488
  store i64 %input_path268, ptr %field624, align 8, !dbg !488
  %decls625 = load i64, ptr %decls, align 8, !dbg !488, !tbaa !6
  %field626 = getelementptr inbounds nuw { i64, i64 }, ptr %struct623, i32 0, i32 1, !dbg !488
  store i64 %decls625, ptr %field626, align 8, !dbg !488
  %struct.i64627 = ptrtoint ptr %struct623 to i64, !dbg !488
  %file628 = alloca i64, align 8, !dbg !488
  store i64 %struct.i64627, ptr %file628, align 8, !dbg !488
    #dbg_declare(ptr %file628, !307, !DIExpression(), !489)
  %lowerer629 = alloca i64, align 8, !dbg !490
  %call630 = call i64 @Lowerer.new(), !dbg !490
  store i64 %call630, ptr %lowerer629, align 8, !dbg !490, !tbaa !6
    #dbg_declare(ptr %lowerer629, !308, !DIExpression(), !491)
  %lowerer631 = load i64, ptr %lowerer629, align 8, !dbg !490, !tbaa !6
  %call632 = call i64 @Lowerer.lower_file(i64 %lowerer631, i64 %struct.i64627), !dbg !490
  %lowerer633 = load i64, ptr %lowerer629, align 8, !dbg !490, !tbaa !6
  %ref634 = load ptr, ptr %lowerer629, align 8, !dbg !490, !tbaa !227
  %call635 = call i64 @print_hir_decl_names(ptr %ref634), !dbg !490
  br label %merge622, !dbg !490

else621:                                          ; preds = %merge424
  br label %merge622, !dbg !490

merge622:                                         ; preds = %else621, %then620
  %ifval636 = phi i64 [ %call635, %then620 ], [ 0, %else621 ], !dbg !490
  %s.ptr637 = inttoptr i64 %call57 to ptr, !dbg !490
  %field638 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr637, i32 0, i32 16, !dbg !490
  %dump_mir639 = load i64, ptr %field638, align 8, !dbg !490
  %cond640 = trunc i64 %dump_mir639 to i1, !dbg !490
  br i1 %cond640, label %then641, label %else642, !dbg !490

then641:                                          ; preds = %merge622
  %struct644 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !492
  %field645 = getelementptr inbounds nuw { i64, i64 }, ptr %struct644, i32 0, i32 0, !dbg !492
  store i64 %input_path268, ptr %field645, align 8, !dbg !492
  %decls646 = load i64, ptr %decls, align 8, !dbg !492, !tbaa !6
  %field647 = getelementptr inbounds nuw { i64, i64 }, ptr %struct644, i32 0, i32 1, !dbg !492
  store i64 %decls646, ptr %field647, align 8, !dbg !492
  %struct.i64648 = ptrtoint ptr %struct644 to i64, !dbg !492
  %file649 = alloca i64, align 8, !dbg !492
  store i64 %struct.i64648, ptr %file649, align 8, !dbg !492
    #dbg_declare(ptr %file649, !309, !DIExpression(), !493)
  %lowerer650 = alloca i64, align 8, !dbg !494
  %call651 = call i64 @Lowerer.new(), !dbg !494
  store i64 %call651, ptr %lowerer650, align 8, !dbg !494, !tbaa !6
    #dbg_declare(ptr %lowerer650, !310, !DIExpression(), !495)
  %lowerer652 = load i64, ptr %lowerer650, align 8, !dbg !494, !tbaa !6
  %call653 = call i64 @Lowerer.lower_file(i64 %lowerer652, i64 %struct.i64648), !dbg !494
  %lowerer654 = load i64, ptr %lowerer650, align 8, !dbg !496, !tbaa !6
  %call655 = call i64 @Lowerer.get_decl_count(i64 %lowerer654), !dbg !496
  %n_decls656 = alloca i64, align 8, !dbg !496
  store i64 %call655, ptr %n_decls656, align 8, !dbg !496
    #dbg_declare(ptr %n_decls656, !311, !DIExpression(), !497)
  %di657 = alloca i64, align 8, !dbg !498
  store i64 0, ptr %di657, align 8, !dbg !498, !tbaa !6
    #dbg_declare(ptr %di657, !312, !DIExpression(), !499)
  br label %while.cond658, !dbg !500

else642:                                          ; preds = %merge622
  br label %merge643, !dbg !501

merge643:                                         ; preds = %else642, %while.end660
  %ifval710 = phi i64 [ 0, %while.end660 ], [ 0, %else642 ], !dbg !501
  %s.ptr711 = inttoptr i64 %call57 to ptr, !dbg !501
  %field712 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr711, i32 0, i32 14, !dbg !501
  %check_only713 = load i64, ptr %field712, align 8, !dbg !501
  %cond714 = trunc i64 %check_only713 to i1, !dbg !501
  br i1 %cond714, label %then715, label %else716, !dbg !501

while.cond658:                                    ; preds = %match.end671, %then641
  %di661 = load i64, ptr %di657, align 8, !dbg !500, !tbaa !6
  %lt662 = icmp slt i64 %di661, %call655, !dbg !500
  %lt.i64663 = zext i1 %lt662 to i64, !dbg !500
  %cond664 = trunc i64 %lt.i64663 to i1, !dbg !500
  br i1 %cond664, label %while.body659, label %while.end660, !dbg !500

while.body659:                                    ; preds = %while.cond658
  %lowerer665 = load i64, ptr %lowerer650, align 8, !dbg !502, !tbaa !6
  %di666 = load i64, ptr %di657, align 8, !dbg !502, !tbaa !6
  %call667 = call i64 @Lowerer.get_decl(i64 %lowerer665, i64 %di666), !dbg !502
  %d668 = alloca i64, align 8, !dbg !502
  store i64 %call667, ptr %d668, align 8, !dbg !502
    #dbg_declare(ptr %d668, !313, !DIExpression(), !503)
  %match.res669 = alloca i64, align 8, !dbg !502
  store i64 0, ptr %match.res669, align 8, !dbg !502
  %tag670 = and i64 %call667, 255, !dbg !502
  %match.cmp673 = icmp eq i64 %tag670, 0, !dbg !502
  br i1 %match.cmp673, label %match.arm672, label %match.next674, !dbg !502

while.end660:                                     ; preds = %while.cond658
  br label %merge643, !dbg !501

match.end671:                                     ; preds = %match.arm704, %match.next702, %match.arm700, %match.arm696, %match.arm692, %match.arm672
  %match.val707 = load i64, ptr %match.res669, align 8, !dbg !502
  %di708 = load i64, ptr %di657, align 8, !dbg !501, !tbaa !6
  %add709 = add i64 %di708, 1, !dbg !501
  store i64 %add709, ptr %di657, align 8, !dbg !501, !tbaa !6
  br label %while.cond658, !dbg !501

match.arm672:                                     ; preds = %while.body659
  %payload675 = ashr i64 %call667, 8, !dbg !502
  %call676 = call i64 @mir_build(i64 %payload675), !dbg !502
  %call677 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.159, i32 0, i32 1) to i64)), !dbg !502
  %call678 = call i64 @mir_result_fn_name(), !dbg !502
  %call679 = call i64 @eprint(i64 %call678), !dbg !502
  %call680 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.160, i32 0, i32 1) to i64)), !dbg !502
  %call681 = call i64 @mir_result_blocks(), !dbg !502
  %call682 = call i64 @__vela_i64_to_string(i64 %call681), !dbg !502
  %call683 = call i64 @eprint(i64 %call682), !dbg !502
  %call684 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.161, i32 0, i32 1) to i64)), !dbg !502
  %call685 = call i64 @mir_result_locals(), !dbg !502
  %call686 = call i64 @__vela_i64_to_string(i64 %call685), !dbg !502
  %call687 = call i64 @eprint(i64 %call686), !dbg !502
  %call688 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.162, i32 0, i32 1) to i64)), !dbg !502
  %call689 = call i64 @mir_result_stmts(), !dbg !502
  %call690 = call i64 @__vela_i64_to_string(i64 %call689), !dbg !502
  %call691 = call i64 @eprintln(i64 %call690), !dbg !502
  store i64 %call691, ptr %match.res669, align 8, !dbg !502
  br label %match.end671, !dbg !502

match.next674:                                    ; preds = %while.body659
  %match.cmp693 = icmp eq i64 %tag670, 1, !dbg !502
  br i1 %match.cmp693, label %match.arm692, label %match.next694, !dbg !502

match.arm692:                                     ; preds = %match.next674
  %payload695 = ashr i64 %call667, 8, !dbg !502
  br label %match.end671, !dbg !502

match.next694:                                    ; preds = %match.next674
  %match.cmp697 = icmp eq i64 %tag670, 2, !dbg !502
  br i1 %match.cmp697, label %match.arm696, label %match.next698, !dbg !502

match.arm696:                                     ; preds = %match.next694
  %payload699 = ashr i64 %call667, 8, !dbg !502
  br label %match.end671, !dbg !502

match.next698:                                    ; preds = %match.next694
  %match.cmp701 = icmp eq i64 %tag670, 3, !dbg !502
  br i1 %match.cmp701, label %match.arm700, label %match.next702, !dbg !502

match.arm700:                                     ; preds = %match.next698
  %payload703 = ashr i64 %call667, 8, !dbg !502
  br label %match.end671, !dbg !502

match.next702:                                    ; preds = %match.next698
  %match.cmp705 = icmp eq i64 %tag670, 4, !dbg !502
  br i1 %match.cmp705, label %match.arm704, label %match.end671, !dbg !502

match.arm704:                                     ; preds = %match.next702
  %payload706 = ashr i64 %call667, 8, !dbg !502
  br label %match.end671, !dbg !502

then715:                                          ; preds = %merge643
  %call718 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.163, i32 0, i32 1) to i64)), !dbg !501
  %parse_total719 = load i64, ptr %parse_total, align 8, !dbg !501, !tbaa !6
  %call720 = call i64 @__vela_i64_to_string(i64 %parse_total719), !dbg !501
  %call721 = call i64 @eprint(i64 %call720), !dbg !501
  %call722 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.164, i32 0, i32 1) to i64)), !dbg !501
  %struct723 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !504
  %field724 = getelementptr inbounds nuw { i64, i64 }, ptr %struct723, i32 0, i32 0, !dbg !504
  store i64 %input_path268, ptr %field724, align 8, !dbg !504
  %decls725 = load i64, ptr %decls, align 8, !dbg !504, !tbaa !6
  %field726 = getelementptr inbounds nuw { i64, i64 }, ptr %struct723, i32 0, i32 1, !dbg !504
  store i64 %decls725, ptr %field726, align 8, !dbg !504
  %struct.i64727 = ptrtoint ptr %struct723 to i64, !dbg !504
  %file728 = alloca i64, align 8, !dbg !504
  store i64 %struct.i64727, ptr %file728, align 8, !dbg !504
    #dbg_declare(ptr %file728, !314, !DIExpression(), !505)
  %chk = alloca i64, align 8, !dbg !506
  %call729 = call i64 @Checker.new(), !dbg !506
  store i64 %call729, ptr %chk, align 8, !dbg !506, !tbaa !6
    #dbg_declare(ptr %chk, !315, !DIExpression(), !507)
  %s.ptr730 = inttoptr i64 %call57 to ptr, !dbg !506
  %field731 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr730, i32 0, i32 6, !dbg !506
  %target_triple732 = load i64, ptr %field731, align 8, !dbg !506
  %streq733 = call i64 @str_eq(i64 %target_triple732, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.165, i32 0, i32 1) to i64)), !dbg !506
  %strne.cmp734 = icmp eq i64 %streq733, 0, !dbg !506
  %strne735 = zext i1 %strne.cmp734 to i64, !dbg !506
  %cond736 = trunc i64 %strne735 to i1, !dbg !506
  br i1 %cond736, label %then737, label %else738, !dbg !506

else716:                                          ; preds = %merge643
  br label %merge717, !dbg !508

merge717:                                         ; preds = %else716
  %total_phases = alloca i64, align 8, !dbg !509
  store i64 2, ptr %total_phases, align 8, !dbg !509, !tbaa !6
    #dbg_declare(ptr %total_phases, !324, !DIExpression(), !510)
  %run_hir = alloca i64, align 8, !dbg !511
  store i64 0, ptr %run_hir, align 8, !dbg !511, !tbaa !6
    #dbg_declare(ptr %run_hir, !325, !DIExpression(), !512)
  %s.ptr800 = inttoptr i64 %call57 to ptr, !dbg !511
  %field801 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr800, i32 0, i32 18, !dbg !511
  %enable_hir802 = load i64, ptr %field801, align 8, !dbg !511
  %cond803 = trunc i64 %enable_hir802 to i1, !dbg !511
  br i1 %cond803, label %then804, label %else805, !dbg !511

then737:                                          ; preds = %then715
  %chk740 = load i64, ptr %chk, align 8, !dbg !506, !tbaa !6
  %ref741 = load ptr, ptr %chk, align 8, !dbg !506, !tbaa !227
  %s.ptr742 = inttoptr i64 %call57 to ptr, !dbg !506
  %field743 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr742, i32 0, i32 6, !dbg !506
  %target_triple744 = load i64, ptr %field743, align 8, !dbg !506
  %call745 = call i64 @Checker.set_target(ptr %ref741, i64 %target_triple744), !dbg !506
  br label %merge739, !dbg !506

else738:                                          ; preds = %then715
  br label %merge739, !dbg !506

merge739:                                         ; preds = %else738, %then737
  %ifval746 = phi i64 [ %call745, %then737 ], [ 0, %else738 ], !dbg !506
  %chk747 = load i64, ptr %chk, align 8, !dbg !506, !tbaa !6
  %ref748 = load ptr, ptr %chk, align 8, !dbg !506, !tbaa !227
  %call749 = call i64 @Checker.check(ptr %ref748, i64 %struct.i64727), !dbg !506
  %chk750 = load i64, ptr %chk, align 8, !dbg !513, !tbaa !6
  %ref751 = load ptr, ptr %chk, align 8, !dbg !513, !tbaa !227
  %call752 = call i64 @Checker.get_warnings(ptr %ref751), !dbg !513
  %warnings = alloca i64, align 8, !dbg !513
  store i64 %call752, ptr %warnings, align 8, !dbg !513
    #dbg_declare(ptr %warnings, !316, !DIExpression(), !514)
  %call753 = call i64 @List.len(i64 %call752), !dbg !515
  %warn_count = alloca i64, align 8, !dbg !515
  store i64 %call753, ptr %warn_count, align 8, !dbg !515
    #dbg_declare(ptr %warn_count, !317, !DIExpression(), !516)
  %gt754 = icmp sgt i64 %call753, 0, !dbg !515
  %gt.i64755 = zext i1 %gt754 to i64, !dbg !515
  %cond756 = trunc i64 %gt.i64755 to i1, !dbg !515
  br i1 %cond756, label %then757, label %else758, !dbg !515

then757:                                          ; preds = %merge739
  %wi = alloca i64, align 8, !dbg !517
  store i64 0, ptr %wi, align 8, !dbg !517, !tbaa !6
    #dbg_declare(ptr %wi, !318, !DIExpression(), !518)
  br label %while.cond760, !dbg !519

else758:                                          ; preds = %merge739
  br label %merge759, !dbg !520

merge759:                                         ; preds = %else758, %while.end762
  %ifval772 = phi i64 [ 0, %while.end762 ], [ 0, %else758 ], !dbg !520
  %chk773 = load i64, ptr %chk, align 8, !dbg !521, !tbaa !6
  %ref774 = load ptr, ptr %chk, align 8, !dbg !521, !tbaa !227
  %call775 = call i64 @Checker.get_errors(ptr %ref774), !dbg !521
  %errors = alloca i64, align 8, !dbg !521
  store i64 %call775, ptr %errors, align 8, !dbg !521
    #dbg_declare(ptr %errors, !320, !DIExpression(), !522)
  %call776 = call i64 @List.len(i64 %call775), !dbg !523
  %err_count = alloca i64, align 8, !dbg !523
  store i64 %call776, ptr %err_count, align 8, !dbg !523
    #dbg_declare(ptr %err_count, !321, !DIExpression(), !524)
  %gt777 = icmp sgt i64 %call776, 0, !dbg !523
  %gt.i64778 = zext i1 %gt777 to i64, !dbg !523
  %cond779 = trunc i64 %gt.i64778 to i1, !dbg !523
  br i1 %cond779, label %then780, label %else781, !dbg !523

while.cond760:                                    ; preds = %while.body761, %then757
  %wi763 = load i64, ptr %wi, align 8, !dbg !519, !tbaa !6
  %lt764 = icmp slt i64 %wi763, %call753, !dbg !519
  %lt.i64765 = zext i1 %lt764 to i64, !dbg !519
  %cond766 = trunc i64 %lt.i64765 to i1, !dbg !519
  br i1 %cond766, label %while.body761, label %while.end762, !dbg !519

while.body761:                                    ; preds = %while.cond760
  %wi767 = load i64, ptr %wi, align 8, !dbg !525, !tbaa !6
  %idx768 = call i64 @List.__index(i64 %call752, i64 %wi767), !dbg !525
  %wmsg = alloca i64, align 8, !dbg !525
  store i64 %idx768, ptr %wmsg, align 8, !dbg !525
    #dbg_declare(ptr %wmsg, !319, !DIExpression(), !526)
  %call769 = call i64 @eprintln(i64 %idx768), !dbg !525
  %wi770 = load i64, ptr %wi, align 8, !dbg !520, !tbaa !6
  %add771 = add i64 %wi770, 1, !dbg !520
  store i64 %add771, ptr %wi, align 8, !dbg !520, !tbaa !6
  br label %while.cond760, !dbg !520

while.end762:                                     ; preds = %while.cond760
  br label %merge759, !dbg !520

then780:                                          ; preds = %merge759
  %ei783 = alloca i64, align 8, !dbg !527
  store i64 0, ptr %ei783, align 8, !dbg !527, !tbaa !6
    #dbg_declare(ptr %ei783, !322, !DIExpression(), !528)
  br label %while.cond784, !dbg !529

else781:                                          ; preds = %merge759
  br label %merge782, !dbg !530

merge782:                                         ; preds = %else781, %while.end786
  %ifval798 = phi i64 [ %call797, %while.end786 ], [ 0, %else781 ], !dbg !530
  %call799 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.167, i32 0, i32 1) to i64)), !dbg !530
  ret i64 0, !dbg !508

while.cond784:                                    ; preds = %while.body785, %then780
  %ei787 = load i64, ptr %ei783, align 8, !dbg !529, !tbaa !6
  %lt788 = icmp slt i64 %ei787, %call776, !dbg !529
  %lt.i64789 = zext i1 %lt788 to i64, !dbg !529
  %cond790 = trunc i64 %lt.i64789 to i1, !dbg !529
  br i1 %cond790, label %while.body785, label %while.end786, !dbg !529

while.body785:                                    ; preds = %while.cond784
  %ei791 = load i64, ptr %ei783, align 8, !dbg !531, !tbaa !6
  %idx792 = call i64 @List.__index(i64 %call775, i64 %ei791), !dbg !531
  %msg = alloca i64, align 8, !dbg !531
  store i64 %idx792, ptr %msg, align 8, !dbg !531
    #dbg_declare(ptr %msg, !323, !DIExpression(), !532)
  %call793 = call i64 @eprintln(i64 %idx792), !dbg !531
  %ei794 = load i64, ptr %ei783, align 8, !dbg !530, !tbaa !6
  %add795 = add i64 %ei794, 1, !dbg !530
  store i64 %add795, ptr %ei783, align 8, !dbg !530, !tbaa !6
  br label %while.cond784, !dbg !530

while.end786:                                     ; preds = %while.cond784
  %call796 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.166, i32 0, i32 1) to i64)), !dbg !530
  %call797 = call i64 @__libc_exit(i64 1), !dbg !530
  br label %merge782, !dbg !530

then804:                                          ; preds = %merge717
  store i64 1, ptr %run_hir, align 8, !dbg !533, !tbaa !6
  store i64 3, ptr %total_phases, align 8, !dbg !534, !tbaa !6
  br label %merge806, !dbg !534

else805:                                          ; preds = %merge717
  br label %merge806, !dbg !534

merge806:                                         ; preds = %else805, %then804
  %ifval807 = phi i64 [ 3, %then804 ], [ 0, %else805 ], !dbg !534
  %s.ptr808 = inttoptr i64 %call57 to ptr, !dbg !534
  %field809 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr808, i32 0, i32 19, !dbg !534
  %enable_mir810 = load i64, ptr %field809, align 8, !dbg !534
  %cond811 = trunc i64 %enable_mir810 to i1, !dbg !534
  br i1 %cond811, label %then812, label %else813, !dbg !534

then812:                                          ; preds = %merge806
  store i64 1, ptr %run_hir, align 8, !dbg !535, !tbaa !6
  store i64 4, ptr %total_phases, align 8, !dbg !536, !tbaa !6
  br label %merge814, !dbg !536

else813:                                          ; preds = %merge806
  br label %merge814, !dbg !536

merge814:                                         ; preds = %else813, %then812
  %ifval815 = phi i64 [ 4, %then812 ], [ 0, %else813 ], !dbg !536
  %run_hir816 = load i64, ptr %run_hir, align 8, !dbg !536, !tbaa !6
  %eq817 = icmp eq i64 %run_hir816, 1, !dbg !536
  %eq.i64818 = zext i1 %eq817 to i64, !dbg !536
  %cond819 = trunc i64 %eq.i64818 to i1, !dbg !536
  br i1 %cond819, label %then820, label %else821, !dbg !536

then820:                                          ; preds = %merge814
  %call823 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.168, i32 0, i32 1) to i64)), !dbg !536
  %total_phases824 = load i64, ptr %total_phases, align 8, !dbg !536, !tbaa !6
  %call825 = call i64 @__vela_i64_to_string(i64 %total_phases824), !dbg !536
  %call826 = call i64 @eprint(i64 %call825), !dbg !536
  %call827 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.169, i32 0, i32 1) to i64)), !dbg !536
  %struct828 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !537
  %field829 = getelementptr inbounds nuw { i64, i64 }, ptr %struct828, i32 0, i32 0, !dbg !537
  store i64 %input_path268, ptr %field829, align 8, !dbg !537
  %decls830 = load i64, ptr %decls, align 8, !dbg !537, !tbaa !6
  %field831 = getelementptr inbounds nuw { i64, i64 }, ptr %struct828, i32 0, i32 1, !dbg !537
  store i64 %decls830, ptr %field831, align 8, !dbg !537
  %struct.i64832 = ptrtoint ptr %struct828 to i64, !dbg !537
  %hir_file = alloca i64, align 8, !dbg !537
  store i64 %struct.i64832, ptr %hir_file, align 8, !dbg !537
    #dbg_declare(ptr %hir_file, !326, !DIExpression(), !538)
  %lowerer833 = alloca i64, align 8, !dbg !539
  %call834 = call i64 @Lowerer.new(), !dbg !539
  store i64 %call834, ptr %lowerer833, align 8, !dbg !539, !tbaa !6
    #dbg_declare(ptr %lowerer833, !327, !DIExpression(), !540)
  %lowerer835 = load i64, ptr %lowerer833, align 8, !dbg !539, !tbaa !6
  %call836 = call i64 @Lowerer.lower_file(i64 %lowerer835, i64 %struct.i64832), !dbg !539
  %lowerer837 = load i64, ptr %lowerer833, align 8, !dbg !541, !tbaa !6
  %call838 = call i64 @Lowerer.get_errors(i64 %lowerer837), !dbg !541
  %low_errors839 = alloca i64, align 8, !dbg !541
  store i64 %call838, ptr %low_errors839, align 8, !dbg !541
    #dbg_declare(ptr %low_errors839, !328, !DIExpression(), !542)
  %call840 = call i64 @List.len(i64 %call838), !dbg !543
  %low_err_count841 = alloca i64, align 8, !dbg !543
  store i64 %call840, ptr %low_err_count841, align 8, !dbg !543
    #dbg_declare(ptr %low_err_count841, !329, !DIExpression(), !544)
  %gt842 = icmp sgt i64 %call840, 0, !dbg !543
  %gt.i64843 = zext i1 %gt842 to i64, !dbg !543
  %cond844 = trunc i64 %gt.i64843 to i1, !dbg !543
  br i1 %cond844, label %then845, label %else846, !dbg !543

else821:                                          ; preds = %merge814
  br label %merge822, !dbg !545

merge822:                                         ; preds = %else821, %merge871
  %ifval1013 = phi i64 [ %ifval1012, %merge871 ], [ 0, %else821 ], !dbg !545
  %call1014 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.191, i32 0, i32 1) to i64)), !dbg !545
  %total_phases1015 = load i64, ptr %total_phases, align 8, !dbg !545, !tbaa !6
  %call1016 = call i64 @__vela_i64_to_string(i64 %total_phases1015), !dbg !545
  %call1017 = call i64 @eprint(i64 %call1016), !dbg !545
  %call1018 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.192, i32 0, i32 1) to i64)), !dbg !545
  %total_phases1019 = load i64, ptr %total_phases, align 8, !dbg !545, !tbaa !6
  %call1020 = call i64 @__vela_i64_to_string(i64 %total_phases1019), !dbg !545
  %call1021 = call i64 @eprint(i64 %call1020), !dbg !545
  %call1022 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.193, i32 0, i32 1) to i64)), !dbg !545
  %struct1023 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !546
  %field1024 = getelementptr inbounds nuw { i64, i64 }, ptr %struct1023, i32 0, i32 0, !dbg !546
  store i64 %input_path268, ptr %field1024, align 8, !dbg !546
  %decls1025 = load i64, ptr %decls, align 8, !dbg !546, !tbaa !6
  %field1026 = getelementptr inbounds nuw { i64, i64 }, ptr %struct1023, i32 0, i32 1, !dbg !546
  store i64 %decls1025, ptr %field1026, align 8, !dbg !546
  %struct.i641027 = ptrtoint ptr %struct1023 to i64, !dbg !546
  %file1028 = alloca i64, align 8, !dbg !546
  store i64 %struct.i641027, ptr %file1028, align 8, !dbg !546
    #dbg_declare(ptr %file1028, !349, !DIExpression(), !547)
  %ctx = alloca i64, align 8, !dbg !548
  %triple1029 = load i64, ptr %triple, align 8, !dbg !548, !tbaa !6
  %call1030 = call i64 @CodegenCtx.new(i64 %input_path268, i64 %triple1029), !dbg !548
  store i64 %call1030, ptr %ctx, align 8, !dbg !548, !tbaa !6
    #dbg_declare(ptr %ctx, !350, !DIExpression(), !549)
  %s.ptr1031 = inttoptr i64 %call57 to ptr, !dbg !548
  %field1032 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1031, i32 0, i32 12, !dbg !548
  %test_mode1033 = load i64, ptr %field1032, align 8, !dbg !548
  %cond1034 = trunc i64 %test_mode1033 to i1, !dbg !548
  br i1 %cond1034, label %then1035, label %else1036, !dbg !548

then845:                                          ; preds = %then820
  %ei848 = alloca i64, align 8, !dbg !550
  store i64 0, ptr %ei848, align 8, !dbg !550, !tbaa !6
    #dbg_declare(ptr %ei848, !330, !DIExpression(), !551)
  br label %while.cond849, !dbg !552

else846:                                          ; preds = %then820
  br label %merge847, !dbg !553

merge847:                                         ; preds = %else846, %while.end851
  %ifval863 = phi i64 [ %call862, %while.end851 ], [ 0, %else846 ], !dbg !553
  %call864 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.171, i32 0, i32 1) to i64)), !dbg !553
  %s.ptr865 = inttoptr i64 %call57 to ptr, !dbg !553
  %field866 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr865, i32 0, i32 19, !dbg !553
  %enable_mir867 = load i64, ptr %field866, align 8, !dbg !553
  %cond868 = trunc i64 %enable_mir867 to i1, !dbg !553
  br i1 %cond868, label %then869, label %else870, !dbg !553

while.cond849:                                    ; preds = %while.body850, %then845
  %ei852 = load i64, ptr %ei848, align 8, !dbg !552, !tbaa !6
  %lt853 = icmp slt i64 %ei852, %call840, !dbg !552
  %lt.i64854 = zext i1 %lt853 to i64, !dbg !552
  %cond855 = trunc i64 %lt.i64854 to i1, !dbg !552
  br i1 %cond855, label %while.body850, label %while.end851, !dbg !552

while.body850:                                    ; preds = %while.cond849
  %ei856 = load i64, ptr %ei848, align 8, !dbg !552, !tbaa !6
  %idx857 = call i64 @List.__index(i64 %call838, i64 %ei856), !dbg !552
  %call858 = call i64 @eprintln(i64 %idx857), !dbg !552
  %ei859 = load i64, ptr %ei848, align 8, !dbg !553, !tbaa !6
  %add860 = add i64 %ei859, 1, !dbg !553
  store i64 %add860, ptr %ei848, align 8, !dbg !553, !tbaa !6
  br label %while.cond849, !dbg !553

while.end851:                                     ; preds = %while.cond849
  %call861 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.170, i32 0, i32 1) to i64)), !dbg !553
  %call862 = call i64 @__libc_exit(i64 1), !dbg !553
  br label %merge847, !dbg !553

then869:                                          ; preds = %merge847
  %s.ptr872 = inttoptr i64 %call57 to ptr, !dbg !553
  %field873 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr872, i32 0, i32 16, !dbg !553
  %dump_mir874 = load i64, ptr %field873, align 8, !dbg !553
  %cond875 = trunc i64 %dump_mir874 to i1, !dbg !553
  br i1 %cond875, label %then876, label %else877, !dbg !553

else870:                                          ; preds = %merge847
  br label %merge871, !dbg !545

merge871:                                         ; preds = %else870, %while.end892
  %ifval1012 = phi i64 [ %call1011, %while.end892 ], [ 0, %else870 ], !dbg !545
  br label %merge822, !dbg !545

then876:                                          ; preds = %then869
  %call879 = call i64 @mir_set_verbose(i64 1), !dbg !553
  br label %merge878, !dbg !553

else877:                                          ; preds = %then869
  br label %merge878, !dbg !553

merge878:                                         ; preds = %else877, %then876
  %ifval880 = phi i64 [ %call879, %then876 ], [ 0, %else877 ], !dbg !553
  %call881 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.172, i32 0, i32 1) to i64)), !dbg !553
  %total_phases882 = load i64, ptr %total_phases, align 8, !dbg !553, !tbaa !6
  %call883 = call i64 @__vela_i64_to_string(i64 %total_phases882), !dbg !553
  %call884 = call i64 @eprint(i64 %call883), !dbg !553
  %call885 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.173, i32 0, i32 1) to i64)), !dbg !553
  %mir_fn_count = alloca i64, align 8, !dbg !554
  store i64 0, ptr %mir_fn_count, align 8, !dbg !554, !tbaa !6
    #dbg_declare(ptr %mir_fn_count, !331, !DIExpression(), !555)
  %mir_total_blocks = alloca i64, align 8, !dbg !556
  store i64 0, ptr %mir_total_blocks, align 8, !dbg !556, !tbaa !6
    #dbg_declare(ptr %mir_total_blocks, !332, !DIExpression(), !557)
  %mir_total_reachable = alloca i64, align 8, !dbg !558
  store i64 0, ptr %mir_total_reachable, align 8, !dbg !558, !tbaa !6
    #dbg_declare(ptr %mir_total_reachable, !333, !DIExpression(), !559)
  %mir_total_loops = alloca i64, align 8, !dbg !560
  store i64 0, ptr %mir_total_loops, align 8, !dbg !560, !tbaa !6
    #dbg_declare(ptr %mir_total_loops, !334, !DIExpression(), !561)
  %mir_borrow_conflicts = alloca i64, align 8, !dbg !562
  store i64 0, ptr %mir_borrow_conflicts, align 8, !dbg !562, !tbaa !6
    #dbg_declare(ptr %mir_borrow_conflicts, !335, !DIExpression(), !563)
  %mir_borrow_packed = alloca i64, align 8, !dbg !564
  store i64 0, ptr %mir_borrow_packed, align 8, !dbg !564, !tbaa !6
    #dbg_declare(ptr %mir_borrow_packed, !336, !DIExpression(), !565)
  %mir_escape_packed = alloca i64, align 8, !dbg !566
  store i64 0, ptr %mir_escape_packed, align 8, !dbg !566, !tbaa !6
    #dbg_declare(ptr %mir_escape_packed, !337, !DIExpression(), !567)
  %mir_scope_violations = alloca i64, align 8, !dbg !568
  store i64 0, ptr %mir_scope_violations, align 8, !dbg !568, !tbaa !6
    #dbg_declare(ptr %mir_scope_violations, !338, !DIExpression(), !569)
  %mir_num_arenas = alloca i64, align 8, !dbg !570
  store i64 0, ptr %mir_num_arenas, align 8, !dbg !570, !tbaa !6
    #dbg_declare(ptr %mir_num_arenas, !339, !DIExpression(), !571)
  %lowerer886 = load i64, ptr %lowerer833, align 8, !dbg !572, !tbaa !6
  %call887 = call i64 @Lowerer.get_decl_count(i64 %lowerer886), !dbg !572
  %n_decls888 = alloca i64, align 8, !dbg !572
  store i64 %call887, ptr %n_decls888, align 8, !dbg !572
    #dbg_declare(ptr %n_decls888, !340, !DIExpression(), !573)
  %di889 = alloca i64, align 8, !dbg !574
  store i64 0, ptr %di889, align 8, !dbg !574, !tbaa !6
    #dbg_declare(ptr %di889, !341, !DIExpression(), !575)
  br label %while.cond890, !dbg !576

while.cond890:                                    ; preds = %match.end903, %merge878
  %di893 = load i64, ptr %di889, align 8, !dbg !576, !tbaa !6
  %lt894 = icmp slt i64 %di893, %call887, !dbg !576
  %lt.i64895 = zext i1 %lt894 to i64, !dbg !576
  %cond896 = trunc i64 %lt.i64895 to i1, !dbg !576
  br i1 %cond896, label %while.body891, label %while.end892, !dbg !576

while.body891:                                    ; preds = %while.cond890
  %lowerer897 = load i64, ptr %lowerer833, align 8, !dbg !577, !tbaa !6
  %di898 = load i64, ptr %di889, align 8, !dbg !577, !tbaa !6
  %call899 = call i64 @Lowerer.get_decl(i64 %lowerer897, i64 %di898), !dbg !577
  %d900 = alloca i64, align 8, !dbg !577
  store i64 %call899, ptr %d900, align 8, !dbg !577
    #dbg_declare(ptr %d900, !342, !DIExpression(), !578)
  %match.res901 = alloca i64, align 8, !dbg !577
  store i64 0, ptr %match.res901, align 8, !dbg !577
  %tag902 = and i64 %call899, 255, !dbg !577
  %match.cmp905 = icmp eq i64 %tag902, 0, !dbg !577
  br i1 %match.cmp905, label %match.arm904, label %match.next906, !dbg !577

while.end892:                                     ; preds = %while.cond890
  %call954 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.174, i32 0, i32 1) to i64)), !dbg !579
  %mir_fn_count955 = load i64, ptr %mir_fn_count, align 8, !dbg !579, !tbaa !6
  %call956 = call i64 @__vela_i64_to_string(i64 %mir_fn_count955), !dbg !579
  %call957 = call i64 @eprint(i64 %call956), !dbg !579
  %call958 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.175, i32 0, i32 1) to i64)), !dbg !579
  %mir_total_blocks959 = load i64, ptr %mir_total_blocks, align 8, !dbg !579, !tbaa !6
  %call960 = call i64 @__vela_i64_to_string(i64 %mir_total_blocks959), !dbg !579
  %call961 = call i64 @eprint(i64 %call960), !dbg !579
  %call962 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.176, i32 0, i32 1) to i64)), !dbg !579
  %mir_total_loops963 = load i64, ptr %mir_total_loops, align 8, !dbg !579, !tbaa !6
  %call964 = call i64 @__vela_i64_to_string(i64 %mir_total_loops963), !dbg !579
  %call965 = call i64 @eprint(i64 %call964), !dbg !579
  %call966 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.177, i32 0, i32 1) to i64)), !dbg !579
  %mir_total_blocks967 = load i64, ptr %mir_total_blocks, align 8, !dbg !579, !tbaa !6
  %mir_total_reachable968 = load i64, ptr %mir_total_reachable, align 8, !dbg !579, !tbaa !6
  %sub = sub i64 %mir_total_blocks967, %mir_total_reachable968, !dbg !579
  %call969 = call i64 @__vela_i64_to_string(i64 %sub), !dbg !579
  %call970 = call i64 @eprint(i64 %call969), !dbg !579
  %call971 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.178, i32 0, i32 1) to i64)), !dbg !579
  %mir_borrow_packed972 = load i64, ptr %mir_borrow_packed, align 8, !dbg !580, !tbaa !6
  %and = and i64 %mir_borrow_packed972, 4294967295, !dbg !580
  %borrow_total = alloca i64, align 8, !dbg !580
  store i64 %and, ptr %borrow_total, align 8, !dbg !580
    #dbg_declare(ptr %borrow_total, !343, !DIExpression(), !581)
  %mir_borrow_packed973 = load i64, ptr %mir_borrow_packed, align 8, !dbg !582, !tbaa !6
  %shr = ashr i64 %mir_borrow_packed973, 32, !dbg !582
  %borrow_mut = alloca i64, align 8, !dbg !582
  store i64 %shr, ptr %borrow_mut, align 8, !dbg !582
    #dbg_declare(ptr %borrow_mut, !344, !DIExpression(), !583)
  %call974 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.179, i32 0, i32 1) to i64)), !dbg !582
  %call975 = call i64 @__vela_i64_to_string(i64 %and), !dbg !582
  %call976 = call i64 @eprint(i64 %call975), !dbg !582
  %call977 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.180, i32 0, i32 1) to i64)), !dbg !582
  %call978 = call i64 @__vela_i64_to_string(i64 %shr), !dbg !582
  %call979 = call i64 @eprint(i64 %call978), !dbg !582
  %call980 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.181, i32 0, i32 1) to i64)), !dbg !582
  %mir_borrow_conflicts981 = load i64, ptr %mir_borrow_conflicts, align 8, !dbg !584, !tbaa !6
  %and982 = and i64 %mir_borrow_conflicts981, 4294967295, !dbg !584
  %borrow_conflicts = alloca i64, align 8, !dbg !584
  store i64 %and982, ptr %borrow_conflicts, align 8, !dbg !584
    #dbg_declare(ptr %borrow_conflicts, !345, !DIExpression(), !585)
  %mir_borrow_conflicts983 = load i64, ptr %mir_borrow_conflicts, align 8, !dbg !586, !tbaa !6
  %shr984 = ashr i64 %mir_borrow_conflicts983, 32, !dbg !586
  %lifetime_violations = alloca i64, align 8, !dbg !586
  store i64 %shr984, ptr %lifetime_violations, align 8, !dbg !586
    #dbg_declare(ptr %lifetime_violations, !346, !DIExpression(), !587)
  %call985 = call i64 @__vela_i64_to_string(i64 %and982), !dbg !586
  %call986 = call i64 @eprint(i64 %call985), !dbg !586
  %call987 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.182, i32 0, i32 1) to i64)), !dbg !586
  %mir_escape_packed988 = load i64, ptr %mir_escape_packed, align 8, !dbg !588, !tbaa !6
  %shr989 = ashr i64 %mir_escape_packed988, 32, !dbg !588
  %escape_total = alloca i64, align 8, !dbg !588
  store i64 %shr989, ptr %escape_total, align 8, !dbg !588
    #dbg_declare(ptr %escape_total, !347, !DIExpression(), !589)
  %mir_escape_packed990 = load i64, ptr %mir_escape_packed, align 8, !dbg !545, !tbaa !6
  %and991 = and i64 %mir_escape_packed990, 4294967295, !dbg !545
  %escape_promotable = alloca i64, align 8, !dbg !545
  store i64 %and991, ptr %escape_promotable, align 8, !dbg !545
    #dbg_declare(ptr %escape_promotable, !348, !DIExpression(), !590)
  %call992 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.183, i32 0, i32 1) to i64)), !dbg !545
  %call993 = call i64 @__vela_i64_to_string(i64 %shr989), !dbg !545
  %call994 = call i64 @eprint(i64 %call993), !dbg !545
  %call995 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.184, i32 0, i32 1) to i64)), !dbg !545
  %call996 = call i64 @__vela_i64_to_string(i64 %and991), !dbg !545
  %call997 = call i64 @eprint(i64 %call996), !dbg !545
  %call998 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.185, i32 0, i32 1) to i64)), !dbg !545
  %call999 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.186, i32 0, i32 1) to i64)), !dbg !545
  %call1000 = call i64 @__vela_i64_to_string(i64 %shr984), !dbg !545
  %call1001 = call i64 @eprint(i64 %call1000), !dbg !545
  %call1002 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.187, i32 0, i32 1) to i64)), !dbg !545
  %call1003 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.188, i32 0, i32 1) to i64)), !dbg !545
  %mir_scope_violations1004 = load i64, ptr %mir_scope_violations, align 8, !dbg !545, !tbaa !6
  %call1005 = call i64 @__vela_i64_to_string(i64 %mir_scope_violations1004), !dbg !545
  %call1006 = call i64 @eprint(i64 %call1005), !dbg !545
  %call1007 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.189, i32 0, i32 1) to i64)), !dbg !545
  %mir_num_arenas1008 = load i64, ptr %mir_num_arenas, align 8, !dbg !545, !tbaa !6
  %call1009 = call i64 @__vela_i64_to_string(i64 %mir_num_arenas1008), !dbg !545
  %call1010 = call i64 @eprint(i64 %call1009), !dbg !545
  %call1011 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.190, i32 0, i32 1) to i64)), !dbg !545
  br label %merge871, !dbg !545

match.end903:                                     ; preds = %match.arm948, %match.next946, %match.arm944, %match.arm940, %match.arm936, %match.arm904
  %match.val951 = load i64, ptr %match.res901, align 8, !dbg !591
  %di952 = load i64, ptr %di889, align 8, !dbg !579, !tbaa !6
  %add953 = add i64 %di952, 1, !dbg !579
  store i64 %add953, ptr %di889, align 8, !dbg !579, !tbaa !6
  br label %while.cond890, !dbg !579

match.arm904:                                     ; preds = %while.body891
  %payload907 = ashr i64 %call899, 8, !dbg !577
  %call908 = call i64 @mir_build_and_cfg(i64 %payload907), !dbg !577
  %call909 = call i64 @mir_run_passes(), !dbg !577
  %mir_fn_count910 = load i64, ptr %mir_fn_count, align 8, !dbg !592, !tbaa !6
  %add911 = add i64 %mir_fn_count910, 1, !dbg !592
  store i64 %add911, ptr %mir_fn_count, align 8, !dbg !592, !tbaa !6
  %mir_total_blocks912 = load i64, ptr %mir_total_blocks, align 8, !dbg !593, !tbaa !6
  %call913 = call i64 @mir_result_blocks(), !dbg !593
  %add914 = add i64 %mir_total_blocks912, %call913, !dbg !593
  store i64 %add914, ptr %mir_total_blocks, align 8, !dbg !593, !tbaa !6
  %mir_total_loops915 = load i64, ptr %mir_total_loops, align 8, !dbg !594, !tbaa !6
  %call916 = call i64 @cfg_result_loops(), !dbg !594
  %add917 = add i64 %mir_total_loops915, %call916, !dbg !594
  store i64 %add917, ptr %mir_total_loops, align 8, !dbg !594, !tbaa !6
  %mir_total_reachable918 = load i64, ptr %mir_total_reachable, align 8, !dbg !595, !tbaa !6
  %call919 = call i64 @cfg_result_reachable(), !dbg !595
  %add920 = add i64 %mir_total_reachable918, %call919, !dbg !595
  store i64 %add920, ptr %mir_total_reachable, align 8, !dbg !595, !tbaa !6
  %mir_borrow_conflicts921 = load i64, ptr %mir_borrow_conflicts, align 8, !dbg !596, !tbaa !6
  %call922 = call i64 @pass_borrow_errors(), !dbg !596
  %add923 = add i64 %mir_borrow_conflicts921, %call922, !dbg !596
  store i64 %add923, ptr %mir_borrow_conflicts, align 8, !dbg !596, !tbaa !6
  %mir_borrow_packed924 = load i64, ptr %mir_borrow_packed, align 8, !dbg !597, !tbaa !6
  %call925 = call i64 @pass_lifetime_errors(), !dbg !597
  %add926 = add i64 %mir_borrow_packed924, %call925, !dbg !597
  store i64 %add926, ptr %mir_borrow_packed, align 8, !dbg !597, !tbaa !6
  %mir_escape_packed927 = load i64, ptr %mir_escape_packed, align 8, !dbg !598, !tbaa !6
  %call928 = call i64 @pass_escape_promotable(), !dbg !598
  %add929 = add i64 %mir_escape_packed927, %call928, !dbg !598
  store i64 %add929, ptr %mir_escape_packed, align 8, !dbg !598, !tbaa !6
  %mir_scope_violations930 = load i64, ptr %mir_scope_violations, align 8, !dbg !599, !tbaa !6
  %call931 = call i64 @pass_scope_violations(), !dbg !599
  %add932 = add i64 %mir_scope_violations930, %call931, !dbg !599
  store i64 %add932, ptr %mir_scope_violations, align 8, !dbg !599, !tbaa !6
  %mir_num_arenas933 = load i64, ptr %mir_num_arenas, align 8, !dbg !591, !tbaa !6
  %call934 = call i64 @pass_num_arenas(), !dbg !591
  %add935 = add i64 %mir_num_arenas933, %call934, !dbg !591
  store i64 %add935, ptr %mir_num_arenas, align 8, !dbg !591, !tbaa !6
  store i64 %add935, ptr %match.res901, align 8, !dbg !591
  br label %match.end903, !dbg !591

match.next906:                                    ; preds = %while.body891
  %match.cmp937 = icmp eq i64 %tag902, 1, !dbg !591
  br i1 %match.cmp937, label %match.arm936, label %match.next938, !dbg !591

match.arm936:                                     ; preds = %match.next906
  %payload939 = ashr i64 %call899, 8, !dbg !591
  br label %match.end903, !dbg !591

match.next938:                                    ; preds = %match.next906
  %match.cmp941 = icmp eq i64 %tag902, 2, !dbg !591
  br i1 %match.cmp941, label %match.arm940, label %match.next942, !dbg !591

match.arm940:                                     ; preds = %match.next938
  %payload943 = ashr i64 %call899, 8, !dbg !591
  br label %match.end903, !dbg !591

match.next942:                                    ; preds = %match.next938
  %match.cmp945 = icmp eq i64 %tag902, 3, !dbg !591
  br i1 %match.cmp945, label %match.arm944, label %match.next946, !dbg !591

match.arm944:                                     ; preds = %match.next942
  %payload947 = ashr i64 %call899, 8, !dbg !591
  br label %match.end903, !dbg !591

match.next946:                                    ; preds = %match.next942
  %match.cmp949 = icmp eq i64 %tag902, 4, !dbg !591
  br i1 %match.cmp949, label %match.arm948, label %match.end903, !dbg !591

match.arm948:                                     ; preds = %match.next946
  %payload950 = ashr i64 %call899, 8, !dbg !591
  br label %match.end903, !dbg !591

then1035:                                         ; preds = %merge822
  %ctx1038 = load i64, ptr %ctx, align 8, !dbg !600, !tbaa !6
  %s.ptr1039 = inttoptr i64 %ctx1038 to ptr, !dbg !600
  %field1040 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1039, i32 0, i32 70, !dbg !600
  store i64 1, ptr %field1040, align 8, !dbg !600
  %s.ptr1041 = inttoptr i64 %call57 to ptr, !dbg !601
  %field1042 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1041, i32 0, i32 13, !dbg !601
  %test_filter1043 = load i64, ptr %field1042, align 8, !dbg !601
  %ctx1044 = load i64, ptr %ctx, align 8, !dbg !601, !tbaa !6
  %s.ptr1045 = inttoptr i64 %ctx1044 to ptr, !dbg !601
  %field1046 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1045, i32 0, i32 71, !dbg !601
  store i64 %test_filter1043, ptr %field1046, align 8, !dbg !601
  br label %merge1037, !dbg !601

else1036:                                         ; preds = %merge822
  br label %merge1037, !dbg !601

merge1037:                                        ; preds = %else1036, %then1035
  %ifval1047 = phi i64 [ %test_filter1043, %then1035 ], [ 0, %else1036 ], !dbg !601
  %s.ptr1048 = inttoptr i64 %call57 to ptr, !dbg !601
  %field1049 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1048, i32 0, i32 17, !dbg !601
  %typed_abi1050 = load i64, ptr %field1049, align 8, !dbg !601
  %cond1051 = trunc i64 %typed_abi1050 to i1, !dbg !601
  br i1 %cond1051, label %then1052, label %else1053, !dbg !601

then1052:                                         ; preds = %merge1037
  %call1055 = call i64 @abi_set_typed(i64 1), !dbg !601
  br label %merge1054, !dbg !601

else1053:                                         ; preds = %merge1037
  br label %merge1054, !dbg !601

merge1054:                                        ; preds = %else1053, %then1052
  %ifval1056 = phi i64 [ %call1055, %then1052 ], [ 0, %else1053 ], !dbg !601
  %ctx1057 = load i64, ptr %ctx, align 8, !dbg !601, !tbaa !6
  %ref1058 = load ptr, ptr %ctx, align 8, !dbg !601, !tbaa !227
  %call1059 = call i64 @register_all_enum_types(ptr %ref1058), !dbg !601
  %s.ptr1060 = inttoptr i64 %call57 to ptr, !dbg !601
  %field1061 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1060, i32 0, i32 21, !dbg !601
  %struct_types_path1062 = load i64, ptr %field1061, align 8, !dbg !601
  %call1063 = call i64 @len(i64 %struct_types_path1062), !dbg !601
  %gt1064 = icmp sgt i64 %call1063, 0, !dbg !601
  %gt.i641065 = zext i1 %gt1064 to i64, !dbg !601
  %cond1066 = trunc i64 %gt.i641065 to i1, !dbg !601
  br i1 %cond1066, label %then1067, label %else1068, !dbg !601

then1067:                                         ; preds = %merge1054
  %s.ptr1070 = inttoptr i64 %call57 to ptr, !dbg !602
  %field1071 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1070, i32 0, i32 22, !dbg !602
  %struct_types_cstr1072 = load i64, ptr %field1071, align 8, !dbg !602
  %s.ptr1073 = inttoptr i64 %call57 to ptr, !dbg !602
  %field1074 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1073, i32 0, i32 21, !dbg !602
  %struct_types_path1075 = load i64, ptr %field1074, align 8, !dbg !602
  %call1076 = call i64 @read_struct_types_file(i64 %struct_types_cstr1072, i64 %struct_types_path1075), !dbg !602
  %_st_content = alloca i64, align 8, !dbg !602
  store i64 %call1076, ptr %_st_content, align 8, !dbg !602
    #dbg_declare(ptr %_st_content, !351, !DIExpression(), !603)
  %call1077 = call i64 @len(i64 %call1076), !dbg !602
  %gt1078 = icmp sgt i64 %call1077, 0, !dbg !602
  %gt.i641079 = zext i1 %gt1078 to i64, !dbg !602
  %cond1080 = trunc i64 %gt.i641079 to i1, !dbg !602
  br i1 %cond1080, label %then1081, label %else1082, !dbg !602

else1068:                                         ; preds = %merge1054
  br label %merge1069, !dbg !602

merge1069:                                        ; preds = %else1068, %merge1083
  %ifval1088 = phi i64 [ %ifval1087, %merge1083 ], [ 0, %else1068 ], !dbg !602
  %s.ptr1089 = inttoptr i64 %call57 to ptr, !dbg !602
  %field1090 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1089, i32 0, i32 23, !dbg !602
  %func_types_path1091 = load i64, ptr %field1090, align 8, !dbg !602
  %call1092 = call i64 @len(i64 %func_types_path1091), !dbg !602
  %gt1093 = icmp sgt i64 %call1092, 0, !dbg !602
  %gt.i641094 = zext i1 %gt1093 to i64, !dbg !602
  %cond1095 = trunc i64 %gt.i641094 to i1, !dbg !602
  br i1 %cond1095, label %then1096, label %else1097, !dbg !602

then1081:                                         ; preds = %then1067
  %ctx1084 = load i64, ptr %ctx, align 8, !dbg !602, !tbaa !6
  %ref1085 = load ptr, ptr %ctx, align 8, !dbg !602, !tbaa !227
  %call1086 = call i64 @load_struct_types_manifest(ptr %ref1085, i64 %call1076), !dbg !602
  br label %merge1083, !dbg !602

else1082:                                         ; preds = %then1067
  br label %merge1083, !dbg !602

merge1083:                                        ; preds = %else1082, %then1081
  %ifval1087 = phi i64 [ %call1086, %then1081 ], [ 0, %else1082 ], !dbg !602
  br label %merge1069, !dbg !602

then1096:                                         ; preds = %merge1069
  %s.ptr1099 = inttoptr i64 %call57 to ptr, !dbg !604
  %field1100 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1099, i32 0, i32 24, !dbg !604
  %func_types_cstr1101 = load i64, ptr %field1100, align 8, !dbg !604
  %s.ptr1102 = inttoptr i64 %call57 to ptr, !dbg !604
  %field1103 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1102, i32 0, i32 23, !dbg !604
  %func_types_path1104 = load i64, ptr %field1103, align 8, !dbg !604
  %call1105 = call i64 @read_func_types_file(i64 %func_types_cstr1101, i64 %func_types_path1104), !dbg !604
  %_ft_content = alloca i64, align 8, !dbg !604
  store i64 %call1105, ptr %_ft_content, align 8, !dbg !604
    #dbg_declare(ptr %_ft_content, !352, !DIExpression(), !605)
  %call1106 = call i64 @len(i64 %call1105), !dbg !604
  %gt1107 = icmp sgt i64 %call1106, 0, !dbg !604
  %gt.i641108 = zext i1 %gt1107 to i64, !dbg !604
  %cond1109 = trunc i64 %gt.i641108 to i1, !dbg !604
  br i1 %cond1109, label %then1110, label %else1111, !dbg !604

else1097:                                         ; preds = %merge1069
  br label %merge1098, !dbg !604

merge1098:                                        ; preds = %else1097, %merge1112
  %ifval1117 = phi i64 [ %ifval1116, %merge1112 ], [ 0, %else1097 ], !dbg !604
  %s.ptr1118 = inttoptr i64 %call57 to ptr, !dbg !604
  %field1119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1118, i32 0, i32 25, !dbg !604
  %enum_types_path1120 = load i64, ptr %field1119, align 8, !dbg !604
  %call1121 = call i64 @len(i64 %enum_types_path1120), !dbg !604
  %gt1122 = icmp sgt i64 %call1121, 0, !dbg !604
  %gt.i641123 = zext i1 %gt1122 to i64, !dbg !604
  %cond1124 = trunc i64 %gt.i641123 to i1, !dbg !604
  br i1 %cond1124, label %then1125, label %else1126, !dbg !604

then1110:                                         ; preds = %then1096
  %ctx1113 = load i64, ptr %ctx, align 8, !dbg !604, !tbaa !6
  %ref1114 = load ptr, ptr %ctx, align 8, !dbg !604, !tbaa !227
  %call1115 = call i64 @load_func_types_manifest(ptr %ref1114, i64 %call1105), !dbg !604
  br label %merge1112, !dbg !604

else1111:                                         ; preds = %then1096
  br label %merge1112, !dbg !604

merge1112:                                        ; preds = %else1111, %then1110
  %ifval1116 = phi i64 [ %call1115, %then1110 ], [ 0, %else1111 ], !dbg !604
  br label %merge1098, !dbg !604

then1125:                                         ; preds = %merge1098
  %s.ptr1128 = inttoptr i64 %call57 to ptr, !dbg !606
  %field1129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1128, i32 0, i32 26, !dbg !606
  %enum_types_cstr1130 = load i64, ptr %field1129, align 8, !dbg !606
  %s.ptr1131 = inttoptr i64 %call57 to ptr, !dbg !606
  %field1132 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1131, i32 0, i32 25, !dbg !606
  %enum_types_path1133 = load i64, ptr %field1132, align 8, !dbg !606
  %call1134 = call i64 @read_enum_types_file(i64 %enum_types_cstr1130, i64 %enum_types_path1133), !dbg !606
  %_et_content = alloca i64, align 8, !dbg !606
  store i64 %call1134, ptr %_et_content, align 8, !dbg !606
    #dbg_declare(ptr %_et_content, !353, !DIExpression(), !607)
  %call1135 = call i64 @len(i64 %call1134), !dbg !606
  %gt1136 = icmp sgt i64 %call1135, 0, !dbg !606
  %gt.i641137 = zext i1 %gt1136 to i64, !dbg !606
  %cond1138 = trunc i64 %gt.i641137 to i1, !dbg !606
  br i1 %cond1138, label %then1139, label %else1140, !dbg !606

else1126:                                         ; preds = %merge1098
  br label %merge1127, !dbg !606

merge1127:                                        ; preds = %else1126, %merge1141
  %ifval1146 = phi i64 [ %ifval1145, %merge1141 ], [ 0, %else1126 ], !dbg !606
  %s.ptr1147 = inttoptr i64 %call57 to ptr, !dbg !608
  %field1148 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1147, i32 0, i32 29, !dbg !608
  %dep_meta_paths1149 = load i64, ptr %field1148, align 8, !dbg !608
  %call1150 = call i64 @List.len(i64 %dep_meta_paths1149), !dbg !608
  %dm_count_sf = alloca i64, align 8, !dbg !608
  store i64 %call1150, ptr %dm_count_sf, align 8, !dbg !608
    #dbg_declare(ptr %dm_count_sf, !354, !DIExpression(), !609)
  %dmi_sf = alloca i64, align 8, !dbg !610
  store i64 0, ptr %dmi_sf, align 8, !dbg !610, !tbaa !6
    #dbg_declare(ptr %dmi_sf, !355, !DIExpression(), !611)
  br label %while.cond1151, !dbg !612

then1139:                                         ; preds = %then1125
  %ctx1142 = load i64, ptr %ctx, align 8, !dbg !606, !tbaa !6
  %ref1143 = load ptr, ptr %ctx, align 8, !dbg !606, !tbaa !227
  %call1144 = call i64 @load_enum_types_manifest(ptr %ref1143, i64 %call1134), !dbg !606
  br label %merge1141, !dbg !606

else1140:                                         ; preds = %then1125
  br label %merge1141, !dbg !606

merge1141:                                        ; preds = %else1140, %then1139
  %ifval1145 = phi i64 [ %call1144, %then1139 ], [ 0, %else1140 ], !dbg !606
  br label %merge1127, !dbg !606

while.cond1151:                                   ; preds = %merge1174, %merge1127
  %dmi_sf1154 = load i64, ptr %dmi_sf, align 8, !dbg !612, !tbaa !6
  %lt1155 = icmp slt i64 %dmi_sf1154, %call1150, !dbg !612
  %lt.i641156 = zext i1 %lt1155 to i64, !dbg !612
  %cond1157 = trunc i64 %lt.i641156 to i1, !dbg !612
  br i1 %cond1157, label %while.body1152, label %while.end1153, !dbg !612

while.body1152:                                   ; preds = %while.cond1151
  %s.ptr1158 = inttoptr i64 %call57 to ptr, !dbg !613
  %field1159 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1158, i32 0, i32 29, !dbg !613
  %dep_meta_paths1160 = load i64, ptr %field1159, align 8, !dbg !613
  %dmi_sf1161 = load i64, ptr %dmi_sf, align 8, !dbg !613, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %dep_meta_paths1160, i64 %dmi_sf1161), !dbg !613
  %dm_path = alloca i64, align 8, !dbg !613
  store i64 %tget, ptr %dm_path, align 8, !dbg !613
    #dbg_declare(ptr %dm_path, !356, !DIExpression(), !614)
  %s.ptr1162 = inttoptr i64 %call57 to ptr, !dbg !615
  %field1163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1162, i32 0, i32 30, !dbg !615
  %dep_meta_cstrs1164 = load i64, ptr %field1163, align 8, !dbg !615
  %dmi_sf1165 = load i64, ptr %dmi_sf, align 8, !dbg !615, !tbaa !6
  %tget1166 = call i64 @__typed_list_get_8(i64 %dep_meta_cstrs1164, i64 %dmi_sf1165), !dbg !615
  %dm_cstr = alloca i64, align 8, !dbg !615
  store i64 %tget1166, ptr %dm_cstr, align 8, !dbg !615
    #dbg_declare(ptr %dm_cstr, !357, !DIExpression(), !616)
  %call1167 = call i64 @read_dep_meta_file(i64 %tget1166, i64 %tget), !dbg !617
  %dm_content = alloca i64, align 8, !dbg !617
  store i64 %call1167, ptr %dm_content, align 8, !dbg !617
    #dbg_declare(ptr %dm_content, !358, !DIExpression(), !618)
  %call1168 = call i64 @strlen(i64 %call1167), !dbg !617
  %gt1169 = icmp sgt i64 %call1168, 0, !dbg !617
  %gt.i641170 = zext i1 %gt1169 to i64, !dbg !617
  %cond1171 = trunc i64 %gt.i641170 to i1, !dbg !617
  br i1 %cond1171, label %then1172, label %else1173, !dbg !617

while.end1153:                                    ; preds = %while.cond1151
  %ctx1181 = load i64, ptr %ctx, align 8, !dbg !619, !tbaa !6
  %ref1182 = load ptr, ptr %ctx, align 8, !dbg !619, !tbaa !227
  %decls1183 = load i64, ptr %decls, align 8, !dbg !619, !tbaa !6
  %ref1184 = load ptr, ptr %decls, align 8, !dbg !619, !tbaa !227
  %call1185 = call i64 @codegen_decls(ptr %ref1182, ptr %ref1184), !dbg !619
  %ctx1186 = load i64, ptr %ctx, align 8, !dbg !619, !tbaa !6
  %s.ptr1187 = inttoptr i64 %ctx1186 to ptr, !dbg !619
  %field1188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1187, i32 0, i32 45, !dbg !619
  %errors1189 = load i64, ptr %field1188, align 8, !dbg !619
  %gt1190 = icmp sgt i64 %errors1189, 0, !dbg !619
  %gt.i641191 = zext i1 %gt1190 to i64, !dbg !619
  %and.l = trunc i64 %gt.i641191 to i1, !dbg !619
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !619

then1172:                                         ; preds = %while.body1152
  %ctx1175 = load i64, ptr %ctx, align 8, !dbg !617, !tbaa !6
  %ref1176 = load ptr, ptr %ctx, align 8, !dbg !617, !tbaa !227
  %call1177 = call i64 @load_vlmeta(ptr %ref1176, i64 %call1167), !dbg !617
  br label %merge1174, !dbg !617

else1173:                                         ; preds = %while.body1152
  br label %merge1174, !dbg !617

merge1174:                                        ; preds = %else1173, %then1172
  %ifval1178 = phi i64 [ %call1177, %then1172 ], [ 0, %else1173 ], !dbg !617
  %dmi_sf1179 = load i64, ptr %dmi_sf, align 8, !dbg !619, !tbaa !6
  %add1180 = add i64 %dmi_sf1179, 1, !dbg !619
  store i64 %add1180, ptr %dmi_sf, align 8, !dbg !619, !tbaa !6
  br label %while.cond1151, !dbg !619

and.rhs:                                          ; preds = %while.end1153
  %s.ptr1192 = inttoptr i64 %call57 to ptr, !dbg !619
  %field1193 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1192, i32 0, i32 27, !dbg !619
  %p050_nonfatal1194 = load i64, ptr %field1193, align 8, !dbg !619
  %not.cmp1195 = icmp eq i64 %p050_nonfatal1194, 0, !dbg !619
  %not1196 = zext i1 %not.cmp1195 to i64, !dbg !619
  %and.r = trunc i64 %not1196 to i1, !dbg !619
  br label %and.merge, !dbg !619

and.merge:                                        ; preds = %and.rhs, %while.end1153
  %and1197 = phi i64 [ 0, %while.end1153 ], [ %not1196, %and.rhs ], !dbg !619
  %cond1198 = trunc i64 %and1197 to i1, !dbg !619
  br i1 %cond1198, label %then1199, label %else1200, !dbg !619

then1199:                                         ; preds = %and.merge
  %call1202 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.194, i32 0, i32 1) to i64)), !dbg !619
  %ctx1203 = load i64, ptr %ctx, align 8, !dbg !619, !tbaa !6
  %s.ptr1204 = inttoptr i64 %ctx1203 to ptr, !dbg !619
  %field1205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1204, i32 0, i32 45, !dbg !619
  %errors1206 = load i64, ptr %field1205, align 8, !dbg !619
  %call1207 = call i64 @__vela_i64_to_string(i64 %errors1206), !dbg !619
  %call1208 = call i64 @eprint(i64 %call1207), !dbg !619
  %call1209 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.195, i32 0, i32 1) to i64)), !dbg !619
  %call1210 = call i64 @__libc_exit(i64 1), !dbg !619
  br label %merge1201, !dbg !619

else1200:                                         ; preds = %and.merge
  br label %merge1201, !dbg !619

merge1201:                                        ; preds = %else1200, %then1199
  %ifval1211 = phi i64 [ %call1210, %then1199 ], [ 0, %else1200 ], !dbg !619
  %s.ptr1212 = inttoptr i64 %call57 to ptr, !dbg !619
  %field1213 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1212, i32 0, i32 28, !dbg !619
  %emit_meta_dir1214 = load i64, ptr %field1213, align 8, !dbg !619
  %call1215 = call i64 @len(i64 %emit_meta_dir1214), !dbg !619
  %gt1216 = icmp sgt i64 %call1215, 0, !dbg !619
  %gt.i641217 = zext i1 %gt1216 to i64, !dbg !619
  %cond1218 = trunc i64 %gt.i641217 to i1, !dbg !619
  br i1 %cond1218, label %then1219, label %else1220, !dbg !619

then1219:                                         ; preds = %merge1201
  %s.ptr1222 = inttoptr i64 %call57 to ptr, !dbg !620
  %field1223 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1222, i32 0, i32 28, !dbg !620
  %emit_meta_dir1224 = load i64, ptr %field1223, align 8, !dbg !620
  %call1225 = call i64 @make_meta_path(i64 %emit_meta_dir1224, i64 %input_path268), !dbg !620
  %meta_path = alloca i64, align 8, !dbg !620
  store i64 %call1225, ptr %meta_path, align 8, !dbg !620
    #dbg_declare(ptr %meta_path, !359, !DIExpression(), !621)
  %ctx1226 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !6
  %ref1227 = load ptr, ptr %ctx, align 8, !dbg !622, !tbaa !227
  %call1228 = call i64 @codegen_target_is_bare_metal(ptr %ref1227), !dbg !622
  %is_bm = alloca i64, align 8, !dbg !622
  store i64 %call1228, ptr %is_bm, align 8, !dbg !622
    #dbg_declare(ptr %is_bm, !360, !DIExpression(), !623)
  %decls1229 = load i64, ptr %decls, align 8, !dbg !622, !tbaa !6
  %ref1230 = load ptr, ptr %decls, align 8, !dbg !622, !tbaa !227
  %call1231 = call i64 @emit_vlmeta(ptr %ref1230, i64 %call1225, i64 %call1228), !dbg !622
  br label %merge1221, !dbg !622

else1220:                                         ; preds = %merge1201
  br label %merge1221, !dbg !622

merge1221:                                        ; preds = %else1220, %then1219
  %ifval1232 = phi i64 [ %call1231, %then1219 ], [ 0, %else1220 ], !dbg !622
  %ctx1233 = load i64, ptr %ctx, align 8, !dbg !622, !tbaa !6
  %ref1234 = load ptr, ptr %ctx, align 8, !dbg !622, !tbaa !227
  %call1235 = call i64 @finalize_debug(ptr %ref1234), !dbg !622
  %ctx1236 = load i64, ptr %ctx, align 8, !dbg !624, !tbaa !6
  %ref1237 = load ptr, ptr %ctx, align 8, !dbg !624, !tbaa !227
  %call1238 = call i64 @CodegenCtx.get_module(ptr %ref1237), !dbg !624
  %m = alloca i64, align 8, !dbg !624
  store i64 %call1238, ptr %m, align 8, !dbg !624
    #dbg_declare(ptr %m, !361, !DIExpression(), !625)
  %s.ptr1239 = inttoptr i64 %call57 to ptr, !dbg !624
  %field1240 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1239, i32 0, i32 7, !dbg !624
  %emit_mode1241 = load i64, ptr %field1240, align 8, !dbg !624
  %streq1242 = call i64 @str_eq(i64 %emit_mode1241, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.196, i32 0, i32 1) to i64)), !dbg !624
  %cond1243 = trunc i64 %streq1242 to i1, !dbg !624
  br i1 %cond1243, label %then1244, label %else1245, !dbg !624

then1244:                                         ; preds = %merge1221
  %s.ptr1247 = inttoptr i64 %call57 to ptr, !dbg !624
  %field1248 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1247, i32 0, i32 2, !dbg !624
  %output_path = load i64, ptr %field1248, align 8, !dbg !624
  %streq1249 = call i64 @str_eq(i64 %output_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.197, i32 0, i32 1) to i64)), !dbg !624
  %cond1250 = trunc i64 %streq1249 to i1, !dbg !624
  br i1 %cond1250, label %then1251, label %else1252, !dbg !624

else1245:                                         ; preds = %merge1221
  %s.ptr1283 = inttoptr i64 %call57 to ptr, !dbg !626
  %field1284 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1283, i32 0, i32 7, !dbg !626
  %emit_mode1285 = load i64, ptr %field1284, align 8, !dbg !626
  %streq1286 = call i64 @str_eq(i64 %emit_mode1285, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.201, i32 0, i32 1) to i64)), !dbg !626
  %cond1287 = trunc i64 %streq1286 to i1, !dbg !626
  br i1 %cond1287, label %then1288, label %else1289, !dbg !626

merge1246:                                        ; preds = %merge1290, %merge1279
  %ifval1369 = phi i64 [ %ifval1282, %merge1279 ], [ %ifval1368, %merge1290 ], !dbg !627
  %ctx1370 = load i64, ptr %ctx, align 8, !dbg !627, !tbaa !6
  %ref1371 = load ptr, ptr %ctx, align 8, !dbg !627, !tbaa !227
  %call1372 = call i64 @CodegenCtx.dispose(ptr %ref1371), !dbg !627
  %call1373 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.208, i32 0, i32 1) to i64)), !dbg !627
  ret i64 %call1373, !dbg !627

then1251:                                         ; preds = %then1244
  %call1254 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.198, i32 0, i32 1) to i64)), !dbg !624
  %call1255 = call i64 @__libc_exit(i64 1), !dbg !624
  br label %merge1253, !dbg !624

else1252:                                         ; preds = %then1244
  br label %merge1253, !dbg !624

merge1253:                                        ; preds = %else1252, %then1251
  %ifval1256 = phi i64 [ %call1255, %then1251 ], [ 0, %else1252 ], !dbg !624
  %ctx1257 = load i64, ptr %ctx, align 8, !dbg !628, !tbaa !6
  %ref1258 = load ptr, ptr %ctx, align 8, !dbg !628, !tbaa !227
  %call1259 = call i64 @CodegenCtx.get_target_machine(ptr %ref1258), !dbg !628
  %tm = alloca i64, align 8, !dbg !628
  store i64 %call1259, ptr %tm, align 8, !dbg !628
    #dbg_declare(ptr %tm, !362, !DIExpression(), !629)
  %eq1260 = icmp eq i64 %call1259, 0, !dbg !628
  %eq.i641261 = zext i1 %eq1260 to i64, !dbg !628
  %cond1262 = trunc i64 %eq.i641261 to i1, !dbg !628
  br i1 %cond1262, label %then1263, label %else1264, !dbg !628

then1263:                                         ; preds = %merge1253
  %call1266 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.199, i32 0, i32 1) to i64)), !dbg !628
  %call1267 = call i64 @__libc_exit(i64 1), !dbg !628
  br label %merge1265, !dbg !628

else1264:                                         ; preds = %merge1253
  br label %merge1265, !dbg !628

merge1265:                                        ; preds = %else1264, %then1263
  %ifval1268 = phi i64 [ %call1267, %then1263 ], [ 0, %else1264 ], !dbg !628
  %s.ptr1269 = inttoptr i64 %call57 to ptr, !dbg !626
  %field1270 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1269, i32 0, i32 2, !dbg !626
  %output_path1271 = load i64, ptr %field1270, align 8, !dbg !626
  %call1272 = call i64 @emit_to_file(i64 %call1259, i64 %call1238, i64 %output_path1271, i64 1), !dbg !626
  %rc1273 = alloca i64, align 8, !dbg !626
  store i64 %call1272, ptr %rc1273, align 8, !dbg !626
    #dbg_declare(ptr %rc1273, !363, !DIExpression(), !630)
  %ne1274 = icmp ne i64 %call1272, 0, !dbg !626
  %ne.i641275 = zext i1 %ne1274 to i64, !dbg !626
  %cond1276 = trunc i64 %ne.i641275 to i1, !dbg !626
  br i1 %cond1276, label %then1277, label %else1278, !dbg !626

then1277:                                         ; preds = %merge1265
  %call1280 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.200, i32 0, i32 1) to i64)), !dbg !626
  %call1281 = call i64 @__libc_exit(i64 1), !dbg !626
  br label %merge1279, !dbg !626

else1278:                                         ; preds = %merge1265
  br label %merge1279, !dbg !626

merge1279:                                        ; preds = %else1278, %then1277
  %ifval1282 = phi i64 [ %call1281, %then1277 ], [ 0, %else1278 ], !dbg !626
  br label %merge1246, !dbg !626

then1288:                                         ; preds = %else1245
  %s.ptr1291 = inttoptr i64 %call57 to ptr, !dbg !626
  %field1292 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1291, i32 0, i32 2, !dbg !626
  %output_path1293 = load i64, ptr %field1292, align 8, !dbg !626
  %streq1294 = call i64 @str_eq(i64 %output_path1293, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.202, i32 0, i32 1) to i64)), !dbg !626
  %cond1295 = trunc i64 %streq1294 to i1, !dbg !626
  br i1 %cond1295, label %then1296, label %else1297, !dbg !626

else1289:                                         ; preds = %else1245
  %s.ptr1329 = inttoptr i64 %call57 to ptr, !dbg !631
  %field1330 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1329, i32 0, i32 2, !dbg !631
  %output_path1331 = load i64, ptr %field1330, align 8, !dbg !631
  %streq1332 = call i64 @str_eq(i64 %output_path1331, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.206, i32 0, i32 1) to i64)), !dbg !631
  %strne.cmp1333 = icmp eq i64 %streq1332, 0, !dbg !631
  %strne1334 = zext i1 %strne.cmp1333 to i64, !dbg !631
  %cond1335 = trunc i64 %strne1334 to i1, !dbg !631
  br i1 %cond1335, label %then1336, label %else1337, !dbg !631

merge1290:                                        ; preds = %merge1338, %merge1325
  %ifval1368 = phi i64 [ %ifval1328, %merge1325 ], [ %ifval1367, %merge1338 ], !dbg !627
  br label %merge1246, !dbg !627

then1296:                                         ; preds = %then1288
  %call1299 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.203, i32 0, i32 1) to i64)), !dbg !626
  %call1300 = call i64 @__libc_exit(i64 1), !dbg !626
  br label %merge1298, !dbg !626

else1297:                                         ; preds = %then1288
  br label %merge1298, !dbg !626

merge1298:                                        ; preds = %else1297, %then1296
  %ifval1301 = phi i64 [ %call1300, %then1296 ], [ 0, %else1297 ], !dbg !626
  %ctx1302 = load i64, ptr %ctx, align 8, !dbg !632, !tbaa !6
  %ref1303 = load ptr, ptr %ctx, align 8, !dbg !632, !tbaa !227
  %call1304 = call i64 @CodegenCtx.get_target_machine(ptr %ref1303), !dbg !632
  %tm1305 = alloca i64, align 8, !dbg !632
  store i64 %call1304, ptr %tm1305, align 8, !dbg !632
    #dbg_declare(ptr %tm1305, !364, !DIExpression(), !633)
  %eq1306 = icmp eq i64 %call1304, 0, !dbg !632
  %eq.i641307 = zext i1 %eq1306 to i64, !dbg !632
  %cond1308 = trunc i64 %eq.i641307 to i1, !dbg !632
  br i1 %cond1308, label %then1309, label %else1310, !dbg !632

then1309:                                         ; preds = %merge1298
  %call1312 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.204, i32 0, i32 1) to i64)), !dbg !632
  %call1313 = call i64 @__libc_exit(i64 1), !dbg !632
  br label %merge1311, !dbg !632

else1310:                                         ; preds = %merge1298
  br label %merge1311, !dbg !632

merge1311:                                        ; preds = %else1310, %then1309
  %ifval1314 = phi i64 [ %call1313, %then1309 ], [ 0, %else1310 ], !dbg !632
  %s.ptr1315 = inttoptr i64 %call57 to ptr, !dbg !631
  %field1316 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1315, i32 0, i32 2, !dbg !631
  %output_path1317 = load i64, ptr %field1316, align 8, !dbg !631
  %call1318 = call i64 @emit_to_file(i64 %call1304, i64 %call1238, i64 %output_path1317, i64 0), !dbg !631
  %rc1319 = alloca i64, align 8, !dbg !631
  store i64 %call1318, ptr %rc1319, align 8, !dbg !631
    #dbg_declare(ptr %rc1319, !365, !DIExpression(), !634)
  %ne1320 = icmp ne i64 %call1318, 0, !dbg !631
  %ne.i641321 = zext i1 %ne1320 to i64, !dbg !631
  %cond1322 = trunc i64 %ne.i641321 to i1, !dbg !631
  br i1 %cond1322, label %then1323, label %else1324, !dbg !631

then1323:                                         ; preds = %merge1311
  %call1326 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.205, i32 0, i32 1) to i64)), !dbg !631
  %call1327 = call i64 @__libc_exit(i64 1), !dbg !631
  br label %merge1325, !dbg !631

else1324:                                         ; preds = %merge1311
  br label %merge1325, !dbg !631

merge1325:                                        ; preds = %else1324, %then1323
  %ifval1328 = phi i64 [ %call1327, %then1323 ], [ 0, %else1324 ], !dbg !631
  br label %merge1290, !dbg !631

then1336:                                         ; preds = %else1289
  %call1339 = call i64 @__vela_page_alloc(i64 8), !dbg !635
  %err_buf = alloca i64, align 8, !dbg !635
  store i64 %call1339, ptr %err_buf, align 8, !dbg !635
    #dbg_declare(ptr %err_buf, !366, !DIExpression(), !636)
  %call1340 = call i64 @__vela_store_byte(i64 %call1339, i64 0, i64 0), !dbg !635
  %s.ptr1341 = inttoptr i64 %call57 to ptr, !dbg !637
  %field1342 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1341, i32 0, i32 2, !dbg !637
  %output_path1343 = load i64, ptr %field1342, align 8, !dbg !637
  %call1344 = call i64 @LLVMPrintModuleToFile(i64 %call1238, i64 %output_path1343, i64 %call1339), !dbg !637
  %result = alloca i64, align 8, !dbg !637
  store i64 %call1344, ptr %result, align 8, !dbg !637
    #dbg_declare(ptr %result, !367, !DIExpression(), !638)
  %ne1345 = icmp ne i64 %call1344, 0, !dbg !637
  %ne.i641346 = zext i1 %ne1345 to i64, !dbg !637
  %cond1347 = trunc i64 %ne.i641346 to i1, !dbg !637
  br i1 %cond1347, label %then1348, label %else1349, !dbg !637

else1337:                                         ; preds = %else1289
  %ctx1354 = load i64, ptr %ctx, align 8, !dbg !639, !tbaa !6
  %ref1355 = load ptr, ptr %ctx, align 8, !dbg !639, !tbaa !227
  %call1356 = call i64 @CodegenCtx.print_ir(ptr %ref1355), !dbg !639
  %ir_msg = alloca i64, align 8, !dbg !639
  store i64 %call1356, ptr %ir_msg, align 8, !dbg !639
    #dbg_declare(ptr %ir_msg, !368, !DIExpression(), !640)
  %ne1357 = icmp ne i64 %call1356, 0, !dbg !639
  %ne.i641358 = zext i1 %ne1357 to i64, !dbg !639
  %cond1359 = trunc i64 %ne.i641358 to i1, !dbg !639
  br i1 %cond1359, label %then1360, label %else1361, !dbg !639

merge1338:                                        ; preds = %merge1362, %merge1350
  %ifval1367 = phi i64 [ %ifval1353, %merge1350 ], [ %ifval1366, %merge1362 ], !dbg !627
  br label %merge1290, !dbg !627

then1348:                                         ; preds = %then1336
  %call1351 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.207, i32 0, i32 1) to i64)), !dbg !637
  %call1352 = call i64 @__libc_exit(i64 1), !dbg !637
  br label %merge1350, !dbg !637

else1349:                                         ; preds = %then1336
  br label %merge1350, !dbg !637

merge1350:                                        ; preds = %else1349, %then1348
  %ifval1353 = phi i64 [ %call1352, %then1348 ], [ 0, %else1349 ], !dbg !637
  br label %merge1338, !dbg !637

then1360:                                         ; preds = %else1337
  %call1363 = call i64 @__vela_raw_cstr(i64 %call1356), !dbg !627
  %ir_str = alloca i64, align 8, !dbg !627
  store i64 %call1363, ptr %ir_str, align 8, !dbg !627
    #dbg_declare(ptr %ir_str, !369, !DIExpression(), !641)
  %call1364 = call i64 @print(i64 %call1363), !dbg !627
  %call1365 = call i64 @LLVMDisposeMessage(i64 %call1356), !dbg !627
  br label %merge1362, !dbg !627

else1361:                                         ; preds = %else1337
  br label %merge1362, !dbg !627

merge1362:                                        ; preds = %else1361, %then1360
  %ifval1366 = phi i64 [ %call1365, %then1360 ], [ 0, %else1361 ], !dbg !627
  br label %merge1338, !dbg !627
}

declare i64 @print_usage()

declare i64 @default_target_triple()

declare i64 @__vela_string_concat(i64, i64)

declare i64 @List.len(i64)

declare i64 @Lowerer.new()

declare i64 @Lowerer.lower_file(i64, i64)

declare i64 @Lowerer.get_errors(i64)

declare i64 @HirDesugar.new()

declare i64 @HirDesugar.run(i64, i64)

declare i64 @HirDesugar.changes(i64)

declare i64 @Lowerer.get_decl_count(i64)

declare i64 @print_hir_decl_names(i64)

declare i64 @Lowerer.get_decl(i64, i64)

declare i64 @mir_build(i64)

declare i64 @mir_result_blocks()

declare i64 @mir_result_stmts()

declare i64 @mir_result_fn_name()

declare i64 @mir_result_locals()

declare i64 @mir_build_and_cfg(i64)

declare i64 @cfg_result_loops()

declare i64 @cfg_result_reachable()

declare i64 @cfg_result_blocks()

declare i64 @Checker.new()

declare i64 @Checker.set_target(i64, i64)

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
!5 = !DILocation(line: 148, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "parse_cli", linkageName: "parse_cli", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14, !15}
!12 = !DILocalVariable(name: "opts", scope: !10, file: !1, line: 152, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "i", scope: !10, file: !1, line: 187, type: !13)
!15 = !DILocalVariable(name: "arg", scope: !10, file: !1, line: 189, type: !13)
!16 = !DILocation(line: 152, column: 5, scope: !10)
!17 = !DILocation(line: 152, scope: !10)
!18 = !DILocation(line: 187, column: 5, scope: !10)
!19 = !DILocation(line: 187, scope: !10)
!20 = !DILocation(line: 188, column: 5, scope: !10)
!21 = !DILocation(line: 189, column: 9, scope: !10)
!22 = !DILocation(line: 189, scope: !10)
!23 = !DILocation(line: 450, column: 5, scope: !10)
!24 = !DILocation(line: 192, column: 31, scope: !10)
!25 = !DILocation(line: 193, column: 13, scope: !10)
!26 = !DILocation(line: 196, column: 28, scope: !10)
!27 = !DILocation(line: 197, column: 13, scope: !10)
!28 = !DILocation(line: 200, column: 31, scope: !10)
!29 = !DILocation(line: 201, column: 15, scope: !10)
!30 = !DILocation(line: 202, column: 13, scope: !10)
!31 = !DILocation(line: 205, column: 15, scope: !10)
!32 = !DILocation(line: 212, column: 13, scope: !10)
!33 = !DILocation(line: 210, column: 30, scope: !10)
!34 = !DILocation(line: 211, column: 15, scope: !10)
!35 = !DILocation(line: 215, column: 15, scope: !10)
!36 = !DILocation(line: 222, column: 13, scope: !10)
!37 = !DILocation(line: 220, column: 32, scope: !10)
!38 = !DILocation(line: 221, column: 15, scope: !10)
!39 = !DILocation(line: 225, column: 15, scope: !10)
!40 = !DILocation(line: 232, column: 13, scope: !10)
!41 = !DILocation(line: 230, column: 30, scope: !10)
!42 = !DILocation(line: 231, column: 15, scope: !10)
!43 = !DILocation(line: 235, column: 15, scope: !10)
!44 = !DILocation(line: 242, column: 13, scope: !10)
!45 = !DILocation(line: 240, column: 32, scope: !10)
!46 = !DILocation(line: 241, column: 15, scope: !10)
!47 = !DILocation(line: 245, column: 15, scope: !10)
!48 = !DILocation(line: 252, column: 13, scope: !10)
!49 = !DILocation(line: 250, column: 28, scope: !10)
!50 = !DILocation(line: 251, column: 15, scope: !10)
!51 = !DILocation(line: 255, column: 28, scope: !10)
!52 = !DILocation(line: 256, column: 15, scope: !10)
!53 = !DILocation(line: 257, column: 13, scope: !10)
!54 = !DILocation(line: 260, column: 29, scope: !10)
!55 = !DILocation(line: 261, column: 15, scope: !10)
!56 = !DILocation(line: 262, column: 13, scope: !10)
!57 = !DILocation(line: 265, column: 27, scope: !10)
!58 = !DILocation(line: 266, column: 15, scope: !10)
!59 = !DILocation(line: 267, column: 13, scope: !10)
!60 = !DILocation(line: 270, column: 27, scope: !10)
!61 = !DILocation(line: 271, column: 15, scope: !10)
!62 = !DILocation(line: 272, column: 13, scope: !10)
!63 = !DILocation(line: 275, column: 28, scope: !10)
!64 = !DILocation(line: 276, column: 15, scope: !10)
!65 = !DILocation(line: 277, column: 13, scope: !10)
!66 = !DILocation(line: 280, column: 28, scope: !10)
!67 = !DILocation(line: 281, column: 15, scope: !10)
!68 = !DILocation(line: 282, column: 13, scope: !10)
!69 = !DILocation(line: 285, column: 29, scope: !10)
!70 = !DILocation(line: 286, column: 29, scope: !10)
!71 = !DILocation(line: 287, column: 15, scope: !10)
!72 = !DILocation(line: 288, column: 13, scope: !10)
!73 = !DILocation(line: 291, column: 29, scope: !10)
!74 = !DILocation(line: 292, column: 15, scope: !10)
!75 = !DILocation(line: 293, column: 13, scope: !10)
!76 = !DILocation(line: 296, column: 25, scope: !10)
!77 = !DILocation(line: 297, column: 29, scope: !10)
!78 = !DILocation(line: 298, column: 15, scope: !10)
!79 = !DILocation(line: 299, column: 13, scope: !10)
!80 = !DILocation(line: 302, column: 29, scope: !10)
!81 = !DILocation(line: 303, column: 15, scope: !10)
!82 = !DILocation(line: 304, column: 13, scope: !10)
!83 = !DILocation(line: 307, column: 15, scope: !10)
!84 = !DILocation(line: 314, column: 13, scope: !10)
!85 = !DILocation(line: 312, column: 30, scope: !10)
!86 = !DILocation(line: 313, column: 15, scope: !10)
!87 = !DILocation(line: 317, column: 15, scope: !10)
!88 = !DILocation(line: 324, column: 13, scope: !10)
!89 = !DILocation(line: 322, column: 27, scope: !10)
!90 = !DILocation(line: 323, column: 15, scope: !10)
!91 = !DILocation(line: 331, column: 15, scope: !10)
!92 = !DILocation(line: 338, column: 13, scope: !10)
!93 = !DILocation(line: 336, column: 32, scope: !10)
!94 = !DILocation(line: 337, column: 15, scope: !10)
!95 = !DILocation(line: 348, column: 15, scope: !10)
!96 = !DILocation(line: 355, column: 13, scope: !10)
!97 = !DILocation(line: 353, column: 28, scope: !10)
!98 = !DILocation(line: 354, column: 15, scope: !10)
!99 = !DILocation(line: 364, column: 15, scope: !10)
!100 = !DILocation(line: 372, column: 13, scope: !10)
!101 = !DILocation(line: 371, column: 15, scope: !10)
!102 = !DILocation(line: 375, column: 15, scope: !10)
!103 = !DILocation(line: 383, column: 13, scope: !10)
!104 = !DILocation(line: 380, column: 36, scope: !10)
!105 = !DILocation(line: 381, column: 36, scope: !10)
!106 = !DILocation(line: 382, column: 15, scope: !10)
!107 = !DILocation(line: 386, column: 15, scope: !10)
!108 = !DILocation(line: 398, column: 13, scope: !10)
!109 = !DILocation(line: 395, column: 34, scope: !10)
!110 = !DILocation(line: 396, column: 34, scope: !10)
!111 = !DILocation(line: 397, column: 15, scope: !10)
!112 = !DILocation(line: 401, column: 15, scope: !10)
!113 = !DILocation(line: 413, column: 13, scope: !10)
!114 = !DILocation(line: 410, column: 34, scope: !10)
!115 = !DILocation(line: 411, column: 34, scope: !10)
!116 = !DILocation(line: 412, column: 15, scope: !10)
!117 = !DILocation(line: 423, column: 32, scope: !10)
!118 = !DILocation(line: 424, column: 15, scope: !10)
!119 = !DILocation(line: 425, column: 13, scope: !10)
!120 = !DILocation(line: 435, column: 17, scope: !10)
!121 = !DILocation(line: 434, column: 19, scope: !10)
!122 = !DILocation(line: 443, column: 29, scope: !10)
!123 = !DILocation(line: 444, column: 29, scope: !10)
!124 = !DILocation(line: 448, column: 11, scope: !10)
!125 = distinct !DISubprogram(name: "is_valued_flag", linkageName: "is_valued_flag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!126 = !DILocation(line: 461, column: 22, scope: !125)
!127 = !DILocation(line: 462, column: 26, scope: !125)
!128 = !DILocation(line: 463, column: 35, scope: !125)
!129 = !DILocation(line: 464, column: 28, scope: !125)
!130 = !DILocation(line: 465, column: 26, scope: !125)
!131 = !DILocation(line: 466, column: 33, scope: !125)
!132 = !DILocation(line: 467, column: 30, scope: !125)
!133 = !DILocation(line: 468, column: 35, scope: !125)
!134 = !DILocation(line: 469, column: 27, scope: !125)
!135 = !DILocation(line: 470, column: 28, scope: !125)
!136 = !DILocation(line: 471, column: 29, scope: !125)
!137 = !DILocation(line: 472, column: 28, scope: !125)
!138 = !DILocation(line: 473, column: 34, scope: !125)
!139 = !DILocation(line: 474, column: 32, scope: !125)
!140 = !DILocation(line: 475, column: 32, scope: !125)
!141 = !DILocation(line: 476, column: 30, scope: !125)
!142 = !DILocation(line: 477, column: 5, scope: !125)
!143 = distinct !DISubprogram(name: "compile_multi", linkageName: "compile_multi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !144)
!144 = !{!145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175}
!145 = !DILocalVariable(name: "manifest_content", scope: !143, file: !1, line: 484, type: !13)
!146 = !DILocalVariable(name: "func_manifest_content", scope: !143, file: !1, line: 488, type: !13)
!147 = !DILocalVariable(name: "enum_manifest_content", scope: !143, file: !1, line: 492, type: !13)
!148 = !DILocalVariable(name: "dep_meta_count", scope: !143, file: !1, line: 499, type: !13)
!149 = !DILocalVariable(name: "dep_meta_contents", scope: !143, file: !1, line: 500, type: !13)
!150 = !DILocalVariable(name: "dmi", scope: !143, file: !1, line: 501, type: !13)
!151 = !DILocalVariable(name: "dm_path", scope: !143, file: !1, line: 503, type: !13)
!152 = !DILocalVariable(name: "dm_cstr", scope: !143, file: !1, line: 504, type: !13)
!153 = !DILocalVariable(name: "dm_content", scope: !143, file: !1, line: 505, type: !13)
!154 = !DILocalVariable(name: "file_count", scope: !143, file: !1, line: 509, type: !13)
!155 = !DILocalVariable(name: "error_count", scope: !143, file: !1, line: 510, type: !13)
!156 = !DILocalVariable(name: "cache", scope: !143, file: !1, line: 514, type: !13)
!157 = !DILocalVariable(name: "i", scope: !143, file: !1, line: 515, type: !13)
!158 = !DILocalVariable(name: "arg", scope: !143, file: !1, line: 517, type: !13)
!159 = !DILocalVariable(name: "fpath", scope: !143, file: !1, line: 527, type: !13)
!160 = !DILocalVariable(name: "fcstr", scope: !143, file: !1, line: 528, type: !13)
!161 = !DILocalVariable(name: "fsource", scope: !143, file: !1, line: 534, type: !13)
!162 = !DILocalVariable(name: "fout", scope: !143, file: !1, line: 535, type: !13)
!163 = !DILocalVariable(name: "fmeta_path", scope: !143, file: !1, line: 539, type: !13)
!164 = !DILocalVariable(name: "ckey", scope: !143, file: !1, line: 544, type: !13)
!165 = !DILocalVariable(name: "fparser", scope: !143, file: !1, line: 552, type: !13)
!166 = !DILocalVariable(name: "fdecls", scope: !143, file: !1, line: 553, type: !13)
!167 = !DILocalVariable(name: "fctx", scope: !143, file: !1, line: 568, type: !13)
!168 = !DILocalVariable(name: "dmi2", scope: !143, file: !1, line: 594, type: !13)
!169 = !DILocalVariable(name: "dmc", scope: !143, file: !1, line: 596, type: !13)
!170 = !DILocalVariable(name: "meta_path", scope: !143, file: !1, line: 615, type: !13)
!171 = !DILocalVariable(name: "is_bm", scope: !143, file: !1, line: 616, type: !13)
!172 = !DILocalVariable(name: "fm", scope: !143, file: !1, line: 620, type: !13)
!173 = !DILocalVariable(name: "ferr", scope: !143, file: !1, line: 621, type: !13)
!174 = !DILocalVariable(name: "frc", scope: !143, file: !1, line: 623, type: !13)
!175 = !DILocalVariable(name: "ckey2", scope: !143, file: !1, line: 637, type: !13)
!176 = !DILocation(line: 484, column: 5, scope: !143)
!177 = !DILocation(line: 484, scope: !143)
!178 = !DILocation(line: 486, column: 26, scope: !143)
!179 = !DILocation(line: 488, column: 5, scope: !143)
!180 = !DILocation(line: 488, scope: !143)
!181 = !DILocation(line: 490, column: 31, scope: !143)
!182 = !DILocation(line: 492, column: 5, scope: !143)
!183 = !DILocation(line: 492, scope: !143)
!184 = !DILocation(line: 494, column: 31, scope: !143)
!185 = !DILocation(line: 499, column: 5, scope: !143)
!186 = !DILocation(line: 499, scope: !143)
!187 = !DILocation(line: 500, column: 5, scope: !143)
!188 = !DILocation(line: 500, scope: !143)
!189 = !DILocation(line: 501, column: 5, scope: !143)
!190 = !DILocation(line: 501, scope: !143)
!191 = !DILocation(line: 502, column: 5, scope: !143)
!192 = !DILocation(line: 503, column: 9, scope: !143)
!193 = !DILocation(line: 503, scope: !143)
!194 = !DILocation(line: 504, column: 9, scope: !143)
!195 = !DILocation(line: 504, scope: !143)
!196 = !DILocation(line: 505, column: 9, scope: !143)
!197 = !DILocation(line: 505, scope: !143)
!198 = !DILocation(line: 507, column: 13, scope: !143)
!199 = !DILocation(line: 509, column: 5, scope: !143)
!200 = !DILocation(line: 509, scope: !143)
!201 = !DILocation(line: 510, column: 5, scope: !143)
!202 = !DILocation(line: 510, scope: !143)
!203 = !DILocation(line: 514, column: 5, scope: !143)
!204 = !DILocation(line: 514, scope: !143)
!205 = !DILocation(line: 515, column: 5, scope: !143)
!206 = !DILocation(line: 515, scope: !143)
!207 = !DILocation(line: 516, column: 5, scope: !143)
!208 = !DILocation(line: 517, column: 9, scope: !143)
!209 = !DILocation(line: 517, scope: !143)
!210 = !DILocation(line: 643, column: 11, scope: !143)
!211 = !DILocation(line: 519, column: 15, scope: !143)
!212 = !DILocation(line: 520, column: 13, scope: !143)
!213 = !DILocation(line: 523, column: 15, scope: !143)
!214 = !DILocation(line: 524, column: 13, scope: !143)
!215 = !DILocation(line: 527, column: 9, scope: !143)
!216 = !DILocation(line: 527, scope: !143)
!217 = !DILocation(line: 528, column: 9, scope: !143)
!218 = !DILocation(line: 528, scope: !143)
!219 = !DILocation(line: 529, column: 20, scope: !143)
!220 = !DILocation(line: 534, column: 9, scope: !143)
!221 = !DILocation(line: 534, scope: !143)
!222 = !DILocation(line: 535, column: 9, scope: !143)
!223 = !DILocation(line: 535, scope: !143)
!224 = !DILocation(line: 539, column: 9, scope: !143)
!225 = !DILocation(line: 539, scope: !143)
!226 = !DILocation(line: 541, column: 24, scope: !143)
!227 = !{!228, !228, i64 0}
!228 = !{!"vela_ptr", !8, i64 0}
!229 = !DILocation(line: 544, column: 13, scope: !143)
!230 = !DILocation(line: 544, scope: !143)
!231 = !DILocation(line: 549, column: 17, scope: !143)
!232 = !DILocation(line: 552, column: 9, scope: !143)
!233 = !DILocation(line: 552, scope: !143)
!234 = !DILocation(line: 553, column: 9, scope: !143)
!235 = !DILocation(line: 553, scope: !143)
!236 = !DILocation(line: 548, column: 19, scope: !143)
!237 = !DILocation(line: 558, column: 25, scope: !143)
!238 = !DILocation(line: 559, column: 15, scope: !143)
!239 = !DILocation(line: 560, column: 13, scope: !143)
!240 = !DILocation(line: 568, column: 9, scope: !143)
!241 = !DILocation(line: 568, scope: !143)
!242 = !DILocation(line: 570, column: 28, scope: !143)
!243 = !DILocation(line: 571, column: 30, scope: !143)
!244 = !DILocation(line: 594, column: 9, scope: !143)
!245 = !DILocation(line: 594, scope: !143)
!246 = !DILocation(line: 595, column: 9, scope: !143)
!247 = !DILocation(line: 596, column: 13, scope: !143)
!248 = !DILocation(line: 596, scope: !143)
!249 = !DILocation(line: 600, column: 18, scope: !143)
!250 = !DILocation(line: 609, column: 25, scope: !143)
!251 = !DILocation(line: 615, column: 13, scope: !143)
!252 = !DILocation(line: 615, scope: !143)
!253 = !DILocation(line: 616, column: 13, scope: !143)
!254 = !DILocation(line: 616, scope: !143)
!255 = !DILocation(line: 620, column: 9, scope: !143)
!256 = !DILocation(line: 620, scope: !143)
!257 = !DILocation(line: 621, column: 9, scope: !143)
!258 = !DILocation(line: 621, scope: !143)
!259 = !DILocation(line: 623, column: 9, scope: !143)
!260 = !DILocation(line: 623, scope: !143)
!261 = !DILocation(line: 627, column: 25, scope: !143)
!262 = !DILocation(line: 637, column: 21, scope: !143)
!263 = !DILocation(line: 637, scope: !143)
!264 = distinct !DISubprogram(name: "__vela_user_main", linkageName: "__vela_user_main", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !265)
!265 = !{!266, !267, !268, !269, !270, !271, !272, !273, !274, !275, !276, !277, !278, !279, !280, !281, !282, !283, !284, !285, !286, !287, !288, !289, !290, !291, !292, !293, !294, !295, !296, !297, !298, !299, !300, !301, !302, !303, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313, !314, !315, !316, !317, !318, !319, !320, !321, !322, !323, !324, !325, !326, !327, !328, !329, !330, !331, !332, !333, !334, !335, !336, !337, !338, !339, !340, !341, !342, !343, !344, !345, !346, !347, !348, !349, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360, !361, !362, !363, !364, !365, !366, !367, !368, !369}
!266 = !DILocalVariable(name: "argc", scope: !264, file: !1, line: 667, type: !13)
!267 = !DILocalVariable(name: "first_arg", scope: !264, file: !1, line: 674, type: !13)
!268 = !DILocalVariable(name: "opts", scope: !264, file: !1, line: 712, type: !13)
!269 = !DILocalVariable(name: "triple", scope: !264, file: !1, line: 724, type: !13)
!270 = !DILocalVariable(name: "profile_target", scope: !264, file: !1, line: 731, type: !13)
!271 = !DILocalVariable(name: "cfg", scope: !264, file: !1, line: 732, type: !13)
!272 = !DILocalVariable(name: "prof", scope: !264, file: !1, line: 733, type: !13)
!273 = !DILocalVariable(name: "plat", scope: !264, file: !1, line: 734, type: !13)
!274 = !DILocalVariable(name: "io", scope: !264, file: !1, line: 735, type: !13)
!275 = !DILocalVariable(name: "panic", scope: !264, file: !1, line: 736, type: !13)
!276 = !DILocalVariable(name: "rc", scope: !264, file: !1, line: 746, type: !13)
!277 = !DILocalVariable(name: "path", scope: !264, file: !1, line: 787, type: !13)
!278 = !DILocalVariable(name: "source", scope: !264, file: !1, line: 788, type: !13)
!279 = !DILocalVariable(name: "parse_total", scope: !264, file: !1, line: 792, type: !13)
!280 = !DILocalVariable(name: "parser", scope: !264, file: !1, line: 816, type: !13)
!281 = !DILocalVariable(name: "decls", scope: !264, file: !1, line: 817, type: !13)
!282 = !DILocalVariable(name: "file", scope: !264, file: !1, line: 838, type: !13)
!283 = !DILocalVariable(name: "lowerer", scope: !264, file: !1, line: 840, type: !13)
!284 = !DILocalVariable(name: "hir", scope: !264, file: !1, line: 841, type: !13)
!285 = !DILocalVariable(name: "low_errors", scope: !264, file: !1, line: 842, type: !13)
!286 = !DILocalVariable(name: "low_err_count", scope: !264, file: !1, line: 843, type: !13)
!287 = !DILocalVariable(name: "ei", scope: !264, file: !1, line: 845, type: !13)
!288 = !DILocalVariable(name: "ds", scope: !264, file: !1, line: 854, type: !13)
!289 = !DILocalVariable(name: "n_changes", scope: !264, file: !1, line: 856, type: !13)
!290 = !DILocalVariable(name: "n_decls", scope: !264, file: !1, line: 858, type: !13)
!291 = !DILocalVariable(name: "file", scope: !264, file: !1, line: 873, type: !13)
!292 = !DILocalVariable(name: "lowerer", scope: !264, file: !1, line: 875, type: !13)
!293 = !DILocalVariable(name: "low_errors", scope: !264, file: !1, line: 877, type: !13)
!294 = !DILocalVariable(name: "low_err_count", scope: !264, file: !1, line: 878, type: !13)
!295 = !DILocalVariable(name: "ei", scope: !264, file: !1, line: 880, type: !13)
!296 = !DILocalVariable(name: "fn_count", scope: !264, file: !1, line: 890, type: !13)
!297 = !DILocalVariable(name: "total_blocks", scope: !264, file: !1, line: 891, type: !13)
!298 = !DILocalVariable(name: "total_stmts", scope: !264, file: !1, line: 892, type: !13)
!299 = !DILocalVariable(name: "n_decls", scope: !264, file: !1, line: 893, type: !13)
!300 = !DILocalVariable(name: "di", scope: !264, file: !1, line: 894, type: !13)
!301 = !DILocalVariable(name: "d", scope: !264, file: !1, line: 896, type: !13)
!302 = !DILocalVariable(name: "bcount", scope: !264, file: !1, line: 902, type: !13)
!303 = !DILocalVariable(name: "scount", scope: !264, file: !1, line: 903, type: !13)
!304 = !DILocalVariable(name: "cfg_total_loops", scope: !264, file: !1, line: 929, type: !13)
!305 = !DILocalVariable(name: "cfg_total_reachable", scope: !264, file: !1, line: 930, type: !13)
!306 = !DILocalVariable(name: "d", scope: !264, file: !1, line: 933, type: !13)
!307 = !DILocalVariable(name: "file", scope: !264, file: !1, line: 973, type: !13)
!308 = !DILocalVariable(name: "lowerer", scope: !264, file: !1, line: 974, type: !13)
!309 = !DILocalVariable(name: "file", scope: !264, file: !1, line: 982, type: !13)
!310 = !DILocalVariable(name: "lowerer", scope: !264, file: !1, line: 983, type: !13)
!311 = !DILocalVariable(name: "n_decls", scope: !264, file: !1, line: 985, type: !13)
!312 = !DILocalVariable(name: "di", scope: !264, file: !1, line: 986, type: !13)
!313 = !DILocalVariable(name: "d", scope: !264, file: !1, line: 988, type: !13)
!314 = !DILocalVariable(name: "file", scope: !264, file: !1, line: 1016, type: !13)
!315 = !DILocalVariable(name: "chk", scope: !264, file: !1, line: 1017, type: !13)
!316 = !DILocalVariable(name: "warnings", scope: !264, file: !1, line: 1024, type: !13)
!317 = !DILocalVariable(name: "warn_count", scope: !264, file: !1, line: 1025, type: !13)
!318 = !DILocalVariable(name: "wi", scope: !264, file: !1, line: 1027, type: !13)
!319 = !DILocalVariable(name: "wmsg", scope: !264, file: !1, line: 1029, type: !13)
!320 = !DILocalVariable(name: "errors", scope: !264, file: !1, line: 1034, type: !13)
!321 = !DILocalVariable(name: "err_count", scope: !264, file: !1, line: 1035, type: !13)
!322 = !DILocalVariable(name: "ei", scope: !264, file: !1, line: 1037, type: !13)
!323 = !DILocalVariable(name: "msg", scope: !264, file: !1, line: 1039, type: !13)
!324 = !DILocalVariable(name: "total_phases", scope: !264, file: !1, line: 1055, type: !13)
!325 = !DILocalVariable(name: "run_hir", scope: !264, file: !1, line: 1056, type: !13)
!326 = !DILocalVariable(name: "hir_file", scope: !264, file: !1, line: 1072, type: !13)
!327 = !DILocalVariable(name: "lowerer", scope: !264, file: !1, line: 1073, type: !13)
!328 = !DILocalVariable(name: "low_errors", scope: !264, file: !1, line: 1075, type: !13)
!329 = !DILocalVariable(name: "low_err_count", scope: !264, file: !1, line: 1076, type: !13)
!330 = !DILocalVariable(name: "ei", scope: !264, file: !1, line: 1078, type: !13)
!331 = !DILocalVariable(name: "mir_fn_count", scope: !264, file: !1, line: 1097, type: !13)
!332 = !DILocalVariable(name: "mir_total_blocks", scope: !264, file: !1, line: 1098, type: !13)
!333 = !DILocalVariable(name: "mir_total_reachable", scope: !264, file: !1, line: 1099, type: !13)
!334 = !DILocalVariable(name: "mir_total_loops", scope: !264, file: !1, line: 1100, type: !13)
!335 = !DILocalVariable(name: "mir_borrow_conflicts", scope: !264, file: !1, line: 1101, type: !13)
!336 = !DILocalVariable(name: "mir_borrow_packed", scope: !264, file: !1, line: 1102, type: !13)
!337 = !DILocalVariable(name: "mir_escape_packed", scope: !264, file: !1, line: 1103, type: !13)
!338 = !DILocalVariable(name: "mir_scope_violations", scope: !264, file: !1, line: 1104, type: !13)
!339 = !DILocalVariable(name: "mir_num_arenas", scope: !264, file: !1, line: 1105, type: !13)
!340 = !DILocalVariable(name: "n_decls", scope: !264, file: !1, line: 1106, type: !13)
!341 = !DILocalVariable(name: "di", scope: !264, file: !1, line: 1107, type: !13)
!342 = !DILocalVariable(name: "d", scope: !264, file: !1, line: 1109, type: !13)
!343 = !DILocalVariable(name: "borrow_total", scope: !264, file: !1, line: 1142, type: !13)
!344 = !DILocalVariable(name: "borrow_mut", scope: !264, file: !1, line: 1143, type: !13)
!345 = !DILocalVariable(name: "borrow_conflicts", scope: !264, file: !1, line: 1150, type: !13)
!346 = !DILocalVariable(name: "lifetime_violations", scope: !264, file: !1, line: 1151, type: !13)
!347 = !DILocalVariable(name: "escape_total", scope: !264, file: !1, line: 1155, type: !13)
!348 = !DILocalVariable(name: "escape_promotable", scope: !264, file: !1, line: 1156, type: !13)
!349 = !DILocalVariable(name: "file", scope: !264, file: !1, line: 1180, type: !13)
!350 = !DILocalVariable(name: "ctx", scope: !264, file: !1, line: 1181, type: !13)
!351 = !DILocalVariable(name: "_st_content", scope: !264, file: !1, line: 1191, type: !13)
!352 = !DILocalVariable(name: "_ft_content", scope: !264, file: !1, line: 1197, type: !13)
!353 = !DILocalVariable(name: "_et_content", scope: !264, file: !1, line: 1203, type: !13)
!354 = !DILocalVariable(name: "dm_count_sf", scope: !264, file: !1, line: 1211, type: !13)
!355 = !DILocalVariable(name: "dmi_sf", scope: !264, file: !1, line: 1212, type: !13)
!356 = !DILocalVariable(name: "dm_path", scope: !264, file: !1, line: 1214, type: !13)
!357 = !DILocalVariable(name: "dm_cstr", scope: !264, file: !1, line: 1215, type: !13)
!358 = !DILocalVariable(name: "dm_content", scope: !264, file: !1, line: 1216, type: !13)
!359 = !DILocalVariable(name: "meta_path", scope: !264, file: !1, line: 1239, type: !13)
!360 = !DILocalVariable(name: "is_bm", scope: !264, file: !1, line: 1240, type: !13)
!361 = !DILocalVariable(name: "m", scope: !264, file: !1, line: 1247, type: !13)
!362 = !DILocalVariable(name: "tm", scope: !264, file: !1, line: 1255, type: !13)
!363 = !DILocalVariable(name: "rc", scope: !264, file: !1, line: 1261, type: !13)
!364 = !DILocalVariable(name: "tm", scope: !264, file: !1, line: 1271, type: !13)
!365 = !DILocalVariable(name: "rc", scope: !264, file: !1, line: 1277, type: !13)
!366 = !DILocalVariable(name: "err_buf", scope: !264, file: !1, line: 1284, type: !13)
!367 = !DILocalVariable(name: "result", scope: !264, file: !1, line: 1286, type: !13)
!368 = !DILocalVariable(name: "ir_msg", scope: !264, file: !1, line: 1293, type: !13)
!369 = !DILocalVariable(name: "ir_str", scope: !264, file: !1, line: 1295, type: !13)
!370 = !DILocation(line: 667, column: 5, scope: !264)
!371 = !DILocation(line: 667, scope: !264)
!372 = !DILocation(line: 674, column: 5, scope: !264)
!373 = !DILocation(line: 674, scope: !264)
!374 = !DILocation(line: 677, column: 9, scope: !264)
!375 = !DILocation(line: 681, column: 9, scope: !264)
!376 = !DILocation(line: 685, column: 9, scope: !264)
!377 = !DILocation(line: 689, column: 9, scope: !264)
!378 = !DILocation(line: 693, column: 9, scope: !264)
!379 = !DILocation(line: 697, column: 9, scope: !264)
!380 = !DILocation(line: 701, column: 9, scope: !264)
!381 = !DILocation(line: 705, column: 9, scope: !264)
!382 = !DILocation(line: 709, column: 9, scope: !264)
!383 = !DILocation(line: 712, column: 5, scope: !264)
!384 = !DILocation(line: 712, scope: !264)
!385 = !DILocation(line: 716, column: 9, scope: !264)
!386 = !DILocation(line: 720, column: 9, scope: !264)
!387 = !DILocation(line: 724, column: 5, scope: !264)
!388 = !DILocation(line: 724, scope: !264)
!389 = !DILocation(line: 726, column: 16, scope: !264)
!390 = !DILocation(line: 731, column: 9, scope: !264)
!391 = !DILocation(line: 731, scope: !264)
!392 = !DILocation(line: 732, column: 9, scope: !264)
!393 = !DILocation(line: 732, scope: !264)
!394 = !DILocation(line: 733, column: 9, scope: !264)
!395 = !DILocation(line: 733, scope: !264)
!396 = !DILocation(line: 734, column: 9, scope: !264)
!397 = !DILocation(line: 734, scope: !264)
!398 = !DILocation(line: 735, column: 9, scope: !264)
!399 = !DILocation(line: 735, scope: !264)
!400 = !DILocation(line: 736, column: 9, scope: !264)
!401 = !DILocation(line: 736, scope: !264)
!402 = !DILocation(line: 742, column: 9, scope: !264)
!403 = !DILocation(line: 746, column: 9, scope: !264)
!404 = !DILocation(line: 746, scope: !264)
!405 = !DILocation(line: 750, column: 9, scope: !264)
!406 = !DILocation(line: 784, column: 9, scope: !264)
!407 = !DILocation(line: 787, column: 5, scope: !264)
!408 = !DILocation(line: 787, scope: !264)
!409 = !DILocation(line: 788, column: 5, scope: !264)
!410 = !DILocation(line: 788, scope: !264)
!411 = !DILocation(line: 792, column: 5, scope: !264)
!412 = !DILocation(line: 792, scope: !264)
!413 = !DILocation(line: 799, column: 25, scope: !264)
!414 = !DILocation(line: 809, column: 29, scope: !264)
!415 = !DILocation(line: 816, column: 5, scope: !264)
!416 = !DILocation(line: 816, scope: !264)
!417 = !DILocation(line: 817, column: 5, scope: !264)
!418 = !DILocation(line: 817, scope: !264)
!419 = !DILocation(line: 796, column: 25, scope: !264)
!420 = !DILocation(line: 803, column: 25, scope: !264)
!421 = !DILocation(line: 806, column: 29, scope: !264)
!422 = !DILocation(line: 838, column: 9, scope: !264)
!423 = !DILocation(line: 838, scope: !264)
!424 = !DILocation(line: 840, column: 9, scope: !264)
!425 = !DILocation(line: 840, scope: !264)
!426 = !DILocation(line: 841, column: 9, scope: !264)
!427 = !DILocation(line: 841, scope: !264)
!428 = !DILocation(line: 842, column: 9, scope: !264)
!429 = !DILocation(line: 842, scope: !264)
!430 = !DILocation(line: 843, column: 9, scope: !264)
!431 = !DILocation(line: 843, scope: !264)
!432 = !DILocation(line: 868, column: 9, scope: !264)
!433 = !DILocation(line: 845, column: 13, scope: !264)
!434 = !DILocation(line: 845, scope: !264)
!435 = !DILocation(line: 846, column: 13, scope: !264)
!436 = !DILocation(line: 848, column: 20, scope: !264)
!437 = !DILocation(line: 854, column: 9, scope: !264)
!438 = !DILocation(line: 854, scope: !264)
!439 = !DILocation(line: 856, column: 9, scope: !264)
!440 = !DILocation(line: 856, scope: !264)
!441 = !DILocation(line: 858, column: 9, scope: !264)
!442 = !DILocation(line: 858, scope: !264)
!443 = !DILocation(line: 873, column: 9, scope: !264)
!444 = !DILocation(line: 873, scope: !264)
!445 = !DILocation(line: 875, column: 9, scope: !264)
!446 = !DILocation(line: 875, scope: !264)
!447 = !DILocation(line: 877, column: 9, scope: !264)
!448 = !DILocation(line: 877, scope: !264)
!449 = !DILocation(line: 878, column: 9, scope: !264)
!450 = !DILocation(line: 878, scope: !264)
!451 = !DILocation(line: 969, column: 9, scope: !264)
!452 = !DILocation(line: 880, column: 13, scope: !264)
!453 = !DILocation(line: 880, scope: !264)
!454 = !DILocation(line: 881, column: 13, scope: !264)
!455 = !DILocation(line: 883, column: 20, scope: !264)
!456 = !DILocation(line: 890, column: 9, scope: !264)
!457 = !DILocation(line: 890, scope: !264)
!458 = !DILocation(line: 891, column: 9, scope: !264)
!459 = !DILocation(line: 891, scope: !264)
!460 = !DILocation(line: 892, column: 9, scope: !264)
!461 = !DILocation(line: 892, scope: !264)
!462 = !DILocation(line: 893, column: 9, scope: !264)
!463 = !DILocation(line: 893, scope: !264)
!464 = !DILocation(line: 894, column: 9, scope: !264)
!465 = !DILocation(line: 894, scope: !264)
!466 = !DILocation(line: 895, column: 9, scope: !264)
!467 = !DILocation(line: 896, column: 13, scope: !264)
!468 = !DILocation(line: 896, scope: !264)
!469 = !DILocation(line: 923, column: 16, scope: !264)
!470 = !DILocation(line: 929, column: 9, scope: !264)
!471 = !DILocation(line: 929, scope: !264)
!472 = !DILocation(line: 930, column: 9, scope: !264)
!473 = !DILocation(line: 930, scope: !264)
!474 = !DILocation(line: 931, column: 12, scope: !264)
!475 = !DILocation(line: 932, column: 9, scope: !264)
!476 = !DILocation(line: 906, column: 33, scope: !264)
!477 = !DILocation(line: 902, column: 21, scope: !264)
!478 = !DILocation(line: 902, scope: !264)
!479 = !DILocation(line: 903, column: 21, scope: !264)
!480 = !DILocation(line: 903, scope: !264)
!481 = !DILocation(line: 904, column: 30, scope: !264)
!482 = !DILocation(line: 905, column: 34, scope: !264)
!483 = !DILocation(line: 933, column: 13, scope: !264)
!484 = !DILocation(line: 933, scope: !264)
!485 = !DILocation(line: 955, column: 16, scope: !264)
!486 = !DILocation(line: 938, column: 41, scope: !264)
!487 = !DILocation(line: 937, column: 37, scope: !264)
!488 = !DILocation(line: 973, column: 9, scope: !264)
!489 = !DILocation(line: 973, scope: !264)
!490 = !DILocation(line: 974, column: 9, scope: !264)
!491 = !DILocation(line: 974, scope: !264)
!492 = !DILocation(line: 982, column: 9, scope: !264)
!493 = !DILocation(line: 982, scope: !264)
!494 = !DILocation(line: 983, column: 9, scope: !264)
!495 = !DILocation(line: 983, scope: !264)
!496 = !DILocation(line: 985, column: 9, scope: !264)
!497 = !DILocation(line: 985, scope: !264)
!498 = !DILocation(line: 986, column: 9, scope: !264)
!499 = !DILocation(line: 986, scope: !264)
!500 = !DILocation(line: 987, column: 9, scope: !264)
!501 = !DILocation(line: 1006, column: 16, scope: !264)
!502 = !DILocation(line: 988, column: 13, scope: !264)
!503 = !DILocation(line: 988, scope: !264)
!504 = !DILocation(line: 1016, column: 9, scope: !264)
!505 = !DILocation(line: 1016, scope: !264)
!506 = !DILocation(line: 1017, column: 9, scope: !264)
!507 = !DILocation(line: 1017, scope: !264)
!508 = !DILocation(line: 1047, column: 9, scope: !264)
!509 = !DILocation(line: 1055, column: 5, scope: !264)
!510 = !DILocation(line: 1055, scope: !264)
!511 = !DILocation(line: 1056, column: 5, scope: !264)
!512 = !DILocation(line: 1056, scope: !264)
!513 = !DILocation(line: 1024, column: 9, scope: !264)
!514 = !DILocation(line: 1024, scope: !264)
!515 = !DILocation(line: 1025, column: 9, scope: !264)
!516 = !DILocation(line: 1025, scope: !264)
!517 = !DILocation(line: 1027, column: 13, scope: !264)
!518 = !DILocation(line: 1027, scope: !264)
!519 = !DILocation(line: 1028, column: 13, scope: !264)
!520 = !DILocation(line: 1031, column: 20, scope: !264)
!521 = !DILocation(line: 1034, column: 9, scope: !264)
!522 = !DILocation(line: 1034, scope: !264)
!523 = !DILocation(line: 1035, column: 9, scope: !264)
!524 = !DILocation(line: 1035, scope: !264)
!525 = !DILocation(line: 1029, column: 17, scope: !264)
!526 = !DILocation(line: 1029, scope: !264)
!527 = !DILocation(line: 1037, column: 13, scope: !264)
!528 = !DILocation(line: 1037, scope: !264)
!529 = !DILocation(line: 1038, column: 13, scope: !264)
!530 = !DILocation(line: 1041, column: 20, scope: !264)
!531 = !DILocation(line: 1039, column: 17, scope: !264)
!532 = !DILocation(line: 1039, scope: !264)
!533 = !DILocation(line: 1058, column: 17, scope: !264)
!534 = !DILocation(line: 1059, column: 22, scope: !264)
!535 = !DILocation(line: 1062, column: 17, scope: !264)
!536 = !DILocation(line: 1063, column: 22, scope: !264)
!537 = !DILocation(line: 1072, column: 9, scope: !264)
!538 = !DILocation(line: 1072, scope: !264)
!539 = !DILocation(line: 1073, column: 9, scope: !264)
!540 = !DILocation(line: 1073, scope: !264)
!541 = !DILocation(line: 1075, column: 9, scope: !264)
!542 = !DILocation(line: 1075, scope: !264)
!543 = !DILocation(line: 1076, column: 9, scope: !264)
!544 = !DILocation(line: 1076, scope: !264)
!545 = !DILocation(line: 1156, column: 13, scope: !264)
!546 = !DILocation(line: 1180, column: 5, scope: !264)
!547 = !DILocation(line: 1180, scope: !264)
!548 = !DILocation(line: 1181, column: 5, scope: !264)
!549 = !DILocation(line: 1181, scope: !264)
!550 = !DILocation(line: 1078, column: 13, scope: !264)
!551 = !DILocation(line: 1078, scope: !264)
!552 = !DILocation(line: 1079, column: 13, scope: !264)
!553 = !DILocation(line: 1081, column: 20, scope: !264)
!554 = !DILocation(line: 1097, column: 13, scope: !264)
!555 = !DILocation(line: 1097, scope: !264)
!556 = !DILocation(line: 1098, column: 13, scope: !264)
!557 = !DILocation(line: 1098, scope: !264)
!558 = !DILocation(line: 1099, column: 13, scope: !264)
!559 = !DILocation(line: 1099, scope: !264)
!560 = !DILocation(line: 1100, column: 13, scope: !264)
!561 = !DILocation(line: 1100, scope: !264)
!562 = !DILocation(line: 1101, column: 13, scope: !264)
!563 = !DILocation(line: 1101, scope: !264)
!564 = !DILocation(line: 1102, column: 13, scope: !264)
!565 = !DILocation(line: 1102, scope: !264)
!566 = !DILocation(line: 1103, column: 13, scope: !264)
!567 = !DILocation(line: 1103, scope: !264)
!568 = !DILocation(line: 1104, column: 13, scope: !264)
!569 = !DILocation(line: 1104, scope: !264)
!570 = !DILocation(line: 1105, column: 13, scope: !264)
!571 = !DILocation(line: 1105, scope: !264)
!572 = !DILocation(line: 1106, column: 13, scope: !264)
!573 = !DILocation(line: 1106, scope: !264)
!574 = !DILocation(line: 1107, column: 13, scope: !264)
!575 = !DILocation(line: 1107, scope: !264)
!576 = !DILocation(line: 1108, column: 13, scope: !264)
!577 = !DILocation(line: 1109, column: 17, scope: !264)
!578 = !DILocation(line: 1109, scope: !264)
!579 = !DILocation(line: 1129, column: 20, scope: !264)
!580 = !DILocation(line: 1142, column: 13, scope: !264)
!581 = !DILocation(line: 1142, scope: !264)
!582 = !DILocation(line: 1143, column: 13, scope: !264)
!583 = !DILocation(line: 1143, scope: !264)
!584 = !DILocation(line: 1150, column: 13, scope: !264)
!585 = !DILocation(line: 1150, scope: !264)
!586 = !DILocation(line: 1151, column: 13, scope: !264)
!587 = !DILocation(line: 1151, scope: !264)
!588 = !DILocation(line: 1155, column: 13, scope: !264)
!589 = !DILocation(line: 1155, scope: !264)
!590 = !DILocation(line: 1156, scope: !264)
!591 = !DILocation(line: 1122, column: 40, scope: !264)
!592 = !DILocation(line: 1114, column: 38, scope: !264)
!593 = !DILocation(line: 1115, column: 42, scope: !264)
!594 = !DILocation(line: 1116, column: 41, scope: !264)
!595 = !DILocation(line: 1117, column: 45, scope: !264)
!596 = !DILocation(line: 1118, column: 46, scope: !264)
!597 = !DILocation(line: 1119, column: 43, scope: !264)
!598 = !DILocation(line: 1120, column: 43, scope: !264)
!599 = !DILocation(line: 1121, column: 46, scope: !264)
!600 = !DILocation(line: 1183, column: 23, scope: !264)
!601 = !DILocation(line: 1184, column: 25, scope: !264)
!602 = !DILocation(line: 1191, column: 9, scope: !264)
!603 = !DILocation(line: 1191, scope: !264)
!604 = !DILocation(line: 1197, column: 9, scope: !264)
!605 = !DILocation(line: 1197, scope: !264)
!606 = !DILocation(line: 1203, column: 9, scope: !264)
!607 = !DILocation(line: 1203, scope: !264)
!608 = !DILocation(line: 1211, column: 5, scope: !264)
!609 = !DILocation(line: 1211, scope: !264)
!610 = !DILocation(line: 1212, column: 5, scope: !264)
!611 = !DILocation(line: 1212, scope: !264)
!612 = !DILocation(line: 1213, column: 5, scope: !264)
!613 = !DILocation(line: 1214, column: 9, scope: !264)
!614 = !DILocation(line: 1214, scope: !264)
!615 = !DILocation(line: 1215, column: 9, scope: !264)
!616 = !DILocation(line: 1215, scope: !264)
!617 = !DILocation(line: 1216, column: 9, scope: !264)
!618 = !DILocation(line: 1216, scope: !264)
!619 = !DILocation(line: 1220, column: 16, scope: !264)
!620 = !DILocation(line: 1239, column: 9, scope: !264)
!621 = !DILocation(line: 1239, scope: !264)
!622 = !DILocation(line: 1240, column: 9, scope: !264)
!623 = !DILocation(line: 1240, scope: !264)
!624 = !DILocation(line: 1247, column: 5, scope: !264)
!625 = !DILocation(line: 1247, scope: !264)
!626 = !DILocation(line: 1261, column: 9, scope: !264)
!627 = !DILocation(line: 1295, column: 13, scope: !264)
!628 = !DILocation(line: 1255, column: 9, scope: !264)
!629 = !DILocation(line: 1255, scope: !264)
!630 = !DILocation(line: 1261, scope: !264)
!631 = !DILocation(line: 1277, column: 9, scope: !264)
!632 = !DILocation(line: 1271, column: 9, scope: !264)
!633 = !DILocation(line: 1271, scope: !264)
!634 = !DILocation(line: 1277, scope: !264)
!635 = !DILocation(line: 1284, column: 9, scope: !264)
!636 = !DILocation(line: 1284, scope: !264)
!637 = !DILocation(line: 1286, column: 9, scope: !264)
!638 = !DILocation(line: 1286, scope: !264)
!639 = !DILocation(line: 1293, column: 9, scope: !264)
!640 = !DILocation(line: 1293, scope: !264)
!641 = !DILocation(line: 1295, scope: !264)

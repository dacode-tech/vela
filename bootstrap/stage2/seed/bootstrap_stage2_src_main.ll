; ModuleID = 'bootstrap/stage2/src/main.vl'
source_filename = "bootstrap/stage2/src/main.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

%HirDecl = type { i8, i64 }

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"llvm-ir\00" }>
@.vstr.4 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.5 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--version\00" }>
@.vstr.8 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--help\00" }>
@.vstr.9 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-h\00" }>
@.vstr.10 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-o\00" }>
@.vstr.11 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela: error: -o requires an argument\00" }>
@.vstr.12 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--target\00" }>
@.vstr.13 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --target requires an argument\00" }>
@.vstr.14 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--emit\00" }>
@.vstr.15 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela: error: --emit requires an argument\00" }>
@.vstr.16 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--test\00" }>
@.vstr.17 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"--check\00" }>
@.vstr.18 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--dump-hir\00" }>
@.vstr.19 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--dump-mir\00" }>
@.vstr.20 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"--typed-abi\00" }>
@.vstr.21 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"--no-typed-abi\00" }>
@.vstr.22 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--no-hir\00" }>
@.vstr.23 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"--hir\00" }>
@.vstr.24 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--no-mir\00" }>
@.vstr.25 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"--mir\00" }>
@.vstr.26 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"--test-filter\00" }>
@.vstr.27 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"vela: error: --test-filter requires an argument\00" }>
@.vstr.28 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--emit-dir\00" }>
@.vstr.29 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"vela: error: --emit-dir requires an argument\00" }>
@.vstr.30 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"--struct-types\00" }>
@.vstr.31 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"vela: error: --struct-types requires an argument\00" }>
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.33 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--enable\00" }>
@.vstr.34 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--disable\00" }>
@.vstr.35 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--config\00" }>
@.vstr.36 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"vela: error: flag requires a value\00" }>
@.vstr.37 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"vela: error: unknown flag\00" }>
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-o\00" }>
@.vstr.40 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--target\00" }>
@.vstr.41 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--emit\00" }>
@.vstr.42 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"--test-filter\00" }>
@.vstr.43 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--emit-dir\00" }>
@.vstr.44 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--enable\00" }>
@.vstr.45 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--disable\00" }>
@.vstr.46 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--config\00" }>
@.vstr.47 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"--struct-types\00" }>
@.vstr.48 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.49 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.50 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"vela: [\00" }>
@.vstr.51 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"] compiling \00" }>
@.vstr.52 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"vela: parse error in \00" }>
@.vstr.53 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"vela: error writing \00" }>
@.vstr.54 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"vela: error: --emit-dir requires input files\00" }>
@.vstr.55 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"vela: compiled \00" }>
@.vstr.56 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" files\00" }>
@.vstr.57 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"vela: \00" }>
@.vstr.58 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" errors\00" }>
@.vstr.59 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"vela: done\00" }>
@.vstr.60 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fmt\00" }>
@.vstr.61 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mod\00" }>
@.vstr.62 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"lint\00" }>
@.vstr.63 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"features\00" }>
@.vstr.64 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"configure\00" }>
@.vstr.65 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"net-test\00" }>
@.vstr.66 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"lsp\00" }>
@.vstr.67 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela 0.11.0 (stage2-t7)\00" }>
@.vstr.68 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.69 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela: error: no input file specified\00" }>
@.vstr.70 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.71 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --test-filter requires --test\00" }>
@.vstr.72 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.73 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"llvm-ir\00" }>
@.vstr.74 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"obj\00" }>
@.vstr.75 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"asm\00" }>
@.vstr.76 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.77 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.78 = internal constant <{ i64, [76 x i8] }> <{ i64 75, [76 x i8] c"vela: error: unsupported emit mode (supported: llvm-ir, obj, asm, hir, mir)\00" }>
@.vstr.79 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.80 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.81 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.82 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.83 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.84 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [1/\00" }>
@.vstr.85 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"] parsing...\00" }>
@.vstr.86 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"vela: parse failed\00" }>
@.vstr.87 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela: warning: no declarations found\00" }>
@.vstr.88 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.89 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"vela: [2/2] lowering to HIR...\00" }>
@.vstr.90 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"vela: HIR lowering failed\00" }>
@.vstr.91 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: HIR lowering complete\00" }>
@.vstr.92 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"HIR summary:\00" }>
@.vstr.93 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"  declarations: \00" }>
@.vstr.94 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"  desugar changes: \00" }>
@.vstr.95 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.96 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"vela: [2/4] lowering to HIR...\00" }>
@.vstr.97 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"vela: HIR lowering failed\00" }>
@.vstr.98 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: [3/4] building MIR...\00" }>
@.vstr.99 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela: mir: building fn \00" }>
@.vstr.100 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  mir fn \00" }>
@.vstr.101 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c": blocks=\00" }>
@.vstr.102 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" locals=\00" }>
@.vstr.103 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" stmts=\00" }>
@.vstr.104 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"vela: MIR build complete\00" }>
@.vstr.105 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"vela: [4/4] analyzing CFG...\00" }>
@.vstr.106 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  cfg fn \00" }>
@.vstr.107 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c": reachable=\00" }>
@.vstr.108 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.109 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" loops=\00" }>
@.vstr.110 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"MIR summary:\00" }>
@.vstr.111 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"  functions: \00" }>
@.vstr.112 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"  total blocks: \00" }>
@.vstr.113 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"  total statements: \00" }>
@.vstr.114 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"  total loops: \00" }>
@.vstr.115 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"  reachable blocks: \00" }>
@.vstr.116 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  mir fn \00" }>
@.vstr.117 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c": blocks=\00" }>
@.vstr.118 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" locals=\00" }>
@.vstr.119 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" stmts=\00" }>
@.vstr.120 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [2/\00" }>
@.vstr.121 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"] type checking...\00" }>
@.vstr.122 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela: type check failed\00" }>
@.vstr.123 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela: type check passed\00" }>
@.vstr.124 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [2/\00" }>
@.vstr.125 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"] validating HIR...\00" }>
@.vstr.126 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: HIR validation failed\00" }>
@.vstr.127 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: HIR validation passed\00" }>
@.vstr.128 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [3/\00" }>
@.vstr.129 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"] analyzing MIR...\00" }>
@.vstr.130 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: MIR analysis passed (\00" }>
@.vstr.131 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" fns, \00" }>
@.vstr.132 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" blocks, \00" }>
@.vstr.133 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" loops, \00" }>
@.vstr.134 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" dead)\00" }>
@.vstr.135 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"vela: MIR borrows: \00" }>
@.vstr.136 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" total, \00" }>
@.vstr.137 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" mut, \00" }>
@.vstr.138 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" conflicts\00" }>
@.vstr.139 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"vela: MIR escapes: \00" }>
@.vstr.140 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" escaping, \00" }>
@.vstr.141 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c" stack-promotable\00" }>
@.vstr.142 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"vela: MIR lifetime: \00" }>
@.vstr.143 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" violations\00" }>
@.vstr.144 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"vela: MIR scope: \00" }>
@.vstr.145 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c" cross-scope, \00" }>
@.vstr.146 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" arena locals\00" }>
@.vstr.147 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"vela: [\00" }>
@.vstr.148 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.149 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"] generating IR...\00" }>
@.vstr.150 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"obj\00" }>
@.vstr.151 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.152 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --emit obj requires -o <file>\00" }>
@.vstr.153 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"vela: error: no target machine for object emission\00" }>
@.vstr.154 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"vela: error: failed to emit object file\00" }>
@.vstr.155 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"asm\00" }>
@.vstr.156 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.157 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --emit asm requires -o <file>\00" }>
@.vstr.158 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"vela: error: no target machine for assembly emission\00" }>
@.vstr.159 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"vela: error: failed to emit assembly file\00" }>
@.vstr.160 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.161 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela: error: failed to write output file\00" }>
@.vstr.162 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"vela: done\00" }>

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

define i64 @CliOptions.__field_get_input_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %input_path = load i64, ptr %f.ptr, align 8
  ret i64 %input_path
}

define i64 @CliOptions.__field_set_input_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_input_cstr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %input_cstr = load i64, ptr %f.ptr, align 8
  ret i64 %input_cstr
}

define i64 @CliOptions.__field_set_input_cstr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_output_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %output_path = load i64, ptr %f.ptr, align 8
  ret i64 %output_path
}

define i64 @CliOptions.__field_set_output_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_target_triple(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %target_triple = load i64, ptr %f.ptr, align 8
  ret i64 %target_triple
}

define i64 @CliOptions.__field_set_target_triple(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_emit_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %emit_mode = load i64, ptr %f.ptr, align 8
  ret i64 %emit_mode
}

define i64 @CliOptions.__field_set_emit_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_emit_dir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %emit_dir = load i64, ptr %f.ptr, align 8
  ret i64 %emit_dir
}

define i64 @CliOptions.__field_set_emit_dir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_show_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %show_version = load i64, ptr %f.ptr, align 8
  ret i64 %show_version
}

define i64 @CliOptions.__field_set_show_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_show_help(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %show_help = load i64, ptr %f.ptr, align 8
  ret i64 %show_help
}

define i64 @CliOptions.__field_set_show_help(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_test_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %test_mode = load i64, ptr %f.ptr, align 8
  ret i64 %test_mode
}

define i64 @CliOptions.__field_set_test_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_test_filter(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %test_filter = load i64, ptr %f.ptr, align 8
  ret i64 %test_filter
}

define i64 @CliOptions.__field_set_test_filter(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_check_only(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %check_only = load i64, ptr %f.ptr, align 8
  ret i64 %check_only
}

define i64 @CliOptions.__field_set_check_only(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_dump_hir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %dump_hir = load i64, ptr %f.ptr, align 8
  ret i64 %dump_hir
}

define i64 @CliOptions.__field_set_dump_hir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_dump_mir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %dump_mir = load i64, ptr %f.ptr, align 8
  ret i64 %dump_mir
}

define i64 @CliOptions.__field_set_dump_mir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_typed_abi(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  %typed_abi = load i64, ptr %f.ptr, align 8
  ret i64 %typed_abi
}

define i64 @CliOptions.__field_set_typed_abi(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_enable_hir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  %enable_hir = load i64, ptr %f.ptr, align 8
  ret i64 %enable_hir
}

define i64 @CliOptions.__field_set_enable_hir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_enable_mir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15
  %enable_mir = load i64, ptr %f.ptr, align 8
  ret i64 %enable_mir
}

define i64 @CliOptions.__field_set_enable_mir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_no_mir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16
  %no_mir = load i64, ptr %f.ptr, align 8
  ret i64 %no_mir
}

define i64 @CliOptions.__field_set_no_mir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_struct_types_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17
  %struct_types_path = load i64, ptr %f.ptr, align 8
  ret i64 %struct_types_path
}

define i64 @CliOptions.__field_set_struct_types_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 17
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_struct_types_cstr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 18
  %struct_types_cstr = load i64, ptr %f.ptr, align 8
  ret i64 %struct_types_cstr
}

define i64 @CliOptions.__field_set_struct_types_cstr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 18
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
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !12
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !12
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !12
  store i64 0, ptr %field1, align 8, !dbg !12
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !12
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !12
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !12
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !12
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !12
  store i64 0, ptr %field6, align 8, !dbg !12
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !12
  store i64 0, ptr %field7, align 8, !dbg !12
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !12
  store i64 0, ptr %field8, align 8, !dbg !12
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !12
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !12
  store i64 0, ptr %field10, align 8, !dbg !12
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !12
  store i64 0, ptr %field11, align 8, !dbg !12
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !12
  store i64 0, ptr %field12, align 8, !dbg !12
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !12
  store i64 1, ptr %field13, align 8, !dbg !12
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !12
  store i64 1, ptr %field14, align 8, !dbg !12
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !12
  store i64 1, ptr %field15, align 8, !dbg !12
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !12
  store i64 0, ptr %field16, align 8, !dbg !12
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 17, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %field17, align 8, !dbg !12
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 18, !dbg !12
  store i64 0, ptr %field18, align 8, !dbg !12
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !12
  store i64 %struct.i64, ptr %opts, align 8, !dbg !12
    #dbg_declare(ptr %opts, !8, !DIExpression(), !13)
  %i = alloca i64, align 8, !dbg !14
  store i64 1, ptr %i, align 8, !dbg !14
    #dbg_declare(ptr %i, !10, !DIExpression(), !15)
  br label %while.cond, !dbg !16

while.cond:                                       ; preds = %merge393, %merge378, %merge327, %merge299, %merge271, %then246, %then229, %then216, %then199, %then186, %then173, %then160, %then147, %then134, %then121, %merge105, %merge77, %merge51, %entry
  %i19 = load i64, ptr %i, align 8, !dbg !16
  %argc20 = load i64, ptr %argc, align 8, !dbg !16
  %lt = icmp slt i64 %i19, %argc20, !dbg !16
  %lt.i64 = zext i1 %lt to i64, !dbg !16
  %cond = trunc i64 %lt.i64 to i1, !dbg !16
  br i1 %cond, label %while.body, label %while.end, !dbg !16

while.body:                                       ; preds = %while.cond
  %i21 = load i64, ptr %i, align 8, !dbg !17
  %a.i32 = trunc i64 %i21 to i32, !dbg !17
  %call = call ptr @make_arg_string(i32 %a.i32), !dbg !17
  %r.nat = ptrtoint ptr %call to i64, !dbg !17
  %arg = alloca i64, align 8, !dbg !17
  store i64 %r.nat, ptr %arg, align 8, !dbg !17
    #dbg_declare(ptr %arg, !11, !DIExpression(), !18)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !17
  %cond22 = trunc i64 %streq to i1, !dbg !17
  br i1 %cond22, label %then, label %else, !dbg !17

while.end:                                        ; preds = %while.cond
  %opts409 = load ptr, ptr %opts, align 8, !dbg !19
  %v.i64410 = ptrtoint ptr %opts409 to i64, !dbg !19
  %ret.ptr411 = inttoptr i64 %v.i64410 to ptr, !dbg !19
  ret ptr %ret.ptr411, !dbg !19

then:                                             ; preds = %while.body
  %opts23 = load ptr, ptr %opts, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %opts23 to i64, !dbg !20
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !20
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !20
  store i64 1, ptr %field24, align 8, !dbg !20
  %opts25 = load ptr, ptr %opts, align 8, !dbg !21
  %v.i6426 = ptrtoint ptr %opts25 to i64, !dbg !21
  %ret.ptr = inttoptr i64 %v.i6426 to ptr, !dbg !21
  ret ptr %ret.ptr, !dbg !21

else:                                             ; preds = %while.body
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %streq27 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !21
  %or.l = trunc i64 %streq27 to i1, !dbg !21
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !21

or.rhs:                                           ; preds = %merge
  %streq28 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !21
  br label %or.merge, !dbg !21

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %streq28, %or.rhs ], !dbg !21
  %cond29 = trunc i64 %or to i1, !dbg !21
  br i1 %cond29, label %then30, label %else31, !dbg !21

then30:                                           ; preds = %or.merge
  %opts33 = load ptr, ptr %opts, align 8, !dbg !22
  %v.i6434 = ptrtoint ptr %opts33 to i64, !dbg !22
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !22
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 7, !dbg !22
  store i64 1, ptr %field36, align 8, !dbg !22
  %opts37 = load ptr, ptr %opts, align 8, !dbg !23
  %v.i6438 = ptrtoint ptr %opts37 to i64, !dbg !23
  %ret.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !23
  ret ptr %ret.ptr39, !dbg !23

else31:                                           ; preds = %or.merge
  br label %merge32, !dbg !23

merge32:                                          ; preds = %else31
  %streq40 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !23
  %cond41 = trunc i64 %streq40 to i1, !dbg !23
  br i1 %cond41, label %then42, label %else43, !dbg !23

then42:                                           ; preds = %merge32
  %i45 = load i64, ptr %i, align 8, !dbg !24
  %add = add i64 %i45, 1, !dbg !24
  store i64 %add, ptr %i, align 8, !dbg !24
  %i46 = load i64, ptr %i, align 8, !dbg !24
  %argc47 = load i64, ptr %argc, align 8, !dbg !24
  %ge = icmp sge i64 %i46, %argc47, !dbg !24
  %ge.i64 = zext i1 %ge to i64, !dbg !24
  %cond48 = trunc i64 %ge.i64 to i1, !dbg !24
  br i1 %cond48, label %then49, label %else50, !dbg !24

else43:                                           ; preds = %merge32
  br label %merge44, !dbg !25

merge44:                                          ; preds = %else43, %post.cont
  %ifval62 = phi i64 [ 0, %post.cont ], [ 0, %else43 ], !dbg !25
  %streq63 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64)), !dbg !25
  %cond64 = trunc i64 %streq63 to i1, !dbg !25
  br i1 %cond64, label %then65, label %else66, !dbg !25

then49:                                           ; preds = %then42
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr)), !dbg !24
  call void @__libc_exit(i32 1), !dbg !24
  br label %merge51, !dbg !24

else50:                                           ; preds = %then42
  br label %merge51, !dbg !24

merge51:                                          ; preds = %else50, %then49
  %ifval = phi i64 [ 0, %then49 ], [ 0, %else50 ], !dbg !24
  %i52 = load i64, ptr %i, align 8, !dbg !26
  %a.i3253 = trunc i64 %i52 to i32, !dbg !26
  %call54 = call ptr @make_arg_string(i32 %a.i3253), !dbg !26
  %r.nat55 = ptrtoint ptr %call54 to i64, !dbg !26
  %opts56 = load ptr, ptr %opts, align 8, !dbg !26
  %v.i6457 = ptrtoint ptr %opts56 to i64, !dbg !26
  %s.ptr58 = inttoptr i64 %v.i6457 to ptr, !dbg !26
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 2, !dbg !26
  store i64 %r.nat55, ptr %field59, align 8, !dbg !26
  %i60 = load i64, ptr %i, align 8, !dbg !27
  %add61 = add i64 %i60, 1, !dbg !27
  store i64 %add61, ptr %i, align 8, !dbg !27
  br label %while.cond, !dbg !25

post.cont:                                        ; No predecessors!
  br label %merge44, !dbg !25

then65:                                           ; preds = %merge44
  %i68 = load i64, ptr %i, align 8, !dbg !28
  %add69 = add i64 %i68, 1, !dbg !28
  store i64 %add69, ptr %i, align 8, !dbg !28
  %i70 = load i64, ptr %i, align 8, !dbg !28
  %argc71 = load i64, ptr %argc, align 8, !dbg !28
  %ge72 = icmp sge i64 %i70, %argc71, !dbg !28
  %ge.i6473 = zext i1 %ge72 to i64, !dbg !28
  %cond74 = trunc i64 %ge.i6473 to i1, !dbg !28
  br i1 %cond74, label %then75, label %else76, !dbg !28

else66:                                           ; preds = %merge44
  br label %merge67, !dbg !29

merge67:                                          ; preds = %else66, %post.cont89
  %ifval90 = phi i64 [ 0, %post.cont89 ], [ 0, %else66 ], !dbg !29
  %streq91 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !29
  %cond92 = trunc i64 %streq91 to i1, !dbg !29
  br i1 %cond92, label %then93, label %else94, !dbg !29

then75:                                           ; preds = %then65
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr)), !dbg !28
  call void @__libc_exit(i32 1), !dbg !28
  br label %merge77, !dbg !28

else76:                                           ; preds = %then65
  br label %merge77, !dbg !28

merge77:                                          ; preds = %else76, %then75
  %ifval78 = phi i64 [ 0, %then75 ], [ 0, %else76 ], !dbg !28
  %i79 = load i64, ptr %i, align 8, !dbg !30
  %a.i3280 = trunc i64 %i79 to i32, !dbg !30
  %call81 = call ptr @make_arg_string(i32 %a.i3280), !dbg !30
  %r.nat82 = ptrtoint ptr %call81 to i64, !dbg !30
  %opts83 = load ptr, ptr %opts, align 8, !dbg !30
  %v.i6484 = ptrtoint ptr %opts83 to i64, !dbg !30
  %s.ptr85 = inttoptr i64 %v.i6484 to ptr, !dbg !30
  %field86 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr85, i32 0, i32 3, !dbg !30
  store i64 %r.nat82, ptr %field86, align 8, !dbg !30
  %i87 = load i64, ptr %i, align 8, !dbg !31
  %add88 = add i64 %i87, 1, !dbg !31
  store i64 %add88, ptr %i, align 8, !dbg !31
  br label %while.cond, !dbg !29

post.cont89:                                      ; No predecessors!
  br label %merge67, !dbg !29

then93:                                           ; preds = %merge67
  %i96 = load i64, ptr %i, align 8, !dbg !32
  %add97 = add i64 %i96, 1, !dbg !32
  store i64 %add97, ptr %i, align 8, !dbg !32
  %i98 = load i64, ptr %i, align 8, !dbg !32
  %argc99 = load i64, ptr %argc, align 8, !dbg !32
  %ge100 = icmp sge i64 %i98, %argc99, !dbg !32
  %ge.i64101 = zext i1 %ge100 to i64, !dbg !32
  %cond102 = trunc i64 %ge.i64101 to i1, !dbg !32
  br i1 %cond102, label %then103, label %else104, !dbg !32

else94:                                           ; preds = %merge67
  br label %merge95, !dbg !33

merge95:                                          ; preds = %else94, %post.cont117
  %ifval118 = phi i64 [ 0, %post.cont117 ], [ 0, %else94 ], !dbg !33
  %streq119 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !33
  %cond120 = trunc i64 %streq119 to i1, !dbg !33
  br i1 %cond120, label %then121, label %else122, !dbg !33

then103:                                          ; preds = %then93
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr)), !dbg !32
  call void @__libc_exit(i32 1), !dbg !32
  br label %merge105, !dbg !32

else104:                                          ; preds = %then93
  br label %merge105, !dbg !32

merge105:                                         ; preds = %else104, %then103
  %ifval106 = phi i64 [ 0, %then103 ], [ 0, %else104 ], !dbg !32
  %i107 = load i64, ptr %i, align 8, !dbg !34
  %a.i32108 = trunc i64 %i107 to i32, !dbg !34
  %call109 = call ptr @make_arg_string(i32 %a.i32108), !dbg !34
  %r.nat110 = ptrtoint ptr %call109 to i64, !dbg !34
  %opts111 = load ptr, ptr %opts, align 8, !dbg !34
  %v.i64112 = ptrtoint ptr %opts111 to i64, !dbg !34
  %s.ptr113 = inttoptr i64 %v.i64112 to ptr, !dbg !34
  %field114 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr113, i32 0, i32 4, !dbg !34
  store i64 %r.nat110, ptr %field114, align 8, !dbg !34
  %i115 = load i64, ptr %i, align 8, !dbg !35
  %add116 = add i64 %i115, 1, !dbg !35
  store i64 %add116, ptr %i, align 8, !dbg !35
  br label %while.cond, !dbg !33

post.cont117:                                     ; No predecessors!
  br label %merge95, !dbg !33

then121:                                          ; preds = %merge95
  %opts124 = load ptr, ptr %opts, align 8, !dbg !36
  %v.i64125 = ptrtoint ptr %opts124 to i64, !dbg !36
  %s.ptr126 = inttoptr i64 %v.i64125 to ptr, !dbg !36
  %field127 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr126, i32 0, i32 8, !dbg !36
  store i64 1, ptr %field127, align 8, !dbg !36
  %i128 = load i64, ptr %i, align 8, !dbg !37
  %add129 = add i64 %i128, 1, !dbg !37
  store i64 %add129, ptr %i, align 8, !dbg !37
  br label %while.cond, !dbg !38

else122:                                          ; preds = %merge95
  br label %merge123, !dbg !38

merge123:                                         ; preds = %else122, %post.cont130
  %ifval131 = phi i64 [ 0, %post.cont130 ], [ 0, %else122 ], !dbg !38
  %streq132 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !38
  %cond133 = trunc i64 %streq132 to i1, !dbg !38
  br i1 %cond133, label %then134, label %else135, !dbg !38

post.cont130:                                     ; No predecessors!
  br label %merge123, !dbg !38

then134:                                          ; preds = %merge123
  %opts137 = load ptr, ptr %opts, align 8, !dbg !39
  %v.i64138 = ptrtoint ptr %opts137 to i64, !dbg !39
  %s.ptr139 = inttoptr i64 %v.i64138 to ptr, !dbg !39
  %field140 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr139, i32 0, i32 10, !dbg !39
  store i64 1, ptr %field140, align 8, !dbg !39
  %i141 = load i64, ptr %i, align 8, !dbg !40
  %add142 = add i64 %i141, 1, !dbg !40
  store i64 %add142, ptr %i, align 8, !dbg !40
  br label %while.cond, !dbg !41

else135:                                          ; preds = %merge123
  br label %merge136, !dbg !41

merge136:                                         ; preds = %else135, %post.cont143
  %ifval144 = phi i64 [ 0, %post.cont143 ], [ 0, %else135 ], !dbg !41
  %streq145 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !41
  %cond146 = trunc i64 %streq145 to i1, !dbg !41
  br i1 %cond146, label %then147, label %else148, !dbg !41

post.cont143:                                     ; No predecessors!
  br label %merge136, !dbg !41

then147:                                          ; preds = %merge136
  %opts150 = load ptr, ptr %opts, align 8, !dbg !42
  %v.i64151 = ptrtoint ptr %opts150 to i64, !dbg !42
  %s.ptr152 = inttoptr i64 %v.i64151 to ptr, !dbg !42
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 11, !dbg !42
  store i64 1, ptr %field153, align 8, !dbg !42
  %i154 = load i64, ptr %i, align 8, !dbg !43
  %add155 = add i64 %i154, 1, !dbg !43
  store i64 %add155, ptr %i, align 8, !dbg !43
  br label %while.cond, !dbg !44

else148:                                          ; preds = %merge136
  br label %merge149, !dbg !44

merge149:                                         ; preds = %else148, %post.cont156
  %ifval157 = phi i64 [ 0, %post.cont156 ], [ 0, %else148 ], !dbg !44
  %streq158 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !44
  %cond159 = trunc i64 %streq158 to i1, !dbg !44
  br i1 %cond159, label %then160, label %else161, !dbg !44

post.cont156:                                     ; No predecessors!
  br label %merge149, !dbg !44

then160:                                          ; preds = %merge149
  %opts163 = load ptr, ptr %opts, align 8, !dbg !45
  %v.i64164 = ptrtoint ptr %opts163 to i64, !dbg !45
  %s.ptr165 = inttoptr i64 %v.i64164 to ptr, !dbg !45
  %field166 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr165, i32 0, i32 12, !dbg !45
  store i64 1, ptr %field166, align 8, !dbg !45
  %i167 = load i64, ptr %i, align 8, !dbg !46
  %add168 = add i64 %i167, 1, !dbg !46
  store i64 %add168, ptr %i, align 8, !dbg !46
  br label %while.cond, !dbg !47

else161:                                          ; preds = %merge149
  br label %merge162, !dbg !47

merge162:                                         ; preds = %else161, %post.cont169
  %ifval170 = phi i64 [ 0, %post.cont169 ], [ 0, %else161 ], !dbg !47
  %streq171 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !47
  %cond172 = trunc i64 %streq171 to i1, !dbg !47
  br i1 %cond172, label %then173, label %else174, !dbg !47

post.cont169:                                     ; No predecessors!
  br label %merge162, !dbg !47

then173:                                          ; preds = %merge162
  %opts176 = load ptr, ptr %opts, align 8, !dbg !48
  %v.i64177 = ptrtoint ptr %opts176 to i64, !dbg !48
  %s.ptr178 = inttoptr i64 %v.i64177 to ptr, !dbg !48
  %field179 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr178, i32 0, i32 13, !dbg !48
  store i64 1, ptr %field179, align 8, !dbg !48
  %i180 = load i64, ptr %i, align 8, !dbg !49
  %add181 = add i64 %i180, 1, !dbg !49
  store i64 %add181, ptr %i, align 8, !dbg !49
  br label %while.cond, !dbg !50

else174:                                          ; preds = %merge162
  br label %merge175, !dbg !50

merge175:                                         ; preds = %else174, %post.cont182
  %ifval183 = phi i64 [ 0, %post.cont182 ], [ 0, %else174 ], !dbg !50
  %streq184 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !50
  %cond185 = trunc i64 %streq184 to i1, !dbg !50
  br i1 %cond185, label %then186, label %else187, !dbg !50

post.cont182:                                     ; No predecessors!
  br label %merge175, !dbg !50

then186:                                          ; preds = %merge175
  %opts189 = load ptr, ptr %opts, align 8, !dbg !51
  %v.i64190 = ptrtoint ptr %opts189 to i64, !dbg !51
  %s.ptr191 = inttoptr i64 %v.i64190 to ptr, !dbg !51
  %field192 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr191, i32 0, i32 13, !dbg !51
  store i64 0, ptr %field192, align 8, !dbg !51
  %i193 = load i64, ptr %i, align 8, !dbg !52
  %add194 = add i64 %i193, 1, !dbg !52
  store i64 %add194, ptr %i, align 8, !dbg !52
  br label %while.cond, !dbg !53

else187:                                          ; preds = %merge175
  br label %merge188, !dbg !53

merge188:                                         ; preds = %else187, %post.cont195
  %ifval196 = phi i64 [ 0, %post.cont195 ], [ 0, %else187 ], !dbg !53
  %streq197 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !53
  %cond198 = trunc i64 %streq197 to i1, !dbg !53
  br i1 %cond198, label %then199, label %else200, !dbg !53

post.cont195:                                     ; No predecessors!
  br label %merge188, !dbg !53

then199:                                          ; preds = %merge188
  %opts202 = load ptr, ptr %opts, align 8, !dbg !54
  %v.i64203 = ptrtoint ptr %opts202 to i64, !dbg !54
  %s.ptr204 = inttoptr i64 %v.i64203 to ptr, !dbg !54
  %field205 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr204, i32 0, i32 14, !dbg !54
  store i64 0, ptr %field205, align 8, !dbg !54
  %opts206 = load ptr, ptr %opts, align 8, !dbg !55
  %v.i64207 = ptrtoint ptr %opts206 to i64, !dbg !55
  %s.ptr208 = inttoptr i64 %v.i64207 to ptr, !dbg !55
  %field209 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr208, i32 0, i32 15, !dbg !55
  store i64 0, ptr %field209, align 8, !dbg !55
  %i210 = load i64, ptr %i, align 8, !dbg !56
  %add211 = add i64 %i210, 1, !dbg !56
  store i64 %add211, ptr %i, align 8, !dbg !56
  br label %while.cond, !dbg !57

else200:                                          ; preds = %merge188
  br label %merge201, !dbg !57

merge201:                                         ; preds = %else200, %post.cont212
  %ifval213 = phi i64 [ 0, %post.cont212 ], [ 0, %else200 ], !dbg !57
  %streq214 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !57
  %cond215 = trunc i64 %streq214 to i1, !dbg !57
  br i1 %cond215, label %then216, label %else217, !dbg !57

post.cont212:                                     ; No predecessors!
  br label %merge201, !dbg !57

then216:                                          ; preds = %merge201
  %opts219 = load ptr, ptr %opts, align 8, !dbg !58
  %v.i64220 = ptrtoint ptr %opts219 to i64, !dbg !58
  %s.ptr221 = inttoptr i64 %v.i64220 to ptr, !dbg !58
  %field222 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr221, i32 0, i32 14, !dbg !58
  store i64 1, ptr %field222, align 8, !dbg !58
  %i223 = load i64, ptr %i, align 8, !dbg !59
  %add224 = add i64 %i223, 1, !dbg !59
  store i64 %add224, ptr %i, align 8, !dbg !59
  br label %while.cond, !dbg !60

else217:                                          ; preds = %merge201
  br label %merge218, !dbg !60

merge218:                                         ; preds = %else217, %post.cont225
  %ifval226 = phi i64 [ 0, %post.cont225 ], [ 0, %else217 ], !dbg !60
  %streq227 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !60
  %cond228 = trunc i64 %streq227 to i1, !dbg !60
  br i1 %cond228, label %then229, label %else230, !dbg !60

post.cont225:                                     ; No predecessors!
  br label %merge218, !dbg !60

then229:                                          ; preds = %merge218
  %opts232 = load ptr, ptr %opts, align 8, !dbg !61
  %v.i64233 = ptrtoint ptr %opts232 to i64, !dbg !61
  %s.ptr234 = inttoptr i64 %v.i64233 to ptr, !dbg !61
  %field235 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr234, i32 0, i32 16, !dbg !61
  store i64 1, ptr %field235, align 8, !dbg !61
  %opts236 = load ptr, ptr %opts, align 8, !dbg !62
  %v.i64237 = ptrtoint ptr %opts236 to i64, !dbg !62
  %s.ptr238 = inttoptr i64 %v.i64237 to ptr, !dbg !62
  %field239 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr238, i32 0, i32 15, !dbg !62
  store i64 0, ptr %field239, align 8, !dbg !62
  %i240 = load i64, ptr %i, align 8, !dbg !63
  %add241 = add i64 %i240, 1, !dbg !63
  store i64 %add241, ptr %i, align 8, !dbg !63
  br label %while.cond, !dbg !64

else230:                                          ; preds = %merge218
  br label %merge231, !dbg !64

merge231:                                         ; preds = %else230, %post.cont242
  %ifval243 = phi i64 [ 0, %post.cont242 ], [ 0, %else230 ], !dbg !64
  %streq244 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !64
  %cond245 = trunc i64 %streq244 to i1, !dbg !64
  br i1 %cond245, label %then246, label %else247, !dbg !64

post.cont242:                                     ; No predecessors!
  br label %merge231, !dbg !64

then246:                                          ; preds = %merge231
  %opts249 = load ptr, ptr %opts, align 8, !dbg !65
  %v.i64250 = ptrtoint ptr %opts249 to i64, !dbg !65
  %s.ptr251 = inttoptr i64 %v.i64250 to ptr, !dbg !65
  %field252 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr251, i32 0, i32 15, !dbg !65
  store i64 1, ptr %field252, align 8, !dbg !65
  %i253 = load i64, ptr %i, align 8, !dbg !66
  %add254 = add i64 %i253, 1, !dbg !66
  store i64 %add254, ptr %i, align 8, !dbg !66
  br label %while.cond, !dbg !67

else247:                                          ; preds = %merge231
  br label %merge248, !dbg !67

merge248:                                         ; preds = %else247, %post.cont255
  %ifval256 = phi i64 [ 0, %post.cont255 ], [ 0, %else247 ], !dbg !67
  %streq257 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !67
  %cond258 = trunc i64 %streq257 to i1, !dbg !67
  br i1 %cond258, label %then259, label %else260, !dbg !67

post.cont255:                                     ; No predecessors!
  br label %merge248, !dbg !67

then259:                                          ; preds = %merge248
  %i262 = load i64, ptr %i, align 8, !dbg !68
  %add263 = add i64 %i262, 1, !dbg !68
  store i64 %add263, ptr %i, align 8, !dbg !68
  %i264 = load i64, ptr %i, align 8, !dbg !68
  %argc265 = load i64, ptr %argc, align 8, !dbg !68
  %ge266 = icmp sge i64 %i264, %argc265, !dbg !68
  %ge.i64267 = zext i1 %ge266 to i64, !dbg !68
  %cond268 = trunc i64 %ge.i64267 to i1, !dbg !68
  br i1 %cond268, label %then269, label %else270, !dbg !68

else260:                                          ; preds = %merge248
  br label %merge261, !dbg !69

merge261:                                         ; preds = %else260, %post.cont283
  %ifval284 = phi i64 [ 0, %post.cont283 ], [ 0, %else260 ], !dbg !69
  %streq285 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !69
  %cond286 = trunc i64 %streq285 to i1, !dbg !69
  br i1 %cond286, label %then287, label %else288, !dbg !69

then269:                                          ; preds = %then259
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64) to ptr)), !dbg !68
  call void @__libc_exit(i32 1), !dbg !68
  br label %merge271, !dbg !68

else270:                                          ; preds = %then259
  br label %merge271, !dbg !68

merge271:                                         ; preds = %else270, %then269
  %ifval272 = phi i64 [ 0, %then269 ], [ 0, %else270 ], !dbg !68
  %i273 = load i64, ptr %i, align 8, !dbg !70
  %a.i32274 = trunc i64 %i273 to i32, !dbg !70
  %call275 = call ptr @make_arg_string(i32 %a.i32274), !dbg !70
  %r.nat276 = ptrtoint ptr %call275 to i64, !dbg !70
  %opts277 = load ptr, ptr %opts, align 8, !dbg !70
  %v.i64278 = ptrtoint ptr %opts277 to i64, !dbg !70
  %s.ptr279 = inttoptr i64 %v.i64278 to ptr, !dbg !70
  %field280 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr279, i32 0, i32 9, !dbg !70
  store i64 %r.nat276, ptr %field280, align 8, !dbg !70
  %i281 = load i64, ptr %i, align 8, !dbg !71
  %add282 = add i64 %i281, 1, !dbg !71
  store i64 %add282, ptr %i, align 8, !dbg !71
  br label %while.cond, !dbg !69

post.cont283:                                     ; No predecessors!
  br label %merge261, !dbg !69

then287:                                          ; preds = %merge261
  %i290 = load i64, ptr %i, align 8, !dbg !72
  %add291 = add i64 %i290, 1, !dbg !72
  store i64 %add291, ptr %i, align 8, !dbg !72
  %i292 = load i64, ptr %i, align 8, !dbg !72
  %argc293 = load i64, ptr %argc, align 8, !dbg !72
  %ge294 = icmp sge i64 %i292, %argc293, !dbg !72
  %ge.i64295 = zext i1 %ge294 to i64, !dbg !72
  %cond296 = trunc i64 %ge.i64295 to i1, !dbg !72
  br i1 %cond296, label %then297, label %else298, !dbg !72

else288:                                          ; preds = %merge261
  br label %merge289, !dbg !73

merge289:                                         ; preds = %else288, %post.cont311
  %ifval312 = phi i64 [ 0, %post.cont311 ], [ 0, %else288 ], !dbg !73
  %streq313 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !73
  %cond314 = trunc i64 %streq313 to i1, !dbg !73
  br i1 %cond314, label %then315, label %else316, !dbg !73

then297:                                          ; preds = %then287
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !72
  call void @__libc_exit(i32 1), !dbg !72
  br label %merge299, !dbg !72

else298:                                          ; preds = %then287
  br label %merge299, !dbg !72

merge299:                                         ; preds = %else298, %then297
  %ifval300 = phi i64 [ 0, %then297 ], [ 0, %else298 ], !dbg !72
  %i301 = load i64, ptr %i, align 8, !dbg !74
  %a.i32302 = trunc i64 %i301 to i32, !dbg !74
  %call303 = call ptr @make_arg_string(i32 %a.i32302), !dbg !74
  %r.nat304 = ptrtoint ptr %call303 to i64, !dbg !74
  %opts305 = load ptr, ptr %opts, align 8, !dbg !74
  %v.i64306 = ptrtoint ptr %opts305 to i64, !dbg !74
  %s.ptr307 = inttoptr i64 %v.i64306 to ptr, !dbg !74
  %field308 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr307, i32 0, i32 5, !dbg !74
  store i64 %r.nat304, ptr %field308, align 8, !dbg !74
  %i309 = load i64, ptr %i, align 8, !dbg !75
  %add310 = add i64 %i309, 1, !dbg !75
  store i64 %add310, ptr %i, align 8, !dbg !75
  br label %while.cond, !dbg !73

post.cont311:                                     ; No predecessors!
  br label %merge289, !dbg !73

then315:                                          ; preds = %merge289
  %i318 = load i64, ptr %i, align 8, !dbg !76
  %add319 = add i64 %i318, 1, !dbg !76
  store i64 %add319, ptr %i, align 8, !dbg !76
  %i320 = load i64, ptr %i, align 8, !dbg !76
  %argc321 = load i64, ptr %argc, align 8, !dbg !76
  %ge322 = icmp sge i64 %i320, %argc321, !dbg !76
  %ge.i64323 = zext i1 %ge322 to i64, !dbg !76
  %cond324 = trunc i64 %ge.i64323 to i1, !dbg !76
  br i1 %cond324, label %then325, label %else326, !dbg !76

else316:                                          ; preds = %merge289
  br label %merge317, !dbg !77

merge317:                                         ; preds = %else316, %post.cont347
  %ifval348 = phi i64 [ 0, %post.cont347 ], [ 0, %else316 ], !dbg !77
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !77
  %call349 = call i1 @starts_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64) to ptr)), !dbg !77
  %p.nat350 = zext i1 %call349 to i64, !dbg !77
  %cond351 = trunc i64 %p.nat350 to i1, !dbg !77
  br i1 %cond351, label %then352, label %else353, !dbg !77

then325:                                          ; preds = %then315
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64) to ptr)), !dbg !76
  call void @__libc_exit(i32 1), !dbg !76
  br label %merge327, !dbg !76

else326:                                          ; preds = %then315
  br label %merge327, !dbg !76

merge327:                                         ; preds = %else326, %then325
  %ifval328 = phi i64 [ 0, %then325 ], [ 0, %else326 ], !dbg !76
  %i329 = load i64, ptr %i, align 8, !dbg !78
  %a.i32330 = trunc i64 %i329 to i32, !dbg !78
  %call331 = call ptr @make_arg_string(i32 %a.i32330), !dbg !78
  %r.nat332 = ptrtoint ptr %call331 to i64, !dbg !78
  %opts333 = load ptr, ptr %opts, align 8, !dbg !78
  %v.i64334 = ptrtoint ptr %opts333 to i64, !dbg !78
  %s.ptr335 = inttoptr i64 %v.i64334 to ptr, !dbg !78
  %field336 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr335, i32 0, i32 17, !dbg !78
  store i64 %r.nat332, ptr %field336, align 8, !dbg !78
  %i337 = load i64, ptr %i, align 8, !dbg !79
  %a.i32338 = trunc i64 %i337 to i32, !dbg !79
  %call339 = call ptr @__vela_get_arg_cstr(i32 %a.i32338), !dbg !79
  %r.nat340 = ptrtoint ptr %call339 to i64, !dbg !79
  %opts341 = load ptr, ptr %opts, align 8, !dbg !79
  %v.i64342 = ptrtoint ptr %opts341 to i64, !dbg !79
  %s.ptr343 = inttoptr i64 %v.i64342 to ptr, !dbg !79
  %field344 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr343, i32 0, i32 18, !dbg !79
  store i64 %r.nat340, ptr %field344, align 8, !dbg !79
  %i345 = load i64, ptr %i, align 8, !dbg !80
  %add346 = add i64 %i345, 1, !dbg !80
  store i64 %add346, ptr %i, align 8, !dbg !80
  br label %while.cond, !dbg !77

post.cont347:                                     ; No predecessors!
  br label %merge317, !dbg !77

then352:                                          ; preds = %merge317
  %streq355 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !77
  %or.l356 = trunc i64 %streq355 to i1, !dbg !77
  br i1 %or.l356, label %or.merge358, label %or.rhs357, !dbg !77

else353:                                          ; preds = %merge317
  br label %merge354, !dbg !81

merge354:                                         ; preds = %else353, %merge369
  %ifval384 = phi i64 [ 0, %merge369 ], [ 0, %else353 ], !dbg !81
  %opts385 = load ptr, ptr %opts, align 8, !dbg !81
  %v.i64386 = ptrtoint ptr %opts385 to i64, !dbg !81
  %s.ptr387 = inttoptr i64 %v.i64386 to ptr, !dbg !81
  %field388 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr387, i32 0, i32 0, !dbg !81
  %input_path = load i64, ptr %field388, align 8, !dbg !81
  %streq389 = call i64 @str_eq(i64 %input_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !81
  %cond390 = trunc i64 %streq389 to i1, !dbg !81
  br i1 %cond390, label %then391, label %else392, !dbg !81

or.rhs357:                                        ; preds = %then352
  %streq359 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !77
  br label %or.merge358, !dbg !77

or.merge358:                                      ; preds = %or.rhs357, %then352
  %or360 = phi i64 [ 1, %then352 ], [ %streq359, %or.rhs357 ], !dbg !77
  %or.l361 = trunc i64 %or360 to i1, !dbg !77
  br i1 %or.l361, label %or.merge363, label %or.rhs362, !dbg !77

or.rhs362:                                        ; preds = %or.merge358
  %streq364 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !77
  br label %or.merge363, !dbg !77

or.merge363:                                      ; preds = %or.rhs362, %or.merge358
  %or365 = phi i64 [ 1, %or.merge358 ], [ %streq364, %or.rhs362 ], !dbg !77
  %cond366 = trunc i64 %or365 to i1, !dbg !77
  br i1 %cond366, label %then367, label %else368, !dbg !77

then367:                                          ; preds = %or.merge363
  %i370 = load i64, ptr %i, align 8, !dbg !77
  %add371 = add i64 %i370, 1, !dbg !77
  %argc372 = load i64, ptr %argc, align 8, !dbg !77
  %ge373 = icmp sge i64 %add371, %argc372, !dbg !77
  %ge.i64374 = zext i1 %ge373 to i64, !dbg !77
  %cond375 = trunc i64 %ge.i64374 to i1, !dbg !77
  br i1 %cond375, label %then376, label %else377, !dbg !77

else368:                                          ; preds = %or.merge363
  br label %merge369, !dbg !81

merge369:                                         ; preds = %else368, %post.cont382
  %ifval383 = phi i64 [ 0, %post.cont382 ], [ 0, %else368 ], !dbg !81
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64) to ptr)), !dbg !81
  call void @__libc_exit(i32 1), !dbg !81
  br label %merge354, !dbg !81

then376:                                          ; preds = %then367
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64) to ptr)), !dbg !77
  call void @__libc_exit(i32 1), !dbg !77
  br label %merge378, !dbg !77

else377:                                          ; preds = %then367
  br label %merge378, !dbg !77

merge378:                                         ; preds = %else377, %then376
  %ifval379 = phi i64 [ 0, %then376 ], [ 0, %else377 ], !dbg !77
  %i380 = load i64, ptr %i, align 8, !dbg !82
  %add381 = add i64 %i380, 2, !dbg !82
  store i64 %add381, ptr %i, align 8, !dbg !82
  br label %while.cond, !dbg !81

post.cont382:                                     ; No predecessors!
  br label %merge369, !dbg !81

then391:                                          ; preds = %merge354
  %opts394 = load ptr, ptr %opts, align 8, !dbg !83
  %v.i64395 = ptrtoint ptr %opts394 to i64, !dbg !83
  %s.ptr396 = inttoptr i64 %v.i64395 to ptr, !dbg !83
  %field397 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr396, i32 0, i32 0, !dbg !83
  store i64 %r.nat, ptr %field397, align 8, !dbg !83
  %i398 = load i64, ptr %i, align 8, !dbg !84
  %a.i32399 = trunc i64 %i398 to i32, !dbg !84
  %call400 = call ptr @__vela_get_arg_cstr(i32 %a.i32399), !dbg !84
  %r.nat401 = ptrtoint ptr %call400 to i64, !dbg !84
  %opts402 = load ptr, ptr %opts, align 8, !dbg !84
  %v.i64403 = ptrtoint ptr %opts402 to i64, !dbg !84
  %s.ptr404 = inttoptr i64 %v.i64403 to ptr, !dbg !84
  %field405 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr404, i32 0, i32 1, !dbg !84
  store i64 %r.nat401, ptr %field405, align 8, !dbg !84
  br label %merge393, !dbg !84

else392:                                          ; preds = %merge354
  br label %merge393, !dbg !84

merge393:                                         ; preds = %else392, %then391
  %ifval406 = phi i64 [ %r.nat401, %then391 ], [ 0, %else392 ], !dbg !84
  %i407 = load i64, ptr %i, align 8, !dbg !85
  %add408 = add i64 %i407, 1, !dbg !85
  store i64 %add408, ptr %i, align 8, !dbg !85
  br label %while.cond, !dbg !85
}

declare noalias ptr @malloc(i32)

declare i64 @str_eq(ptr, ptr)

define internal i1 @is_valued_flag(ptr %0) !dbg !86 {
entry:
  %arg = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %arg, align 8, !dbg !19
  %arg1 = load ptr, ptr %arg, align 8, !dbg !19
  %v.i64 = ptrtoint ptr %arg1 to i64, !dbg !19
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !19
  %cond = trunc i64 %streq to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret i1 true, !dbg !87

else:                                             ; preds = %entry
  br label %merge, !dbg !87

merge:                                            ; preds = %else
  %arg2 = load ptr, ptr %arg, align 8, !dbg !87
  %v.i643 = ptrtoint ptr %arg2 to i64, !dbg !87
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !87
  %cond5 = trunc i64 %streq4 to i1, !dbg !87
  br i1 %cond5, label %then6, label %else7, !dbg !87

then6:                                            ; preds = %merge
  ret i1 true, !dbg !88

else7:                                            ; preds = %merge
  br label %merge8, !dbg !88

merge8:                                           ; preds = %else7
  %arg9 = load ptr, ptr %arg, align 8, !dbg !88
  %v.i6410 = ptrtoint ptr %arg9 to i64, !dbg !88
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !88
  %cond12 = trunc i64 %streq11 to i1, !dbg !88
  br i1 %cond12, label %then13, label %else14, !dbg !88

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !89

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !89

merge15:                                          ; preds = %else14
  %arg16 = load ptr, ptr %arg, align 8, !dbg !89
  %v.i6417 = ptrtoint ptr %arg16 to i64, !dbg !89
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !89
  %cond19 = trunc i64 %streq18 to i1, !dbg !89
  br i1 %cond19, label %then20, label %else21, !dbg !89

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !90

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !90

merge22:                                          ; preds = %else21
  %arg23 = load ptr, ptr %arg, align 8, !dbg !90
  %v.i6424 = ptrtoint ptr %arg23 to i64, !dbg !90
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !90
  %cond26 = trunc i64 %streq25 to i1, !dbg !90
  br i1 %cond26, label %then27, label %else28, !dbg !90

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !91

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !91

merge29:                                          ; preds = %else28
  %arg30 = load ptr, ptr %arg, align 8, !dbg !91
  %v.i6431 = ptrtoint ptr %arg30 to i64, !dbg !91
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !91
  %cond33 = trunc i64 %streq32 to i1, !dbg !91
  br i1 %cond33, label %then34, label %else35, !dbg !91

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !92

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !92

merge36:                                          ; preds = %else35
  %arg37 = load ptr, ptr %arg, align 8, !dbg !92
  %v.i6438 = ptrtoint ptr %arg37 to i64, !dbg !92
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !92
  %cond40 = trunc i64 %streq39 to i1, !dbg !92
  br i1 %cond40, label %then41, label %else42, !dbg !92

then41:                                           ; preds = %merge36
  ret i1 true, !dbg !93

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !93

merge43:                                          ; preds = %else42
  %arg44 = load ptr, ptr %arg, align 8, !dbg !93
  %v.i6445 = ptrtoint ptr %arg44 to i64, !dbg !93
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !93
  %cond47 = trunc i64 %streq46 to i1, !dbg !93
  br i1 %cond47, label %then48, label %else49, !dbg !93

then48:                                           ; preds = %merge43
  ret i1 true, !dbg !94

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !94

merge50:                                          ; preds = %else49
  %arg51 = load ptr, ptr %arg, align 8, !dbg !94
  %v.i6452 = ptrtoint ptr %arg51 to i64, !dbg !94
  %streq53 = call i64 @str_eq(i64 %v.i6452, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !94
  %cond54 = trunc i64 %streq53 to i1, !dbg !94
  br i1 %cond54, label %then55, label %else56, !dbg !94

then55:                                           ; preds = %merge50
  ret i1 true, !dbg !95

else56:                                           ; preds = %merge50
  br label %merge57, !dbg !95

merge57:                                          ; preds = %else56
  ret i1 false, !dbg !96
}

define internal void @compile_multi(i32 %0, ptr %1, ptr %2, i1 %3, i1 %4, ptr %5, ptr %6, i64 %7) !dbg !97 {
entry:
  %argc = alloca i64, align 8, !dbg !96
  %p.nat = sext i32 %0 to i64, !dbg !96
  store i64 %p.nat, ptr %argc, align 8, !dbg !96
  %emit_dir = alloca ptr, align 8, !dbg !96
  store ptr %1, ptr %emit_dir, align 8, !dbg !96
  %triple = alloca ptr, align 8, !dbg !96
  store ptr %2, ptr %triple, align 8, !dbg !96
  %typed_abi = alloca i64, align 8, !dbg !96
  %p.nat1 = zext i1 %3 to i64, !dbg !96
  store i64 %p.nat1, ptr %typed_abi, align 8, !dbg !96
  %test_mode = alloca i64, align 8, !dbg !96
  %p.nat2 = zext i1 %4 to i64, !dbg !96
  store i64 %p.nat2, ptr %test_mode, align 8, !dbg !96
  %test_filter = alloca ptr, align 8, !dbg !96
  store ptr %5, ptr %test_filter, align 8, !dbg !96
  %struct_types_path = alloca ptr, align 8, !dbg !96
  store ptr %6, ptr %struct_types_path, align 8, !dbg !96
  %struct_types_cstr = alloca i64, align 8, !dbg !96
  store i64 %7, ptr %struct_types_cstr, align 8, !dbg !96
  %typed_abi3 = load i64, ptr %typed_abi, align 8, !dbg !96
  %cond = trunc i64 %typed_abi3 to i1, !dbg !96
  br i1 %cond, label %then, label %else, !dbg !96

then:                                             ; preds = %entry
  call void @abi_set_typed(i64 1), !dbg !96
  br label %merge, !dbg !96

else:                                             ; preds = %entry
  br label %merge, !dbg !96

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !96
  %manifest_content = alloca ptr, align 8, !dbg !114
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64), ptr %manifest_content, align 8, !dbg !114
    #dbg_declare(ptr %manifest_content, !99, !DIExpression(), !115)
  %struct_types_path4 = load ptr, ptr %struct_types_path, align 8, !dbg !114
  %v.i64 = ptrtoint ptr %struct_types_path4 to i64, !dbg !114
  %call = call i64 @len(i64 %v.i64), !dbg !114
  %gt = icmp sgt i64 %call, 0, !dbg !114
  %gt.i64 = zext i1 %gt to i64, !dbg !114
  %cond5 = trunc i64 %gt.i64 to i1, !dbg !114
  br i1 %cond5, label %then6, label %else7, !dbg !114

then6:                                            ; preds = %merge
  %struct_types_cstr9 = load i64, ptr %struct_types_cstr, align 8, !dbg !116
  %struct_types_path10 = load ptr, ptr %struct_types_path, align 8, !dbg !116
  %v.i6411 = ptrtoint ptr %struct_types_path10 to i64, !dbg !116
  %call12 = call i64 @read_struct_types_file(i64 %struct_types_cstr9, i64 %v.i6411), !dbg !116
  store i64 %call12, ptr %manifest_content, align 8, !dbg !116
  br label %merge8, !dbg !116

else7:                                            ; preds = %merge
  br label %merge8, !dbg !116

merge8:                                           ; preds = %else7, %then6
  %ifval13 = phi i64 [ %call12, %then6 ], [ 0, %else7 ], !dbg !116
  %file_count = alloca i64, align 8, !dbg !117
  store i64 0, ptr %file_count, align 8, !dbg !117
    #dbg_declare(ptr %file_count, !100, !DIExpression(), !118)
  %error_count = alloca i64, align 8, !dbg !119
  store i64 0, ptr %error_count, align 8, !dbg !119
    #dbg_declare(ptr %error_count, !101, !DIExpression(), !120)
  %i = alloca i64, align 8, !dbg !121
  store i64 1, ptr %i, align 8, !dbg !121
    #dbg_declare(ptr %i, !102, !DIExpression(), !122)
  br label %while.cond, !dbg !123

while.cond:                                       ; preds = %merge127, %then60, %then31, %then22, %merge8
  %i14 = load i64, ptr %i, align 8, !dbg !123
  %argc15 = load i64, ptr %argc, align 8, !dbg !123
  %lt = icmp slt i64 %i14, %argc15, !dbg !123
  %lt.i64 = zext i1 %lt to i64, !dbg !123
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !123
  br i1 %cond16, label %while.body, label %while.end, !dbg !123

while.body:                                       ; preds = %while.cond
  %i17 = load i64, ptr %i, align 8, !dbg !124
  %a.i32 = trunc i64 %i17 to i32, !dbg !124
  %call18 = call ptr @make_arg_string(i32 %a.i32), !dbg !124
  %r.nat = ptrtoint ptr %call18 to i64, !dbg !124
  %arg = alloca i64, align 8, !dbg !124
  store i64 %r.nat, ptr %arg, align 8, !dbg !124
    #dbg_declare(ptr %arg, !103, !DIExpression(), !125)
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !124
  %call19 = call i1 @is_valued_flag(ptr %a.ptr), !dbg !124
  %p.nat20 = zext i1 %call19 to i64, !dbg !124
  %cond21 = trunc i64 %p.nat20 to i1, !dbg !124
  br i1 %cond21, label %then22, label %else23, !dbg !124

while.end:                                        ; preds = %while.cond
  %file_count136 = load i64, ptr %file_count, align 8, !dbg !126
  %eq = icmp eq i64 %file_count136, 0, !dbg !126
  %eq.i64 = zext i1 %eq to i64, !dbg !126
  %cond137 = trunc i64 %eq.i64 to i1, !dbg !126
  br i1 %cond137, label %then138, label %else139, !dbg !126

then22:                                           ; preds = %while.body
  %i25 = load i64, ptr %i, align 8, !dbg !127
  %add = add i64 %i25, 2, !dbg !127
  store i64 %add, ptr %i, align 8, !dbg !127
  br label %while.cond, !dbg !128

else23:                                           ; preds = %while.body
  br label %merge24, !dbg !128

merge24:                                          ; preds = %else23, %post.cont
  %ifval26 = phi i64 [ 0, %post.cont ], [ 0, %else23 ], !dbg !128
  %a.ptr27 = inttoptr i64 %r.nat to ptr, !dbg !128
  %call28 = call i1 @starts_with(ptr %a.ptr27, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !128
  %p.nat29 = zext i1 %call28 to i64, !dbg !128
  %cond30 = trunc i64 %p.nat29 to i1, !dbg !128
  br i1 %cond30, label %then31, label %else32, !dbg !128

post.cont:                                        ; No predecessors!
  br label %merge24, !dbg !128

then31:                                           ; preds = %merge24
  %i34 = load i64, ptr %i, align 8, !dbg !129
  %add35 = add i64 %i34, 1, !dbg !129
  store i64 %add35, ptr %i, align 8, !dbg !129
  br label %while.cond, !dbg !130

else32:                                           ; preds = %merge24
  br label %merge33, !dbg !130

merge33:                                          ; preds = %else32, %post.cont36
  %ifval37 = phi i64 [ 0, %post.cont36 ], [ 0, %else32 ], !dbg !130
  %fpath = alloca i64, align 8, !dbg !131
  store i64 %r.nat, ptr %fpath, align 8, !dbg !131
    #dbg_declare(ptr %fpath, !104, !DIExpression(), !132)
  %i38 = load i64, ptr %i, align 8, !dbg !133
  %a.i3239 = trunc i64 %i38 to i32, !dbg !133
  %call40 = call ptr @__vela_get_arg_cstr(i32 %a.i3239), !dbg !133
  %r.nat41 = ptrtoint ptr %call40 to i64, !dbg !133
  %fcstr = alloca i64, align 8, !dbg !133
  store i64 %r.nat41, ptr %fcstr, align 8, !dbg !133
    #dbg_declare(ptr %fcstr, !105, !DIExpression(), !134)
  %file_count42 = load i64, ptr %file_count, align 8, !dbg !135
  %add43 = add i64 %file_count42, 1, !dbg !135
  store i64 %add43, ptr %file_count, align 8, !dbg !135
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !135
  %file_count44 = load i64, ptr %file_count, align 8, !dbg !135
  %call45 = call ptr @__vela_i64_to_string(i64 %file_count44), !dbg !135
  %r.nat46 = ptrtoint ptr %call45 to i64, !dbg !135
  %a.ptr47 = inttoptr i64 %r.nat46 to ptr, !dbg !135
  call void @eprint(ptr %a.ptr47), !dbg !135
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !135
  %a.ptr48 = inttoptr i64 %r.nat to ptr, !dbg !135
  call void @eprintln(ptr %a.ptr48), !dbg !135
  %call49 = call i64 @read_file(i64 %r.nat41, i64 %r.nat), !dbg !136
  %fsource = alloca i64, align 8, !dbg !136
  store i64 %call49, ptr %fsource, align 8, !dbg !136
    #dbg_declare(ptr %fsource, !106, !DIExpression(), !137)
  %fparser = alloca i64, align 8, !dbg !138
  %call50 = call i64 @Parser.new(i64 %call49, i64 %r.nat), !dbg !138
  store i64 %call50, ptr %fparser, align 8, !dbg !138
    #dbg_declare(ptr %fparser, !107, !DIExpression(), !139)
  %fdecls = alloca i64, align 8, !dbg !140
  %call51 = call i64 @List.new(), !dbg !140
  store i64 %call51, ptr %fdecls, align 8, !dbg !140
    #dbg_declare(ptr %fdecls, !108, !DIExpression(), !141)
  %fparser52 = load i64, ptr %fparser, align 8, !dbg !140
  %fdecls53 = load i64, ptr %fdecls, align 8, !dbg !140
  %call54 = call i64 @Parser.parse_file(i64 %fparser52, i64 %r.nat, i64 %fdecls53), !dbg !140
  %fparser55 = load i64, ptr %fparser, align 8, !dbg !140
  %call56 = call i64 @Parser.error_count(i64 %fparser55), !dbg !140
  %gt57 = icmp sgt i64 %call56, 0, !dbg !140
  %gt.i6458 = zext i1 %gt57 to i64, !dbg !140
  %cond59 = trunc i64 %gt.i6458 to i1, !dbg !140
  br i1 %cond59, label %then60, label %else61, !dbg !140

post.cont36:                                      ; No predecessors!
  br label %merge33, !dbg !130

then60:                                           ; preds = %merge33
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !140
  %a.ptr63 = inttoptr i64 %r.nat to ptr, !dbg !140
  call void @eprintln(ptr %a.ptr63), !dbg !140
  %error_count64 = load i64, ptr %error_count, align 8, !dbg !142
  %add65 = add i64 %error_count64, 1, !dbg !142
  store i64 %add65, ptr %error_count, align 8, !dbg !142
  %i66 = load i64, ptr %i, align 8, !dbg !143
  %add67 = add i64 %i66, 1, !dbg !143
  store i64 %add67, ptr %i, align 8, !dbg !143
  br label %while.cond, !dbg !144

else61:                                           ; preds = %merge33
  br label %merge62, !dbg !144

merge62:                                          ; preds = %else61, %post.cont68
  %ifval69 = phi i64 [ 0, %post.cont68 ], [ 0, %else61 ], !dbg !144
  call void @reset_isolated_registry(), !dbg !144
  call void @reset_capabilities_registry(), !dbg !144
  %fctx = alloca i64, align 8, !dbg !145
  %triple70 = load ptr, ptr %triple, align 8, !dbg !145
  %v.i6471 = ptrtoint ptr %triple70 to i64, !dbg !145
  %call72 = call i64 @CodegenCtx.new(i64 %r.nat, i64 %v.i6471), !dbg !145
  store i64 %call72, ptr %fctx, align 8, !dbg !145
    #dbg_declare(ptr %fctx, !109, !DIExpression(), !146)
  %test_mode73 = load i64, ptr %test_mode, align 8, !dbg !145
  %cond74 = trunc i64 %test_mode73 to i1, !dbg !145
  br i1 %cond74, label %then75, label %else76, !dbg !145

post.cont68:                                      ; No predecessors!
  br label %merge62, !dbg !144

then75:                                           ; preds = %merge62
  %fctx78 = load i64, ptr %fctx, align 8, !dbg !147
  %fset = call i64 @CodegenCtx.__field_set_test_mode(i64 %fctx78, i64 1), !dbg !147
  %test_filter79 = load ptr, ptr %test_filter, align 8, !dbg !148
  %v.i6480 = ptrtoint ptr %test_filter79 to i64, !dbg !148
  %fctx81 = load i64, ptr %fctx, align 8, !dbg !148
  %fset82 = call i64 @CodegenCtx.__field_set_test_filter(i64 %fctx81, i64 %v.i6480), !dbg !148
  br label %merge77, !dbg !148

else76:                                           ; preds = %merge62
  br label %merge77, !dbg !148

merge77:                                          ; preds = %else76, %then75
  %ifval83 = phi i64 [ %v.i6480, %then75 ], [ 0, %else76 ], !dbg !148
  %fctx84 = load i64, ptr %fctx, align 8, !dbg !148
  %call85 = call i64 @register_all_enum_types(i64 %fctx84), !dbg !148
  %manifest_content86 = load ptr, ptr %manifest_content, align 8, !dbg !148
  %v.i6487 = ptrtoint ptr %manifest_content86 to i64, !dbg !148
  %call88 = call i64 @len(i64 %v.i6487), !dbg !148
  %gt89 = icmp sgt i64 %call88, 0, !dbg !148
  %gt.i6490 = zext i1 %gt89 to i64, !dbg !148
  %cond91 = trunc i64 %gt.i6490 to i1, !dbg !148
  br i1 %cond91, label %then92, label %else93, !dbg !148

then92:                                           ; preds = %merge77
  %fctx95 = load i64, ptr %fctx, align 8, !dbg !148
  %manifest_content96 = load ptr, ptr %manifest_content, align 8, !dbg !148
  %v.i6497 = ptrtoint ptr %manifest_content96 to i64, !dbg !148
  %call98 = call i64 @load_struct_types_manifest(i64 %fctx95, i64 %v.i6497), !dbg !148
  br label %merge94, !dbg !148

else93:                                           ; preds = %merge77
  br label %merge94, !dbg !148

merge94:                                          ; preds = %else93, %then92
  %ifval99 = phi i64 [ %call98, %then92 ], [ 0, %else93 ], !dbg !148
  %fctx100 = load i64, ptr %fctx, align 8, !dbg !148
  %fdecls101 = load i64, ptr %fdecls, align 8, !dbg !148
  %call102 = call i64 @codegen_decls(i64 %fctx100, i64 %fdecls101), !dbg !148
  %fctx103 = load i64, ptr %fctx, align 8, !dbg !148
  %xm.ptr = inttoptr i64 %fctx103 to ptr, !dbg !148
  %fget = call i64 @CodegenCtx.__field_get_errors(ptr %xm.ptr), !dbg !148
  %gt104 = icmp sgt i64 %fget, 0, !dbg !148
  %gt.i64105 = zext i1 %gt104 to i64, !dbg !148
  %cond106 = trunc i64 %gt.i64105 to i1, !dbg !148
  br i1 %cond106, label %then107, label %else108, !dbg !148

then107:                                          ; preds = %merge94
  %error_count110 = load i64, ptr %error_count, align 8, !dbg !149
  %add111 = add i64 %error_count110, 1, !dbg !149
  store i64 %add111, ptr %error_count, align 8, !dbg !149
  br label %merge109, !dbg !149

else108:                                          ; preds = %merge94
  br label %merge109, !dbg !149

merge109:                                         ; preds = %else108, %then107
  %ifval112 = phi i64 [ %add111, %then107 ], [ 0, %else108 ], !dbg !149
  %fctx113 = load i64, ptr %fctx, align 8, !dbg !149
  %call114 = call i64 @CodegenCtx.finalize_debug(i64 %fctx113), !dbg !149
  %emit_dir115 = load ptr, ptr %emit_dir, align 8, !dbg !150
  %v.i64116 = ptrtoint ptr %emit_dir115 to i64, !dbg !150
  %call117 = call i64 @make_output_path(i64 %v.i64116, i64 %r.nat), !dbg !150
  %fout = alloca i64, align 8, !dbg !150
  store i64 %call117, ptr %fout, align 8, !dbg !150
    #dbg_declare(ptr %fout, !110, !DIExpression(), !151)
  %fctx118 = load i64, ptr %fctx, align 8, !dbg !152
  %call119 = call i64 @CodegenCtx.get_module(i64 %fctx118), !dbg !152
  %fm = alloca i64, align 8, !dbg !152
  store i64 %call119, ptr %fm, align 8, !dbg !152
    #dbg_declare(ptr %fm, !111, !DIExpression(), !153)
  %call120 = call ptr @__vela_page_alloc(i64 8), !dbg !154
  %r.nat121 = ptrtoint ptr %call120 to i64, !dbg !154
  %ferr = alloca i64, align 8, !dbg !154
  store i64 %r.nat121, ptr %ferr, align 8, !dbg !154
    #dbg_declare(ptr %ferr, !112, !DIExpression(), !155)
  %a.ptr122 = inttoptr i64 %call117 to ptr, !dbg !156
  %call123 = call i64 @LLVMPrintModuleToFile(i64 %call119, ptr %a.ptr122, i64 %r.nat121), !dbg !156
  %frc = alloca i64, align 8, !dbg !156
  store i64 %call123, ptr %frc, align 8, !dbg !156
    #dbg_declare(ptr %frc, !113, !DIExpression(), !157)
  %ne = icmp ne i64 %call123, 0, !dbg !156
  %ne.i64 = zext i1 %ne to i64, !dbg !156
  %cond124 = trunc i64 %ne.i64 to i1, !dbg !156
  br i1 %cond124, label %then125, label %else126, !dbg !156

then125:                                          ; preds = %merge109
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !156
  %a.ptr128 = inttoptr i64 %call117 to ptr, !dbg !156
  call void @eprintln(ptr %a.ptr128), !dbg !156
  %error_count129 = load i64, ptr %error_count, align 8, !dbg !158
  %add130 = add i64 %error_count129, 1, !dbg !158
  store i64 %add130, ptr %error_count, align 8, !dbg !158
  br label %merge127, !dbg !158

else126:                                          ; preds = %merge109
  br label %merge127, !dbg !158

merge127:                                         ; preds = %else126, %then125
  %ifval131 = phi i64 [ %add130, %then125 ], [ 0, %else126 ], !dbg !158
  %fctx132 = load i64, ptr %fctx, align 8, !dbg !158
  %call133 = call i64 @CodegenCtx.dispose(i64 %fctx132), !dbg !158
  %i134 = load i64, ptr %i, align 8, !dbg !126
  %add135 = add i64 %i134, 1, !dbg !126
  store i64 %add135, ptr %i, align 8, !dbg !126
  br label %while.cond, !dbg !126

then138:                                          ; preds = %while.end
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !126
  call void @__libc_exit(i32 1), !dbg !126
  br label %merge140, !dbg !126

else139:                                          ; preds = %while.end
  br label %merge140, !dbg !126

merge140:                                         ; preds = %else139, %then138
  %ifval141 = phi i64 [ 0, %then138 ], [ 0, %else139 ], !dbg !126
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %file_count142 = load i64, ptr %file_count, align 8, !dbg !126
  %call143 = call ptr @__vela_i64_to_string(i64 %file_count142), !dbg !126
  %r.nat144 = ptrtoint ptr %call143 to i64, !dbg !126
  %a.ptr145 = inttoptr i64 %r.nat144 to ptr, !dbg !126
  call void @eprint(ptr %a.ptr145), !dbg !126
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %error_count146 = load i64, ptr %error_count, align 8, !dbg !126
  %gt147 = icmp sgt i64 %error_count146, 0, !dbg !126
  %gt.i64148 = zext i1 %gt147 to i64, !dbg !126
  %cond149 = trunc i64 %gt.i64148 to i1, !dbg !126
  br i1 %cond149, label %then150, label %else151, !dbg !126

then150:                                          ; preds = %merge140
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64) to ptr)), !dbg !126
  %error_count153 = load i64, ptr %error_count, align 8, !dbg !126
  %call154 = call ptr @__vela_i64_to_string(i64 %error_count153), !dbg !126
  %r.nat155 = ptrtoint ptr %call154 to i64, !dbg !126
  %a.ptr156 = inttoptr i64 %r.nat155 to ptr, !dbg !126
  call void @eprint(ptr %a.ptr156), !dbg !126
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64) to ptr)), !dbg !126
  call void @__libc_exit(i32 1), !dbg !126
  br label %merge152, !dbg !126

else151:                                          ; preds = %merge140
  br label %merge152, !dbg !126

merge152:                                         ; preds = %else151, %then150
  %ifval157 = phi i64 [ 0, %then150 ], [ 0, %else151 ], !dbg !126
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64) to ptr)), !dbg !126
  ret void, !dbg !126
}

declare i64 @len(ptr)

declare i64 @read_struct_types_file(i64, i64)

declare i64 @read_file(i64, i64)

declare i64 @Parser.new(i64, i64)

declare i64 @List.new()

declare i64 @Parser.parse_file(i64, i64, i64)

declare i64 @Parser.error_count(i64)

declare i64 @CodegenCtx.new(i64, i64)

declare i64 @CodegenCtx.__field_set_test_mode(i64, i64)

declare i64 @CodegenCtx.__field_set_test_filter(i64, i64)

declare i64 @register_all_enum_types(i64)

declare i64 @load_struct_types_manifest(i64, i64)

declare i64 @codegen_decls(i64, i64)

declare i64 @CodegenCtx.__field_get_errors(i64)

declare i64 @CodegenCtx.finalize_debug(i64)

declare i64 @make_output_path(i64, i64)

declare i64 @CodegenCtx.get_module(i64)

declare i64 @CodegenCtx.dispose(i64)

define void @__vela_user_main() !dbg !159 {
entry:
  %call = call i32 @__vela_get_argc(), !dbg !249
  %p.nat = sext i32 %call to i64, !dbg !249
  %argc = alloca i64, align 8, !dbg !249
  store i64 %p.nat, ptr %argc, align 8, !dbg !249
    #dbg_declare(ptr %argc, !161, !DIExpression(), !250)
  %lt = icmp slt i64 %p.nat, 2, !dbg !249
  %lt.i64 = zext i1 %lt to i64, !dbg !249
  %cond = trunc i64 %lt.i64 to i1, !dbg !249
  br i1 %cond, label %then, label %else, !dbg !249

then:                                             ; preds = %entry
  %call1 = call i64 @print_usage(), !dbg !249
  call void @__libc_exit(i32 1), !dbg !249
  br label %merge, !dbg !249

else:                                             ; preds = %entry
  br label %merge, !dbg !249

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !249
  %call2 = call ptr @make_arg_string(i32 1), !dbg !251
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !251
  %first_arg = alloca i64, align 8, !dbg !251
  store i64 %r.nat, ptr %first_arg, align 8, !dbg !251
    #dbg_declare(ptr %first_arg, !162, !DIExpression(), !252)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !251
  %cond3 = trunc i64 %streq to i1, !dbg !251
  br i1 %cond3, label %then4, label %else5, !dbg !251

then4:                                            ; preds = %merge
  %a.i32 = trunc i64 %p.nat to i32, !dbg !251
  call void @run_fmt(i32 %a.i32), !dbg !251
  ret void, !dbg !253

else5:                                            ; preds = %merge
  br label %merge6, !dbg !253

merge6:                                           ; preds = %else5
  %streq7 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !253
  %cond8 = trunc i64 %streq7 to i1, !dbg !253
  br i1 %cond8, label %then9, label %else10, !dbg !253

then9:                                            ; preds = %merge6
  %a.i3212 = trunc i64 %p.nat to i32, !dbg !253
  call void @run_mod(i32 %a.i3212), !dbg !253
  ret void, !dbg !254

else10:                                           ; preds = %merge6
  br label %merge11, !dbg !254

merge11:                                          ; preds = %else10
  %streq13 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !254
  %cond14 = trunc i64 %streq13 to i1, !dbg !254
  br i1 %cond14, label %then15, label %else16, !dbg !254

then15:                                           ; preds = %merge11
  %a.i3218 = trunc i64 %p.nat to i32, !dbg !254
  call void @run_lint(i32 %a.i3218), !dbg !254
  ret void, !dbg !255

else16:                                           ; preds = %merge11
  br label %merge17, !dbg !255

merge17:                                          ; preds = %else16
  %streq19 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !255
  %cond20 = trunc i64 %streq19 to i1, !dbg !255
  br i1 %cond20, label %then21, label %else22, !dbg !255

then21:                                           ; preds = %merge17
  %a.i3224 = trunc i64 %p.nat to i32, !dbg !255
  call void @run_features(i32 %a.i3224), !dbg !255
  ret void, !dbg !256

else22:                                           ; preds = %merge17
  br label %merge23, !dbg !256

merge23:                                          ; preds = %else22
  %streq25 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !256
  %cond26 = trunc i64 %streq25 to i1, !dbg !256
  br i1 %cond26, label %then27, label %else28, !dbg !256

then27:                                           ; preds = %merge23
  %a.i3230 = trunc i64 %p.nat to i32, !dbg !256
  call void @run_configure(i32 %a.i3230), !dbg !256
  ret void, !dbg !257

else28:                                           ; preds = %merge23
  br label %merge29, !dbg !257

merge29:                                          ; preds = %else28
  %streq31 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !257
  %cond32 = trunc i64 %streq31 to i1, !dbg !257
  br i1 %cond32, label %then33, label %else34, !dbg !257

then33:                                           ; preds = %merge29
  call void @run_net_test(i64 %p.nat), !dbg !257
  ret void, !dbg !258

else34:                                           ; preds = %merge29
  br label %merge35, !dbg !258

merge35:                                          ; preds = %else34
  %streq36 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !258
  %cond37 = trunc i64 %streq36 to i1, !dbg !258
  br i1 %cond37, label %then38, label %else39, !dbg !258

then38:                                           ; preds = %merge35
  call void @run_lsp(), !dbg !258
  ret void, !dbg !259

else39:                                           ; preds = %merge35
  br label %merge40, !dbg !259

merge40:                                          ; preds = %else39
  %a.i3241 = trunc i64 %p.nat to i32, !dbg !260
  %call42 = call ptr @parse_cli(i32 %a.i3241), !dbg !260
  %r.nat43 = ptrtoint ptr %call42 to i64, !dbg !260
  %opts = alloca i64, align 8, !dbg !260
  store i64 %r.nat43, ptr %opts, align 8, !dbg !260
    #dbg_declare(ptr %opts, !163, !DIExpression(), !261)
  %s.ptr = inttoptr i64 %r.nat43 to ptr, !dbg !260
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !260
  %show_version = load i64, ptr %field, align 8, !dbg !260
  %cond44 = trunc i64 %show_version to i1, !dbg !260
  br i1 %cond44, label %then45, label %else46, !dbg !260

then45:                                           ; preds = %merge40
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64) to ptr)), !dbg !260
  ret void, !dbg !262

else46:                                           ; preds = %merge40
  br label %merge47, !dbg !262

merge47:                                          ; preds = %else46
  %s.ptr48 = inttoptr i64 %r.nat43 to ptr, !dbg !262
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 7, !dbg !262
  %show_help = load i64, ptr %field49, align 8, !dbg !262
  %cond50 = trunc i64 %show_help to i1, !dbg !262
  br i1 %cond50, label %then51, label %else52, !dbg !262

then51:                                           ; preds = %merge47
  %call54 = call i64 @print_usage(), !dbg !262
  ret void, !dbg !263

else52:                                           ; preds = %merge47
  br label %merge53, !dbg !263

merge53:                                          ; preds = %else52
  %s.ptr55 = inttoptr i64 %r.nat43 to ptr, !dbg !263
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 0, !dbg !263
  %input_path = load i64, ptr %field56, align 8, !dbg !263
  %streq57 = call i64 @str_eq(i64 %input_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !263
  %cond58 = trunc i64 %streq57 to i1, !dbg !263
  br i1 %cond58, label %then59, label %else60, !dbg !263

then59:                                           ; preds = %merge53
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64) to ptr)), !dbg !263
  %call62 = call i64 @print_usage(), !dbg !263
  call void @__libc_exit(i32 1), !dbg !263
  br label %merge61, !dbg !263

else60:                                           ; preds = %merge53
  br label %merge61, !dbg !263

merge61:                                          ; preds = %else60, %then59
  %ifval63 = phi i64 [ 0, %then59 ], [ 0, %else60 ], !dbg !263
  %s.ptr64 = inttoptr i64 %r.nat43 to ptr, !dbg !263
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 9, !dbg !263
  %test_filter = load i64, ptr %field65, align 8, !dbg !263
  %streq66 = call i64 @str_eq(i64 %test_filter, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !263
  %strne.cmp = icmp eq i64 %streq66, 0, !dbg !263
  %strne = zext i1 %strne.cmp to i64, !dbg !263
  %cond67 = trunc i64 %strne to i1, !dbg !263
  br i1 %cond67, label %then68, label %else69, !dbg !263

then68:                                           ; preds = %merge61
  %s.ptr71 = inttoptr i64 %r.nat43 to ptr, !dbg !263
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 8, !dbg !263
  %test_mode = load i64, ptr %field72, align 8, !dbg !263
  %not.cmp = icmp eq i64 %test_mode, 0, !dbg !263
  %not = zext i1 %not.cmp to i64, !dbg !263
  %cond73 = trunc i64 %not to i1, !dbg !263
  br i1 %cond73, label %then74, label %else75, !dbg !263

else69:                                           ; preds = %merge61
  br label %merge70, !dbg !263

merge70:                                          ; preds = %else69, %merge76
  %ifval78 = phi i64 [ %ifval77, %merge76 ], [ 0, %else69 ], !dbg !263
  %triple = alloca ptr, align 8, !dbg !264
  %s.ptr79 = inttoptr i64 %r.nat43 to ptr, !dbg !264
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 3, !dbg !264
  %target_triple = load i64, ptr %field80, align 8, !dbg !264
  store i64 %target_triple, ptr %triple, align 8, !dbg !264
    #dbg_declare(ptr %triple, !164, !DIExpression(), !265)
  %triple81 = load ptr, ptr %triple, align 8, !dbg !264
  %v.i64 = ptrtoint ptr %triple81 to i64, !dbg !264
  %streq82 = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !264
  %cond83 = trunc i64 %streq82 to i1, !dbg !264
  br i1 %cond83, label %then84, label %else85, !dbg !264

then74:                                           ; preds = %then68
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64) to ptr)), !dbg !263
  call void @__libc_exit(i32 1), !dbg !263
  br label %merge76, !dbg !263

else75:                                           ; preds = %then68
  br label %merge76, !dbg !263

merge76:                                          ; preds = %else75, %then74
  %ifval77 = phi i64 [ 0, %then74 ], [ 0, %else75 ], !dbg !263
  br label %merge70, !dbg !263

then84:                                           ; preds = %merge70
  %call87 = call i64 @default_target_triple(), !dbg !266
  store i64 %call87, ptr %triple, align 8, !dbg !266
  br label %merge86, !dbg !266

else85:                                           ; preds = %merge70
  br label %merge86, !dbg !266

merge86:                                          ; preds = %else85, %then84
  %ifval88 = phi i64 [ %call87, %then84 ], [ 0, %else85 ], !dbg !266
  %s.ptr89 = inttoptr i64 %r.nat43 to ptr, !dbg !266
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 4, !dbg !266
  %emit_mode = load i64, ptr %field90, align 8, !dbg !266
  %streq91 = call i64 @str_eq(i64 %emit_mode, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !266
  %strne.cmp92 = icmp eq i64 %streq91, 0, !dbg !266
  %strne93 = zext i1 %strne.cmp92 to i64, !dbg !266
  %cond94 = trunc i64 %strne93 to i1, !dbg !266
  br i1 %cond94, label %then95, label %else96, !dbg !266

then95:                                           ; preds = %merge86
  %s.ptr98 = inttoptr i64 %r.nat43 to ptr, !dbg !266
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 4, !dbg !266
  %emit_mode100 = load i64, ptr %field99, align 8, !dbg !266
  %streq101 = call i64 @str_eq(i64 %emit_mode100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !266
  %strne.cmp102 = icmp eq i64 %streq101, 0, !dbg !266
  %strne103 = zext i1 %strne.cmp102 to i64, !dbg !266
  %cond104 = trunc i64 %strne103 to i1, !dbg !266
  br i1 %cond104, label %then105, label %else106, !dbg !266

else96:                                           ; preds = %merge86
  br label %merge97, !dbg !266

merge97:                                          ; preds = %else96, %merge107
  %ifval142 = phi i64 [ %ifval141, %merge107 ], [ 0, %else96 ], !dbg !266
  %s.ptr143 = inttoptr i64 %r.nat43 to ptr, !dbg !266
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 5, !dbg !266
  %emit_dir = load i64, ptr %field144, align 8, !dbg !266
  %streq145 = call i64 @str_eq(i64 %emit_dir, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !266
  %strne.cmp146 = icmp eq i64 %streq145, 0, !dbg !266
  %strne147 = zext i1 %strne.cmp146 to i64, !dbg !266
  %cond148 = trunc i64 %strne147 to i1, !dbg !266
  br i1 %cond148, label %then149, label %else150, !dbg !266

then105:                                          ; preds = %then95
  %s.ptr108 = inttoptr i64 %r.nat43 to ptr, !dbg !266
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 4, !dbg !266
  %emit_mode110 = load i64, ptr %field109, align 8, !dbg !266
  %streq111 = call i64 @str_eq(i64 %emit_mode110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !266
  %strne.cmp112 = icmp eq i64 %streq111, 0, !dbg !266
  %strne113 = zext i1 %strne.cmp112 to i64, !dbg !266
  %cond114 = trunc i64 %strne113 to i1, !dbg !266
  br i1 %cond114, label %then115, label %else116, !dbg !266

else106:                                          ; preds = %then95
  br label %merge107, !dbg !266

merge107:                                         ; preds = %else106, %merge117
  %ifval141 = phi i64 [ %ifval140, %merge117 ], [ 0, %else106 ], !dbg !266
  br label %merge97, !dbg !266

then115:                                          ; preds = %then105
  %s.ptr118 = inttoptr i64 %r.nat43 to ptr, !dbg !266
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 4, !dbg !266
  %emit_mode120 = load i64, ptr %field119, align 8, !dbg !266
  %streq121 = call i64 @str_eq(i64 %emit_mode120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !266
  %strne.cmp122 = icmp eq i64 %streq121, 0, !dbg !266
  %strne123 = zext i1 %strne.cmp122 to i64, !dbg !266
  %cond124 = trunc i64 %strne123 to i1, !dbg !266
  br i1 %cond124, label %then125, label %else126, !dbg !266

else116:                                          ; preds = %then105
  br label %merge117, !dbg !266

merge117:                                         ; preds = %else116, %merge127
  %ifval140 = phi i64 [ %ifval139, %merge127 ], [ 0, %else116 ], !dbg !266
  br label %merge107, !dbg !266

then125:                                          ; preds = %then115
  %s.ptr128 = inttoptr i64 %r.nat43 to ptr, !dbg !266
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 4, !dbg !266
  %emit_mode130 = load i64, ptr %field129, align 8, !dbg !266
  %streq131 = call i64 @str_eq(i64 %emit_mode130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !266
  %strne.cmp132 = icmp eq i64 %streq131, 0, !dbg !266
  %strne133 = zext i1 %strne.cmp132 to i64, !dbg !266
  %cond134 = trunc i64 %strne133 to i1, !dbg !266
  br i1 %cond134, label %then135, label %else136, !dbg !266

else126:                                          ; preds = %then115
  br label %merge127, !dbg !266

merge127:                                         ; preds = %else126, %merge137
  %ifval139 = phi i64 [ %ifval138, %merge137 ], [ 0, %else126 ], !dbg !266
  br label %merge117, !dbg !266

then135:                                          ; preds = %then125
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [76 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64) to ptr)), !dbg !266
  call void @__libc_exit(i32 1), !dbg !266
  br label %merge137, !dbg !266

else136:                                          ; preds = %then125
  br label %merge137, !dbg !266

merge137:                                         ; preds = %else136, %then135
  %ifval138 = phi i64 [ 0, %then135 ], [ 0, %else136 ], !dbg !266
  br label %merge127, !dbg !266

then149:                                          ; preds = %merge97
  %s.ptr152 = inttoptr i64 %r.nat43 to ptr, !dbg !266
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 5, !dbg !266
  %emit_dir154 = load i64, ptr %field153, align 8, !dbg !266
  %triple155 = load ptr, ptr %triple, align 8, !dbg !266
  %v.i64156 = ptrtoint ptr %triple155 to i64, !dbg !266
  %s.ptr157 = inttoptr i64 %r.nat43 to ptr, !dbg !266
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 13, !dbg !266
  %typed_abi = load i64, ptr %field158, align 8, !dbg !266
  %s.ptr159 = inttoptr i64 %r.nat43 to ptr, !dbg !266
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr159, i32 0, i32 8, !dbg !266
  %test_mode161 = load i64, ptr %field160, align 8, !dbg !266
  %s.ptr162 = inttoptr i64 %r.nat43 to ptr, !dbg !266
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr162, i32 0, i32 9, !dbg !266
  %test_filter164 = load i64, ptr %field163, align 8, !dbg !266
  %s.ptr165 = inttoptr i64 %r.nat43 to ptr, !dbg !266
  %field166 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr165, i32 0, i32 17, !dbg !266
  %struct_types_path = load i64, ptr %field166, align 8, !dbg !266
  %s.ptr167 = inttoptr i64 %r.nat43 to ptr, !dbg !266
  %field168 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr167, i32 0, i32 18, !dbg !266
  %struct_types_cstr = load i64, ptr %field168, align 8, !dbg !266
  %a.i32169 = trunc i64 %p.nat to i32, !dbg !266
  %a.ptr = inttoptr i64 %emit_dir154 to ptr, !dbg !266
  %a.ptr170 = inttoptr i64 %v.i64156 to ptr, !dbg !266
  %a.i1 = trunc i64 %typed_abi to i1, !dbg !266
  %a.i1171 = trunc i64 %test_mode161 to i1, !dbg !266
  %a.ptr172 = inttoptr i64 %test_filter164 to ptr, !dbg !266
  %a.ptr173 = inttoptr i64 %struct_types_path to ptr, !dbg !266
  call void @compile_multi(i32 %a.i32169, ptr %a.ptr, ptr %a.ptr170, i1 %a.i1, i1 %a.i1171, ptr %a.ptr172, ptr %a.ptr173, i64 %struct_types_cstr), !dbg !266
  ret void, !dbg !267

else150:                                          ; preds = %merge97
  br label %merge151, !dbg !267

merge151:                                         ; preds = %else150
  %s.ptr174 = inttoptr i64 %r.nat43 to ptr, !dbg !268
  %field175 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr174, i32 0, i32 0, !dbg !268
  %input_path176 = load i64, ptr %field175, align 8, !dbg !268
  %path = alloca i64, align 8, !dbg !268
  store i64 %input_path176, ptr %path, align 8, !dbg !268
    #dbg_declare(ptr %path, !165, !DIExpression(), !269)
  %s.ptr177 = inttoptr i64 %r.nat43 to ptr, !dbg !270
  %field178 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr177, i32 0, i32 1, !dbg !270
  %input_cstr = load i64, ptr %field178, align 8, !dbg !270
  %call179 = call i64 @read_file(i64 %input_cstr, i64 %input_path176), !dbg !270
  %source = alloca i64, align 8, !dbg !270
  store i64 %call179, ptr %source, align 8, !dbg !270
    #dbg_declare(ptr %source, !166, !DIExpression(), !271)
  %parse_total = alloca i64, align 8, !dbg !272
  store i64 2, ptr %parse_total, align 8, !dbg !272
    #dbg_declare(ptr %parse_total, !167, !DIExpression(), !273)
  %s.ptr180 = inttoptr i64 %r.nat43 to ptr, !dbg !272
  %field181 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr180, i32 0, i32 4, !dbg !272
  %emit_mode182 = load i64, ptr %field181, align 8, !dbg !272
  %streq183 = call i64 @str_eq(i64 %emit_mode182, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !272
  %or.l = trunc i64 %streq183 to i1, !dbg !272
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !272

or.rhs:                                           ; preds = %merge151
  %s.ptr184 = inttoptr i64 %r.nat43 to ptr, !dbg !272
  %field185 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr184, i32 0, i32 4, !dbg !272
  %emit_mode186 = load i64, ptr %field185, align 8, !dbg !272
  %streq187 = call i64 @str_eq(i64 %emit_mode186, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !272
  br label %or.merge, !dbg !272

or.merge:                                         ; preds = %or.rhs, %merge151
  %or = phi i64 [ 1, %merge151 ], [ %streq187, %or.rhs ], !dbg !272
  %cond188 = trunc i64 %or to i1, !dbg !272
  br i1 %cond188, label %then189, label %else190, !dbg !272

then189:                                          ; preds = %or.merge
  %s.ptr192 = inttoptr i64 %r.nat43 to ptr, !dbg !272
  %field193 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr192, i32 0, i32 4, !dbg !272
  %emit_mode194 = load i64, ptr %field193, align 8, !dbg !272
  %streq195 = call i64 @str_eq(i64 %emit_mode194, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !272
  %cond196 = trunc i64 %streq195 to i1, !dbg !272
  br i1 %cond196, label %then197, label %else198, !dbg !272

else190:                                          ; preds = %or.merge
  %s.ptr210 = inttoptr i64 %r.nat43 to ptr, !dbg !274
  %field211 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr210, i32 0, i32 10, !dbg !274
  %check_only = load i64, ptr %field211, align 8, !dbg !274
  %cond212 = trunc i64 %check_only to i1, !dbg !274
  br i1 %cond212, label %then213, label %else214, !dbg !274

merge191:                                         ; preds = %merge215, %merge208
  %ifval231 = phi i64 [ %ifval209, %merge208 ], [ %ifval230, %merge215 ], !dbg !275
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr)), !dbg !275
  %parse_total232 = load i64, ptr %parse_total, align 8, !dbg !275
  %call233 = call ptr @__vela_i64_to_string(i64 %parse_total232), !dbg !275
  %r.nat234 = ptrtoint ptr %call233 to i64, !dbg !275
  %a.ptr235 = inttoptr i64 %r.nat234 to ptr, !dbg !275
  call void @eprint(ptr %a.ptr235), !dbg !275
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !275
  %parser = alloca i64, align 8, !dbg !276
  %call236 = call i64 @Parser.new(i64 %call179, i64 %input_path176), !dbg !276
  store i64 %call236, ptr %parser, align 8, !dbg !276
    #dbg_declare(ptr %parser, !168, !DIExpression(), !277)
  %decls = alloca i64, align 8, !dbg !278
  %call237 = call i64 @List.new(), !dbg !278
  store i64 %call237, ptr %decls, align 8, !dbg !278
    #dbg_declare(ptr %decls, !169, !DIExpression(), !279)
  %parser238 = load i64, ptr %parser, align 8, !dbg !278
  %decls239 = load i64, ptr %decls, align 8, !dbg !278
  %call240 = call i64 @Parser.parse_file(i64 %parser238, i64 %input_path176, i64 %decls239), !dbg !278
  %parser241 = load i64, ptr %parser, align 8, !dbg !278
  %call242 = call i64 @Parser.error_count(i64 %parser241), !dbg !278
  %gt = icmp sgt i64 %call242, 0, !dbg !278
  %gt.i64 = zext i1 %gt to i64, !dbg !278
  %cond243 = trunc i64 %gt.i64 to i1, !dbg !278
  br i1 %cond243, label %then244, label %else245, !dbg !278

then197:                                          ; preds = %then189
  store i64 2, ptr %parse_total, align 8, !dbg !280
  br label %merge199, !dbg !280

else198:                                          ; preds = %then189
  br label %merge199, !dbg !280

merge199:                                         ; preds = %else198, %then197
  %ifval200 = phi i64 [ 2, %then197 ], [ 0, %else198 ], !dbg !280
  %s.ptr201 = inttoptr i64 %r.nat43 to ptr, !dbg !280
  %field202 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr201, i32 0, i32 4, !dbg !280
  %emit_mode203 = load i64, ptr %field202, align 8, !dbg !280
  %streq204 = call i64 @str_eq(i64 %emit_mode203, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !280
  %cond205 = trunc i64 %streq204 to i1, !dbg !280
  br i1 %cond205, label %then206, label %else207, !dbg !280

then206:                                          ; preds = %merge199
  store i64 4, ptr %parse_total, align 8, !dbg !274
  br label %merge208, !dbg !274

else207:                                          ; preds = %merge199
  br label %merge208, !dbg !274

merge208:                                         ; preds = %else207, %then206
  %ifval209 = phi i64 [ 4, %then206 ], [ 0, %else207 ], !dbg !274
  br label %merge191, !dbg !274

then213:                                          ; preds = %else190
  store i64 2, ptr %parse_total, align 8, !dbg !281
  br label %merge215, !dbg !281

else214:                                          ; preds = %else190
  %s.ptr216 = inttoptr i64 %r.nat43 to ptr, !dbg !281
  %field217 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr216, i32 0, i32 14, !dbg !281
  %enable_hir = load i64, ptr %field217, align 8, !dbg !281
  %cond218 = trunc i64 %enable_hir to i1, !dbg !281
  br i1 %cond218, label %then219, label %else220, !dbg !281

merge215:                                         ; preds = %merge228, %then213
  %ifval230 = phi i64 [ 2, %then213 ], [ %ifval229, %merge228 ], !dbg !275
  br label %merge191, !dbg !275

then219:                                          ; preds = %else214
  store i64 3, ptr %parse_total, align 8, !dbg !282
  br label %merge221, !dbg !282

else220:                                          ; preds = %else214
  br label %merge221, !dbg !282

merge221:                                         ; preds = %else220, %then219
  %ifval222 = phi i64 [ 3, %then219 ], [ 0, %else220 ], !dbg !282
  %s.ptr223 = inttoptr i64 %r.nat43 to ptr, !dbg !282
  %field224 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr223, i32 0, i32 15, !dbg !282
  %enable_mir = load i64, ptr %field224, align 8, !dbg !282
  %cond225 = trunc i64 %enable_mir to i1, !dbg !282
  br i1 %cond225, label %then226, label %else227, !dbg !282

then226:                                          ; preds = %merge221
  store i64 4, ptr %parse_total, align 8, !dbg !275
  br label %merge228, !dbg !275

else227:                                          ; preds = %merge221
  br label %merge228, !dbg !275

merge228:                                         ; preds = %else227, %then226
  %ifval229 = phi i64 [ 4, %then226 ], [ 0, %else227 ], !dbg !275
  br label %merge215, !dbg !275

then244:                                          ; preds = %merge191
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr)), !dbg !278
  call void @__libc_exit(i32 1), !dbg !278
  br label %merge246, !dbg !278

else245:                                          ; preds = %merge191
  br label %merge246, !dbg !278

merge246:                                         ; preds = %else245, %then244
  %ifval247 = phi i64 [ 0, %then244 ], [ 0, %else245 ], !dbg !278
  %decls248 = load i64, ptr %decls, align 8, !dbg !278
  %call249 = call i64 @List.len(i64 %decls248), !dbg !278
  %eq = icmp eq i64 %call249, 0, !dbg !278
  %eq.i64 = zext i1 %eq to i64, !dbg !278
  %cond250 = trunc i64 %eq.i64 to i1, !dbg !278
  br i1 %cond250, label %then251, label %else252, !dbg !278

then251:                                          ; preds = %merge246
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !278
  br label %merge253, !dbg !278

else252:                                          ; preds = %merge246
  br label %merge253, !dbg !278

merge253:                                         ; preds = %else252, %then251
  %ifval254 = phi i64 [ 0, %then251 ], [ 0, %else252 ], !dbg !278
  %s.ptr255 = inttoptr i64 %r.nat43 to ptr, !dbg !278
  %field256 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr255, i32 0, i32 4, !dbg !278
  %emit_mode257 = load i64, ptr %field256, align 8, !dbg !278
  %streq258 = call i64 @str_eq(i64 %emit_mode257, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !278
  %cond259 = trunc i64 %streq258 to i1, !dbg !278
  br i1 %cond259, label %then260, label %else261, !dbg !278

then260:                                          ; preds = %merge253
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !283
  %field263 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !283
  store i64 %input_path176, ptr %field263, align 8, !dbg !283
  %decls264 = load i64, ptr %decls, align 8, !dbg !283
  %field265 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !283
  store i64 %decls264, ptr %field265, align 8, !dbg !283
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !283
  %file = alloca i64, align 8, !dbg !283
  store i64 %struct.i64, ptr %file, align 8, !dbg !283
    #dbg_declare(ptr %file, !170, !DIExpression(), !284)
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr)), !dbg !283
  %lowerer = alloca i64, align 8, !dbg !285
  %call266 = call i64 @Lowerer.new(), !dbg !285
  store i64 %call266, ptr %lowerer, align 8, !dbg !285
    #dbg_declare(ptr %lowerer, !171, !DIExpression(), !286)
  %hir = alloca i64, align 8, !dbg !287
  %lowerer267 = load i64, ptr %lowerer, align 8, !dbg !287
  %call268 = call i64 @Lowerer.lower_file(i64 %lowerer267, i64 %struct.i64), !dbg !287
  store i64 %call268, ptr %hir, align 8, !dbg !287
    #dbg_declare(ptr %hir, !172, !DIExpression(), !288)
  %lowerer269 = load i64, ptr %lowerer, align 8, !dbg !289
  %call270 = call i64 @Lowerer.get_errors(i64 %lowerer269), !dbg !289
  %low_errors = alloca i64, align 8, !dbg !289
  store i64 %call270, ptr %low_errors, align 8, !dbg !289
    #dbg_declare(ptr %low_errors, !173, !DIExpression(), !290)
  %call271 = call i64 @List.len(i64 %call270), !dbg !291
  %low_err_count = alloca i64, align 8, !dbg !291
  store i64 %call271, ptr %low_err_count, align 8, !dbg !291
    #dbg_declare(ptr %low_err_count, !174, !DIExpression(), !292)
  %gt272 = icmp sgt i64 %call271, 0, !dbg !291
  %gt.i64273 = zext i1 %gt272 to i64, !dbg !291
  %cond274 = trunc i64 %gt.i64273 to i1, !dbg !291
  br i1 %cond274, label %then275, label %else276, !dbg !291

else261:                                          ; preds = %merge253
  br label %merge262, !dbg !293

merge262:                                         ; preds = %else261
  %s.ptr309 = inttoptr i64 %r.nat43 to ptr, !dbg !293
  %field310 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr309, i32 0, i32 4, !dbg !293
  %emit_mode311 = load i64, ptr %field310, align 8, !dbg !293
  %streq312 = call i64 @str_eq(i64 %emit_mode311, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !293
  %cond313 = trunc i64 %streq312 to i1, !dbg !293
  br i1 %cond313, label %then314, label %else315, !dbg !293

then275:                                          ; preds = %then260
  %ei = alloca i64, align 8, !dbg !294
  store i64 0, ptr %ei, align 8, !dbg !294
    #dbg_declare(ptr %ei, !175, !DIExpression(), !295)
  br label %while.cond, !dbg !296

else276:                                          ; preds = %then260
  br label %merge277, !dbg !297

merge277:                                         ; preds = %else276, %while.end
  %ifval285 = phi i64 [ 0, %while.end ], [ 0, %else276 ], !dbg !297
  %ds = alloca i64, align 8, !dbg !298
  %call286 = call i64 @HirDesugar.new(), !dbg !298
  store i64 %call286, ptr %ds, align 8, !dbg !298
    #dbg_declare(ptr %ds, !176, !DIExpression(), !299)
  %ds287 = load i64, ptr %ds, align 8, !dbg !298
  %hir288 = load i64, ptr %hir, align 8, !dbg !298
  %call289 = call i64 @HirDesugar.run(i64 %ds287, i64 %hir288), !dbg !298
  %ds290 = load i64, ptr %ds, align 8, !dbg !300
  %call291 = call i64 @HirDesugar.changes(i64 %ds290), !dbg !300
  %n_changes = alloca i64, align 8, !dbg !300
  store i64 %call291, ptr %n_changes, align 8, !dbg !300
    #dbg_declare(ptr %n_changes, !177, !DIExpression(), !301)
  %lowerer292 = load i64, ptr %lowerer, align 8, !dbg !302
  %call293 = call i64 @Lowerer.get_decl_count(i64 %lowerer292), !dbg !302
  %n_decls = alloca i64, align 8, !dbg !302
  store i64 %call293, ptr %n_decls, align 8, !dbg !302
    #dbg_declare(ptr %n_decls, !178, !DIExpression(), !303)
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr)), !dbg !302
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr)), !dbg !302
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr)), !dbg !302
  %call294 = call ptr @__vela_i64_to_string(i64 %call293), !dbg !302
  %r.nat295 = ptrtoint ptr %call294 to i64, !dbg !302
  %a.ptr296 = inttoptr i64 %r.nat295 to ptr, !dbg !302
  call void @println(ptr %a.ptr296), !dbg !302
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr)), !dbg !302
  %call297 = call ptr @__vela_i64_to_string(i64 %call291), !dbg !302
  %r.nat298 = ptrtoint ptr %call297 to i64, !dbg !302
  %a.ptr299 = inttoptr i64 %r.nat298 to ptr, !dbg !302
  call void @println(ptr %a.ptr299), !dbg !302
  %s.ptr300 = inttoptr i64 %r.nat43 to ptr, !dbg !302
  %field301 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr300, i32 0, i32 11, !dbg !302
  %dump_hir = load i64, ptr %field301, align 8, !dbg !302
  %cond302 = trunc i64 %dump_hir to i1, !dbg !302
  br i1 %cond302, label %then303, label %else304, !dbg !302

while.cond:                                       ; preds = %while.body, %then275
  %ei278 = load i64, ptr %ei, align 8, !dbg !296
  %lt279 = icmp slt i64 %ei278, %call271, !dbg !296
  %lt.i64280 = zext i1 %lt279 to i64, !dbg !296
  %cond281 = trunc i64 %lt.i64280 to i1, !dbg !296
  br i1 %cond281, label %while.body, label %while.end, !dbg !296

while.body:                                       ; preds = %while.cond
  %ei282 = load i64, ptr %ei, align 8, !dbg !296
  %idx = call i64 @List.__index(i64 %call270, i64 %ei282), !dbg !296
  %a.ptr283 = inttoptr i64 %idx to ptr, !dbg !296
  call void @eprintln(ptr %a.ptr283), !dbg !296
  %ei284 = load i64, ptr %ei, align 8, !dbg !297
  %add = add i64 %ei284, 1, !dbg !297
  store i64 %add, ptr %ei, align 8, !dbg !297
  br label %while.cond, !dbg !297

while.end:                                        ; preds = %while.cond
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64) to ptr)), !dbg !297
  call void @__libc_exit(i32 1), !dbg !297
  br label %merge277, !dbg !297

then303:                                          ; preds = %merge277
  %lowerer306 = load i64, ptr %lowerer, align 8, !dbg !302
  %call307 = call i64 @print_hir_decl_names(i64 %lowerer306), !dbg !302
  br label %merge305, !dbg !302

else304:                                          ; preds = %merge277
  br label %merge305, !dbg !302

merge305:                                         ; preds = %else304, %then303
  %ifval308 = phi i64 [ %call307, %then303 ], [ 0, %else304 ], !dbg !302
  ret void, !dbg !293

then314:                                          ; preds = %merge262
  %struct317 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !304
  %field318 = getelementptr inbounds nuw { i64, i64 }, ptr %struct317, i32 0, i32 0, !dbg !304
  store i64 %input_path176, ptr %field318, align 8, !dbg !304
  %decls319 = load i64, ptr %decls, align 8, !dbg !304
  %field320 = getelementptr inbounds nuw { i64, i64 }, ptr %struct317, i32 0, i32 1, !dbg !304
  store i64 %decls319, ptr %field320, align 8, !dbg !304
  %struct.i64321 = ptrtoint ptr %struct317 to i64, !dbg !304
  %file322 = alloca i64, align 8, !dbg !304
  store i64 %struct.i64321, ptr %file322, align 8, !dbg !304
    #dbg_declare(ptr %file322, !179, !DIExpression(), !305)
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr)), !dbg !304
  %lowerer323 = alloca i64, align 8, !dbg !306
  %call324 = call i64 @Lowerer.new(), !dbg !306
  store i64 %call324, ptr %lowerer323, align 8, !dbg !306
    #dbg_declare(ptr %lowerer323, !180, !DIExpression(), !307)
  %lowerer325 = load i64, ptr %lowerer323, align 8, !dbg !306
  %call326 = call i64 @Lowerer.lower_file(i64 %lowerer325, i64 %struct.i64321), !dbg !306
  %lowerer327 = load i64, ptr %lowerer323, align 8, !dbg !308
  %call328 = call i64 @Lowerer.get_errors(i64 %lowerer327), !dbg !308
  %low_errors329 = alloca i64, align 8, !dbg !308
  store i64 %call328, ptr %low_errors329, align 8, !dbg !308
    #dbg_declare(ptr %low_errors329, !181, !DIExpression(), !309)
  %call330 = call i64 @List.len(i64 %call328), !dbg !310
  %low_err_count331 = alloca i64, align 8, !dbg !310
  store i64 %call330, ptr %low_err_count331, align 8, !dbg !310
    #dbg_declare(ptr %low_err_count331, !182, !DIExpression(), !311)
  %gt332 = icmp sgt i64 %call330, 0, !dbg !310
  %gt.i64333 = zext i1 %gt332 to i64, !dbg !310
  %cond334 = trunc i64 %gt.i64333 to i1, !dbg !310
  br i1 %cond334, label %then335, label %else336, !dbg !310

else315:                                          ; preds = %merge262
  br label %merge316, !dbg !312

merge316:                                         ; preds = %else315
  %s.ptr559 = inttoptr i64 %r.nat43 to ptr, !dbg !312
  %field560 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr559, i32 0, i32 11, !dbg !312
  %dump_hir561 = load i64, ptr %field560, align 8, !dbg !312
  %cond562 = trunc i64 %dump_hir561 to i1, !dbg !312
  br i1 %cond562, label %then563, label %else564, !dbg !312

then335:                                          ; preds = %then314
  %ei338 = alloca i64, align 8, !dbg !313
  store i64 0, ptr %ei338, align 8, !dbg !313
    #dbg_declare(ptr %ei338, !183, !DIExpression(), !314)
  br label %while.cond339, !dbg !315

else336:                                          ; preds = %then314
  br label %merge337, !dbg !316

merge337:                                         ; preds = %else336, %while.end341
  %ifval351 = phi i64 [ 0, %while.end341 ], [ 0, %else336 ], !dbg !316
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr)), !dbg !316
  %fn_count = alloca i64, align 8, !dbg !317
  store i64 0, ptr %fn_count, align 8, !dbg !317
    #dbg_declare(ptr %fn_count, !184, !DIExpression(), !318)
  %total_blocks = alloca i64, align 8, !dbg !319
  store i64 0, ptr %total_blocks, align 8, !dbg !319
    #dbg_declare(ptr %total_blocks, !185, !DIExpression(), !320)
  %total_stmts = alloca i64, align 8, !dbg !321
  store i64 0, ptr %total_stmts, align 8, !dbg !321
    #dbg_declare(ptr %total_stmts, !186, !DIExpression(), !322)
  %lowerer352 = load i64, ptr %lowerer323, align 8, !dbg !323
  %call353 = call i64 @Lowerer.get_decl_count(i64 %lowerer352), !dbg !323
  %n_decls354 = alloca i64, align 8, !dbg !323
  store i64 %call353, ptr %n_decls354, align 8, !dbg !323
    #dbg_declare(ptr %n_decls354, !187, !DIExpression(), !324)
  %di = alloca i64, align 8, !dbg !325
  store i64 0, ptr %di, align 8, !dbg !325
    #dbg_declare(ptr %di, !188, !DIExpression(), !326)
  br label %while.cond355, !dbg !327

while.cond339:                                    ; preds = %while.body340, %then335
  %ei342 = load i64, ptr %ei338, align 8, !dbg !315
  %lt343 = icmp slt i64 %ei342, %call330, !dbg !315
  %lt.i64344 = zext i1 %lt343 to i64, !dbg !315
  %cond345 = trunc i64 %lt.i64344 to i1, !dbg !315
  br i1 %cond345, label %while.body340, label %while.end341, !dbg !315

while.body340:                                    ; preds = %while.cond339
  %ei346 = load i64, ptr %ei338, align 8, !dbg !315
  %idx347 = call i64 @List.__index(i64 %call328, i64 %ei346), !dbg !315
  %a.ptr348 = inttoptr i64 %idx347 to ptr, !dbg !315
  call void @eprintln(ptr %a.ptr348), !dbg !315
  %ei349 = load i64, ptr %ei338, align 8, !dbg !316
  %add350 = add i64 %ei349, 1, !dbg !316
  store i64 %add350, ptr %ei338, align 8, !dbg !316
  br label %while.cond339, !dbg !316

while.end341:                                     ; preds = %while.cond339
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr)), !dbg !316
  call void @__libc_exit(i32 1), !dbg !316
  br label %merge337, !dbg !316

while.cond355:                                    ; preds = %match.end, %merge337
  %di358 = load i64, ptr %di, align 8, !dbg !327
  %lt359 = icmp slt i64 %di358, %call353, !dbg !327
  %lt.i64360 = zext i1 %lt359 to i64, !dbg !327
  %cond361 = trunc i64 %lt.i64360 to i1, !dbg !327
  br i1 %cond361, label %while.body356, label %while.end357, !dbg !327

while.body356:                                    ; preds = %while.cond355
  %lowerer362 = load i64, ptr %lowerer323, align 8, !dbg !328
  %di363 = load i64, ptr %di, align 8, !dbg !328
  %call364 = call i64 @Lowerer.get_decl(i64 %lowerer362, i64 %di363), !dbg !328
  %d = alloca i64, align 8, !dbg !328
  store i64 %call364, ptr %d, align 8, !dbg !328
    #dbg_declare(ptr %d, !189, !DIExpression(), !329)
  %match.res = alloca i64, align 8, !dbg !328
  store i64 0, ptr %match.res, align 8, !dbg !328
  %is.null = icmp eq i64 %call364, 0, !dbg !328
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !328

while.end357:                                     ; preds = %while.cond355
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64) to ptr)), !dbg !330
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr)), !dbg !330
  %cfg_total_loops = alloca i64, align 8, !dbg !331
  store i64 0, ptr %cfg_total_loops, align 8, !dbg !331
    #dbg_declare(ptr %cfg_total_loops, !192, !DIExpression(), !332)
  %cfg_total_reachable = alloca i64, align 8, !dbg !333
  store i64 0, ptr %cfg_total_reachable, align 8, !dbg !333
    #dbg_declare(ptr %cfg_total_reachable, !193, !DIExpression(), !334)
  store i64 0, ptr %di, align 8, !dbg !335
  br label %while.cond435, !dbg !336

tag.gep:                                          ; preds = %while.body356
  %subj.ptr = inttoptr i64 %call364 to ptr, !dbg !328
  %tag.ptr = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr, i32 0, i32 0, !dbg !328
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !328
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !328
  br label %tag.done, !dbg !328

tag.null:                                         ; preds = %while.body356
  %tag.mask = and i64 %call364, 255, !dbg !328
  br label %tag.done, !dbg !328

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !328
  %ctor.ptr = call ptr @HirDecl.Fn(), !dbg !328
  %ctag.ptr = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr, i32 0, i32 0, !dbg !328
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !328
  %ctag = zext i8 %ctag.i8 to i64, !dbg !328
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !328
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !328

match.end:                                        ; preds = %match.arm424, %match.next420, %match.arm414, %match.arm404, %match.arm394, %merge380
  %match.val = load i64, ptr %match.res, align 8, !dbg !337
  %di433 = load i64, ptr %di, align 8, !dbg !330
  %add434 = add i64 %di433, 1, !dbg !330
  store i64 %add434, ptr %di, align 8, !dbg !330
  br label %while.cond355, !dbg !330

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call364 to ptr, !dbg !328
  %pay.ptr = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2, i32 0, i32 1, !dbg !328
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !328
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr)), !dbg !328
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !328
  %fget = call i64 @FnHirDecl.__field_get_name(ptr %xm.ptr), !dbg !328
  %a.ptr365 = inttoptr i64 %fget to ptr, !dbg !328
  call void @eprintln(ptr %a.ptr365), !dbg !328
  %call366 = call i64 @mir_build(i64 %payload), !dbg !328
  %call367 = call i64 @mir_result_blocks(), !dbg !338
  %bcount = alloca i64, align 8, !dbg !338
  store i64 %call367, ptr %bcount, align 8, !dbg !338
    #dbg_declare(ptr %bcount, !190, !DIExpression(), !339)
  %call368 = call i64 @mir_result_stmts(), !dbg !340
  %scount = alloca i64, align 8, !dbg !340
  store i64 %call368, ptr %scount, align 8, !dbg !340
    #dbg_declare(ptr %scount, !191, !DIExpression(), !341)
  %fn_count369 = load i64, ptr %fn_count, align 8, !dbg !342
  %add370 = add i64 %fn_count369, 1, !dbg !342
  store i64 %add370, ptr %fn_count, align 8, !dbg !342
  %total_blocks371 = load i64, ptr %total_blocks, align 8, !dbg !343
  %add372 = add i64 %total_blocks371, %call367, !dbg !343
  store i64 %add372, ptr %total_blocks, align 8, !dbg !343
  %total_stmts373 = load i64, ptr %total_stmts, align 8, !dbg !337
  %add374 = add i64 %total_stmts373, %call368, !dbg !337
  store i64 %add374, ptr %total_stmts, align 8, !dbg !337
  %s.ptr375 = inttoptr i64 %r.nat43 to ptr, !dbg !337
  %field376 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr375, i32 0, i32 12, !dbg !337
  %dump_mir = load i64, ptr %field376, align 8, !dbg !337
  %cond377 = trunc i64 %dump_mir to i1, !dbg !337
  br i1 %cond377, label %then378, label %else379, !dbg !337

match.next:                                       ; preds = %tag.done
  %ctor.ptr395 = call ptr @HirDecl.Struct(), !dbg !337
  %ctag.ptr396 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr395, i32 0, i32 0, !dbg !337
  %ctag.i8397 = load i8, ptr %ctag.ptr396, align 1, !dbg !337
  %ctag398 = zext i8 %ctag.i8397 to i64, !dbg !337
  %match.cmp399 = icmp eq i64 %tag, %ctag398, !dbg !337
  br i1 %match.cmp399, label %match.arm394, label %match.next400, !dbg !337

then378:                                          ; preds = %match.arm
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr)), !dbg !337
  %call381 = call i64 @mir_result_fn_name(), !dbg !337
  %a.ptr382 = inttoptr i64 %call381 to ptr, !dbg !337
  call void @eprint(ptr %a.ptr382), !dbg !337
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr)), !dbg !337
  %call383 = call ptr @__vela_i64_to_string(i64 %call367), !dbg !337
  %r.nat384 = ptrtoint ptr %call383 to i64, !dbg !337
  %a.ptr385 = inttoptr i64 %r.nat384 to ptr, !dbg !337
  call void @eprint(ptr %a.ptr385), !dbg !337
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr)), !dbg !337
  %call386 = call i64 @mir_result_locals(), !dbg !337
  %call387 = call ptr @__vela_i64_to_string(i64 %call386), !dbg !337
  %r.nat388 = ptrtoint ptr %call387 to i64, !dbg !337
  %a.ptr389 = inttoptr i64 %r.nat388 to ptr, !dbg !337
  call void @eprint(ptr %a.ptr389), !dbg !337
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr)), !dbg !337
  %call390 = call ptr @__vela_i64_to_string(i64 %call368), !dbg !337
  %r.nat391 = ptrtoint ptr %call390 to i64, !dbg !337
  %a.ptr392 = inttoptr i64 %r.nat391 to ptr, !dbg !337
  call void @eprintln(ptr %a.ptr392), !dbg !337
  br label %merge380, !dbg !337

else379:                                          ; preds = %match.arm
  br label %merge380, !dbg !337

merge380:                                         ; preds = %else379, %then378
  %ifval393 = phi i64 [ 0, %then378 ], [ 0, %else379 ], !dbg !337
  store i64 %ifval393, ptr %match.res, align 8, !dbg !337
  br label %match.end, !dbg !337

match.arm394:                                     ; preds = %match.next
  %subj.ptr2401 = inttoptr i64 %call364 to ptr, !dbg !337
  %pay.ptr402 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2401, i32 0, i32 1, !dbg !337
  %payload403 = load i64, ptr %pay.ptr402, align 8, !dbg !337
  br label %match.end, !dbg !337

match.next400:                                    ; preds = %match.next
  %ctor.ptr405 = call ptr @HirDecl.Enum(), !dbg !337
  %ctag.ptr406 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr405, i32 0, i32 0, !dbg !337
  %ctag.i8407 = load i8, ptr %ctag.ptr406, align 1, !dbg !337
  %ctag408 = zext i8 %ctag.i8407 to i64, !dbg !337
  %match.cmp409 = icmp eq i64 %tag, %ctag408, !dbg !337
  br i1 %match.cmp409, label %match.arm404, label %match.next410, !dbg !337

match.arm404:                                     ; preds = %match.next400
  %subj.ptr2411 = inttoptr i64 %call364 to ptr, !dbg !337
  %pay.ptr412 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2411, i32 0, i32 1, !dbg !337
  %payload413 = load i64, ptr %pay.ptr412, align 8, !dbg !337
  br label %match.end, !dbg !337

match.next410:                                    ; preds = %match.next400
  %ctor.ptr415 = call ptr @HirDecl.Impl(), !dbg !337
  %ctag.ptr416 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr415, i32 0, i32 0, !dbg !337
  %ctag.i8417 = load i8, ptr %ctag.ptr416, align 1, !dbg !337
  %ctag418 = zext i8 %ctag.i8417 to i64, !dbg !337
  %match.cmp419 = icmp eq i64 %tag, %ctag418, !dbg !337
  br i1 %match.cmp419, label %match.arm414, label %match.next420, !dbg !337

match.arm414:                                     ; preds = %match.next410
  %subj.ptr2421 = inttoptr i64 %call364 to ptr, !dbg !337
  %pay.ptr422 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2421, i32 0, i32 1, !dbg !337
  %payload423 = load i64, ptr %pay.ptr422, align 8, !dbg !337
  br label %match.end, !dbg !337

match.next420:                                    ; preds = %match.next410
  %ctor.ptr425 = call ptr @HirDecl.Trait(), !dbg !337
  %ctag.ptr426 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr425, i32 0, i32 0, !dbg !337
  %ctag.i8427 = load i8, ptr %ctag.ptr426, align 1, !dbg !337
  %ctag428 = zext i8 %ctag.i8427 to i64, !dbg !337
  %match.cmp429 = icmp eq i64 %tag, %ctag428, !dbg !337
  br i1 %match.cmp429, label %match.arm424, label %match.end, !dbg !337

match.arm424:                                     ; preds = %match.next420
  %subj.ptr2430 = inttoptr i64 %call364 to ptr, !dbg !337
  %pay.ptr431 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2430, i32 0, i32 1, !dbg !337
  %payload432 = load i64, ptr %pay.ptr431, align 8, !dbg !337
  br label %match.end, !dbg !337

while.cond435:                                    ; preds = %match.end457, %while.end357
  %di438 = load i64, ptr %di, align 8, !dbg !336
  %lt439 = icmp slt i64 %di438, %call353, !dbg !336
  %lt.i64440 = zext i1 %lt439 to i64, !dbg !336
  %cond441 = trunc i64 %lt.i64440 to i1, !dbg !336
  br i1 %cond441, label %while.body436, label %while.end437, !dbg !336

while.body436:                                    ; preds = %while.cond435
  %lowerer442 = load i64, ptr %lowerer323, align 8, !dbg !344
  %di443 = load i64, ptr %di, align 8, !dbg !344
  %call444 = call i64 @Lowerer.get_decl(i64 %lowerer442, i64 %di443), !dbg !344
  %d445 = alloca i64, align 8, !dbg !344
  store i64 %call444, ptr %d445, align 8, !dbg !344
    #dbg_declare(ptr %d445, !194, !DIExpression(), !345)
  %match.res446 = alloca i64, align 8, !dbg !344
  store i64 0, ptr %match.res446, align 8, !dbg !344
  %is.null447 = icmp eq i64 %call444, 0, !dbg !344
  br i1 %is.null447, label %tag.null449, label %tag.gep448, !dbg !344

while.end437:                                     ; preds = %while.cond435
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64) to ptr)), !dbg !346
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64) to ptr)), !dbg !346
  %fn_count539 = load i64, ptr %fn_count, align 8, !dbg !346
  %call540 = call ptr @__vela_i64_to_string(i64 %fn_count539), !dbg !346
  %r.nat541 = ptrtoint ptr %call540 to i64, !dbg !346
  %a.ptr542 = inttoptr i64 %r.nat541 to ptr, !dbg !346
  call void @println(ptr %a.ptr542), !dbg !346
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64) to ptr)), !dbg !346
  %total_blocks543 = load i64, ptr %total_blocks, align 8, !dbg !346
  %call544 = call ptr @__vela_i64_to_string(i64 %total_blocks543), !dbg !346
  %r.nat545 = ptrtoint ptr %call544 to i64, !dbg !346
  %a.ptr546 = inttoptr i64 %r.nat545 to ptr, !dbg !346
  call void @println(ptr %a.ptr546), !dbg !346
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64) to ptr)), !dbg !346
  %total_stmts547 = load i64, ptr %total_stmts, align 8, !dbg !346
  %call548 = call ptr @__vela_i64_to_string(i64 %total_stmts547), !dbg !346
  %r.nat549 = ptrtoint ptr %call548 to i64, !dbg !346
  %a.ptr550 = inttoptr i64 %r.nat549 to ptr, !dbg !346
  call void @println(ptr %a.ptr550), !dbg !346
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64) to ptr)), !dbg !346
  %cfg_total_loops551 = load i64, ptr %cfg_total_loops, align 8, !dbg !346
  %call552 = call ptr @__vela_i64_to_string(i64 %cfg_total_loops551), !dbg !346
  %r.nat553 = ptrtoint ptr %call552 to i64, !dbg !346
  %a.ptr554 = inttoptr i64 %r.nat553 to ptr, !dbg !346
  call void @println(ptr %a.ptr554), !dbg !346
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64) to ptr)), !dbg !346
  %cfg_total_reachable555 = load i64, ptr %cfg_total_reachable, align 8, !dbg !346
  %call556 = call ptr @__vela_i64_to_string(i64 %cfg_total_reachable555), !dbg !346
  %r.nat557 = ptrtoint ptr %call556 to i64, !dbg !346
  %a.ptr558 = inttoptr i64 %r.nat557 to ptr, !dbg !346
  call void @println(ptr %a.ptr558), !dbg !346
  ret void, !dbg !312

tag.gep448:                                       ; preds = %while.body436
  %subj.ptr451 = inttoptr i64 %call444 to ptr, !dbg !344
  %tag.ptr452 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr451, i32 0, i32 0, !dbg !344
  %tag.i8453 = load i8, ptr %tag.ptr452, align 1, !dbg !344
  %tag.ext454 = zext i8 %tag.i8453 to i64, !dbg !344
  br label %tag.done450, !dbg !344

tag.null449:                                      ; preds = %while.body436
  %tag.mask455 = and i64 %call444, 255, !dbg !344
  br label %tag.done450, !dbg !344

tag.done450:                                      ; preds = %tag.null449, %tag.gep448
  %tag456 = phi i64 [ %tag.ext454, %tag.gep448 ], [ %tag.mask455, %tag.null449 ], !dbg !344
  %ctor.ptr459 = call ptr @HirDecl.Fn(), !dbg !344
  %ctag.ptr460 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr459, i32 0, i32 0, !dbg !344
  %ctag.i8461 = load i8, ptr %ctag.ptr460, align 1, !dbg !344
  %ctag462 = zext i8 %ctag.i8461 to i64, !dbg !344
  %match.cmp463 = icmp eq i64 %tag456, %ctag462, !dbg !344
  br i1 %match.cmp463, label %match.arm458, label %match.next464, !dbg !344

match.end457:                                     ; preds = %match.arm527, %match.next523, %match.arm517, %match.arm507, %match.arm497, %merge481
  %match.val536 = load i64, ptr %match.res446, align 8, !dbg !347
  %di537 = load i64, ptr %di, align 8, !dbg !346
  %add538 = add i64 %di537, 1, !dbg !346
  store i64 %add538, ptr %di, align 8, !dbg !346
  br label %while.cond435, !dbg !346

match.arm458:                                     ; preds = %tag.done450
  %subj.ptr2465 = inttoptr i64 %call444 to ptr, !dbg !344
  %pay.ptr466 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2465, i32 0, i32 1, !dbg !344
  %payload467 = load i64, ptr %pay.ptr466, align 8, !dbg !344
  %call468 = call i64 @mir_build_and_cfg(i64 %payload467), !dbg !344
  %cfg_total_loops469 = load i64, ptr %cfg_total_loops, align 8, !dbg !348
  %call470 = call i64 @cfg_result_loops(), !dbg !348
  %add471 = add i64 %cfg_total_loops469, %call470, !dbg !348
  store i64 %add471, ptr %cfg_total_loops, align 8, !dbg !348
  %cfg_total_reachable472 = load i64, ptr %cfg_total_reachable, align 8, !dbg !347
  %call473 = call i64 @cfg_result_reachable(), !dbg !347
  %add474 = add i64 %cfg_total_reachable472, %call473, !dbg !347
  store i64 %add474, ptr %cfg_total_reachable, align 8, !dbg !347
  %s.ptr475 = inttoptr i64 %r.nat43 to ptr, !dbg !347
  %field476 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr475, i32 0, i32 12, !dbg !347
  %dump_mir477 = load i64, ptr %field476, align 8, !dbg !347
  %cond478 = trunc i64 %dump_mir477 to i1, !dbg !347
  br i1 %cond478, label %then479, label %else480, !dbg !347

match.next464:                                    ; preds = %tag.done450
  %ctor.ptr498 = call ptr @HirDecl.Struct(), !dbg !347
  %ctag.ptr499 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr498, i32 0, i32 0, !dbg !347
  %ctag.i8500 = load i8, ptr %ctag.ptr499, align 1, !dbg !347
  %ctag501 = zext i8 %ctag.i8500 to i64, !dbg !347
  %match.cmp502 = icmp eq i64 %tag456, %ctag501, !dbg !347
  br i1 %match.cmp502, label %match.arm497, label %match.next503, !dbg !347

then479:                                          ; preds = %match.arm458
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64) to ptr)), !dbg !347
  %call482 = call i64 @mir_result_fn_name(), !dbg !347
  %a.ptr483 = inttoptr i64 %call482 to ptr, !dbg !347
  call void @eprint(ptr %a.ptr483), !dbg !347
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64) to ptr)), !dbg !347
  %call484 = call i64 @cfg_result_reachable(), !dbg !347
  %call485 = call ptr @__vela_i64_to_string(i64 %call484), !dbg !347
  %r.nat486 = ptrtoint ptr %call485 to i64, !dbg !347
  %a.ptr487 = inttoptr i64 %r.nat486 to ptr, !dbg !347
  call void @eprint(ptr %a.ptr487), !dbg !347
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64) to ptr)), !dbg !347
  %call488 = call i64 @cfg_result_blocks(), !dbg !347
  %call489 = call ptr @__vela_i64_to_string(i64 %call488), !dbg !347
  %r.nat490 = ptrtoint ptr %call489 to i64, !dbg !347
  %a.ptr491 = inttoptr i64 %r.nat490 to ptr, !dbg !347
  call void @eprint(ptr %a.ptr491), !dbg !347
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64) to ptr)), !dbg !347
  %call492 = call i64 @cfg_result_loops(), !dbg !347
  %call493 = call ptr @__vela_i64_to_string(i64 %call492), !dbg !347
  %r.nat494 = ptrtoint ptr %call493 to i64, !dbg !347
  %a.ptr495 = inttoptr i64 %r.nat494 to ptr, !dbg !347
  call void @eprintln(ptr %a.ptr495), !dbg !347
  br label %merge481, !dbg !347

else480:                                          ; preds = %match.arm458
  br label %merge481, !dbg !347

merge481:                                         ; preds = %else480, %then479
  %ifval496 = phi i64 [ 0, %then479 ], [ 0, %else480 ], !dbg !347
  store i64 %ifval496, ptr %match.res446, align 8, !dbg !347
  br label %match.end457, !dbg !347

match.arm497:                                     ; preds = %match.next464
  %subj.ptr2504 = inttoptr i64 %call444 to ptr, !dbg !347
  %pay.ptr505 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2504, i32 0, i32 1, !dbg !347
  %payload506 = load i64, ptr %pay.ptr505, align 8, !dbg !347
  br label %match.end457, !dbg !347

match.next503:                                    ; preds = %match.next464
  %ctor.ptr508 = call ptr @HirDecl.Enum(), !dbg !347
  %ctag.ptr509 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr508, i32 0, i32 0, !dbg !347
  %ctag.i8510 = load i8, ptr %ctag.ptr509, align 1, !dbg !347
  %ctag511 = zext i8 %ctag.i8510 to i64, !dbg !347
  %match.cmp512 = icmp eq i64 %tag456, %ctag511, !dbg !347
  br i1 %match.cmp512, label %match.arm507, label %match.next513, !dbg !347

match.arm507:                                     ; preds = %match.next503
  %subj.ptr2514 = inttoptr i64 %call444 to ptr, !dbg !347
  %pay.ptr515 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2514, i32 0, i32 1, !dbg !347
  %payload516 = load i64, ptr %pay.ptr515, align 8, !dbg !347
  br label %match.end457, !dbg !347

match.next513:                                    ; preds = %match.next503
  %ctor.ptr518 = call ptr @HirDecl.Impl(), !dbg !347
  %ctag.ptr519 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr518, i32 0, i32 0, !dbg !347
  %ctag.i8520 = load i8, ptr %ctag.ptr519, align 1, !dbg !347
  %ctag521 = zext i8 %ctag.i8520 to i64, !dbg !347
  %match.cmp522 = icmp eq i64 %tag456, %ctag521, !dbg !347
  br i1 %match.cmp522, label %match.arm517, label %match.next523, !dbg !347

match.arm517:                                     ; preds = %match.next513
  %subj.ptr2524 = inttoptr i64 %call444 to ptr, !dbg !347
  %pay.ptr525 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2524, i32 0, i32 1, !dbg !347
  %payload526 = load i64, ptr %pay.ptr525, align 8, !dbg !347
  br label %match.end457, !dbg !347

match.next523:                                    ; preds = %match.next513
  %ctor.ptr528 = call ptr @HirDecl.Trait(), !dbg !347
  %ctag.ptr529 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr528, i32 0, i32 0, !dbg !347
  %ctag.i8530 = load i8, ptr %ctag.ptr529, align 1, !dbg !347
  %ctag531 = zext i8 %ctag.i8530 to i64, !dbg !347
  %match.cmp532 = icmp eq i64 %tag456, %ctag531, !dbg !347
  br i1 %match.cmp532, label %match.arm527, label %match.end457, !dbg !347

match.arm527:                                     ; preds = %match.next523
  %subj.ptr2533 = inttoptr i64 %call444 to ptr, !dbg !347
  %pay.ptr534 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2533, i32 0, i32 1, !dbg !347
  %payload535 = load i64, ptr %pay.ptr534, align 8, !dbg !347
  br label %match.end457, !dbg !347

then563:                                          ; preds = %merge316
  %struct566 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !349
  %field567 = getelementptr inbounds nuw { i64, i64 }, ptr %struct566, i32 0, i32 0, !dbg !349
  store i64 %input_path176, ptr %field567, align 8, !dbg !349
  %decls568 = load i64, ptr %decls, align 8, !dbg !349
  %field569 = getelementptr inbounds nuw { i64, i64 }, ptr %struct566, i32 0, i32 1, !dbg !349
  store i64 %decls568, ptr %field569, align 8, !dbg !349
  %struct.i64570 = ptrtoint ptr %struct566 to i64, !dbg !349
  %file571 = alloca i64, align 8, !dbg !349
  store i64 %struct.i64570, ptr %file571, align 8, !dbg !349
    #dbg_declare(ptr %file571, !195, !DIExpression(), !350)
  %lowerer572 = alloca i64, align 8, !dbg !351
  %call573 = call i64 @Lowerer.new(), !dbg !351
  store i64 %call573, ptr %lowerer572, align 8, !dbg !351
    #dbg_declare(ptr %lowerer572, !196, !DIExpression(), !352)
  %lowerer574 = load i64, ptr %lowerer572, align 8, !dbg !351
  %call575 = call i64 @Lowerer.lower_file(i64 %lowerer574, i64 %struct.i64570), !dbg !351
  %lowerer576 = load i64, ptr %lowerer572, align 8, !dbg !351
  %call577 = call i64 @print_hir_decl_names(i64 %lowerer576), !dbg !351
  br label %merge565, !dbg !351

else564:                                          ; preds = %merge316
  br label %merge565, !dbg !351

merge565:                                         ; preds = %else564, %then563
  %ifval578 = phi i64 [ %call577, %then563 ], [ 0, %else564 ], !dbg !351
  %s.ptr579 = inttoptr i64 %r.nat43 to ptr, !dbg !351
  %field580 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr579, i32 0, i32 12, !dbg !351
  %dump_mir581 = load i64, ptr %field580, align 8, !dbg !351
  %cond582 = trunc i64 %dump_mir581 to i1, !dbg !351
  br i1 %cond582, label %then583, label %else584, !dbg !351

then583:                                          ; preds = %merge565
  %struct586 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !353
  %field587 = getelementptr inbounds nuw { i64, i64 }, ptr %struct586, i32 0, i32 0, !dbg !353
  store i64 %input_path176, ptr %field587, align 8, !dbg !353
  %decls588 = load i64, ptr %decls, align 8, !dbg !353
  %field589 = getelementptr inbounds nuw { i64, i64 }, ptr %struct586, i32 0, i32 1, !dbg !353
  store i64 %decls588, ptr %field589, align 8, !dbg !353
  %struct.i64590 = ptrtoint ptr %struct586 to i64, !dbg !353
  %file591 = alloca i64, align 8, !dbg !353
  store i64 %struct.i64590, ptr %file591, align 8, !dbg !353
    #dbg_declare(ptr %file591, !197, !DIExpression(), !354)
  %lowerer592 = alloca i64, align 8, !dbg !355
  %call593 = call i64 @Lowerer.new(), !dbg !355
  store i64 %call593, ptr %lowerer592, align 8, !dbg !355
    #dbg_declare(ptr %lowerer592, !198, !DIExpression(), !356)
  %lowerer594 = load i64, ptr %lowerer592, align 8, !dbg !355
  %call595 = call i64 @Lowerer.lower_file(i64 %lowerer594, i64 %struct.i64590), !dbg !355
  %lowerer596 = load i64, ptr %lowerer592, align 8, !dbg !357
  %call597 = call i64 @Lowerer.get_decl_count(i64 %lowerer596), !dbg !357
  %n_decls598 = alloca i64, align 8, !dbg !357
  store i64 %call597, ptr %n_decls598, align 8, !dbg !357
    #dbg_declare(ptr %n_decls598, !199, !DIExpression(), !358)
  %di599 = alloca i64, align 8, !dbg !359
  store i64 0, ptr %di599, align 8, !dbg !359
    #dbg_declare(ptr %di599, !200, !DIExpression(), !360)
  br label %while.cond600, !dbg !361

else584:                                          ; preds = %merge565
  br label %merge585, !dbg !362

merge585:                                         ; preds = %else584, %while.end602
  %ifval690 = phi i64 [ 0, %while.end602 ], [ 0, %else584 ], !dbg !362
  %s.ptr691 = inttoptr i64 %r.nat43 to ptr, !dbg !362
  %field692 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr691, i32 0, i32 10, !dbg !362
  %check_only693 = load i64, ptr %field692, align 8, !dbg !362
  %cond694 = trunc i64 %check_only693 to i1, !dbg !362
  br i1 %cond694, label %then695, label %else696, !dbg !362

while.cond600:                                    ; preds = %match.end622, %then583
  %di603 = load i64, ptr %di599, align 8, !dbg !361
  %lt604 = icmp slt i64 %di603, %call597, !dbg !361
  %lt.i64605 = zext i1 %lt604 to i64, !dbg !361
  %cond606 = trunc i64 %lt.i64605 to i1, !dbg !361
  br i1 %cond606, label %while.body601, label %while.end602, !dbg !361

while.body601:                                    ; preds = %while.cond600
  %lowerer607 = load i64, ptr %lowerer592, align 8, !dbg !363
  %di608 = load i64, ptr %di599, align 8, !dbg !363
  %call609 = call i64 @Lowerer.get_decl(i64 %lowerer607, i64 %di608), !dbg !363
  %d610 = alloca i64, align 8, !dbg !363
  store i64 %call609, ptr %d610, align 8, !dbg !363
    #dbg_declare(ptr %d610, !201, !DIExpression(), !364)
  %match.res611 = alloca i64, align 8, !dbg !363
  store i64 0, ptr %match.res611, align 8, !dbg !363
  %is.null612 = icmp eq i64 %call609, 0, !dbg !363
  br i1 %is.null612, label %tag.null614, label %tag.gep613, !dbg !363

while.end602:                                     ; preds = %while.cond600
  br label %merge585, !dbg !362

tag.gep613:                                       ; preds = %while.body601
  %subj.ptr616 = inttoptr i64 %call609 to ptr, !dbg !363
  %tag.ptr617 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr616, i32 0, i32 0, !dbg !363
  %tag.i8618 = load i8, ptr %tag.ptr617, align 1, !dbg !363
  %tag.ext619 = zext i8 %tag.i8618 to i64, !dbg !363
  br label %tag.done615, !dbg !363

tag.null614:                                      ; preds = %while.body601
  %tag.mask620 = and i64 %call609, 255, !dbg !363
  br label %tag.done615, !dbg !363

tag.done615:                                      ; preds = %tag.null614, %tag.gep613
  %tag621 = phi i64 [ %tag.ext619, %tag.gep613 ], [ %tag.mask620, %tag.null614 ], !dbg !363
  %ctor.ptr624 = call ptr @HirDecl.Fn(), !dbg !363
  %ctag.ptr625 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr624, i32 0, i32 0, !dbg !363
  %ctag.i8626 = load i8, ptr %ctag.ptr625, align 1, !dbg !363
  %ctag627 = zext i8 %ctag.i8626 to i64, !dbg !363
  %match.cmp628 = icmp eq i64 %tag621, %ctag627, !dbg !363
  br i1 %match.cmp628, label %match.arm623, label %match.next629, !dbg !363

match.end622:                                     ; preds = %match.arm678, %match.next674, %match.arm668, %match.arm658, %match.arm648, %match.arm623
  %match.val687 = load i64, ptr %match.res611, align 8, !dbg !363
  %di688 = load i64, ptr %di599, align 8, !dbg !362
  %add689 = add i64 %di688, 1, !dbg !362
  store i64 %add689, ptr %di599, align 8, !dbg !362
  br label %while.cond600, !dbg !362

match.arm623:                                     ; preds = %tag.done615
  %subj.ptr2630 = inttoptr i64 %call609 to ptr, !dbg !363
  %pay.ptr631 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2630, i32 0, i32 1, !dbg !363
  %payload632 = load i64, ptr %pay.ptr631, align 8, !dbg !363
  %call633 = call i64 @mir_build(i64 %payload632), !dbg !363
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64) to ptr)), !dbg !363
  %call634 = call i64 @mir_result_fn_name(), !dbg !363
  %a.ptr635 = inttoptr i64 %call634 to ptr, !dbg !363
  call void @eprint(ptr %a.ptr635), !dbg !363
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64) to ptr)), !dbg !363
  %call636 = call i64 @mir_result_blocks(), !dbg !363
  %call637 = call ptr @__vela_i64_to_string(i64 %call636), !dbg !363
  %r.nat638 = ptrtoint ptr %call637 to i64, !dbg !363
  %a.ptr639 = inttoptr i64 %r.nat638 to ptr, !dbg !363
  call void @eprint(ptr %a.ptr639), !dbg !363
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64) to ptr)), !dbg !363
  %call640 = call i64 @mir_result_locals(), !dbg !363
  %call641 = call ptr @__vela_i64_to_string(i64 %call640), !dbg !363
  %r.nat642 = ptrtoint ptr %call641 to i64, !dbg !363
  %a.ptr643 = inttoptr i64 %r.nat642 to ptr, !dbg !363
  call void @eprint(ptr %a.ptr643), !dbg !363
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64) to ptr)), !dbg !363
  %call644 = call i64 @mir_result_stmts(), !dbg !363
  %call645 = call ptr @__vela_i64_to_string(i64 %call644), !dbg !363
  %r.nat646 = ptrtoint ptr %call645 to i64, !dbg !363
  %a.ptr647 = inttoptr i64 %r.nat646 to ptr, !dbg !363
  call void @eprintln(ptr %a.ptr647), !dbg !363
  store i64 0, ptr %match.res611, align 8, !dbg !363
  br label %match.end622, !dbg !363

match.next629:                                    ; preds = %tag.done615
  %ctor.ptr649 = call ptr @HirDecl.Struct(), !dbg !363
  %ctag.ptr650 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr649, i32 0, i32 0, !dbg !363
  %ctag.i8651 = load i8, ptr %ctag.ptr650, align 1, !dbg !363
  %ctag652 = zext i8 %ctag.i8651 to i64, !dbg !363
  %match.cmp653 = icmp eq i64 %tag621, %ctag652, !dbg !363
  br i1 %match.cmp653, label %match.arm648, label %match.next654, !dbg !363

match.arm648:                                     ; preds = %match.next629
  %subj.ptr2655 = inttoptr i64 %call609 to ptr, !dbg !363
  %pay.ptr656 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2655, i32 0, i32 1, !dbg !363
  %payload657 = load i64, ptr %pay.ptr656, align 8, !dbg !363
  br label %match.end622, !dbg !363

match.next654:                                    ; preds = %match.next629
  %ctor.ptr659 = call ptr @HirDecl.Enum(), !dbg !363
  %ctag.ptr660 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr659, i32 0, i32 0, !dbg !363
  %ctag.i8661 = load i8, ptr %ctag.ptr660, align 1, !dbg !363
  %ctag662 = zext i8 %ctag.i8661 to i64, !dbg !363
  %match.cmp663 = icmp eq i64 %tag621, %ctag662, !dbg !363
  br i1 %match.cmp663, label %match.arm658, label %match.next664, !dbg !363

match.arm658:                                     ; preds = %match.next654
  %subj.ptr2665 = inttoptr i64 %call609 to ptr, !dbg !363
  %pay.ptr666 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2665, i32 0, i32 1, !dbg !363
  %payload667 = load i64, ptr %pay.ptr666, align 8, !dbg !363
  br label %match.end622, !dbg !363

match.next664:                                    ; preds = %match.next654
  %ctor.ptr669 = call ptr @HirDecl.Impl(), !dbg !363
  %ctag.ptr670 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr669, i32 0, i32 0, !dbg !363
  %ctag.i8671 = load i8, ptr %ctag.ptr670, align 1, !dbg !363
  %ctag672 = zext i8 %ctag.i8671 to i64, !dbg !363
  %match.cmp673 = icmp eq i64 %tag621, %ctag672, !dbg !363
  br i1 %match.cmp673, label %match.arm668, label %match.next674, !dbg !363

match.arm668:                                     ; preds = %match.next664
  %subj.ptr2675 = inttoptr i64 %call609 to ptr, !dbg !363
  %pay.ptr676 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2675, i32 0, i32 1, !dbg !363
  %payload677 = load i64, ptr %pay.ptr676, align 8, !dbg !363
  br label %match.end622, !dbg !363

match.next674:                                    ; preds = %match.next664
  %ctor.ptr679 = call ptr @HirDecl.Trait(), !dbg !363
  %ctag.ptr680 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr679, i32 0, i32 0, !dbg !363
  %ctag.i8681 = load i8, ptr %ctag.ptr680, align 1, !dbg !363
  %ctag682 = zext i8 %ctag.i8681 to i64, !dbg !363
  %match.cmp683 = icmp eq i64 %tag621, %ctag682, !dbg !363
  br i1 %match.cmp683, label %match.arm678, label %match.end622, !dbg !363

match.arm678:                                     ; preds = %match.next674
  %subj.ptr2684 = inttoptr i64 %call609 to ptr, !dbg !363
  %pay.ptr685 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2684, i32 0, i32 1, !dbg !363
  %payload686 = load i64, ptr %pay.ptr685, align 8, !dbg !363
  br label %match.end622, !dbg !363

then695:                                          ; preds = %merge585
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64) to ptr)), !dbg !362
  %parse_total698 = load i64, ptr %parse_total, align 8, !dbg !362
  %call699 = call ptr @__vela_i64_to_string(i64 %parse_total698), !dbg !362
  %r.nat700 = ptrtoint ptr %call699 to i64, !dbg !362
  %a.ptr701 = inttoptr i64 %r.nat700 to ptr, !dbg !362
  call void @eprint(ptr %a.ptr701), !dbg !362
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64) to ptr)), !dbg !362
  %struct702 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !365
  %field703 = getelementptr inbounds nuw { i64, i64 }, ptr %struct702, i32 0, i32 0, !dbg !365
  store i64 %input_path176, ptr %field703, align 8, !dbg !365
  %decls704 = load i64, ptr %decls, align 8, !dbg !365
  %field705 = getelementptr inbounds nuw { i64, i64 }, ptr %struct702, i32 0, i32 1, !dbg !365
  store i64 %decls704, ptr %field705, align 8, !dbg !365
  %struct.i64706 = ptrtoint ptr %struct702 to i64, !dbg !365
  %file707 = alloca i64, align 8, !dbg !365
  store i64 %struct.i64706, ptr %file707, align 8, !dbg !365
    #dbg_declare(ptr %file707, !202, !DIExpression(), !366)
  %chk = alloca i64, align 8, !dbg !367
  %call708 = call i64 @Checker.new(), !dbg !367
  store i64 %call708, ptr %chk, align 8, !dbg !367
    #dbg_declare(ptr %chk, !203, !DIExpression(), !368)
  %chk709 = load i64, ptr %chk, align 8, !dbg !367
  %call710 = call i64 @Checker.check(i64 %chk709, i64 %struct.i64706), !dbg !367
  %chk711 = load i64, ptr %chk, align 8, !dbg !369
  %call712 = call i64 @Checker.get_warnings(i64 %chk711), !dbg !369
  %warnings = alloca i64, align 8, !dbg !369
  store i64 %call712, ptr %warnings, align 8, !dbg !369
    #dbg_declare(ptr %warnings, !204, !DIExpression(), !370)
  %call713 = call i64 @List.len(i64 %call712), !dbg !371
  %warn_count = alloca i64, align 8, !dbg !371
  store i64 %call713, ptr %warn_count, align 8, !dbg !371
    #dbg_declare(ptr %warn_count, !205, !DIExpression(), !372)
  %gt714 = icmp sgt i64 %call713, 0, !dbg !371
  %gt.i64715 = zext i1 %gt714 to i64, !dbg !371
  %cond716 = trunc i64 %gt.i64715 to i1, !dbg !371
  br i1 %cond716, label %then717, label %else718, !dbg !371

else696:                                          ; preds = %merge585
  br label %merge697, !dbg !373

merge697:                                         ; preds = %else696
  %total_phases = alloca i64, align 8, !dbg !374
  store i64 2, ptr %total_phases, align 8, !dbg !374
    #dbg_declare(ptr %total_phases, !212, !DIExpression(), !375)
  %run_hir = alloca i64, align 8, !dbg !376
  store i64 0, ptr %run_hir, align 8, !dbg !376
    #dbg_declare(ptr %run_hir, !213, !DIExpression(), !377)
  %s.ptr756 = inttoptr i64 %r.nat43 to ptr, !dbg !376
  %field757 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr756, i32 0, i32 14, !dbg !376
  %enable_hir758 = load i64, ptr %field757, align 8, !dbg !376
  %cond759 = trunc i64 %enable_hir758 to i1, !dbg !376
  br i1 %cond759, label %then760, label %else761, !dbg !376

then717:                                          ; preds = %then695
  %wi = alloca i64, align 8, !dbg !378
  store i64 0, ptr %wi, align 8, !dbg !378
    #dbg_declare(ptr %wi, !206, !DIExpression(), !379)
  br label %while.cond720, !dbg !380

else718:                                          ; preds = %then695
  br label %merge719, !dbg !381

merge719:                                         ; preds = %else718, %while.end722
  %ifval732 = phi i64 [ 0, %while.end722 ], [ 0, %else718 ], !dbg !381
  %chk733 = load i64, ptr %chk, align 8, !dbg !382
  %call734 = call i64 @Checker.get_errors(i64 %chk733), !dbg !382
  %errors = alloca i64, align 8, !dbg !382
  store i64 %call734, ptr %errors, align 8, !dbg !382
    #dbg_declare(ptr %errors, !208, !DIExpression(), !383)
  %call735 = call i64 @List.len(i64 %call734), !dbg !384
  %err_count = alloca i64, align 8, !dbg !384
  store i64 %call735, ptr %err_count, align 8, !dbg !384
    #dbg_declare(ptr %err_count, !209, !DIExpression(), !385)
  %gt736 = icmp sgt i64 %call735, 0, !dbg !384
  %gt.i64737 = zext i1 %gt736 to i64, !dbg !384
  %cond738 = trunc i64 %gt.i64737 to i1, !dbg !384
  br i1 %cond738, label %then739, label %else740, !dbg !384

while.cond720:                                    ; preds = %while.body721, %then717
  %wi723 = load i64, ptr %wi, align 8, !dbg !380
  %lt724 = icmp slt i64 %wi723, %call713, !dbg !380
  %lt.i64725 = zext i1 %lt724 to i64, !dbg !380
  %cond726 = trunc i64 %lt.i64725 to i1, !dbg !380
  br i1 %cond726, label %while.body721, label %while.end722, !dbg !380

while.body721:                                    ; preds = %while.cond720
  %wi727 = load i64, ptr %wi, align 8, !dbg !386
  %idx728 = call i64 @List.__index(i64 %call712, i64 %wi727), !dbg !386
  %wmsg = alloca i64, align 8, !dbg !386
  store i64 %idx728, ptr %wmsg, align 8, !dbg !386
    #dbg_declare(ptr %wmsg, !207, !DIExpression(), !387)
  %a.ptr729 = inttoptr i64 %idx728 to ptr, !dbg !386
  call void @eprintln(ptr %a.ptr729), !dbg !386
  %wi730 = load i64, ptr %wi, align 8, !dbg !381
  %add731 = add i64 %wi730, 1, !dbg !381
  store i64 %add731, ptr %wi, align 8, !dbg !381
  br label %while.cond720, !dbg !381

while.end722:                                     ; preds = %while.cond720
  br label %merge719, !dbg !381

then739:                                          ; preds = %merge719
  %ei742 = alloca i64, align 8, !dbg !388
  store i64 0, ptr %ei742, align 8, !dbg !388
    #dbg_declare(ptr %ei742, !210, !DIExpression(), !389)
  br label %while.cond743, !dbg !390

else740:                                          ; preds = %merge719
  br label %merge741, !dbg !391

merge741:                                         ; preds = %else740, %while.end745
  %ifval755 = phi i64 [ 0, %while.end745 ], [ 0, %else740 ], !dbg !391
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64) to ptr)), !dbg !391
  ret void, !dbg !373

while.cond743:                                    ; preds = %while.body744, %then739
  %ei746 = load i64, ptr %ei742, align 8, !dbg !390
  %lt747 = icmp slt i64 %ei746, %call735, !dbg !390
  %lt.i64748 = zext i1 %lt747 to i64, !dbg !390
  %cond749 = trunc i64 %lt.i64748 to i1, !dbg !390
  br i1 %cond749, label %while.body744, label %while.end745, !dbg !390

while.body744:                                    ; preds = %while.cond743
  %ei750 = load i64, ptr %ei742, align 8, !dbg !392
  %idx751 = call i64 @List.__index(i64 %call734, i64 %ei750), !dbg !392
  %msg = alloca i64, align 8, !dbg !392
  store i64 %idx751, ptr %msg, align 8, !dbg !392
    #dbg_declare(ptr %msg, !211, !DIExpression(), !393)
  %a.ptr752 = inttoptr i64 %idx751 to ptr, !dbg !392
  call void @eprintln(ptr %a.ptr752), !dbg !392
  %ei753 = load i64, ptr %ei742, align 8, !dbg !391
  %add754 = add i64 %ei753, 1, !dbg !391
  store i64 %add754, ptr %ei742, align 8, !dbg !391
  br label %while.cond743, !dbg !391

while.end745:                                     ; preds = %while.cond743
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64) to ptr)), !dbg !391
  call void @__libc_exit(i32 1), !dbg !391
  br label %merge741, !dbg !391

then760:                                          ; preds = %merge697
  store i64 1, ptr %run_hir, align 8, !dbg !394
  store i64 3, ptr %total_phases, align 8, !dbg !395
  br label %merge762, !dbg !395

else761:                                          ; preds = %merge697
  br label %merge762, !dbg !395

merge762:                                         ; preds = %else761, %then760
  %ifval763 = phi i64 [ 3, %then760 ], [ 0, %else761 ], !dbg !395
  %s.ptr764 = inttoptr i64 %r.nat43 to ptr, !dbg !395
  %field765 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr764, i32 0, i32 15, !dbg !395
  %enable_mir766 = load i64, ptr %field765, align 8, !dbg !395
  %cond767 = trunc i64 %enable_mir766 to i1, !dbg !395
  br i1 %cond767, label %then768, label %else769, !dbg !395

then768:                                          ; preds = %merge762
  store i64 1, ptr %run_hir, align 8, !dbg !396
  store i64 4, ptr %total_phases, align 8, !dbg !397
  br label %merge770, !dbg !397

else769:                                          ; preds = %merge762
  br label %merge770, !dbg !397

merge770:                                         ; preds = %else769, %then768
  %ifval771 = phi i64 [ 4, %then768 ], [ 0, %else769 ], !dbg !397
  %run_hir772 = load i64, ptr %run_hir, align 8, !dbg !397
  %eq773 = icmp eq i64 %run_hir772, 1, !dbg !397
  %eq.i64774 = zext i1 %eq773 to i64, !dbg !397
  %cond775 = trunc i64 %eq.i64774 to i1, !dbg !397
  br i1 %cond775, label %then776, label %else777, !dbg !397

then776:                                          ; preds = %merge770
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64) to ptr)), !dbg !397
  %total_phases779 = load i64, ptr %total_phases, align 8, !dbg !397
  %call780 = call ptr @__vela_i64_to_string(i64 %total_phases779), !dbg !397
  %r.nat781 = ptrtoint ptr %call780 to i64, !dbg !397
  %a.ptr782 = inttoptr i64 %r.nat781 to ptr, !dbg !397
  call void @eprint(ptr %a.ptr782), !dbg !397
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64) to ptr)), !dbg !397
  %struct783 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !398
  %field784 = getelementptr inbounds nuw { i64, i64 }, ptr %struct783, i32 0, i32 0, !dbg !398
  store i64 %input_path176, ptr %field784, align 8, !dbg !398
  %decls785 = load i64, ptr %decls, align 8, !dbg !398
  %field786 = getelementptr inbounds nuw { i64, i64 }, ptr %struct783, i32 0, i32 1, !dbg !398
  store i64 %decls785, ptr %field786, align 8, !dbg !398
  %struct.i64787 = ptrtoint ptr %struct783 to i64, !dbg !398
  %hir_file = alloca i64, align 8, !dbg !398
  store i64 %struct.i64787, ptr %hir_file, align 8, !dbg !398
    #dbg_declare(ptr %hir_file, !214, !DIExpression(), !399)
  %lowerer788 = alloca i64, align 8, !dbg !400
  %call789 = call i64 @Lowerer.new(), !dbg !400
  store i64 %call789, ptr %lowerer788, align 8, !dbg !400
    #dbg_declare(ptr %lowerer788, !215, !DIExpression(), !401)
  %lowerer790 = load i64, ptr %lowerer788, align 8, !dbg !400
  %call791 = call i64 @Lowerer.lower_file(i64 %lowerer790, i64 %struct.i64787), !dbg !400
  %lowerer792 = load i64, ptr %lowerer788, align 8, !dbg !402
  %call793 = call i64 @Lowerer.get_errors(i64 %lowerer792), !dbg !402
  %low_errors794 = alloca i64, align 8, !dbg !402
  store i64 %call793, ptr %low_errors794, align 8, !dbg !402
    #dbg_declare(ptr %low_errors794, !216, !DIExpression(), !403)
  %call795 = call i64 @List.len(i64 %call793), !dbg !404
  %low_err_count796 = alloca i64, align 8, !dbg !404
  store i64 %call795, ptr %low_err_count796, align 8, !dbg !404
    #dbg_declare(ptr %low_err_count796, !217, !DIExpression(), !405)
  %gt797 = icmp sgt i64 %call795, 0, !dbg !404
  %gt.i64798 = zext i1 %gt797 to i64, !dbg !404
  %cond799 = trunc i64 %gt.i64798 to i1, !dbg !404
  br i1 %cond799, label %then800, label %else801, !dbg !404

else777:                                          ; preds = %merge770
  br label %merge778, !dbg !406

merge778:                                         ; preds = %else777, %merge823
  %ifval998 = phi i64 [ %ifval997, %merge823 ], [ 0, %else777 ], !dbg !406
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64) to ptr)), !dbg !406
  %total_phases999 = load i64, ptr %total_phases, align 8, !dbg !406
  %call1000 = call ptr @__vela_i64_to_string(i64 %total_phases999), !dbg !406
  %r.nat1001 = ptrtoint ptr %call1000 to i64, !dbg !406
  %a.ptr1002 = inttoptr i64 %r.nat1001 to ptr, !dbg !406
  call void @eprint(ptr %a.ptr1002), !dbg !406
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64) to ptr)), !dbg !406
  %total_phases1003 = load i64, ptr %total_phases, align 8, !dbg !406
  %call1004 = call ptr @__vela_i64_to_string(i64 %total_phases1003), !dbg !406
  %r.nat1005 = ptrtoint ptr %call1004 to i64, !dbg !406
  %a.ptr1006 = inttoptr i64 %r.nat1005 to ptr, !dbg !406
  call void @eprint(ptr %a.ptr1006), !dbg !406
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64) to ptr)), !dbg !406
  %struct1007 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !407
  %field1008 = getelementptr inbounds nuw { i64, i64 }, ptr %struct1007, i32 0, i32 0, !dbg !407
  store i64 %input_path176, ptr %field1008, align 8, !dbg !407
  %decls1009 = load i64, ptr %decls, align 8, !dbg !407
  %field1010 = getelementptr inbounds nuw { i64, i64 }, ptr %struct1007, i32 0, i32 1, !dbg !407
  store i64 %decls1009, ptr %field1010, align 8, !dbg !407
  %struct.i641011 = ptrtoint ptr %struct1007 to i64, !dbg !407
  %file1012 = alloca i64, align 8, !dbg !407
  store i64 %struct.i641011, ptr %file1012, align 8, !dbg !407
    #dbg_declare(ptr %file1012, !237, !DIExpression(), !408)
  %ctx = alloca i64, align 8, !dbg !409
  %triple1013 = load ptr, ptr %triple, align 8, !dbg !409
  %v.i641014 = ptrtoint ptr %triple1013 to i64, !dbg !409
  %call1015 = call i64 @CodegenCtx.new(i64 %input_path176, i64 %v.i641014), !dbg !409
  store i64 %call1015, ptr %ctx, align 8, !dbg !409
    #dbg_declare(ptr %ctx, !238, !DIExpression(), !410)
  %s.ptr1016 = inttoptr i64 %r.nat43 to ptr, !dbg !409
  %field1017 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1016, i32 0, i32 8, !dbg !409
  %test_mode1018 = load i64, ptr %field1017, align 8, !dbg !409
  %cond1019 = trunc i64 %test_mode1018 to i1, !dbg !409
  br i1 %cond1019, label %then1020, label %else1021, !dbg !409

then800:                                          ; preds = %then776
  %ei803 = alloca i64, align 8, !dbg !411
  store i64 0, ptr %ei803, align 8, !dbg !411
    #dbg_declare(ptr %ei803, !218, !DIExpression(), !412)
  br label %while.cond804, !dbg !413

else801:                                          ; preds = %then776
  br label %merge802, !dbg !414

merge802:                                         ; preds = %else801, %while.end806
  %ifval816 = phi i64 [ 0, %while.end806 ], [ 0, %else801 ], !dbg !414
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64) to ptr)), !dbg !414
  %s.ptr817 = inttoptr i64 %r.nat43 to ptr, !dbg !414
  %field818 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr817, i32 0, i32 15, !dbg !414
  %enable_mir819 = load i64, ptr %field818, align 8, !dbg !414
  %cond820 = trunc i64 %enable_mir819 to i1, !dbg !414
  br i1 %cond820, label %then821, label %else822, !dbg !414

while.cond804:                                    ; preds = %while.body805, %then800
  %ei807 = load i64, ptr %ei803, align 8, !dbg !413
  %lt808 = icmp slt i64 %ei807, %call795, !dbg !413
  %lt.i64809 = zext i1 %lt808 to i64, !dbg !413
  %cond810 = trunc i64 %lt.i64809 to i1, !dbg !413
  br i1 %cond810, label %while.body805, label %while.end806, !dbg !413

while.body805:                                    ; preds = %while.cond804
  %ei811 = load i64, ptr %ei803, align 8, !dbg !413
  %idx812 = call i64 @List.__index(i64 %call793, i64 %ei811), !dbg !413
  %a.ptr813 = inttoptr i64 %idx812 to ptr, !dbg !413
  call void @eprintln(ptr %a.ptr813), !dbg !413
  %ei814 = load i64, ptr %ei803, align 8, !dbg !414
  %add815 = add i64 %ei814, 1, !dbg !414
  store i64 %add815, ptr %ei803, align 8, !dbg !414
  br label %while.cond804, !dbg !414

while.end806:                                     ; preds = %while.cond804
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64) to ptr)), !dbg !414
  call void @__libc_exit(i32 1), !dbg !414
  br label %merge802, !dbg !414

then821:                                          ; preds = %merge802
  %s.ptr824 = inttoptr i64 %r.nat43 to ptr, !dbg !414
  %field825 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr824, i32 0, i32 12, !dbg !414
  %dump_mir826 = load i64, ptr %field825, align 8, !dbg !414
  %cond827 = trunc i64 %dump_mir826 to i1, !dbg !414
  br i1 %cond827, label %then828, label %else829, !dbg !414

else822:                                          ; preds = %merge802
  br label %merge823, !dbg !406

merge823:                                         ; preds = %else822, %while.end843
  %ifval997 = phi i64 [ 0, %while.end843 ], [ 0, %else822 ], !dbg !406
  br label %merge778, !dbg !406

then828:                                          ; preds = %then821
  %call831 = call i64 @mir_set_verbose(i64 1), !dbg !414
  br label %merge830, !dbg !414

else829:                                          ; preds = %then821
  br label %merge830, !dbg !414

merge830:                                         ; preds = %else829, %then828
  %ifval832 = phi i64 [ %call831, %then828 ], [ 0, %else829 ], !dbg !414
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64) to ptr)), !dbg !414
  %total_phases833 = load i64, ptr %total_phases, align 8, !dbg !414
  %call834 = call ptr @__vela_i64_to_string(i64 %total_phases833), !dbg !414
  %r.nat835 = ptrtoint ptr %call834 to i64, !dbg !414
  %a.ptr836 = inttoptr i64 %r.nat835 to ptr, !dbg !414
  call void @eprint(ptr %a.ptr836), !dbg !414
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64) to ptr)), !dbg !414
  %mir_fn_count = alloca i64, align 8, !dbg !415
  store i64 0, ptr %mir_fn_count, align 8, !dbg !415
    #dbg_declare(ptr %mir_fn_count, !219, !DIExpression(), !416)
  %mir_total_blocks = alloca i64, align 8, !dbg !417
  store i64 0, ptr %mir_total_blocks, align 8, !dbg !417
    #dbg_declare(ptr %mir_total_blocks, !220, !DIExpression(), !418)
  %mir_total_reachable = alloca i64, align 8, !dbg !419
  store i64 0, ptr %mir_total_reachable, align 8, !dbg !419
    #dbg_declare(ptr %mir_total_reachable, !221, !DIExpression(), !420)
  %mir_total_loops = alloca i64, align 8, !dbg !421
  store i64 0, ptr %mir_total_loops, align 8, !dbg !421
    #dbg_declare(ptr %mir_total_loops, !222, !DIExpression(), !422)
  %mir_borrow_conflicts = alloca i64, align 8, !dbg !423
  store i64 0, ptr %mir_borrow_conflicts, align 8, !dbg !423
    #dbg_declare(ptr %mir_borrow_conflicts, !223, !DIExpression(), !424)
  %mir_borrow_packed = alloca i64, align 8, !dbg !425
  store i64 0, ptr %mir_borrow_packed, align 8, !dbg !425
    #dbg_declare(ptr %mir_borrow_packed, !224, !DIExpression(), !426)
  %mir_escape_packed = alloca i64, align 8, !dbg !427
  store i64 0, ptr %mir_escape_packed, align 8, !dbg !427
    #dbg_declare(ptr %mir_escape_packed, !225, !DIExpression(), !428)
  %mir_scope_violations = alloca i64, align 8, !dbg !429
  store i64 0, ptr %mir_scope_violations, align 8, !dbg !429
    #dbg_declare(ptr %mir_scope_violations, !226, !DIExpression(), !430)
  %mir_num_arenas = alloca i64, align 8, !dbg !431
  store i64 0, ptr %mir_num_arenas, align 8, !dbg !431
    #dbg_declare(ptr %mir_num_arenas, !227, !DIExpression(), !432)
  %lowerer837 = load i64, ptr %lowerer788, align 8, !dbg !433
  %call838 = call i64 @Lowerer.get_decl_count(i64 %lowerer837), !dbg !433
  %n_decls839 = alloca i64, align 8, !dbg !433
  store i64 %call838, ptr %n_decls839, align 8, !dbg !433
    #dbg_declare(ptr %n_decls839, !228, !DIExpression(), !434)
  %di840 = alloca i64, align 8, !dbg !435
  store i64 0, ptr %di840, align 8, !dbg !435
    #dbg_declare(ptr %di840, !229, !DIExpression(), !436)
  br label %while.cond841, !dbg !437

while.cond841:                                    ; preds = %match.end863, %merge830
  %di844 = load i64, ptr %di840, align 8, !dbg !437
  %lt845 = icmp slt i64 %di844, %call838, !dbg !437
  %lt.i64846 = zext i1 %lt845 to i64, !dbg !437
  %cond847 = trunc i64 %lt.i64846 to i1, !dbg !437
  br i1 %cond847, label %while.body842, label %while.end843, !dbg !437

while.body842:                                    ; preds = %while.cond841
  %lowerer848 = load i64, ptr %lowerer788, align 8, !dbg !438
  %di849 = load i64, ptr %di840, align 8, !dbg !438
  %call850 = call i64 @Lowerer.get_decl(i64 %lowerer848, i64 %di849), !dbg !438
  %d851 = alloca i64, align 8, !dbg !438
  store i64 %call850, ptr %d851, align 8, !dbg !438
    #dbg_declare(ptr %d851, !230, !DIExpression(), !439)
  %match.res852 = alloca i64, align 8, !dbg !438
  store i64 0, ptr %match.res852, align 8, !dbg !438
  %is.null853 = icmp eq i64 %call850, 0, !dbg !438
  br i1 %is.null853, label %tag.null855, label %tag.gep854, !dbg !438

while.end843:                                     ; preds = %while.cond841
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64) to ptr)), !dbg !440
  %mir_fn_count944 = load i64, ptr %mir_fn_count, align 8, !dbg !440
  %call945 = call ptr @__vela_i64_to_string(i64 %mir_fn_count944), !dbg !440
  %r.nat946 = ptrtoint ptr %call945 to i64, !dbg !440
  %a.ptr947 = inttoptr i64 %r.nat946 to ptr, !dbg !440
  call void @eprint(ptr %a.ptr947), !dbg !440
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64) to ptr)), !dbg !440
  %mir_total_blocks948 = load i64, ptr %mir_total_blocks, align 8, !dbg !440
  %call949 = call ptr @__vela_i64_to_string(i64 %mir_total_blocks948), !dbg !440
  %r.nat950 = ptrtoint ptr %call949 to i64, !dbg !440
  %a.ptr951 = inttoptr i64 %r.nat950 to ptr, !dbg !440
  call void @eprint(ptr %a.ptr951), !dbg !440
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64) to ptr)), !dbg !440
  %mir_total_loops952 = load i64, ptr %mir_total_loops, align 8, !dbg !440
  %call953 = call ptr @__vela_i64_to_string(i64 %mir_total_loops952), !dbg !440
  %r.nat954 = ptrtoint ptr %call953 to i64, !dbg !440
  %a.ptr955 = inttoptr i64 %r.nat954 to ptr, !dbg !440
  call void @eprint(ptr %a.ptr955), !dbg !440
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64) to ptr)), !dbg !440
  %mir_total_blocks956 = load i64, ptr %mir_total_blocks, align 8, !dbg !440
  %mir_total_reachable957 = load i64, ptr %mir_total_reachable, align 8, !dbg !440
  %sub = sub i64 %mir_total_blocks956, %mir_total_reachable957, !dbg !440
  %call958 = call ptr @__vela_i64_to_string(i64 %sub), !dbg !440
  %r.nat959 = ptrtoint ptr %call958 to i64, !dbg !440
  %a.ptr960 = inttoptr i64 %r.nat959 to ptr, !dbg !440
  call void @eprint(ptr %a.ptr960), !dbg !440
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64) to ptr)), !dbg !440
  %mir_borrow_packed961 = load i64, ptr %mir_borrow_packed, align 8, !dbg !441
  %and = and i64 %mir_borrow_packed961, 4294967295, !dbg !441
  %borrow_total = alloca i64, align 8, !dbg !441
  store i64 %and, ptr %borrow_total, align 8, !dbg !441
    #dbg_declare(ptr %borrow_total, !231, !DIExpression(), !442)
  %mir_borrow_packed962 = load i64, ptr %mir_borrow_packed, align 8, !dbg !443
  %shr = ashr i64 %mir_borrow_packed962, 32, !dbg !443
  %borrow_mut = alloca i64, align 8, !dbg !443
  store i64 %shr, ptr %borrow_mut, align 8, !dbg !443
    #dbg_declare(ptr %borrow_mut, !232, !DIExpression(), !444)
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64) to ptr)), !dbg !443
  %call963 = call ptr @__vela_i64_to_string(i64 %and), !dbg !443
  %r.nat964 = ptrtoint ptr %call963 to i64, !dbg !443
  %a.ptr965 = inttoptr i64 %r.nat964 to ptr, !dbg !443
  call void @eprint(ptr %a.ptr965), !dbg !443
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64) to ptr)), !dbg !443
  %call966 = call ptr @__vela_i64_to_string(i64 %shr), !dbg !443
  %r.nat967 = ptrtoint ptr %call966 to i64, !dbg !443
  %a.ptr968 = inttoptr i64 %r.nat967 to ptr, !dbg !443
  call void @eprint(ptr %a.ptr968), !dbg !443
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64) to ptr)), !dbg !443
  %mir_borrow_conflicts969 = load i64, ptr %mir_borrow_conflicts, align 8, !dbg !445
  %and970 = and i64 %mir_borrow_conflicts969, 4294967295, !dbg !445
  %borrow_conflicts = alloca i64, align 8, !dbg !445
  store i64 %and970, ptr %borrow_conflicts, align 8, !dbg !445
    #dbg_declare(ptr %borrow_conflicts, !233, !DIExpression(), !446)
  %mir_borrow_conflicts971 = load i64, ptr %mir_borrow_conflicts, align 8, !dbg !447
  %shr972 = ashr i64 %mir_borrow_conflicts971, 32, !dbg !447
  %lifetime_violations = alloca i64, align 8, !dbg !447
  store i64 %shr972, ptr %lifetime_violations, align 8, !dbg !447
    #dbg_declare(ptr %lifetime_violations, !234, !DIExpression(), !448)
  %call973 = call ptr @__vela_i64_to_string(i64 %and970), !dbg !447
  %r.nat974 = ptrtoint ptr %call973 to i64, !dbg !447
  %a.ptr975 = inttoptr i64 %r.nat974 to ptr, !dbg !447
  call void @eprint(ptr %a.ptr975), !dbg !447
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64) to ptr)), !dbg !447
  %mir_escape_packed976 = load i64, ptr %mir_escape_packed, align 8, !dbg !449
  %shr977 = ashr i64 %mir_escape_packed976, 32, !dbg !449
  %escape_total = alloca i64, align 8, !dbg !449
  store i64 %shr977, ptr %escape_total, align 8, !dbg !449
    #dbg_declare(ptr %escape_total, !235, !DIExpression(), !450)
  %mir_escape_packed978 = load i64, ptr %mir_escape_packed, align 8, !dbg !406
  %and979 = and i64 %mir_escape_packed978, 4294967295, !dbg !406
  %escape_promotable = alloca i64, align 8, !dbg !406
  store i64 %and979, ptr %escape_promotable, align 8, !dbg !406
    #dbg_declare(ptr %escape_promotable, !236, !DIExpression(), !451)
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64) to ptr)), !dbg !406
  %call980 = call ptr @__vela_i64_to_string(i64 %shr977), !dbg !406
  %r.nat981 = ptrtoint ptr %call980 to i64, !dbg !406
  %a.ptr982 = inttoptr i64 %r.nat981 to ptr, !dbg !406
  call void @eprint(ptr %a.ptr982), !dbg !406
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64) to ptr)), !dbg !406
  %call983 = call ptr @__vela_i64_to_string(i64 %and979), !dbg !406
  %r.nat984 = ptrtoint ptr %call983 to i64, !dbg !406
  %a.ptr985 = inttoptr i64 %r.nat984 to ptr, !dbg !406
  call void @eprint(ptr %a.ptr985), !dbg !406
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64) to ptr)), !dbg !406
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64) to ptr)), !dbg !406
  %call986 = call ptr @__vela_i64_to_string(i64 %shr972), !dbg !406
  %r.nat987 = ptrtoint ptr %call986 to i64, !dbg !406
  %a.ptr988 = inttoptr i64 %r.nat987 to ptr, !dbg !406
  call void @eprint(ptr %a.ptr988), !dbg !406
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64) to ptr)), !dbg !406
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64) to ptr)), !dbg !406
  %mir_scope_violations989 = load i64, ptr %mir_scope_violations, align 8, !dbg !406
  %call990 = call ptr @__vela_i64_to_string(i64 %mir_scope_violations989), !dbg !406
  %r.nat991 = ptrtoint ptr %call990 to i64, !dbg !406
  %a.ptr992 = inttoptr i64 %r.nat991 to ptr, !dbg !406
  call void @eprint(ptr %a.ptr992), !dbg !406
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64) to ptr)), !dbg !406
  %mir_num_arenas993 = load i64, ptr %mir_num_arenas, align 8, !dbg !406
  %call994 = call ptr @__vela_i64_to_string(i64 %mir_num_arenas993), !dbg !406
  %r.nat995 = ptrtoint ptr %call994 to i64, !dbg !406
  %a.ptr996 = inttoptr i64 %r.nat995 to ptr, !dbg !406
  call void @eprint(ptr %a.ptr996), !dbg !406
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64) to ptr)), !dbg !406
  br label %merge823, !dbg !406

tag.gep854:                                       ; preds = %while.body842
  %subj.ptr857 = inttoptr i64 %call850 to ptr, !dbg !438
  %tag.ptr858 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr857, i32 0, i32 0, !dbg !438
  %tag.i8859 = load i8, ptr %tag.ptr858, align 1, !dbg !438
  %tag.ext860 = zext i8 %tag.i8859 to i64, !dbg !438
  br label %tag.done856, !dbg !438

tag.null855:                                      ; preds = %while.body842
  %tag.mask861 = and i64 %call850, 255, !dbg !438
  br label %tag.done856, !dbg !438

tag.done856:                                      ; preds = %tag.null855, %tag.gep854
  %tag862 = phi i64 [ %tag.ext860, %tag.gep854 ], [ %tag.mask861, %tag.null855 ], !dbg !438
  %ctor.ptr865 = call ptr @HirDecl.Fn(), !dbg !438
  %ctag.ptr866 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr865, i32 0, i32 0, !dbg !438
  %ctag.i8867 = load i8, ptr %ctag.ptr866, align 1, !dbg !438
  %ctag868 = zext i8 %ctag.i8867 to i64, !dbg !438
  %match.cmp869 = icmp eq i64 %tag862, %ctag868, !dbg !438
  br i1 %match.cmp869, label %match.arm864, label %match.next870, !dbg !438

match.end863:                                     ; preds = %match.arm932, %match.next928, %match.arm922, %match.arm912, %match.arm902, %match.arm864
  %match.val941 = load i64, ptr %match.res852, align 8, !dbg !452
  %di942 = load i64, ptr %di840, align 8, !dbg !440
  %add943 = add i64 %di942, 1, !dbg !440
  store i64 %add943, ptr %di840, align 8, !dbg !440
  br label %while.cond841, !dbg !440

match.arm864:                                     ; preds = %tag.done856
  %subj.ptr2871 = inttoptr i64 %call850 to ptr, !dbg !438
  %pay.ptr872 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2871, i32 0, i32 1, !dbg !438
  %payload873 = load i64, ptr %pay.ptr872, align 8, !dbg !438
  %call874 = call i64 @mir_build_and_cfg(i64 %payload873), !dbg !438
  %call875 = call i64 @mir_run_passes(), !dbg !438
  %mir_fn_count876 = load i64, ptr %mir_fn_count, align 8, !dbg !453
  %add877 = add i64 %mir_fn_count876, 1, !dbg !453
  store i64 %add877, ptr %mir_fn_count, align 8, !dbg !453
  %mir_total_blocks878 = load i64, ptr %mir_total_blocks, align 8, !dbg !454
  %call879 = call i64 @mir_result_blocks(), !dbg !454
  %add880 = add i64 %mir_total_blocks878, %call879, !dbg !454
  store i64 %add880, ptr %mir_total_blocks, align 8, !dbg !454
  %mir_total_loops881 = load i64, ptr %mir_total_loops, align 8, !dbg !455
  %call882 = call i64 @cfg_result_loops(), !dbg !455
  %add883 = add i64 %mir_total_loops881, %call882, !dbg !455
  store i64 %add883, ptr %mir_total_loops, align 8, !dbg !455
  %mir_total_reachable884 = load i64, ptr %mir_total_reachable, align 8, !dbg !456
  %call885 = call i64 @cfg_result_reachable(), !dbg !456
  %add886 = add i64 %mir_total_reachable884, %call885, !dbg !456
  store i64 %add886, ptr %mir_total_reachable, align 8, !dbg !456
  %mir_borrow_conflicts887 = load i64, ptr %mir_borrow_conflicts, align 8, !dbg !457
  %call888 = call i64 @pass_borrow_errors(), !dbg !457
  %add889 = add i64 %mir_borrow_conflicts887, %call888, !dbg !457
  store i64 %add889, ptr %mir_borrow_conflicts, align 8, !dbg !457
  %mir_borrow_packed890 = load i64, ptr %mir_borrow_packed, align 8, !dbg !458
  %call891 = call i64 @pass_lifetime_errors(), !dbg !458
  %add892 = add i64 %mir_borrow_packed890, %call891, !dbg !458
  store i64 %add892, ptr %mir_borrow_packed, align 8, !dbg !458
  %mir_escape_packed893 = load i64, ptr %mir_escape_packed, align 8, !dbg !459
  %call894 = call i64 @pass_escape_promotable(), !dbg !459
  %add895 = add i64 %mir_escape_packed893, %call894, !dbg !459
  store i64 %add895, ptr %mir_escape_packed, align 8, !dbg !459
  %mir_scope_violations896 = load i64, ptr %mir_scope_violations, align 8, !dbg !460
  %call897 = call i64 @pass_scope_violations(), !dbg !460
  %add898 = add i64 %mir_scope_violations896, %call897, !dbg !460
  store i64 %add898, ptr %mir_scope_violations, align 8, !dbg !460
  %mir_num_arenas899 = load i64, ptr %mir_num_arenas, align 8, !dbg !452
  %call900 = call i64 @pass_num_arenas(), !dbg !452
  %add901 = add i64 %mir_num_arenas899, %call900, !dbg !452
  store i64 %add901, ptr %mir_num_arenas, align 8, !dbg !452
  store i64 %add901, ptr %match.res852, align 8, !dbg !452
  br label %match.end863, !dbg !452

match.next870:                                    ; preds = %tag.done856
  %ctor.ptr903 = call ptr @HirDecl.Struct(), !dbg !452
  %ctag.ptr904 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr903, i32 0, i32 0, !dbg !452
  %ctag.i8905 = load i8, ptr %ctag.ptr904, align 1, !dbg !452
  %ctag906 = zext i8 %ctag.i8905 to i64, !dbg !452
  %match.cmp907 = icmp eq i64 %tag862, %ctag906, !dbg !452
  br i1 %match.cmp907, label %match.arm902, label %match.next908, !dbg !452

match.arm902:                                     ; preds = %match.next870
  %subj.ptr2909 = inttoptr i64 %call850 to ptr, !dbg !452
  %pay.ptr910 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2909, i32 0, i32 1, !dbg !452
  %payload911 = load i64, ptr %pay.ptr910, align 8, !dbg !452
  br label %match.end863, !dbg !452

match.next908:                                    ; preds = %match.next870
  %ctor.ptr913 = call ptr @HirDecl.Enum(), !dbg !452
  %ctag.ptr914 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr913, i32 0, i32 0, !dbg !452
  %ctag.i8915 = load i8, ptr %ctag.ptr914, align 1, !dbg !452
  %ctag916 = zext i8 %ctag.i8915 to i64, !dbg !452
  %match.cmp917 = icmp eq i64 %tag862, %ctag916, !dbg !452
  br i1 %match.cmp917, label %match.arm912, label %match.next918, !dbg !452

match.arm912:                                     ; preds = %match.next908
  %subj.ptr2919 = inttoptr i64 %call850 to ptr, !dbg !452
  %pay.ptr920 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2919, i32 0, i32 1, !dbg !452
  %payload921 = load i64, ptr %pay.ptr920, align 8, !dbg !452
  br label %match.end863, !dbg !452

match.next918:                                    ; preds = %match.next908
  %ctor.ptr923 = call ptr @HirDecl.Impl(), !dbg !452
  %ctag.ptr924 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr923, i32 0, i32 0, !dbg !452
  %ctag.i8925 = load i8, ptr %ctag.ptr924, align 1, !dbg !452
  %ctag926 = zext i8 %ctag.i8925 to i64, !dbg !452
  %match.cmp927 = icmp eq i64 %tag862, %ctag926, !dbg !452
  br i1 %match.cmp927, label %match.arm922, label %match.next928, !dbg !452

match.arm922:                                     ; preds = %match.next918
  %subj.ptr2929 = inttoptr i64 %call850 to ptr, !dbg !452
  %pay.ptr930 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2929, i32 0, i32 1, !dbg !452
  %payload931 = load i64, ptr %pay.ptr930, align 8, !dbg !452
  br label %match.end863, !dbg !452

match.next928:                                    ; preds = %match.next918
  %ctor.ptr933 = call ptr @HirDecl.Trait(), !dbg !452
  %ctag.ptr934 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr933, i32 0, i32 0, !dbg !452
  %ctag.i8935 = load i8, ptr %ctag.ptr934, align 1, !dbg !452
  %ctag936 = zext i8 %ctag.i8935 to i64, !dbg !452
  %match.cmp937 = icmp eq i64 %tag862, %ctag936, !dbg !452
  br i1 %match.cmp937, label %match.arm932, label %match.end863, !dbg !452

match.arm932:                                     ; preds = %match.next928
  %subj.ptr2938 = inttoptr i64 %call850 to ptr, !dbg !452
  %pay.ptr939 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2938, i32 0, i32 1, !dbg !452
  %payload940 = load i64, ptr %pay.ptr939, align 8, !dbg !452
  br label %match.end863, !dbg !452

then1020:                                         ; preds = %merge778
  %ctx1023 = load i64, ptr %ctx, align 8, !dbg !461
  %fset = call i64 @CodegenCtx.__field_set_test_mode(i64 %ctx1023, i64 1), !dbg !461
  %s.ptr1024 = inttoptr i64 %r.nat43 to ptr, !dbg !462
  %field1025 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1024, i32 0, i32 9, !dbg !462
  %test_filter1026 = load i64, ptr %field1025, align 8, !dbg !462
  %ctx1027 = load i64, ptr %ctx, align 8, !dbg !462
  %fset1028 = call i64 @CodegenCtx.__field_set_test_filter(i64 %ctx1027, i64 %test_filter1026), !dbg !462
  br label %merge1022, !dbg !462

else1021:                                         ; preds = %merge778
  br label %merge1022, !dbg !462

merge1022:                                        ; preds = %else1021, %then1020
  %ifval1029 = phi i64 [ %test_filter1026, %then1020 ], [ 0, %else1021 ], !dbg !462
  %s.ptr1030 = inttoptr i64 %r.nat43 to ptr, !dbg !462
  %field1031 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1030, i32 0, i32 13, !dbg !462
  %typed_abi1032 = load i64, ptr %field1031, align 8, !dbg !462
  %cond1033 = trunc i64 %typed_abi1032 to i1, !dbg !462
  br i1 %cond1033, label %then1034, label %else1035, !dbg !462

then1034:                                         ; preds = %merge1022
  call void @abi_set_typed(i64 1), !dbg !462
  br label %merge1036, !dbg !462

else1035:                                         ; preds = %merge1022
  br label %merge1036, !dbg !462

merge1036:                                        ; preds = %else1035, %then1034
  %ifval1037 = phi i64 [ 0, %then1034 ], [ 0, %else1035 ], !dbg !462
  %ctx1038 = load i64, ptr %ctx, align 8, !dbg !462
  %call1039 = call i64 @register_all_enum_types(i64 %ctx1038), !dbg !462
  %s.ptr1040 = inttoptr i64 %r.nat43 to ptr, !dbg !462
  %field1041 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1040, i32 0, i32 17, !dbg !462
  %struct_types_path1042 = load i64, ptr %field1041, align 8, !dbg !462
  %call1043 = call i64 @len(i64 %struct_types_path1042), !dbg !462
  %gt1044 = icmp sgt i64 %call1043, 0, !dbg !462
  %gt.i641045 = zext i1 %gt1044 to i64, !dbg !462
  %cond1046 = trunc i64 %gt.i641045 to i1, !dbg !462
  br i1 %cond1046, label %then1047, label %else1048, !dbg !462

then1047:                                         ; preds = %merge1036
  %s.ptr1050 = inttoptr i64 %r.nat43 to ptr, !dbg !463
  %field1051 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1050, i32 0, i32 18, !dbg !463
  %struct_types_cstr1052 = load i64, ptr %field1051, align 8, !dbg !463
  %s.ptr1053 = inttoptr i64 %r.nat43 to ptr, !dbg !463
  %field1054 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1053, i32 0, i32 17, !dbg !463
  %struct_types_path1055 = load i64, ptr %field1054, align 8, !dbg !463
  %call1056 = call i64 @read_struct_types_file(i64 %struct_types_cstr1052, i64 %struct_types_path1055), !dbg !463
  %_st_content = alloca i64, align 8, !dbg !463
  store i64 %call1056, ptr %_st_content, align 8, !dbg !463
    #dbg_declare(ptr %_st_content, !239, !DIExpression(), !464)
  %call1057 = call i64 @List.len(i64 %call1056), !dbg !463
  %gt1058 = icmp sgt i64 %call1057, 0, !dbg !463
  %gt.i641059 = zext i1 %gt1058 to i64, !dbg !463
  %cond1060 = trunc i64 %gt.i641059 to i1, !dbg !463
  br i1 %cond1060, label %then1061, label %else1062, !dbg !463

else1048:                                         ; preds = %merge1036
  br label %merge1049, !dbg !463

merge1049:                                        ; preds = %else1048, %merge1063
  %ifval1067 = phi i64 [ %ifval1066, %merge1063 ], [ 0, %else1048 ], !dbg !463
  %ctx1068 = load i64, ptr %ctx, align 8, !dbg !463
  %decls1069 = load i64, ptr %decls, align 8, !dbg !463
  %call1070 = call i64 @codegen_decls(i64 %ctx1068, i64 %decls1069), !dbg !463
  %ctx1071 = load i64, ptr %ctx, align 8, !dbg !463
  %call1072 = call i64 @CodegenCtx.finalize_debug(i64 %ctx1071), !dbg !463
  %ctx1073 = load i64, ptr %ctx, align 8, !dbg !465
  %call1074 = call i64 @CodegenCtx.get_module(i64 %ctx1073), !dbg !465
  %m = alloca i64, align 8, !dbg !465
  store i64 %call1074, ptr %m, align 8, !dbg !465
    #dbg_declare(ptr %m, !240, !DIExpression(), !466)
  %s.ptr1075 = inttoptr i64 %r.nat43 to ptr, !dbg !465
  %field1076 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1075, i32 0, i32 4, !dbg !465
  %emit_mode1077 = load i64, ptr %field1076, align 8, !dbg !465
  %streq1078 = call i64 @str_eq(i64 %emit_mode1077, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64)), !dbg !465
  %cond1079 = trunc i64 %streq1078 to i1, !dbg !465
  br i1 %cond1079, label %then1080, label %else1081, !dbg !465

then1061:                                         ; preds = %then1047
  %ctx1064 = load i64, ptr %ctx, align 8, !dbg !463
  %call1065 = call i64 @load_struct_types_manifest(i64 %ctx1064, i64 %call1056), !dbg !463
  br label %merge1063, !dbg !463

else1062:                                         ; preds = %then1047
  br label %merge1063, !dbg !463

merge1063:                                        ; preds = %else1062, %then1061
  %ifval1066 = phi i64 [ %call1065, %then1061 ], [ 0, %else1062 ], !dbg !463
  br label %merge1049, !dbg !463

then1080:                                         ; preds = %merge1049
  %s.ptr1083 = inttoptr i64 %r.nat43 to ptr, !dbg !465
  %field1084 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1083, i32 0, i32 2, !dbg !465
  %output_path = load i64, ptr %field1084, align 8, !dbg !465
  %streq1085 = call i64 @str_eq(i64 %output_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64)), !dbg !465
  %cond1086 = trunc i64 %streq1085 to i1, !dbg !465
  br i1 %cond1086, label %then1087, label %else1088, !dbg !465

else1081:                                         ; preds = %merge1049
  %s.ptr1110 = inttoptr i64 %r.nat43 to ptr, !dbg !467
  %field1111 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1110, i32 0, i32 4, !dbg !467
  %emit_mode1112 = load i64, ptr %field1111, align 8, !dbg !467
  %streq1113 = call i64 @str_eq(i64 %emit_mode1112, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.155, i32 0, i32 1) to i64)), !dbg !467
  %cond1114 = trunc i64 %streq1113 to i1, !dbg !467
  br i1 %cond1114, label %then1115, label %else1116, !dbg !467

merge1082:                                        ; preds = %merge1117, %merge1108
  %ifval1188 = phi i64 [ %ifval1109, %merge1108 ], [ %ifval1187, %merge1117 ], !dbg !468
  %ctx1189 = load i64, ptr %ctx, align 8, !dbg !468
  %call1190 = call i64 @CodegenCtx.dispose(i64 %ctx1189), !dbg !468
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.162, i32 0, i32 1) to i64) to ptr)), !dbg !468
  ret void, !dbg !468

then1087:                                         ; preds = %then1080
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64) to ptr)), !dbg !465
  call void @__libc_exit(i32 1), !dbg !465
  br label %merge1089, !dbg !465

else1088:                                         ; preds = %then1080
  br label %merge1089, !dbg !465

merge1089:                                        ; preds = %else1088, %then1087
  %ifval1090 = phi i64 [ 0, %then1087 ], [ 0, %else1088 ], !dbg !465
  %ctx1091 = load i64, ptr %ctx, align 8, !dbg !469
  %call1092 = call i64 @CodegenCtx.get_target_machine(i64 %ctx1091), !dbg !469
  %tm = alloca i64, align 8, !dbg !469
  store i64 %call1092, ptr %tm, align 8, !dbg !469
    #dbg_declare(ptr %tm, !241, !DIExpression(), !470)
  %eq1093 = icmp eq i64 %call1092, 0, !dbg !469
  %eq.i641094 = zext i1 %eq1093 to i64, !dbg !469
  %cond1095 = trunc i64 %eq.i641094 to i1, !dbg !469
  br i1 %cond1095, label %then1096, label %else1097, !dbg !469

then1096:                                         ; preds = %merge1089
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64) to ptr)), !dbg !469
  call void @__libc_exit(i32 1), !dbg !469
  br label %merge1098, !dbg !469

else1097:                                         ; preds = %merge1089
  br label %merge1098, !dbg !469

merge1098:                                        ; preds = %else1097, %then1096
  %ifval1099 = phi i64 [ 0, %then1096 ], [ 0, %else1097 ], !dbg !469
  %s.ptr1100 = inttoptr i64 %r.nat43 to ptr, !dbg !467
  %field1101 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1100, i32 0, i32 2, !dbg !467
  %output_path1102 = load i64, ptr %field1101, align 8, !dbg !467
  %a.ptr1103 = inttoptr i64 %output_path1102 to ptr, !dbg !467
  %call1104 = call i64 @emit_to_file(i64 %call1092, i64 %call1074, ptr %a.ptr1103, i64 1), !dbg !467
  %rc = alloca i64, align 8, !dbg !467
  store i64 %call1104, ptr %rc, align 8, !dbg !467
    #dbg_declare(ptr %rc, !242, !DIExpression(), !471)
  %ne = icmp ne i64 %call1104, 0, !dbg !467
  %ne.i64 = zext i1 %ne to i64, !dbg !467
  %cond1105 = trunc i64 %ne.i64 to i1, !dbg !467
  br i1 %cond1105, label %then1106, label %else1107, !dbg !467

then1106:                                         ; preds = %merge1098
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64) to ptr)), !dbg !467
  call void @__libc_exit(i32 1), !dbg !467
  br label %merge1108, !dbg !467

else1107:                                         ; preds = %merge1098
  br label %merge1108, !dbg !467

merge1108:                                        ; preds = %else1107, %then1106
  %ifval1109 = phi i64 [ 0, %then1106 ], [ 0, %else1107 ], !dbg !467
  br label %merge1082, !dbg !467

then1115:                                         ; preds = %else1081
  %s.ptr1118 = inttoptr i64 %r.nat43 to ptr, !dbg !467
  %field1119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1118, i32 0, i32 2, !dbg !467
  %output_path1120 = load i64, ptr %field1119, align 8, !dbg !467
  %streq1121 = call i64 @str_eq(i64 %output_path1120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.156, i32 0, i32 1) to i64)), !dbg !467
  %cond1122 = trunc i64 %streq1121 to i1, !dbg !467
  br i1 %cond1122, label %then1123, label %else1124, !dbg !467

else1116:                                         ; preds = %else1081
  %s.ptr1150 = inttoptr i64 %r.nat43 to ptr, !dbg !472
  %field1151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1150, i32 0, i32 2, !dbg !472
  %output_path1152 = load i64, ptr %field1151, align 8, !dbg !472
  %streq1153 = call i64 @str_eq(i64 %output_path1152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.160, i32 0, i32 1) to i64)), !dbg !472
  %strne.cmp1154 = icmp eq i64 %streq1153, 0, !dbg !472
  %strne1155 = zext i1 %strne.cmp1154 to i64, !dbg !472
  %cond1156 = trunc i64 %strne1155 to i1, !dbg !472
  br i1 %cond1156, label %then1157, label %else1158, !dbg !472

merge1117:                                        ; preds = %merge1159, %merge1148
  %ifval1187 = phi i64 [ %ifval1149, %merge1148 ], [ %ifval1186, %merge1159 ], !dbg !468
  br label %merge1082, !dbg !468

then1123:                                         ; preds = %then1115
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.157, i32 0, i32 1) to i64) to ptr)), !dbg !467
  call void @__libc_exit(i32 1), !dbg !467
  br label %merge1125, !dbg !467

else1124:                                         ; preds = %then1115
  br label %merge1125, !dbg !467

merge1125:                                        ; preds = %else1124, %then1123
  %ifval1126 = phi i64 [ 0, %then1123 ], [ 0, %else1124 ], !dbg !467
  %ctx1127 = load i64, ptr %ctx, align 8, !dbg !473
  %call1128 = call i64 @CodegenCtx.get_target_machine(i64 %ctx1127), !dbg !473
  %tm1129 = alloca i64, align 8, !dbg !473
  store i64 %call1128, ptr %tm1129, align 8, !dbg !473
    #dbg_declare(ptr %tm1129, !243, !DIExpression(), !474)
  %eq1130 = icmp eq i64 %call1128, 0, !dbg !473
  %eq.i641131 = zext i1 %eq1130 to i64, !dbg !473
  %cond1132 = trunc i64 %eq.i641131 to i1, !dbg !473
  br i1 %cond1132, label %then1133, label %else1134, !dbg !473

then1133:                                         ; preds = %merge1125
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.158, i32 0, i32 1) to i64) to ptr)), !dbg !473
  call void @__libc_exit(i32 1), !dbg !473
  br label %merge1135, !dbg !473

else1134:                                         ; preds = %merge1125
  br label %merge1135, !dbg !473

merge1135:                                        ; preds = %else1134, %then1133
  %ifval1136 = phi i64 [ 0, %then1133 ], [ 0, %else1134 ], !dbg !473
  %s.ptr1137 = inttoptr i64 %r.nat43 to ptr, !dbg !472
  %field1138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1137, i32 0, i32 2, !dbg !472
  %output_path1139 = load i64, ptr %field1138, align 8, !dbg !472
  %a.ptr1140 = inttoptr i64 %output_path1139 to ptr, !dbg !472
  %call1141 = call i64 @emit_to_file(i64 %call1128, i64 %call1074, ptr %a.ptr1140, i64 0), !dbg !472
  %rc1142 = alloca i64, align 8, !dbg !472
  store i64 %call1141, ptr %rc1142, align 8, !dbg !472
    #dbg_declare(ptr %rc1142, !244, !DIExpression(), !475)
  %ne1143 = icmp ne i64 %call1141, 0, !dbg !472
  %ne.i641144 = zext i1 %ne1143 to i64, !dbg !472
  %cond1145 = trunc i64 %ne.i641144 to i1, !dbg !472
  br i1 %cond1145, label %then1146, label %else1147, !dbg !472

then1146:                                         ; preds = %merge1135
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.159, i32 0, i32 1) to i64) to ptr)), !dbg !472
  call void @__libc_exit(i32 1), !dbg !472
  br label %merge1148, !dbg !472

else1147:                                         ; preds = %merge1135
  br label %merge1148, !dbg !472

merge1148:                                        ; preds = %else1147, %then1146
  %ifval1149 = phi i64 [ 0, %then1146 ], [ 0, %else1147 ], !dbg !472
  br label %merge1117, !dbg !472

then1157:                                         ; preds = %else1116
  %call1160 = call ptr @__vela_page_alloc(i64 8), !dbg !476
  %r.nat1161 = ptrtoint ptr %call1160 to i64, !dbg !476
  %err_buf = alloca i64, align 8, !dbg !476
  store i64 %r.nat1161, ptr %err_buf, align 8, !dbg !476
    #dbg_declare(ptr %err_buf, !245, !DIExpression(), !477)
  %s.ptr1162 = inttoptr i64 %r.nat43 to ptr, !dbg !478
  %field1163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1162, i32 0, i32 2, !dbg !478
  %output_path1164 = load i64, ptr %field1163, align 8, !dbg !478
  %a.ptr1165 = inttoptr i64 %output_path1164 to ptr, !dbg !478
  %call1166 = call i64 @LLVMPrintModuleToFile(i64 %call1074, ptr %a.ptr1165, i64 %r.nat1161), !dbg !478
  %result = alloca i64, align 8, !dbg !478
  store i64 %call1166, ptr %result, align 8, !dbg !478
    #dbg_declare(ptr %result, !246, !DIExpression(), !479)
  %ne1167 = icmp ne i64 %call1166, 0, !dbg !478
  %ne.i641168 = zext i1 %ne1167 to i64, !dbg !478
  %cond1169 = trunc i64 %ne.i641168 to i1, !dbg !478
  br i1 %cond1169, label %then1170, label %else1171, !dbg !478

else1158:                                         ; preds = %else1116
  %ctx1174 = load i64, ptr %ctx, align 8, !dbg !480
  %call1175 = call i64 @CodegenCtx.print_ir(i64 %ctx1174), !dbg !480
  %ir_msg = alloca i64, align 8, !dbg !480
  store i64 %call1175, ptr %ir_msg, align 8, !dbg !480
    #dbg_declare(ptr %ir_msg, !247, !DIExpression(), !481)
  %ne1176 = icmp ne i64 %call1175, 0, !dbg !480
  %ne.i641177 = zext i1 %ne1176 to i64, !dbg !480
  %cond1178 = trunc i64 %ne.i641177 to i1, !dbg !480
  br i1 %cond1178, label %then1179, label %else1180, !dbg !480

merge1159:                                        ; preds = %merge1181, %merge1172
  %ifval1186 = phi i64 [ %ifval1173, %merge1172 ], [ %ifval1185, %merge1181 ], !dbg !468
  br label %merge1117, !dbg !468

then1170:                                         ; preds = %then1157
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.161, i32 0, i32 1) to i64) to ptr)), !dbg !478
  call void @__libc_exit(i32 1), !dbg !478
  br label %merge1172, !dbg !478

else1171:                                         ; preds = %then1157
  br label %merge1172, !dbg !478

merge1172:                                        ; preds = %else1171, %then1170
  %ifval1173 = phi i64 [ 0, %then1170 ], [ 0, %else1171 ], !dbg !478
  br label %merge1159, !dbg !478

then1179:                                         ; preds = %else1158
  %call1182 = call ptr @__vela_raw_cstr(i64 %call1175), !dbg !468
  %r.nat1183 = ptrtoint ptr %call1182 to i64, !dbg !468
  %ir_str = alloca i64, align 8, !dbg !468
  store i64 %r.nat1183, ptr %ir_str, align 8, !dbg !468
    #dbg_declare(ptr %ir_str, !248, !DIExpression(), !482)
  %a.ptr1184 = inttoptr i64 %r.nat1183 to ptr, !dbg !468
  call void @print(ptr %a.ptr1184), !dbg !468
  call void @LLVMDisposeMessage(i64 %call1175), !dbg !468
  br label %merge1181, !dbg !468

else1180:                                         ; preds = %else1158
  br label %merge1181, !dbg !468

merge1181:                                        ; preds = %else1180, %then1179
  %ifval1185 = phi i64 [ 0, %then1179 ], [ 0, %else1180 ], !dbg !468
  br label %merge1159, !dbg !468
}

declare i64 @print_usage()

declare i64 @default_target_triple()

declare i64 @List.len(i64)

declare i64 @Lowerer.new()

declare i64 @Lowerer.lower_file(i64, i64)

declare i64 @Lowerer.get_errors(i64)

declare i64 @List.__index(i64, i64)

declare i64 @HirDesugar.new()

declare i64 @HirDesugar.run(i64, i64)

declare i64 @HirDesugar.changes(i64)

declare i64 @Lowerer.get_decl_count(i64)

declare i64 @print_hir_decl_names(i64)

declare i64 @Lowerer.get_decl(i64, i64)

declare i64 @HirDecl.Fn()

declare i64 @FnHirDecl.__field_get_name(i64)

declare i64 @mir_build(i64)

declare i64 @mir_result_blocks()

declare i64 @mir_result_stmts()

declare i64 @mir_result_fn_name()

declare i64 @mir_result_locals()

declare i64 @HirDecl.Struct()

declare i64 @HirDecl.Enum()

declare i64 @HirDecl.Impl()

declare i64 @HirDecl.Trait()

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
!5 = !DILocation(line: 107, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "parse_cli", linkageName: "parse_cli", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11}
!8 = !DILocalVariable(name: "opts", scope: !6, file: !1, line: 111, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 133, type: !9)
!11 = !DILocalVariable(name: "arg", scope: !6, file: !1, line: 135, type: !9)
!12 = !DILocation(line: 111, column: 5, scope: !6)
!13 = !DILocation(line: 111, scope: !6)
!14 = !DILocation(line: 133, column: 5, scope: !6)
!15 = !DILocation(line: 133, scope: !6)
!16 = !DILocation(line: 134, column: 5, scope: !6)
!17 = !DILocation(line: 135, column: 9, scope: !6)
!18 = !DILocation(line: 135, scope: !6)
!19 = !DILocation(line: 280, column: 5, scope: !6)
!20 = !DILocation(line: 138, column: 31, scope: !6)
!21 = !DILocation(line: 139, column: 13, scope: !6)
!22 = !DILocation(line: 142, column: 28, scope: !6)
!23 = !DILocation(line: 143, column: 13, scope: !6)
!24 = !DILocation(line: 146, column: 15, scope: !6)
!25 = !DILocation(line: 153, column: 13, scope: !6)
!26 = !DILocation(line: 151, column: 30, scope: !6)
!27 = !DILocation(line: 152, column: 15, scope: !6)
!28 = !DILocation(line: 156, column: 15, scope: !6)
!29 = !DILocation(line: 163, column: 13, scope: !6)
!30 = !DILocation(line: 161, column: 32, scope: !6)
!31 = !DILocation(line: 162, column: 15, scope: !6)
!32 = !DILocation(line: 166, column: 15, scope: !6)
!33 = !DILocation(line: 173, column: 13, scope: !6)
!34 = !DILocation(line: 171, column: 28, scope: !6)
!35 = !DILocation(line: 172, column: 15, scope: !6)
!36 = !DILocation(line: 176, column: 28, scope: !6)
!37 = !DILocation(line: 177, column: 15, scope: !6)
!38 = !DILocation(line: 178, column: 13, scope: !6)
!39 = !DILocation(line: 181, column: 29, scope: !6)
!40 = !DILocation(line: 182, column: 15, scope: !6)
!41 = !DILocation(line: 183, column: 13, scope: !6)
!42 = !DILocation(line: 186, column: 27, scope: !6)
!43 = !DILocation(line: 187, column: 15, scope: !6)
!44 = !DILocation(line: 188, column: 13, scope: !6)
!45 = !DILocation(line: 191, column: 27, scope: !6)
!46 = !DILocation(line: 192, column: 15, scope: !6)
!47 = !DILocation(line: 193, column: 13, scope: !6)
!48 = !DILocation(line: 196, column: 28, scope: !6)
!49 = !DILocation(line: 197, column: 15, scope: !6)
!50 = !DILocation(line: 198, column: 13, scope: !6)
!51 = !DILocation(line: 201, column: 28, scope: !6)
!52 = !DILocation(line: 202, column: 15, scope: !6)
!53 = !DILocation(line: 203, column: 13, scope: !6)
!54 = !DILocation(line: 206, column: 29, scope: !6)
!55 = !DILocation(line: 207, column: 29, scope: !6)
!56 = !DILocation(line: 208, column: 15, scope: !6)
!57 = !DILocation(line: 209, column: 13, scope: !6)
!58 = !DILocation(line: 212, column: 29, scope: !6)
!59 = !DILocation(line: 213, column: 15, scope: !6)
!60 = !DILocation(line: 214, column: 13, scope: !6)
!61 = !DILocation(line: 217, column: 25, scope: !6)
!62 = !DILocation(line: 218, column: 29, scope: !6)
!63 = !DILocation(line: 219, column: 15, scope: !6)
!64 = !DILocation(line: 220, column: 13, scope: !6)
!65 = !DILocation(line: 223, column: 29, scope: !6)
!66 = !DILocation(line: 224, column: 15, scope: !6)
!67 = !DILocation(line: 225, column: 13, scope: !6)
!68 = !DILocation(line: 228, column: 15, scope: !6)
!69 = !DILocation(line: 235, column: 13, scope: !6)
!70 = !DILocation(line: 233, column: 30, scope: !6)
!71 = !DILocation(line: 234, column: 15, scope: !6)
!72 = !DILocation(line: 238, column: 15, scope: !6)
!73 = !DILocation(line: 245, column: 13, scope: !6)
!74 = !DILocation(line: 243, column: 27, scope: !6)
!75 = !DILocation(line: 244, column: 15, scope: !6)
!76 = !DILocation(line: 248, column: 15, scope: !6)
!77 = !DILocation(line: 256, column: 13, scope: !6)
!78 = !DILocation(line: 253, column: 36, scope: !6)
!79 = !DILocation(line: 254, column: 36, scope: !6)
!80 = !DILocation(line: 255, column: 15, scope: !6)
!81 = !DILocation(line: 266, column: 17, scope: !6)
!82 = !DILocation(line: 265, column: 19, scope: !6)
!83 = !DILocation(line: 273, column: 29, scope: !6)
!84 = !DILocation(line: 274, column: 29, scope: !6)
!85 = !DILocation(line: 278, column: 11, scope: !6)
!86 = distinct !DISubprogram(name: "is_valued_flag", linkageName: "is_valued_flag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!87 = !DILocation(line: 291, column: 22, scope: !86)
!88 = !DILocation(line: 292, column: 28, scope: !86)
!89 = !DILocation(line: 293, column: 26, scope: !86)
!90 = !DILocation(line: 294, column: 33, scope: !86)
!91 = !DILocation(line: 295, column: 30, scope: !86)
!92 = !DILocation(line: 296, column: 28, scope: !86)
!93 = !DILocation(line: 297, column: 29, scope: !86)
!94 = !DILocation(line: 298, column: 28, scope: !86)
!95 = !DILocation(line: 299, column: 34, scope: !86)
!96 = !DILocation(line: 300, column: 5, scope: !86)
!97 = distinct !DISubprogram(name: "compile_multi", linkageName: "compile_multi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !98)
!98 = !{!99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113}
!99 = !DILocalVariable(name: "manifest_content", scope: !97, file: !1, line: 307, type: !9)
!100 = !DILocalVariable(name: "file_count", scope: !97, file: !1, line: 311, type: !9)
!101 = !DILocalVariable(name: "error_count", scope: !97, file: !1, line: 312, type: !9)
!102 = !DILocalVariable(name: "i", scope: !97, file: !1, line: 313, type: !9)
!103 = !DILocalVariable(name: "arg", scope: !97, file: !1, line: 315, type: !9)
!104 = !DILocalVariable(name: "fpath", scope: !97, file: !1, line: 325, type: !9)
!105 = !DILocalVariable(name: "fcstr", scope: !97, file: !1, line: 326, type: !9)
!106 = !DILocalVariable(name: "fsource", scope: !97, file: !1, line: 332, type: !9)
!107 = !DILocalVariable(name: "fparser", scope: !97, file: !1, line: 333, type: !9)
!108 = !DILocalVariable(name: "fdecls", scope: !97, file: !1, line: 334, type: !9)
!109 = !DILocalVariable(name: "fctx", scope: !97, file: !1, line: 349, type: !9)
!110 = !DILocalVariable(name: "fout", scope: !97, file: !1, line: 370, type: !9)
!111 = !DILocalVariable(name: "fm", scope: !97, file: !1, line: 371, type: !9)
!112 = !DILocalVariable(name: "ferr", scope: !97, file: !1, line: 372, type: !9)
!113 = !DILocalVariable(name: "frc", scope: !97, file: !1, line: 374, type: !9)
!114 = !DILocation(line: 307, column: 5, scope: !97)
!115 = !DILocation(line: 307, scope: !97)
!116 = !DILocation(line: 309, column: 26, scope: !97)
!117 = !DILocation(line: 311, column: 5, scope: !97)
!118 = !DILocation(line: 311, scope: !97)
!119 = !DILocation(line: 312, column: 5, scope: !97)
!120 = !DILocation(line: 312, scope: !97)
!121 = !DILocation(line: 313, column: 5, scope: !97)
!122 = !DILocation(line: 313, scope: !97)
!123 = !DILocation(line: 314, column: 5, scope: !97)
!124 = !DILocation(line: 315, column: 9, scope: !97)
!125 = !DILocation(line: 315, scope: !97)
!126 = !DILocation(line: 381, column: 11, scope: !97)
!127 = !DILocation(line: 317, column: 15, scope: !97)
!128 = !DILocation(line: 318, column: 13, scope: !97)
!129 = !DILocation(line: 321, column: 15, scope: !97)
!130 = !DILocation(line: 322, column: 13, scope: !97)
!131 = !DILocation(line: 325, column: 9, scope: !97)
!132 = !DILocation(line: 325, scope: !97)
!133 = !DILocation(line: 326, column: 9, scope: !97)
!134 = !DILocation(line: 326, scope: !97)
!135 = !DILocation(line: 327, column: 20, scope: !97)
!136 = !DILocation(line: 332, column: 9, scope: !97)
!137 = !DILocation(line: 332, scope: !97)
!138 = !DILocation(line: 333, column: 9, scope: !97)
!139 = !DILocation(line: 333, scope: !97)
!140 = !DILocation(line: 334, column: 9, scope: !97)
!141 = !DILocation(line: 334, scope: !97)
!142 = !DILocation(line: 339, column: 25, scope: !97)
!143 = !DILocation(line: 340, column: 15, scope: !97)
!144 = !DILocation(line: 341, column: 13, scope: !97)
!145 = !DILocation(line: 349, column: 9, scope: !97)
!146 = !DILocation(line: 349, scope: !97)
!147 = !DILocation(line: 351, column: 28, scope: !97)
!148 = !DILocation(line: 352, column: 30, scope: !97)
!149 = !DILocation(line: 367, column: 25, scope: !97)
!150 = !DILocation(line: 370, column: 9, scope: !97)
!151 = !DILocation(line: 370, scope: !97)
!152 = !DILocation(line: 371, column: 9, scope: !97)
!153 = !DILocation(line: 371, scope: !97)
!154 = !DILocation(line: 372, column: 9, scope: !97)
!155 = !DILocation(line: 372, scope: !97)
!156 = !DILocation(line: 374, column: 9, scope: !97)
!157 = !DILocation(line: 374, scope: !97)
!158 = !DILocation(line: 378, column: 25, scope: !97)
!159 = distinct !DISubprogram(name: "__vela_user_main", linkageName: "__vela_user_main", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !160)
!160 = !{!161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !182, !183, !184, !185, !186, !187, !188, !189, !190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204, !205, !206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222, !223, !224, !225, !226, !227, !228, !229, !230, !231, !232, !233, !234, !235, !236, !237, !238, !239, !240, !241, !242, !243, !244, !245, !246, !247, !248}
!161 = !DILocalVariable(name: "argc", scope: !159, file: !1, line: 404, type: !9)
!162 = !DILocalVariable(name: "first_arg", scope: !159, file: !1, line: 411, type: !9)
!163 = !DILocalVariable(name: "opts", scope: !159, file: !1, line: 441, type: !9)
!164 = !DILocalVariable(name: "triple", scope: !159, file: !1, line: 467, type: !9)
!165 = !DILocalVariable(name: "path", scope: !159, file: !1, line: 492, type: !9)
!166 = !DILocalVariable(name: "source", scope: !159, file: !1, line: 493, type: !9)
!167 = !DILocalVariable(name: "parse_total", scope: !159, file: !1, line: 497, type: !9)
!168 = !DILocalVariable(name: "parser", scope: !159, file: !1, line: 521, type: !9)
!169 = !DILocalVariable(name: "decls", scope: !159, file: !1, line: 522, type: !9)
!170 = !DILocalVariable(name: "file", scope: !159, file: !1, line: 536, type: !9)
!171 = !DILocalVariable(name: "lowerer", scope: !159, file: !1, line: 538, type: !9)
!172 = !DILocalVariable(name: "hir", scope: !159, file: !1, line: 539, type: !9)
!173 = !DILocalVariable(name: "low_errors", scope: !159, file: !1, line: 540, type: !9)
!174 = !DILocalVariable(name: "low_err_count", scope: !159, file: !1, line: 541, type: !9)
!175 = !DILocalVariable(name: "ei", scope: !159, file: !1, line: 543, type: !9)
!176 = !DILocalVariable(name: "ds", scope: !159, file: !1, line: 552, type: !9)
!177 = !DILocalVariable(name: "n_changes", scope: !159, file: !1, line: 554, type: !9)
!178 = !DILocalVariable(name: "n_decls", scope: !159, file: !1, line: 556, type: !9)
!179 = !DILocalVariable(name: "file", scope: !159, file: !1, line: 571, type: !9)
!180 = !DILocalVariable(name: "lowerer", scope: !159, file: !1, line: 573, type: !9)
!181 = !DILocalVariable(name: "low_errors", scope: !159, file: !1, line: 575, type: !9)
!182 = !DILocalVariable(name: "low_err_count", scope: !159, file: !1, line: 576, type: !9)
!183 = !DILocalVariable(name: "ei", scope: !159, file: !1, line: 578, type: !9)
!184 = !DILocalVariable(name: "fn_count", scope: !159, file: !1, line: 588, type: !9)
!185 = !DILocalVariable(name: "total_blocks", scope: !159, file: !1, line: 589, type: !9)
!186 = !DILocalVariable(name: "total_stmts", scope: !159, file: !1, line: 590, type: !9)
!187 = !DILocalVariable(name: "n_decls", scope: !159, file: !1, line: 591, type: !9)
!188 = !DILocalVariable(name: "di", scope: !159, file: !1, line: 592, type: !9)
!189 = !DILocalVariable(name: "d", scope: !159, file: !1, line: 594, type: !9)
!190 = !DILocalVariable(name: "bcount", scope: !159, file: !1, line: 600, type: !9)
!191 = !DILocalVariable(name: "scount", scope: !159, file: !1, line: 601, type: !9)
!192 = !DILocalVariable(name: "cfg_total_loops", scope: !159, file: !1, line: 627, type: !9)
!193 = !DILocalVariable(name: "cfg_total_reachable", scope: !159, file: !1, line: 628, type: !9)
!194 = !DILocalVariable(name: "d", scope: !159, file: !1, line: 631, type: !9)
!195 = !DILocalVariable(name: "file", scope: !159, file: !1, line: 671, type: !9)
!196 = !DILocalVariable(name: "lowerer", scope: !159, file: !1, line: 672, type: !9)
!197 = !DILocalVariable(name: "file", scope: !159, file: !1, line: 680, type: !9)
!198 = !DILocalVariable(name: "lowerer", scope: !159, file: !1, line: 681, type: !9)
!199 = !DILocalVariable(name: "n_decls", scope: !159, file: !1, line: 683, type: !9)
!200 = !DILocalVariable(name: "di", scope: !159, file: !1, line: 684, type: !9)
!201 = !DILocalVariable(name: "d", scope: !159, file: !1, line: 686, type: !9)
!202 = !DILocalVariable(name: "file", scope: !159, file: !1, line: 714, type: !9)
!203 = !DILocalVariable(name: "chk", scope: !159, file: !1, line: 715, type: !9)
!204 = !DILocalVariable(name: "warnings", scope: !159, file: !1, line: 718, type: !9)
!205 = !DILocalVariable(name: "warn_count", scope: !159, file: !1, line: 719, type: !9)
!206 = !DILocalVariable(name: "wi", scope: !159, file: !1, line: 721, type: !9)
!207 = !DILocalVariable(name: "wmsg", scope: !159, file: !1, line: 723, type: !9)
!208 = !DILocalVariable(name: "errors", scope: !159, file: !1, line: 728, type: !9)
!209 = !DILocalVariable(name: "err_count", scope: !159, file: !1, line: 729, type: !9)
!210 = !DILocalVariable(name: "ei", scope: !159, file: !1, line: 731, type: !9)
!211 = !DILocalVariable(name: "msg", scope: !159, file: !1, line: 733, type: !9)
!212 = !DILocalVariable(name: "total_phases", scope: !159, file: !1, line: 749, type: !9)
!213 = !DILocalVariable(name: "run_hir", scope: !159, file: !1, line: 750, type: !9)
!214 = !DILocalVariable(name: "hir_file", scope: !159, file: !1, line: 766, type: !9)
!215 = !DILocalVariable(name: "lowerer", scope: !159, file: !1, line: 767, type: !9)
!216 = !DILocalVariable(name: "low_errors", scope: !159, file: !1, line: 769, type: !9)
!217 = !DILocalVariable(name: "low_err_count", scope: !159, file: !1, line: 770, type: !9)
!218 = !DILocalVariable(name: "ei", scope: !159, file: !1, line: 772, type: !9)
!219 = !DILocalVariable(name: "mir_fn_count", scope: !159, file: !1, line: 791, type: !9)
!220 = !DILocalVariable(name: "mir_total_blocks", scope: !159, file: !1, line: 792, type: !9)
!221 = !DILocalVariable(name: "mir_total_reachable", scope: !159, file: !1, line: 793, type: !9)
!222 = !DILocalVariable(name: "mir_total_loops", scope: !159, file: !1, line: 794, type: !9)
!223 = !DILocalVariable(name: "mir_borrow_conflicts", scope: !159, file: !1, line: 795, type: !9)
!224 = !DILocalVariable(name: "mir_borrow_packed", scope: !159, file: !1, line: 796, type: !9)
!225 = !DILocalVariable(name: "mir_escape_packed", scope: !159, file: !1, line: 797, type: !9)
!226 = !DILocalVariable(name: "mir_scope_violations", scope: !159, file: !1, line: 798, type: !9)
!227 = !DILocalVariable(name: "mir_num_arenas", scope: !159, file: !1, line: 799, type: !9)
!228 = !DILocalVariable(name: "n_decls", scope: !159, file: !1, line: 800, type: !9)
!229 = !DILocalVariable(name: "di", scope: !159, file: !1, line: 801, type: !9)
!230 = !DILocalVariable(name: "d", scope: !159, file: !1, line: 803, type: !9)
!231 = !DILocalVariable(name: "borrow_total", scope: !159, file: !1, line: 836, type: !9)
!232 = !DILocalVariable(name: "borrow_mut", scope: !159, file: !1, line: 837, type: !9)
!233 = !DILocalVariable(name: "borrow_conflicts", scope: !159, file: !1, line: 844, type: !9)
!234 = !DILocalVariable(name: "lifetime_violations", scope: !159, file: !1, line: 845, type: !9)
!235 = !DILocalVariable(name: "escape_total", scope: !159, file: !1, line: 849, type: !9)
!236 = !DILocalVariable(name: "escape_promotable", scope: !159, file: !1, line: 850, type: !9)
!237 = !DILocalVariable(name: "file", scope: !159, file: !1, line: 874, type: !9)
!238 = !DILocalVariable(name: "ctx", scope: !159, file: !1, line: 875, type: !9)
!239 = !DILocalVariable(name: "_st_content", scope: !159, file: !1, line: 885, type: !9)
!240 = !DILocalVariable(name: "m", scope: !159, file: !1, line: 899, type: !9)
!241 = !DILocalVariable(name: "tm", scope: !159, file: !1, line: 907, type: !9)
!242 = !DILocalVariable(name: "rc", scope: !159, file: !1, line: 913, type: !9)
!243 = !DILocalVariable(name: "tm", scope: !159, file: !1, line: 923, type: !9)
!244 = !DILocalVariable(name: "rc", scope: !159, file: !1, line: 929, type: !9)
!245 = !DILocalVariable(name: "err_buf", scope: !159, file: !1, line: 936, type: !9)
!246 = !DILocalVariable(name: "result", scope: !159, file: !1, line: 938, type: !9)
!247 = !DILocalVariable(name: "ir_msg", scope: !159, file: !1, line: 945, type: !9)
!248 = !DILocalVariable(name: "ir_str", scope: !159, file: !1, line: 947, type: !9)
!249 = !DILocation(line: 404, column: 5, scope: !159)
!250 = !DILocation(line: 404, scope: !159)
!251 = !DILocation(line: 411, column: 5, scope: !159)
!252 = !DILocation(line: 411, scope: !159)
!253 = !DILocation(line: 414, column: 9, scope: !159)
!254 = !DILocation(line: 418, column: 9, scope: !159)
!255 = !DILocation(line: 422, column: 9, scope: !159)
!256 = !DILocation(line: 426, column: 9, scope: !159)
!257 = !DILocation(line: 430, column: 9, scope: !159)
!258 = !DILocation(line: 434, column: 9, scope: !159)
!259 = !DILocation(line: 438, column: 9, scope: !159)
!260 = !DILocation(line: 441, column: 5, scope: !159)
!261 = !DILocation(line: 441, scope: !159)
!262 = !DILocation(line: 445, column: 9, scope: !159)
!263 = !DILocation(line: 449, column: 9, scope: !159)
!264 = !DILocation(line: 467, column: 5, scope: !159)
!265 = !DILocation(line: 467, scope: !159)
!266 = !DILocation(line: 469, column: 16, scope: !159)
!267 = !DILocation(line: 489, column: 9, scope: !159)
!268 = !DILocation(line: 492, column: 5, scope: !159)
!269 = !DILocation(line: 492, scope: !159)
!270 = !DILocation(line: 493, column: 5, scope: !159)
!271 = !DILocation(line: 493, scope: !159)
!272 = !DILocation(line: 497, column: 5, scope: !159)
!273 = !DILocation(line: 497, scope: !159)
!274 = !DILocation(line: 504, column: 25, scope: !159)
!275 = !DILocation(line: 514, column: 29, scope: !159)
!276 = !DILocation(line: 521, column: 5, scope: !159)
!277 = !DILocation(line: 521, scope: !159)
!278 = !DILocation(line: 522, column: 5, scope: !159)
!279 = !DILocation(line: 522, scope: !159)
!280 = !DILocation(line: 501, column: 25, scope: !159)
!281 = !DILocation(line: 508, column: 25, scope: !159)
!282 = !DILocation(line: 511, column: 29, scope: !159)
!283 = !DILocation(line: 536, column: 9, scope: !159)
!284 = !DILocation(line: 536, scope: !159)
!285 = !DILocation(line: 538, column: 9, scope: !159)
!286 = !DILocation(line: 538, scope: !159)
!287 = !DILocation(line: 539, column: 9, scope: !159)
!288 = !DILocation(line: 539, scope: !159)
!289 = !DILocation(line: 540, column: 9, scope: !159)
!290 = !DILocation(line: 540, scope: !159)
!291 = !DILocation(line: 541, column: 9, scope: !159)
!292 = !DILocation(line: 541, scope: !159)
!293 = !DILocation(line: 566, column: 9, scope: !159)
!294 = !DILocation(line: 543, column: 13, scope: !159)
!295 = !DILocation(line: 543, scope: !159)
!296 = !DILocation(line: 544, column: 13, scope: !159)
!297 = !DILocation(line: 546, column: 20, scope: !159)
!298 = !DILocation(line: 552, column: 9, scope: !159)
!299 = !DILocation(line: 552, scope: !159)
!300 = !DILocation(line: 554, column: 9, scope: !159)
!301 = !DILocation(line: 554, scope: !159)
!302 = !DILocation(line: 556, column: 9, scope: !159)
!303 = !DILocation(line: 556, scope: !159)
!304 = !DILocation(line: 571, column: 9, scope: !159)
!305 = !DILocation(line: 571, scope: !159)
!306 = !DILocation(line: 573, column: 9, scope: !159)
!307 = !DILocation(line: 573, scope: !159)
!308 = !DILocation(line: 575, column: 9, scope: !159)
!309 = !DILocation(line: 575, scope: !159)
!310 = !DILocation(line: 576, column: 9, scope: !159)
!311 = !DILocation(line: 576, scope: !159)
!312 = !DILocation(line: 667, column: 9, scope: !159)
!313 = !DILocation(line: 578, column: 13, scope: !159)
!314 = !DILocation(line: 578, scope: !159)
!315 = !DILocation(line: 579, column: 13, scope: !159)
!316 = !DILocation(line: 581, column: 20, scope: !159)
!317 = !DILocation(line: 588, column: 9, scope: !159)
!318 = !DILocation(line: 588, scope: !159)
!319 = !DILocation(line: 589, column: 9, scope: !159)
!320 = !DILocation(line: 589, scope: !159)
!321 = !DILocation(line: 590, column: 9, scope: !159)
!322 = !DILocation(line: 590, scope: !159)
!323 = !DILocation(line: 591, column: 9, scope: !159)
!324 = !DILocation(line: 591, scope: !159)
!325 = !DILocation(line: 592, column: 9, scope: !159)
!326 = !DILocation(line: 592, scope: !159)
!327 = !DILocation(line: 593, column: 9, scope: !159)
!328 = !DILocation(line: 594, column: 13, scope: !159)
!329 = !DILocation(line: 594, scope: !159)
!330 = !DILocation(line: 621, column: 16, scope: !159)
!331 = !DILocation(line: 627, column: 9, scope: !159)
!332 = !DILocation(line: 627, scope: !159)
!333 = !DILocation(line: 628, column: 9, scope: !159)
!334 = !DILocation(line: 628, scope: !159)
!335 = !DILocation(line: 629, column: 12, scope: !159)
!336 = !DILocation(line: 630, column: 9, scope: !159)
!337 = !DILocation(line: 604, column: 33, scope: !159)
!338 = !DILocation(line: 600, column: 21, scope: !159)
!339 = !DILocation(line: 600, scope: !159)
!340 = !DILocation(line: 601, column: 21, scope: !159)
!341 = !DILocation(line: 601, scope: !159)
!342 = !DILocation(line: 602, column: 30, scope: !159)
!343 = !DILocation(line: 603, column: 34, scope: !159)
!344 = !DILocation(line: 631, column: 13, scope: !159)
!345 = !DILocation(line: 631, scope: !159)
!346 = !DILocation(line: 653, column: 16, scope: !159)
!347 = !DILocation(line: 636, column: 41, scope: !159)
!348 = !DILocation(line: 635, column: 37, scope: !159)
!349 = !DILocation(line: 671, column: 9, scope: !159)
!350 = !DILocation(line: 671, scope: !159)
!351 = !DILocation(line: 672, column: 9, scope: !159)
!352 = !DILocation(line: 672, scope: !159)
!353 = !DILocation(line: 680, column: 9, scope: !159)
!354 = !DILocation(line: 680, scope: !159)
!355 = !DILocation(line: 681, column: 9, scope: !159)
!356 = !DILocation(line: 681, scope: !159)
!357 = !DILocation(line: 683, column: 9, scope: !159)
!358 = !DILocation(line: 683, scope: !159)
!359 = !DILocation(line: 684, column: 9, scope: !159)
!360 = !DILocation(line: 684, scope: !159)
!361 = !DILocation(line: 685, column: 9, scope: !159)
!362 = !DILocation(line: 704, column: 16, scope: !159)
!363 = !DILocation(line: 686, column: 13, scope: !159)
!364 = !DILocation(line: 686, scope: !159)
!365 = !DILocation(line: 714, column: 9, scope: !159)
!366 = !DILocation(line: 714, scope: !159)
!367 = !DILocation(line: 715, column: 9, scope: !159)
!368 = !DILocation(line: 715, scope: !159)
!369 = !DILocation(line: 718, column: 9, scope: !159)
!370 = !DILocation(line: 718, scope: !159)
!371 = !DILocation(line: 719, column: 9, scope: !159)
!372 = !DILocation(line: 719, scope: !159)
!373 = !DILocation(line: 741, column: 9, scope: !159)
!374 = !DILocation(line: 749, column: 5, scope: !159)
!375 = !DILocation(line: 749, scope: !159)
!376 = !DILocation(line: 750, column: 5, scope: !159)
!377 = !DILocation(line: 750, scope: !159)
!378 = !DILocation(line: 721, column: 13, scope: !159)
!379 = !DILocation(line: 721, scope: !159)
!380 = !DILocation(line: 722, column: 13, scope: !159)
!381 = !DILocation(line: 725, column: 20, scope: !159)
!382 = !DILocation(line: 728, column: 9, scope: !159)
!383 = !DILocation(line: 728, scope: !159)
!384 = !DILocation(line: 729, column: 9, scope: !159)
!385 = !DILocation(line: 729, scope: !159)
!386 = !DILocation(line: 723, column: 17, scope: !159)
!387 = !DILocation(line: 723, scope: !159)
!388 = !DILocation(line: 731, column: 13, scope: !159)
!389 = !DILocation(line: 731, scope: !159)
!390 = !DILocation(line: 732, column: 13, scope: !159)
!391 = !DILocation(line: 735, column: 20, scope: !159)
!392 = !DILocation(line: 733, column: 17, scope: !159)
!393 = !DILocation(line: 733, scope: !159)
!394 = !DILocation(line: 752, column: 17, scope: !159)
!395 = !DILocation(line: 753, column: 22, scope: !159)
!396 = !DILocation(line: 756, column: 17, scope: !159)
!397 = !DILocation(line: 757, column: 22, scope: !159)
!398 = !DILocation(line: 766, column: 9, scope: !159)
!399 = !DILocation(line: 766, scope: !159)
!400 = !DILocation(line: 767, column: 9, scope: !159)
!401 = !DILocation(line: 767, scope: !159)
!402 = !DILocation(line: 769, column: 9, scope: !159)
!403 = !DILocation(line: 769, scope: !159)
!404 = !DILocation(line: 770, column: 9, scope: !159)
!405 = !DILocation(line: 770, scope: !159)
!406 = !DILocation(line: 850, column: 13, scope: !159)
!407 = !DILocation(line: 874, column: 5, scope: !159)
!408 = !DILocation(line: 874, scope: !159)
!409 = !DILocation(line: 875, column: 5, scope: !159)
!410 = !DILocation(line: 875, scope: !159)
!411 = !DILocation(line: 772, column: 13, scope: !159)
!412 = !DILocation(line: 772, scope: !159)
!413 = !DILocation(line: 773, column: 13, scope: !159)
!414 = !DILocation(line: 775, column: 20, scope: !159)
!415 = !DILocation(line: 791, column: 13, scope: !159)
!416 = !DILocation(line: 791, scope: !159)
!417 = !DILocation(line: 792, column: 13, scope: !159)
!418 = !DILocation(line: 792, scope: !159)
!419 = !DILocation(line: 793, column: 13, scope: !159)
!420 = !DILocation(line: 793, scope: !159)
!421 = !DILocation(line: 794, column: 13, scope: !159)
!422 = !DILocation(line: 794, scope: !159)
!423 = !DILocation(line: 795, column: 13, scope: !159)
!424 = !DILocation(line: 795, scope: !159)
!425 = !DILocation(line: 796, column: 13, scope: !159)
!426 = !DILocation(line: 796, scope: !159)
!427 = !DILocation(line: 797, column: 13, scope: !159)
!428 = !DILocation(line: 797, scope: !159)
!429 = !DILocation(line: 798, column: 13, scope: !159)
!430 = !DILocation(line: 798, scope: !159)
!431 = !DILocation(line: 799, column: 13, scope: !159)
!432 = !DILocation(line: 799, scope: !159)
!433 = !DILocation(line: 800, column: 13, scope: !159)
!434 = !DILocation(line: 800, scope: !159)
!435 = !DILocation(line: 801, column: 13, scope: !159)
!436 = !DILocation(line: 801, scope: !159)
!437 = !DILocation(line: 802, column: 13, scope: !159)
!438 = !DILocation(line: 803, column: 17, scope: !159)
!439 = !DILocation(line: 803, scope: !159)
!440 = !DILocation(line: 823, column: 20, scope: !159)
!441 = !DILocation(line: 836, column: 13, scope: !159)
!442 = !DILocation(line: 836, scope: !159)
!443 = !DILocation(line: 837, column: 13, scope: !159)
!444 = !DILocation(line: 837, scope: !159)
!445 = !DILocation(line: 844, column: 13, scope: !159)
!446 = !DILocation(line: 844, scope: !159)
!447 = !DILocation(line: 845, column: 13, scope: !159)
!448 = !DILocation(line: 845, scope: !159)
!449 = !DILocation(line: 849, column: 13, scope: !159)
!450 = !DILocation(line: 849, scope: !159)
!451 = !DILocation(line: 850, scope: !159)
!452 = !DILocation(line: 816, column: 40, scope: !159)
!453 = !DILocation(line: 808, column: 38, scope: !159)
!454 = !DILocation(line: 809, column: 42, scope: !159)
!455 = !DILocation(line: 810, column: 41, scope: !159)
!456 = !DILocation(line: 811, column: 45, scope: !159)
!457 = !DILocation(line: 812, column: 46, scope: !159)
!458 = !DILocation(line: 813, column: 43, scope: !159)
!459 = !DILocation(line: 814, column: 43, scope: !159)
!460 = !DILocation(line: 815, column: 46, scope: !159)
!461 = !DILocation(line: 877, column: 23, scope: !159)
!462 = !DILocation(line: 878, column: 25, scope: !159)
!463 = !DILocation(line: 885, column: 9, scope: !159)
!464 = !DILocation(line: 885, scope: !159)
!465 = !DILocation(line: 899, column: 5, scope: !159)
!466 = !DILocation(line: 899, scope: !159)
!467 = !DILocation(line: 913, column: 9, scope: !159)
!468 = !DILocation(line: 947, column: 13, scope: !159)
!469 = !DILocation(line: 907, column: 9, scope: !159)
!470 = !DILocation(line: 907, scope: !159)
!471 = !DILocation(line: 913, scope: !159)
!472 = !DILocation(line: 929, column: 9, scope: !159)
!473 = !DILocation(line: 923, column: 9, scope: !159)
!474 = !DILocation(line: 923, scope: !159)
!475 = !DILocation(line: 929, scope: !159)
!476 = !DILocation(line: 936, column: 9, scope: !159)
!477 = !DILocation(line: 936, scope: !159)
!478 = !DILocation(line: 938, column: 9, scope: !159)
!479 = !DILocation(line: 938, scope: !159)
!480 = !DILocation(line: 945, column: 9, scope: !159)
!481 = !DILocation(line: 945, scope: !159)
!482 = !DILocation(line: 947, scope: !159)

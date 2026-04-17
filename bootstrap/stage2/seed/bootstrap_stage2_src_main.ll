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
@.vstr.6 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--version\00" }>
@.vstr.7 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--help\00" }>
@.vstr.8 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-h\00" }>
@.vstr.9 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-o\00" }>
@.vstr.10 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela: error: -o requires an argument\00" }>
@.vstr.11 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--target\00" }>
@.vstr.12 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --target requires an argument\00" }>
@.vstr.13 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--emit\00" }>
@.vstr.14 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela: error: --emit requires an argument\00" }>
@.vstr.15 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--test\00" }>
@.vstr.16 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"--check\00" }>
@.vstr.17 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--dump-hir\00" }>
@.vstr.18 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--dump-mir\00" }>
@.vstr.19 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"--typed-abi\00" }>
@.vstr.20 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"--no-typed-abi\00" }>
@.vstr.21 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--no-hir\00" }>
@.vstr.22 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"--hir\00" }>
@.vstr.23 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--no-mir\00" }>
@.vstr.24 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"--mir\00" }>
@.vstr.25 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"--test-filter\00" }>
@.vstr.26 = internal constant <{ i64, [48 x i8] }> <{ i64 47, [48 x i8] c"vela: error: --test-filter requires an argument\00" }>
@.vstr.27 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--emit-dir\00" }>
@.vstr.28 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"vela: error: --emit-dir requires an argument\00" }>
@.vstr.29 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.30 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--enable\00" }>
@.vstr.31 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--disable\00" }>
@.vstr.32 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--config\00" }>
@.vstr.33 = internal constant <{ i64, [35 x i8] }> <{ i64 34, [35 x i8] c"vela: error: flag requires a value\00" }>
@.vstr.34 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"vela: error: unknown flag\00" }>
@.vstr.35 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.36 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-o\00" }>
@.vstr.37 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--target\00" }>
@.vstr.38 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--emit\00" }>
@.vstr.39 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"--test-filter\00" }>
@.vstr.40 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--emit-dir\00" }>
@.vstr.41 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--enable\00" }>
@.vstr.42 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--disable\00" }>
@.vstr.43 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"--config\00" }>
@.vstr.44 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"-\00" }>
@.vstr.45 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"vela: [\00" }>
@.vstr.46 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"] compiling \00" }>
@.vstr.47 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"vela: parse error in \00" }>
@.vstr.48 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"vela: error writing \00" }>
@.vstr.49 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"vela: error: --emit-dir requires input files\00" }>
@.vstr.50 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"vela: compiled \00" }>
@.vstr.51 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" files\00" }>
@.vstr.52 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"vela: \00" }>
@.vstr.53 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" errors\00" }>
@.vstr.54 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"vela: done\00" }>
@.vstr.55 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"fmt\00" }>
@.vstr.56 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mod\00" }>
@.vstr.57 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"lint\00" }>
@.vstr.58 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"features\00" }>
@.vstr.59 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"configure\00" }>
@.vstr.60 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"net-test\00" }>
@.vstr.61 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"lsp\00" }>
@.vstr.62 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela 0.11.0 (stage2-t7)\00" }>
@.vstr.63 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.64 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela: error: no input file specified\00" }>
@.vstr.65 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.66 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --test-filter requires --test\00" }>
@.vstr.67 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.68 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"llvm-ir\00" }>
@.vstr.69 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"obj\00" }>
@.vstr.70 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"asm\00" }>
@.vstr.71 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.72 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.73 = internal constant <{ i64, [76 x i8] }> <{ i64 75, [76 x i8] c"vela: error: unsupported emit mode (supported: llvm-ir, obj, asm, hir, mir)\00" }>
@.vstr.74 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.75 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.76 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.77 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.78 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.79 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [1/\00" }>
@.vstr.80 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"] parsing...\00" }>
@.vstr.81 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"vela: parse failed\00" }>
@.vstr.82 = internal constant <{ i64, [37 x i8] }> <{ i64 36, [37 x i8] c"vela: warning: no declarations found\00" }>
@.vstr.83 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"hir\00" }>
@.vstr.84 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"vela: [2/2] lowering to HIR...\00" }>
@.vstr.85 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"vela: HIR lowering failed\00" }>
@.vstr.86 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: HIR lowering complete\00" }>
@.vstr.87 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"HIR summary:\00" }>
@.vstr.88 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"  declarations: \00" }>
@.vstr.89 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"  desugar changes: \00" }>
@.vstr.90 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"mir\00" }>
@.vstr.91 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"vela: [2/4] lowering to HIR...\00" }>
@.vstr.92 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"vela: HIR lowering failed\00" }>
@.vstr.93 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: [3/4] building MIR...\00" }>
@.vstr.94 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela: mir: building fn \00" }>
@.vstr.95 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  mir fn \00" }>
@.vstr.96 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c": blocks=\00" }>
@.vstr.97 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" locals=\00" }>
@.vstr.98 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" stmts=\00" }>
@.vstr.99 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"vela: MIR build complete\00" }>
@.vstr.100 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"vela: [4/4] analyzing CFG...\00" }>
@.vstr.101 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  cfg fn \00" }>
@.vstr.102 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c": reachable=\00" }>
@.vstr.103 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.104 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" loops=\00" }>
@.vstr.105 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"MIR summary:\00" }>
@.vstr.106 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"  functions: \00" }>
@.vstr.107 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"  total blocks: \00" }>
@.vstr.108 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"  total statements: \00" }>
@.vstr.109 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"  total loops: \00" }>
@.vstr.110 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"  reachable blocks: \00" }>
@.vstr.111 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"  mir fn \00" }>
@.vstr.112 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c": blocks=\00" }>
@.vstr.113 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" locals=\00" }>
@.vstr.114 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" stmts=\00" }>
@.vstr.115 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [2/\00" }>
@.vstr.116 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"] type checking...\00" }>
@.vstr.117 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela: type check failed\00" }>
@.vstr.118 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"vela: type check passed\00" }>
@.vstr.119 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [2/\00" }>
@.vstr.120 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"] validating HIR...\00" }>
@.vstr.121 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: HIR validation failed\00" }>
@.vstr.122 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: HIR validation passed\00" }>
@.vstr.123 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"vela: [3/\00" }>
@.vstr.124 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"] analyzing MIR...\00" }>
@.vstr.125 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela: MIR analysis passed (\00" }>
@.vstr.126 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" fns, \00" }>
@.vstr.127 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" blocks, \00" }>
@.vstr.128 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" loops, \00" }>
@.vstr.129 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" dead)\00" }>
@.vstr.130 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"vela: MIR borrows: \00" }>
@.vstr.131 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" total, \00" }>
@.vstr.132 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" mut, \00" }>
@.vstr.133 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" conflicts\00" }>
@.vstr.134 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"vela: MIR escapes: \00" }>
@.vstr.135 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" escaping, \00" }>
@.vstr.136 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c" stack-promotable\00" }>
@.vstr.137 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"vela: MIR lifetime: \00" }>
@.vstr.138 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" violations\00" }>
@.vstr.139 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"vela: MIR scope: \00" }>
@.vstr.140 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c" cross-scope, \00" }>
@.vstr.141 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c" arena locals\00" }>
@.vstr.142 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"vela: [\00" }>
@.vstr.143 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"/\00" }>
@.vstr.144 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"] generating IR...\00" }>
@.vstr.145 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"obj\00" }>
@.vstr.146 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.147 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --emit obj requires -o <file>\00" }>
@.vstr.148 = internal constant <{ i64, [51 x i8] }> <{ i64 50, [51 x i8] c"vela: error: no target machine for object emission\00" }>
@.vstr.149 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"vela: error: failed to emit object file\00" }>
@.vstr.150 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"asm\00" }>
@.vstr.151 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.152 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela: error: --emit asm requires -o <file>\00" }>
@.vstr.153 = internal constant <{ i64, [53 x i8] }> <{ i64 52, [53 x i8] c"vela: error: no target machine for assembly emission\00" }>
@.vstr.154 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"vela: error: failed to emit assembly file\00" }>
@.vstr.155 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.156 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela: error: failed to write output file\00" }>
@.vstr.157 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"vela: done\00" }>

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
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %input_path = load i64, ptr %f.ptr, align 8
  ret i64 %input_path
}

define i64 @CliOptions.__field_set_input_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_input_cstr(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %input_cstr = load i64, ptr %f.ptr, align 8
  ret i64 %input_cstr
}

define i64 @CliOptions.__field_set_input_cstr(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_output_path(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %output_path = load i64, ptr %f.ptr, align 8
  ret i64 %output_path
}

define i64 @CliOptions.__field_set_output_path(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_target_triple(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %target_triple = load i64, ptr %f.ptr, align 8
  ret i64 %target_triple
}

define i64 @CliOptions.__field_set_target_triple(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_emit_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %emit_mode = load i64, ptr %f.ptr, align 8
  ret i64 %emit_mode
}

define i64 @CliOptions.__field_set_emit_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_emit_dir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %emit_dir = load i64, ptr %f.ptr, align 8
  ret i64 %emit_dir
}

define i64 @CliOptions.__field_set_emit_dir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_show_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %show_version = load i64, ptr %f.ptr, align 8
  ret i64 %show_version
}

define i64 @CliOptions.__field_set_show_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_show_help(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  %show_help = load i64, ptr %f.ptr, align 8
  ret i64 %show_help
}

define i64 @CliOptions.__field_set_show_help(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 7
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_test_mode(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  %test_mode = load i64, ptr %f.ptr, align 8
  ret i64 %test_mode
}

define i64 @CliOptions.__field_set_test_mode(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 8
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_test_filter(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  %test_filter = load i64, ptr %f.ptr, align 8
  ret i64 %test_filter
}

define i64 @CliOptions.__field_set_test_filter(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 9
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_check_only(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  %check_only = load i64, ptr %f.ptr, align 8
  ret i64 %check_only
}

define i64 @CliOptions.__field_set_check_only(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 10
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_dump_hir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  %dump_hir = load i64, ptr %f.ptr, align 8
  ret i64 %dump_hir
}

define i64 @CliOptions.__field_set_dump_hir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 11
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_dump_mir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  %dump_mir = load i64, ptr %f.ptr, align 8
  ret i64 %dump_mir
}

define i64 @CliOptions.__field_set_dump_mir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 12
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_typed_abi(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  %typed_abi = load i64, ptr %f.ptr, align 8
  ret i64 %typed_abi
}

define i64 @CliOptions.__field_set_typed_abi(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 13
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_enable_hir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  %enable_hir = load i64, ptr %f.ptr, align 8
  ret i64 %enable_hir
}

define i64 @CliOptions.__field_set_enable_hir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 14
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_enable_mir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15
  %enable_mir = load i64, ptr %f.ptr, align 8
  ret i64 %enable_mir
}

define i64 @CliOptions.__field_set_enable_mir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 15
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @CliOptions.__field_get_no_mir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16
  %no_mir = load i64, ptr %f.ptr, align 8
  ret i64 %no_mir
}

define i64 @CliOptions.__field_set_no_mir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 16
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
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !12
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field, align 8, !dbg !12
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !12
  store i64 0, ptr %field1, align 8, !dbg !12
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field2, align 8, !dbg !12
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !12
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), ptr %field4, align 8, !dbg !12
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), ptr %field5, align 8, !dbg !12
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !12
  store i64 0, ptr %field6, align 8, !dbg !12
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 7, !dbg !12
  store i64 0, ptr %field7, align 8, !dbg !12
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 8, !dbg !12
  store i64 0, ptr %field8, align 8, !dbg !12
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 9, !dbg !12
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !12
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 10, !dbg !12
  store i64 0, ptr %field10, align 8, !dbg !12
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 11, !dbg !12
  store i64 0, ptr %field11, align 8, !dbg !12
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 12, !dbg !12
  store i64 0, ptr %field12, align 8, !dbg !12
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 13, !dbg !12
  store i64 1, ptr %field13, align 8, !dbg !12
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 14, !dbg !12
  store i64 1, ptr %field14, align 8, !dbg !12
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 15, !dbg !12
  store i64 1, ptr %field15, align 8, !dbg !12
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 16, !dbg !12
  store i64 0, ptr %field16, align 8, !dbg !12
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !12
  store i64 %struct.i64, ptr %opts, align 8, !dbg !12
    #dbg_declare(ptr %opts, !8, !DIExpression(), !13)
  %i = alloca i64, align 8, !dbg !14
  store i64 1, ptr %i, align 8, !dbg !14
    #dbg_declare(ptr %i, !10, !DIExpression(), !15)
  br label %while.cond, !dbg !16

while.cond:                                       ; preds = %merge355, %merge340, %merge297, %merge269, %then244, %then227, %then214, %then197, %then184, %then171, %then158, %then145, %then132, %then119, %merge103, %merge75, %merge49, %entry
  %i17 = load i64, ptr %i, align 8, !dbg !16
  %argc18 = load i64, ptr %argc, align 8, !dbg !16
  %lt = icmp slt i64 %i17, %argc18, !dbg !16
  %lt.i64 = zext i1 %lt to i64, !dbg !16
  %cond = trunc i64 %lt.i64 to i1, !dbg !16
  br i1 %cond, label %while.body, label %while.end, !dbg !16

while.body:                                       ; preds = %while.cond
  %i19 = load i64, ptr %i, align 8, !dbg !17
  %a.i32 = trunc i64 %i19 to i32, !dbg !17
  %call = call ptr @make_arg_string(i32 %a.i32), !dbg !17
  %r.nat = ptrtoint ptr %call to i64, !dbg !17
  %arg = alloca i64, align 8, !dbg !17
  store i64 %r.nat, ptr %arg, align 8, !dbg !17
    #dbg_declare(ptr %arg, !11, !DIExpression(), !18)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64)), !dbg !17
  %cond20 = trunc i64 %streq to i1, !dbg !17
  br i1 %cond20, label %then, label %else, !dbg !17

while.end:                                        ; preds = %while.cond
  %opts371 = load ptr, ptr %opts, align 8, !dbg !19
  %v.i64372 = ptrtoint ptr %opts371 to i64, !dbg !19
  %ret.ptr373 = inttoptr i64 %v.i64372 to ptr, !dbg !19
  ret ptr %ret.ptr373, !dbg !19

then:                                             ; preds = %while.body
  %opts21 = load ptr, ptr %opts, align 8, !dbg !20
  %v.i64 = ptrtoint ptr %opts21 to i64, !dbg !20
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !20
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !20
  store i64 1, ptr %field22, align 8, !dbg !20
  %opts23 = load ptr, ptr %opts, align 8, !dbg !21
  %v.i6424 = ptrtoint ptr %opts23 to i64, !dbg !21
  %ret.ptr = inttoptr i64 %v.i6424 to ptr, !dbg !21
  ret ptr %ret.ptr, !dbg !21

else:                                             ; preds = %while.body
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %streq25 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !21
  %or.l = trunc i64 %streq25 to i1, !dbg !21
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !21

or.rhs:                                           ; preds = %merge
  %streq26 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !21
  br label %or.merge, !dbg !21

or.merge:                                         ; preds = %or.rhs, %merge
  %or = phi i64 [ 1, %merge ], [ %streq26, %or.rhs ], !dbg !21
  %cond27 = trunc i64 %or to i1, !dbg !21
  br i1 %cond27, label %then28, label %else29, !dbg !21

then28:                                           ; preds = %or.merge
  %opts31 = load ptr, ptr %opts, align 8, !dbg !22
  %v.i6432 = ptrtoint ptr %opts31 to i64, !dbg !22
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !22
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 7, !dbg !22
  store i64 1, ptr %field34, align 8, !dbg !22
  %opts35 = load ptr, ptr %opts, align 8, !dbg !23
  %v.i6436 = ptrtoint ptr %opts35 to i64, !dbg !23
  %ret.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !23
  ret ptr %ret.ptr37, !dbg !23

else29:                                           ; preds = %or.merge
  br label %merge30, !dbg !23

merge30:                                          ; preds = %else29
  %streq38 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64)), !dbg !23
  %cond39 = trunc i64 %streq38 to i1, !dbg !23
  br i1 %cond39, label %then40, label %else41, !dbg !23

then40:                                           ; preds = %merge30
  %i43 = load i64, ptr %i, align 8, !dbg !24
  %add = add i64 %i43, 1, !dbg !24
  store i64 %add, ptr %i, align 8, !dbg !24
  %i44 = load i64, ptr %i, align 8, !dbg !24
  %argc45 = load i64, ptr %argc, align 8, !dbg !24
  %ge = icmp sge i64 %i44, %argc45, !dbg !24
  %ge.i64 = zext i1 %ge to i64, !dbg !24
  %cond46 = trunc i64 %ge.i64 to i1, !dbg !24
  br i1 %cond46, label %then47, label %else48, !dbg !24

else41:                                           ; preds = %merge30
  br label %merge42, !dbg !25

merge42:                                          ; preds = %else41, %post.cont
  %ifval60 = phi i64 [ 0, %post.cont ], [ 0, %else41 ], !dbg !25
  %streq61 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !25
  %cond62 = trunc i64 %streq61 to i1, !dbg !25
  br i1 %cond62, label %then63, label %else64, !dbg !25

then47:                                           ; preds = %then40
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr)), !dbg !24
  call void @__libc_exit(i32 1), !dbg !24
  br label %merge49, !dbg !24

else48:                                           ; preds = %then40
  br label %merge49, !dbg !24

merge49:                                          ; preds = %else48, %then47
  %ifval = phi i64 [ 0, %then47 ], [ 0, %else48 ], !dbg !24
  %i50 = load i64, ptr %i, align 8, !dbg !26
  %a.i3251 = trunc i64 %i50 to i32, !dbg !26
  %call52 = call ptr @make_arg_string(i32 %a.i3251), !dbg !26
  %r.nat53 = ptrtoint ptr %call52 to i64, !dbg !26
  %opts54 = load ptr, ptr %opts, align 8, !dbg !26
  %v.i6455 = ptrtoint ptr %opts54 to i64, !dbg !26
  %s.ptr56 = inttoptr i64 %v.i6455 to ptr, !dbg !26
  %field57 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr56, i32 0, i32 2, !dbg !26
  store i64 %r.nat53, ptr %field57, align 8, !dbg !26
  %i58 = load i64, ptr %i, align 8, !dbg !27
  %add59 = add i64 %i58, 1, !dbg !27
  store i64 %add59, ptr %i, align 8, !dbg !27
  br label %while.cond, !dbg !25

post.cont:                                        ; No predecessors!
  br label %merge42, !dbg !25

then63:                                           ; preds = %merge42
  %i66 = load i64, ptr %i, align 8, !dbg !28
  %add67 = add i64 %i66, 1, !dbg !28
  store i64 %add67, ptr %i, align 8, !dbg !28
  %i68 = load i64, ptr %i, align 8, !dbg !28
  %argc69 = load i64, ptr %argc, align 8, !dbg !28
  %ge70 = icmp sge i64 %i68, %argc69, !dbg !28
  %ge.i6471 = zext i1 %ge70 to i64, !dbg !28
  %cond72 = trunc i64 %ge.i6471 to i1, !dbg !28
  br i1 %cond72, label %then73, label %else74, !dbg !28

else64:                                           ; preds = %merge42
  br label %merge65, !dbg !29

merge65:                                          ; preds = %else64, %post.cont87
  %ifval88 = phi i64 [ 0, %post.cont87 ], [ 0, %else64 ], !dbg !29
  %streq89 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !29
  %cond90 = trunc i64 %streq89 to i1, !dbg !29
  br i1 %cond90, label %then91, label %else92, !dbg !29

then73:                                           ; preds = %then63
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr)), !dbg !28
  call void @__libc_exit(i32 1), !dbg !28
  br label %merge75, !dbg !28

else74:                                           ; preds = %then63
  br label %merge75, !dbg !28

merge75:                                          ; preds = %else74, %then73
  %ifval76 = phi i64 [ 0, %then73 ], [ 0, %else74 ], !dbg !28
  %i77 = load i64, ptr %i, align 8, !dbg !30
  %a.i3278 = trunc i64 %i77 to i32, !dbg !30
  %call79 = call ptr @make_arg_string(i32 %a.i3278), !dbg !30
  %r.nat80 = ptrtoint ptr %call79 to i64, !dbg !30
  %opts81 = load ptr, ptr %opts, align 8, !dbg !30
  %v.i6482 = ptrtoint ptr %opts81 to i64, !dbg !30
  %s.ptr83 = inttoptr i64 %v.i6482 to ptr, !dbg !30
  %field84 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 3, !dbg !30
  store i64 %r.nat80, ptr %field84, align 8, !dbg !30
  %i85 = load i64, ptr %i, align 8, !dbg !31
  %add86 = add i64 %i85, 1, !dbg !31
  store i64 %add86, ptr %i, align 8, !dbg !31
  br label %while.cond, !dbg !29

post.cont87:                                      ; No predecessors!
  br label %merge65, !dbg !29

then91:                                           ; preds = %merge65
  %i94 = load i64, ptr %i, align 8, !dbg !32
  %add95 = add i64 %i94, 1, !dbg !32
  store i64 %add95, ptr %i, align 8, !dbg !32
  %i96 = load i64, ptr %i, align 8, !dbg !32
  %argc97 = load i64, ptr %argc, align 8, !dbg !32
  %ge98 = icmp sge i64 %i96, %argc97, !dbg !32
  %ge.i6499 = zext i1 %ge98 to i64, !dbg !32
  %cond100 = trunc i64 %ge.i6499 to i1, !dbg !32
  br i1 %cond100, label %then101, label %else102, !dbg !32

else92:                                           ; preds = %merge65
  br label %merge93, !dbg !33

merge93:                                          ; preds = %else92, %post.cont115
  %ifval116 = phi i64 [ 0, %post.cont115 ], [ 0, %else92 ], !dbg !33
  %streq117 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !33
  %cond118 = trunc i64 %streq117 to i1, !dbg !33
  br i1 %cond118, label %then119, label %else120, !dbg !33

then101:                                          ; preds = %then91
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr)), !dbg !32
  call void @__libc_exit(i32 1), !dbg !32
  br label %merge103, !dbg !32

else102:                                          ; preds = %then91
  br label %merge103, !dbg !32

merge103:                                         ; preds = %else102, %then101
  %ifval104 = phi i64 [ 0, %then101 ], [ 0, %else102 ], !dbg !32
  %i105 = load i64, ptr %i, align 8, !dbg !34
  %a.i32106 = trunc i64 %i105 to i32, !dbg !34
  %call107 = call ptr @make_arg_string(i32 %a.i32106), !dbg !34
  %r.nat108 = ptrtoint ptr %call107 to i64, !dbg !34
  %opts109 = load ptr, ptr %opts, align 8, !dbg !34
  %v.i64110 = ptrtoint ptr %opts109 to i64, !dbg !34
  %s.ptr111 = inttoptr i64 %v.i64110 to ptr, !dbg !34
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 4, !dbg !34
  store i64 %r.nat108, ptr %field112, align 8, !dbg !34
  %i113 = load i64, ptr %i, align 8, !dbg !35
  %add114 = add i64 %i113, 1, !dbg !35
  store i64 %add114, ptr %i, align 8, !dbg !35
  br label %while.cond, !dbg !33

post.cont115:                                     ; No predecessors!
  br label %merge93, !dbg !33

then119:                                          ; preds = %merge93
  %opts122 = load ptr, ptr %opts, align 8, !dbg !36
  %v.i64123 = ptrtoint ptr %opts122 to i64, !dbg !36
  %s.ptr124 = inttoptr i64 %v.i64123 to ptr, !dbg !36
  %field125 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr124, i32 0, i32 8, !dbg !36
  store i64 1, ptr %field125, align 8, !dbg !36
  %i126 = load i64, ptr %i, align 8, !dbg !37
  %add127 = add i64 %i126, 1, !dbg !37
  store i64 %add127, ptr %i, align 8, !dbg !37
  br label %while.cond, !dbg !38

else120:                                          ; preds = %merge93
  br label %merge121, !dbg !38

merge121:                                         ; preds = %else120, %post.cont128
  %ifval129 = phi i64 [ 0, %post.cont128 ], [ 0, %else120 ], !dbg !38
  %streq130 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !38
  %cond131 = trunc i64 %streq130 to i1, !dbg !38
  br i1 %cond131, label %then132, label %else133, !dbg !38

post.cont128:                                     ; No predecessors!
  br label %merge121, !dbg !38

then132:                                          ; preds = %merge121
  %opts135 = load ptr, ptr %opts, align 8, !dbg !39
  %v.i64136 = ptrtoint ptr %opts135 to i64, !dbg !39
  %s.ptr137 = inttoptr i64 %v.i64136 to ptr, !dbg !39
  %field138 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr137, i32 0, i32 10, !dbg !39
  store i64 1, ptr %field138, align 8, !dbg !39
  %i139 = load i64, ptr %i, align 8, !dbg !40
  %add140 = add i64 %i139, 1, !dbg !40
  store i64 %add140, ptr %i, align 8, !dbg !40
  br label %while.cond, !dbg !41

else133:                                          ; preds = %merge121
  br label %merge134, !dbg !41

merge134:                                         ; preds = %else133, %post.cont141
  %ifval142 = phi i64 [ 0, %post.cont141 ], [ 0, %else133 ], !dbg !41
  %streq143 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !41
  %cond144 = trunc i64 %streq143 to i1, !dbg !41
  br i1 %cond144, label %then145, label %else146, !dbg !41

post.cont141:                                     ; No predecessors!
  br label %merge134, !dbg !41

then145:                                          ; preds = %merge134
  %opts148 = load ptr, ptr %opts, align 8, !dbg !42
  %v.i64149 = ptrtoint ptr %opts148 to i64, !dbg !42
  %s.ptr150 = inttoptr i64 %v.i64149 to ptr, !dbg !42
  %field151 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 11, !dbg !42
  store i64 1, ptr %field151, align 8, !dbg !42
  %i152 = load i64, ptr %i, align 8, !dbg !43
  %add153 = add i64 %i152, 1, !dbg !43
  store i64 %add153, ptr %i, align 8, !dbg !43
  br label %while.cond, !dbg !44

else146:                                          ; preds = %merge134
  br label %merge147, !dbg !44

merge147:                                         ; preds = %else146, %post.cont154
  %ifval155 = phi i64 [ 0, %post.cont154 ], [ 0, %else146 ], !dbg !44
  %streq156 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !44
  %cond157 = trunc i64 %streq156 to i1, !dbg !44
  br i1 %cond157, label %then158, label %else159, !dbg !44

post.cont154:                                     ; No predecessors!
  br label %merge147, !dbg !44

then158:                                          ; preds = %merge147
  %opts161 = load ptr, ptr %opts, align 8, !dbg !45
  %v.i64162 = ptrtoint ptr %opts161 to i64, !dbg !45
  %s.ptr163 = inttoptr i64 %v.i64162 to ptr, !dbg !45
  %field164 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr163, i32 0, i32 12, !dbg !45
  store i64 1, ptr %field164, align 8, !dbg !45
  %i165 = load i64, ptr %i, align 8, !dbg !46
  %add166 = add i64 %i165, 1, !dbg !46
  store i64 %add166, ptr %i, align 8, !dbg !46
  br label %while.cond, !dbg !47

else159:                                          ; preds = %merge147
  br label %merge160, !dbg !47

merge160:                                         ; preds = %else159, %post.cont167
  %ifval168 = phi i64 [ 0, %post.cont167 ], [ 0, %else159 ], !dbg !47
  %streq169 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !47
  %cond170 = trunc i64 %streq169 to i1, !dbg !47
  br i1 %cond170, label %then171, label %else172, !dbg !47

post.cont167:                                     ; No predecessors!
  br label %merge160, !dbg !47

then171:                                          ; preds = %merge160
  %opts174 = load ptr, ptr %opts, align 8, !dbg !48
  %v.i64175 = ptrtoint ptr %opts174 to i64, !dbg !48
  %s.ptr176 = inttoptr i64 %v.i64175 to ptr, !dbg !48
  %field177 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr176, i32 0, i32 13, !dbg !48
  store i64 1, ptr %field177, align 8, !dbg !48
  %i178 = load i64, ptr %i, align 8, !dbg !49
  %add179 = add i64 %i178, 1, !dbg !49
  store i64 %add179, ptr %i, align 8, !dbg !49
  br label %while.cond, !dbg !50

else172:                                          ; preds = %merge160
  br label %merge173, !dbg !50

merge173:                                         ; preds = %else172, %post.cont180
  %ifval181 = phi i64 [ 0, %post.cont180 ], [ 0, %else172 ], !dbg !50
  %streq182 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !50
  %cond183 = trunc i64 %streq182 to i1, !dbg !50
  br i1 %cond183, label %then184, label %else185, !dbg !50

post.cont180:                                     ; No predecessors!
  br label %merge173, !dbg !50

then184:                                          ; preds = %merge173
  %opts187 = load ptr, ptr %opts, align 8, !dbg !51
  %v.i64188 = ptrtoint ptr %opts187 to i64, !dbg !51
  %s.ptr189 = inttoptr i64 %v.i64188 to ptr, !dbg !51
  %field190 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr189, i32 0, i32 13, !dbg !51
  store i64 0, ptr %field190, align 8, !dbg !51
  %i191 = load i64, ptr %i, align 8, !dbg !52
  %add192 = add i64 %i191, 1, !dbg !52
  store i64 %add192, ptr %i, align 8, !dbg !52
  br label %while.cond, !dbg !53

else185:                                          ; preds = %merge173
  br label %merge186, !dbg !53

merge186:                                         ; preds = %else185, %post.cont193
  %ifval194 = phi i64 [ 0, %post.cont193 ], [ 0, %else185 ], !dbg !53
  %streq195 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !53
  %cond196 = trunc i64 %streq195 to i1, !dbg !53
  br i1 %cond196, label %then197, label %else198, !dbg !53

post.cont193:                                     ; No predecessors!
  br label %merge186, !dbg !53

then197:                                          ; preds = %merge186
  %opts200 = load ptr, ptr %opts, align 8, !dbg !54
  %v.i64201 = ptrtoint ptr %opts200 to i64, !dbg !54
  %s.ptr202 = inttoptr i64 %v.i64201 to ptr, !dbg !54
  %field203 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr202, i32 0, i32 14, !dbg !54
  store i64 0, ptr %field203, align 8, !dbg !54
  %opts204 = load ptr, ptr %opts, align 8, !dbg !55
  %v.i64205 = ptrtoint ptr %opts204 to i64, !dbg !55
  %s.ptr206 = inttoptr i64 %v.i64205 to ptr, !dbg !55
  %field207 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr206, i32 0, i32 15, !dbg !55
  store i64 0, ptr %field207, align 8, !dbg !55
  %i208 = load i64, ptr %i, align 8, !dbg !56
  %add209 = add i64 %i208, 1, !dbg !56
  store i64 %add209, ptr %i, align 8, !dbg !56
  br label %while.cond, !dbg !57

else198:                                          ; preds = %merge186
  br label %merge199, !dbg !57

merge199:                                         ; preds = %else198, %post.cont210
  %ifval211 = phi i64 [ 0, %post.cont210 ], [ 0, %else198 ], !dbg !57
  %streq212 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !57
  %cond213 = trunc i64 %streq212 to i1, !dbg !57
  br i1 %cond213, label %then214, label %else215, !dbg !57

post.cont210:                                     ; No predecessors!
  br label %merge199, !dbg !57

then214:                                          ; preds = %merge199
  %opts217 = load ptr, ptr %opts, align 8, !dbg !58
  %v.i64218 = ptrtoint ptr %opts217 to i64, !dbg !58
  %s.ptr219 = inttoptr i64 %v.i64218 to ptr, !dbg !58
  %field220 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr219, i32 0, i32 14, !dbg !58
  store i64 1, ptr %field220, align 8, !dbg !58
  %i221 = load i64, ptr %i, align 8, !dbg !59
  %add222 = add i64 %i221, 1, !dbg !59
  store i64 %add222, ptr %i, align 8, !dbg !59
  br label %while.cond, !dbg !60

else215:                                          ; preds = %merge199
  br label %merge216, !dbg !60

merge216:                                         ; preds = %else215, %post.cont223
  %ifval224 = phi i64 [ 0, %post.cont223 ], [ 0, %else215 ], !dbg !60
  %streq225 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !60
  %cond226 = trunc i64 %streq225 to i1, !dbg !60
  br i1 %cond226, label %then227, label %else228, !dbg !60

post.cont223:                                     ; No predecessors!
  br label %merge216, !dbg !60

then227:                                          ; preds = %merge216
  %opts230 = load ptr, ptr %opts, align 8, !dbg !61
  %v.i64231 = ptrtoint ptr %opts230 to i64, !dbg !61
  %s.ptr232 = inttoptr i64 %v.i64231 to ptr, !dbg !61
  %field233 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr232, i32 0, i32 16, !dbg !61
  store i64 1, ptr %field233, align 8, !dbg !61
  %opts234 = load ptr, ptr %opts, align 8, !dbg !62
  %v.i64235 = ptrtoint ptr %opts234 to i64, !dbg !62
  %s.ptr236 = inttoptr i64 %v.i64235 to ptr, !dbg !62
  %field237 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr236, i32 0, i32 15, !dbg !62
  store i64 0, ptr %field237, align 8, !dbg !62
  %i238 = load i64, ptr %i, align 8, !dbg !63
  %add239 = add i64 %i238, 1, !dbg !63
  store i64 %add239, ptr %i, align 8, !dbg !63
  br label %while.cond, !dbg !64

else228:                                          ; preds = %merge216
  br label %merge229, !dbg !64

merge229:                                         ; preds = %else228, %post.cont240
  %ifval241 = phi i64 [ 0, %post.cont240 ], [ 0, %else228 ], !dbg !64
  %streq242 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !64
  %cond243 = trunc i64 %streq242 to i1, !dbg !64
  br i1 %cond243, label %then244, label %else245, !dbg !64

post.cont240:                                     ; No predecessors!
  br label %merge229, !dbg !64

then244:                                          ; preds = %merge229
  %opts247 = load ptr, ptr %opts, align 8, !dbg !65
  %v.i64248 = ptrtoint ptr %opts247 to i64, !dbg !65
  %s.ptr249 = inttoptr i64 %v.i64248 to ptr, !dbg !65
  %field250 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr249, i32 0, i32 15, !dbg !65
  store i64 1, ptr %field250, align 8, !dbg !65
  %i251 = load i64, ptr %i, align 8, !dbg !66
  %add252 = add i64 %i251, 1, !dbg !66
  store i64 %add252, ptr %i, align 8, !dbg !66
  br label %while.cond, !dbg !67

else245:                                          ; preds = %merge229
  br label %merge246, !dbg !67

merge246:                                         ; preds = %else245, %post.cont253
  %ifval254 = phi i64 [ 0, %post.cont253 ], [ 0, %else245 ], !dbg !67
  %streq255 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !67
  %cond256 = trunc i64 %streq255 to i1, !dbg !67
  br i1 %cond256, label %then257, label %else258, !dbg !67

post.cont253:                                     ; No predecessors!
  br label %merge246, !dbg !67

then257:                                          ; preds = %merge246
  %i260 = load i64, ptr %i, align 8, !dbg !68
  %add261 = add i64 %i260, 1, !dbg !68
  store i64 %add261, ptr %i, align 8, !dbg !68
  %i262 = load i64, ptr %i, align 8, !dbg !68
  %argc263 = load i64, ptr %argc, align 8, !dbg !68
  %ge264 = icmp sge i64 %i262, %argc263, !dbg !68
  %ge.i64265 = zext i1 %ge264 to i64, !dbg !68
  %cond266 = trunc i64 %ge.i64265 to i1, !dbg !68
  br i1 %cond266, label %then267, label %else268, !dbg !68

else258:                                          ; preds = %merge246
  br label %merge259, !dbg !69

merge259:                                         ; preds = %else258, %post.cont281
  %ifval282 = phi i64 [ 0, %post.cont281 ], [ 0, %else258 ], !dbg !69
  %streq283 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !69
  %cond284 = trunc i64 %streq283 to i1, !dbg !69
  br i1 %cond284, label %then285, label %else286, !dbg !69

then267:                                          ; preds = %then257
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [48 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64) to ptr)), !dbg !68
  call void @__libc_exit(i32 1), !dbg !68
  br label %merge269, !dbg !68

else268:                                          ; preds = %then257
  br label %merge269, !dbg !68

merge269:                                         ; preds = %else268, %then267
  %ifval270 = phi i64 [ 0, %then267 ], [ 0, %else268 ], !dbg !68
  %i271 = load i64, ptr %i, align 8, !dbg !70
  %a.i32272 = trunc i64 %i271 to i32, !dbg !70
  %call273 = call ptr @make_arg_string(i32 %a.i32272), !dbg !70
  %r.nat274 = ptrtoint ptr %call273 to i64, !dbg !70
  %opts275 = load ptr, ptr %opts, align 8, !dbg !70
  %v.i64276 = ptrtoint ptr %opts275 to i64, !dbg !70
  %s.ptr277 = inttoptr i64 %v.i64276 to ptr, !dbg !70
  %field278 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr277, i32 0, i32 9, !dbg !70
  store i64 %r.nat274, ptr %field278, align 8, !dbg !70
  %i279 = load i64, ptr %i, align 8, !dbg !71
  %add280 = add i64 %i279, 1, !dbg !71
  store i64 %add280, ptr %i, align 8, !dbg !71
  br label %while.cond, !dbg !69

post.cont281:                                     ; No predecessors!
  br label %merge259, !dbg !69

then285:                                          ; preds = %merge259
  %i288 = load i64, ptr %i, align 8, !dbg !72
  %add289 = add i64 %i288, 1, !dbg !72
  store i64 %add289, ptr %i, align 8, !dbg !72
  %i290 = load i64, ptr %i, align 8, !dbg !72
  %argc291 = load i64, ptr %argc, align 8, !dbg !72
  %ge292 = icmp sge i64 %i290, %argc291, !dbg !72
  %ge.i64293 = zext i1 %ge292 to i64, !dbg !72
  %cond294 = trunc i64 %ge.i64293 to i1, !dbg !72
  br i1 %cond294, label %then295, label %else296, !dbg !72

else286:                                          ; preds = %merge259
  br label %merge287, !dbg !73

merge287:                                         ; preds = %else286, %post.cont309
  %ifval310 = phi i64 [ 0, %post.cont309 ], [ 0, %else286 ], !dbg !73
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !73
  %call311 = call i1 @starts_with(ptr %a.ptr, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64) to ptr)), !dbg !73
  %p.nat312 = zext i1 %call311 to i64, !dbg !73
  %cond313 = trunc i64 %p.nat312 to i1, !dbg !73
  br i1 %cond313, label %then314, label %else315, !dbg !73

then295:                                          ; preds = %then285
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64) to ptr)), !dbg !72
  call void @__libc_exit(i32 1), !dbg !72
  br label %merge297, !dbg !72

else296:                                          ; preds = %then285
  br label %merge297, !dbg !72

merge297:                                         ; preds = %else296, %then295
  %ifval298 = phi i64 [ 0, %then295 ], [ 0, %else296 ], !dbg !72
  %i299 = load i64, ptr %i, align 8, !dbg !74
  %a.i32300 = trunc i64 %i299 to i32, !dbg !74
  %call301 = call ptr @make_arg_string(i32 %a.i32300), !dbg !74
  %r.nat302 = ptrtoint ptr %call301 to i64, !dbg !74
  %opts303 = load ptr, ptr %opts, align 8, !dbg !74
  %v.i64304 = ptrtoint ptr %opts303 to i64, !dbg !74
  %s.ptr305 = inttoptr i64 %v.i64304 to ptr, !dbg !74
  %field306 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr305, i32 0, i32 5, !dbg !74
  store i64 %r.nat302, ptr %field306, align 8, !dbg !74
  %i307 = load i64, ptr %i, align 8, !dbg !75
  %add308 = add i64 %i307, 1, !dbg !75
  store i64 %add308, ptr %i, align 8, !dbg !75
  br label %while.cond, !dbg !73

post.cont309:                                     ; No predecessors!
  br label %merge287, !dbg !73

then314:                                          ; preds = %merge287
  %streq317 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !73
  %or.l318 = trunc i64 %streq317 to i1, !dbg !73
  br i1 %or.l318, label %or.merge320, label %or.rhs319, !dbg !73

else315:                                          ; preds = %merge287
  br label %merge316, !dbg !76

merge316:                                         ; preds = %else315, %merge331
  %ifval346 = phi i64 [ 0, %merge331 ], [ 0, %else315 ], !dbg !76
  %opts347 = load ptr, ptr %opts, align 8, !dbg !76
  %v.i64348 = ptrtoint ptr %opts347 to i64, !dbg !76
  %s.ptr349 = inttoptr i64 %v.i64348 to ptr, !dbg !76
  %field350 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr349, i32 0, i32 0, !dbg !76
  %input_path = load i64, ptr %field350, align 8, !dbg !76
  %streq351 = call i64 @str_eq(i64 %input_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !76
  %cond352 = trunc i64 %streq351 to i1, !dbg !76
  br i1 %cond352, label %then353, label %else354, !dbg !76

or.rhs319:                                        ; preds = %then314
  %streq321 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !73
  br label %or.merge320, !dbg !73

or.merge320:                                      ; preds = %or.rhs319, %then314
  %or322 = phi i64 [ 1, %then314 ], [ %streq321, %or.rhs319 ], !dbg !73
  %or.l323 = trunc i64 %or322 to i1, !dbg !73
  br i1 %or.l323, label %or.merge325, label %or.rhs324, !dbg !73

or.rhs324:                                        ; preds = %or.merge320
  %streq326 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !73
  br label %or.merge325, !dbg !73

or.merge325:                                      ; preds = %or.rhs324, %or.merge320
  %or327 = phi i64 [ 1, %or.merge320 ], [ %streq326, %or.rhs324 ], !dbg !73
  %cond328 = trunc i64 %or327 to i1, !dbg !73
  br i1 %cond328, label %then329, label %else330, !dbg !73

then329:                                          ; preds = %or.merge325
  %i332 = load i64, ptr %i, align 8, !dbg !73
  %add333 = add i64 %i332, 1, !dbg !73
  %argc334 = load i64, ptr %argc, align 8, !dbg !73
  %ge335 = icmp sge i64 %add333, %argc334, !dbg !73
  %ge.i64336 = zext i1 %ge335 to i64, !dbg !73
  %cond337 = trunc i64 %ge.i64336 to i1, !dbg !73
  br i1 %cond337, label %then338, label %else339, !dbg !73

else330:                                          ; preds = %or.merge325
  br label %merge331, !dbg !76

merge331:                                         ; preds = %else330, %post.cont344
  %ifval345 = phi i64 [ 0, %post.cont344 ], [ 0, %else330 ], !dbg !76
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64) to ptr)), !dbg !76
  call void @__libc_exit(i32 1), !dbg !76
  br label %merge316, !dbg !76

then338:                                          ; preds = %then329
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [35 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64) to ptr)), !dbg !73
  call void @__libc_exit(i32 1), !dbg !73
  br label %merge340, !dbg !73

else339:                                          ; preds = %then329
  br label %merge340, !dbg !73

merge340:                                         ; preds = %else339, %then338
  %ifval341 = phi i64 [ 0, %then338 ], [ 0, %else339 ], !dbg !73
  %i342 = load i64, ptr %i, align 8, !dbg !77
  %add343 = add i64 %i342, 2, !dbg !77
  store i64 %add343, ptr %i, align 8, !dbg !77
  br label %while.cond, !dbg !76

post.cont344:                                     ; No predecessors!
  br label %merge331, !dbg !76

then353:                                          ; preds = %merge316
  %opts356 = load ptr, ptr %opts, align 8, !dbg !78
  %v.i64357 = ptrtoint ptr %opts356 to i64, !dbg !78
  %s.ptr358 = inttoptr i64 %v.i64357 to ptr, !dbg !78
  %field359 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr358, i32 0, i32 0, !dbg !78
  store i64 %r.nat, ptr %field359, align 8, !dbg !78
  %i360 = load i64, ptr %i, align 8, !dbg !79
  %a.i32361 = trunc i64 %i360 to i32, !dbg !79
  %call362 = call ptr @__vela_get_arg_cstr(i32 %a.i32361), !dbg !79
  %r.nat363 = ptrtoint ptr %call362 to i64, !dbg !79
  %opts364 = load ptr, ptr %opts, align 8, !dbg !79
  %v.i64365 = ptrtoint ptr %opts364 to i64, !dbg !79
  %s.ptr366 = inttoptr i64 %v.i64365 to ptr, !dbg !79
  %field367 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr366, i32 0, i32 1, !dbg !79
  store i64 %r.nat363, ptr %field367, align 8, !dbg !79
  br label %merge355, !dbg !79

else354:                                          ; preds = %merge316
  br label %merge355, !dbg !79

merge355:                                         ; preds = %else354, %then353
  %ifval368 = phi i64 [ %r.nat363, %then353 ], [ 0, %else354 ], !dbg !79
  %i369 = load i64, ptr %i, align 8, !dbg !80
  %add370 = add i64 %i369, 1, !dbg !80
  store i64 %add370, ptr %i, align 8, !dbg !80
  br label %while.cond, !dbg !80
}

declare noalias ptr @malloc(i32)

declare i64 @str_eq(ptr, ptr)

define internal i1 @is_valued_flag(ptr %0) !dbg !81 {
entry:
  %arg = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %arg, align 8, !dbg !19
  %arg1 = load ptr, ptr %arg, align 8, !dbg !19
  %v.i64 = ptrtoint ptr %arg1 to i64, !dbg !19
  %streq = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !19
  %cond = trunc i64 %streq to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %entry
  ret i1 true, !dbg !82

else:                                             ; preds = %entry
  br label %merge, !dbg !82

merge:                                            ; preds = %else
  %arg2 = load ptr, ptr %arg, align 8, !dbg !82
  %v.i643 = ptrtoint ptr %arg2 to i64, !dbg !82
  %streq4 = call i64 @str_eq(i64 %v.i643, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !82
  %cond5 = trunc i64 %streq4 to i1, !dbg !82
  br i1 %cond5, label %then6, label %else7, !dbg !82

then6:                                            ; preds = %merge
  ret i1 true, !dbg !83

else7:                                            ; preds = %merge
  br label %merge8, !dbg !83

merge8:                                           ; preds = %else7
  %arg9 = load ptr, ptr %arg, align 8, !dbg !83
  %v.i6410 = ptrtoint ptr %arg9 to i64, !dbg !83
  %streq11 = call i64 @str_eq(i64 %v.i6410, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !83
  %cond12 = trunc i64 %streq11 to i1, !dbg !83
  br i1 %cond12, label %then13, label %else14, !dbg !83

then13:                                           ; preds = %merge8
  ret i1 true, !dbg !84

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !84

merge15:                                          ; preds = %else14
  %arg16 = load ptr, ptr %arg, align 8, !dbg !84
  %v.i6417 = ptrtoint ptr %arg16 to i64, !dbg !84
  %streq18 = call i64 @str_eq(i64 %v.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !84
  %cond19 = trunc i64 %streq18 to i1, !dbg !84
  br i1 %cond19, label %then20, label %else21, !dbg !84

then20:                                           ; preds = %merge15
  ret i1 true, !dbg !85

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !85

merge22:                                          ; preds = %else21
  %arg23 = load ptr, ptr %arg, align 8, !dbg !85
  %v.i6424 = ptrtoint ptr %arg23 to i64, !dbg !85
  %streq25 = call i64 @str_eq(i64 %v.i6424, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !85
  %cond26 = trunc i64 %streq25 to i1, !dbg !85
  br i1 %cond26, label %then27, label %else28, !dbg !85

then27:                                           ; preds = %merge22
  ret i1 true, !dbg !86

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !86

merge29:                                          ; preds = %else28
  %arg30 = load ptr, ptr %arg, align 8, !dbg !86
  %v.i6431 = ptrtoint ptr %arg30 to i64, !dbg !86
  %streq32 = call i64 @str_eq(i64 %v.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !86
  %cond33 = trunc i64 %streq32 to i1, !dbg !86
  br i1 %cond33, label %then34, label %else35, !dbg !86

then34:                                           ; preds = %merge29
  ret i1 true, !dbg !87

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !87

merge36:                                          ; preds = %else35
  %arg37 = load ptr, ptr %arg, align 8, !dbg !87
  %v.i6438 = ptrtoint ptr %arg37 to i64, !dbg !87
  %streq39 = call i64 @str_eq(i64 %v.i6438, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !87
  %cond40 = trunc i64 %streq39 to i1, !dbg !87
  br i1 %cond40, label %then41, label %else42, !dbg !87

then41:                                           ; preds = %merge36
  ret i1 true, !dbg !88

else42:                                           ; preds = %merge36
  br label %merge43, !dbg !88

merge43:                                          ; preds = %else42
  %arg44 = load ptr, ptr %arg, align 8, !dbg !88
  %v.i6445 = ptrtoint ptr %arg44 to i64, !dbg !88
  %streq46 = call i64 @str_eq(i64 %v.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !88
  %cond47 = trunc i64 %streq46 to i1, !dbg !88
  br i1 %cond47, label %then48, label %else49, !dbg !88

then48:                                           ; preds = %merge43
  ret i1 true, !dbg !89

else49:                                           ; preds = %merge43
  br label %merge50, !dbg !89

merge50:                                          ; preds = %else49
  ret i1 false, !dbg !90
}

define internal void @compile_multi(i32 %0, ptr %1, ptr %2, i1 %3, i1 %4, ptr %5) !dbg !91 {
entry:
  %argc = alloca i64, align 8, !dbg !90
  %p.nat = sext i32 %0 to i64, !dbg !90
  store i64 %p.nat, ptr %argc, align 8, !dbg !90
  %emit_dir = alloca ptr, align 8, !dbg !90
  store ptr %1, ptr %emit_dir, align 8, !dbg !90
  %triple = alloca ptr, align 8, !dbg !90
  store ptr %2, ptr %triple, align 8, !dbg !90
  %typed_abi = alloca i64, align 8, !dbg !90
  %p.nat1 = zext i1 %3 to i64, !dbg !90
  store i64 %p.nat1, ptr %typed_abi, align 8, !dbg !90
  %test_mode = alloca i64, align 8, !dbg !90
  %p.nat2 = zext i1 %4 to i64, !dbg !90
  store i64 %p.nat2, ptr %test_mode, align 8, !dbg !90
  %test_filter = alloca ptr, align 8, !dbg !90
  store ptr %5, ptr %test_filter, align 8, !dbg !90
  %typed_abi3 = load i64, ptr %typed_abi, align 8, !dbg !90
  %cond = trunc i64 %typed_abi3 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %entry
  call void @abi_set_typed(i64 1), !dbg !90
  br label %merge, !dbg !90

else:                                             ; preds = %entry
  br label %merge, !dbg !90

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !90
  %file_count = alloca i64, align 8, !dbg !107
  store i64 0, ptr %file_count, align 8, !dbg !107
    #dbg_declare(ptr %file_count, !93, !DIExpression(), !108)
  %error_count = alloca i64, align 8, !dbg !109
  store i64 0, ptr %error_count, align 8, !dbg !109
    #dbg_declare(ptr %error_count, !94, !DIExpression(), !110)
  %i = alloca i64, align 8, !dbg !111
  store i64 1, ptr %i, align 8, !dbg !111
    #dbg_declare(ptr %i, !95, !DIExpression(), !112)
  br label %while.cond, !dbg !113

while.cond:                                       ; preds = %merge89, %then47, %then20, %then11, %merge
  %i4 = load i64, ptr %i, align 8, !dbg !113
  %argc5 = load i64, ptr %argc, align 8, !dbg !113
  %lt = icmp slt i64 %i4, %argc5, !dbg !113
  %lt.i64 = zext i1 %lt to i64, !dbg !113
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !113
  br i1 %cond6, label %while.body, label %while.end, !dbg !113

while.body:                                       ; preds = %while.cond
  %i7 = load i64, ptr %i, align 8, !dbg !114
  %a.i32 = trunc i64 %i7 to i32, !dbg !114
  %call = call ptr @make_arg_string(i32 %a.i32), !dbg !114
  %r.nat = ptrtoint ptr %call to i64, !dbg !114
  %arg = alloca i64, align 8, !dbg !114
  store i64 %r.nat, ptr %arg, align 8, !dbg !114
    #dbg_declare(ptr %arg, !96, !DIExpression(), !115)
  %a.ptr = inttoptr i64 %r.nat to ptr, !dbg !114
  %call8 = call i1 @is_valued_flag(ptr %a.ptr), !dbg !114
  %p.nat9 = zext i1 %call8 to i64, !dbg !114
  %cond10 = trunc i64 %p.nat9 to i1, !dbg !114
  br i1 %cond10, label %then11, label %else12, !dbg !114

while.end:                                        ; preds = %while.cond
  %file_count98 = load i64, ptr %file_count, align 8, !dbg !116
  %eq = icmp eq i64 %file_count98, 0, !dbg !116
  %eq.i64 = zext i1 %eq to i64, !dbg !116
  %cond99 = trunc i64 %eq.i64 to i1, !dbg !116
  br i1 %cond99, label %then100, label %else101, !dbg !116

then11:                                           ; preds = %while.body
  %i14 = load i64, ptr %i, align 8, !dbg !117
  %add = add i64 %i14, 2, !dbg !117
  store i64 %add, ptr %i, align 8, !dbg !117
  br label %while.cond, !dbg !118

else12:                                           ; preds = %while.body
  br label %merge13, !dbg !118

merge13:                                          ; preds = %else12, %post.cont
  %ifval15 = phi i64 [ 0, %post.cont ], [ 0, %else12 ], !dbg !118
  %a.ptr16 = inttoptr i64 %r.nat to ptr, !dbg !118
  %call17 = call i1 @starts_with(ptr %a.ptr16, ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64) to ptr)), !dbg !118
  %p.nat18 = zext i1 %call17 to i64, !dbg !118
  %cond19 = trunc i64 %p.nat18 to i1, !dbg !118
  br i1 %cond19, label %then20, label %else21, !dbg !118

post.cont:                                        ; No predecessors!
  br label %merge13, !dbg !118

then20:                                           ; preds = %merge13
  %i23 = load i64, ptr %i, align 8, !dbg !119
  %add24 = add i64 %i23, 1, !dbg !119
  store i64 %add24, ptr %i, align 8, !dbg !119
  br label %while.cond, !dbg !120

else21:                                           ; preds = %merge13
  br label %merge22, !dbg !120

merge22:                                          ; preds = %else21, %post.cont25
  %ifval26 = phi i64 [ 0, %post.cont25 ], [ 0, %else21 ], !dbg !120
  %fpath = alloca i64, align 8, !dbg !121
  store i64 %r.nat, ptr %fpath, align 8, !dbg !121
    #dbg_declare(ptr %fpath, !97, !DIExpression(), !122)
  %i27 = load i64, ptr %i, align 8, !dbg !123
  %a.i3228 = trunc i64 %i27 to i32, !dbg !123
  %call29 = call ptr @__vela_get_arg_cstr(i32 %a.i3228), !dbg !123
  %r.nat30 = ptrtoint ptr %call29 to i64, !dbg !123
  %fcstr = alloca i64, align 8, !dbg !123
  store i64 %r.nat30, ptr %fcstr, align 8, !dbg !123
    #dbg_declare(ptr %fcstr, !98, !DIExpression(), !124)
  %file_count31 = load i64, ptr %file_count, align 8, !dbg !125
  %add32 = add i64 %file_count31, 1, !dbg !125
  store i64 %add32, ptr %file_count, align 8, !dbg !125
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64) to ptr)), !dbg !125
  %file_count33 = load i64, ptr %file_count, align 8, !dbg !125
  %call34 = call ptr @__vela_i64_to_string(i64 %file_count33), !dbg !125
  %r.nat35 = ptrtoint ptr %call34 to i64, !dbg !125
  %a.ptr36 = inttoptr i64 %r.nat35 to ptr, !dbg !125
  call void @eprint(ptr %a.ptr36), !dbg !125
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64) to ptr)), !dbg !125
  %a.ptr37 = inttoptr i64 %r.nat to ptr, !dbg !125
  call void @eprintln(ptr %a.ptr37), !dbg !125
  %call38 = call i64 @read_file(i64 %r.nat30, i64 %r.nat), !dbg !126
  %fsource = alloca i64, align 8, !dbg !126
  store i64 %call38, ptr %fsource, align 8, !dbg !126
    #dbg_declare(ptr %fsource, !99, !DIExpression(), !127)
  %fparser = alloca i64, align 8, !dbg !128
  %call39 = call i64 @Parser.new(i64 %call38, i64 %r.nat), !dbg !128
  store i64 %call39, ptr %fparser, align 8, !dbg !128
    #dbg_declare(ptr %fparser, !100, !DIExpression(), !129)
  %fdecls = alloca i64, align 8, !dbg !130
  %call40 = call i64 @List.new(), !dbg !130
  store i64 %call40, ptr %fdecls, align 8, !dbg !130
    #dbg_declare(ptr %fdecls, !101, !DIExpression(), !131)
  %fparser41 = load i64, ptr %fparser, align 8, !dbg !130
  %fdecls42 = load i64, ptr %fdecls, align 8, !dbg !130
  %call43 = call i64 @Parser.parse_file(i64 %fparser41, i64 %r.nat, i64 %fdecls42), !dbg !130
  %fparser44 = load i64, ptr %fparser, align 8, !dbg !130
  %call45 = call i64 @Parser.error_count(i64 %fparser44), !dbg !130
  %gt = icmp sgt i64 %call45, 0, !dbg !130
  %gt.i64 = zext i1 %gt to i64, !dbg !130
  %cond46 = trunc i64 %gt.i64 to i1, !dbg !130
  br i1 %cond46, label %then47, label %else48, !dbg !130

post.cont25:                                      ; No predecessors!
  br label %merge22, !dbg !120

then47:                                           ; preds = %merge22
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64) to ptr)), !dbg !130
  %a.ptr50 = inttoptr i64 %r.nat to ptr, !dbg !130
  call void @eprintln(ptr %a.ptr50), !dbg !130
  %error_count51 = load i64, ptr %error_count, align 8, !dbg !132
  %add52 = add i64 %error_count51, 1, !dbg !132
  store i64 %add52, ptr %error_count, align 8, !dbg !132
  %i53 = load i64, ptr %i, align 8, !dbg !133
  %add54 = add i64 %i53, 1, !dbg !133
  store i64 %add54, ptr %i, align 8, !dbg !133
  br label %while.cond, !dbg !134

else48:                                           ; preds = %merge22
  br label %merge49, !dbg !134

merge49:                                          ; preds = %else48, %post.cont55
  %ifval56 = phi i64 [ 0, %post.cont55 ], [ 0, %else48 ], !dbg !134
  %fctx = alloca i64, align 8, !dbg !135
  %triple57 = load ptr, ptr %triple, align 8, !dbg !135
  %v.i64 = ptrtoint ptr %triple57 to i64, !dbg !135
  %call58 = call i64 @CodegenCtx.new(i64 %r.nat, i64 %v.i64), !dbg !135
  store i64 %call58, ptr %fctx, align 8, !dbg !135
    #dbg_declare(ptr %fctx, !102, !DIExpression(), !136)
  %test_mode59 = load i64, ptr %test_mode, align 8, !dbg !135
  %cond60 = trunc i64 %test_mode59 to i1, !dbg !135
  br i1 %cond60, label %then61, label %else62, !dbg !135

post.cont55:                                      ; No predecessors!
  br label %merge49, !dbg !134

then61:                                           ; preds = %merge49
  %fctx64 = load i64, ptr %fctx, align 8, !dbg !137
  %fset = call i64 @CodegenCtx.__field_set_test_mode(i64 %fctx64, i64 1), !dbg !137
  %test_filter65 = load ptr, ptr %test_filter, align 8, !dbg !138
  %v.i6466 = ptrtoint ptr %test_filter65 to i64, !dbg !138
  %fctx67 = load i64, ptr %fctx, align 8, !dbg !138
  %fset68 = call i64 @CodegenCtx.__field_set_test_filter(i64 %fctx67, i64 %v.i6466), !dbg !138
  br label %merge63, !dbg !138

else62:                                           ; preds = %merge49
  br label %merge63, !dbg !138

merge63:                                          ; preds = %else62, %then61
  %ifval69 = phi i64 [ %v.i6466, %then61 ], [ 0, %else62 ], !dbg !138
  %fctx70 = load i64, ptr %fctx, align 8, !dbg !138
  %call71 = call i64 @register_all_enum_types(i64 %fctx70), !dbg !138
  %fctx72 = load i64, ptr %fctx, align 8, !dbg !138
  %fdecls73 = load i64, ptr %fdecls, align 8, !dbg !138
  %call74 = call i64 @codegen_decls(i64 %fctx72, i64 %fdecls73), !dbg !138
  %fctx75 = load i64, ptr %fctx, align 8, !dbg !138
  %call76 = call i64 @CodegenCtx.finalize_debug(i64 %fctx75), !dbg !138
  %emit_dir77 = load ptr, ptr %emit_dir, align 8, !dbg !139
  %v.i6478 = ptrtoint ptr %emit_dir77 to i64, !dbg !139
  %call79 = call i64 @make_output_path(i64 %v.i6478, i64 %r.nat), !dbg !139
  %fout = alloca i64, align 8, !dbg !139
  store i64 %call79, ptr %fout, align 8, !dbg !139
    #dbg_declare(ptr %fout, !103, !DIExpression(), !140)
  %fctx80 = load i64, ptr %fctx, align 8, !dbg !141
  %call81 = call i64 @CodegenCtx.get_module(i64 %fctx80), !dbg !141
  %fm = alloca i64, align 8, !dbg !141
  store i64 %call81, ptr %fm, align 8, !dbg !141
    #dbg_declare(ptr %fm, !104, !DIExpression(), !142)
  %call82 = call ptr @__vela_page_alloc(i64 8), !dbg !143
  %r.nat83 = ptrtoint ptr %call82 to i64, !dbg !143
  %ferr = alloca i64, align 8, !dbg !143
  store i64 %r.nat83, ptr %ferr, align 8, !dbg !143
    #dbg_declare(ptr %ferr, !105, !DIExpression(), !144)
  %a.ptr84 = inttoptr i64 %call79 to ptr, !dbg !145
  %call85 = call i64 @LLVMPrintModuleToFile(i64 %call81, ptr %a.ptr84, i64 %r.nat83), !dbg !145
  %frc = alloca i64, align 8, !dbg !145
  store i64 %call85, ptr %frc, align 8, !dbg !145
    #dbg_declare(ptr %frc, !106, !DIExpression(), !146)
  %ne = icmp ne i64 %call85, 0, !dbg !145
  %ne.i64 = zext i1 %ne to i64, !dbg !145
  %cond86 = trunc i64 %ne.i64 to i1, !dbg !145
  br i1 %cond86, label %then87, label %else88, !dbg !145

then87:                                           ; preds = %merge63
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64) to ptr)), !dbg !145
  %a.ptr90 = inttoptr i64 %call79 to ptr, !dbg !145
  call void @eprintln(ptr %a.ptr90), !dbg !145
  %error_count91 = load i64, ptr %error_count, align 8, !dbg !147
  %add92 = add i64 %error_count91, 1, !dbg !147
  store i64 %add92, ptr %error_count, align 8, !dbg !147
  br label %merge89, !dbg !147

else88:                                           ; preds = %merge63
  br label %merge89, !dbg !147

merge89:                                          ; preds = %else88, %then87
  %ifval93 = phi i64 [ %add92, %then87 ], [ 0, %else88 ], !dbg !147
  %fctx94 = load i64, ptr %fctx, align 8, !dbg !147
  %call95 = call i64 @CodegenCtx.dispose(i64 %fctx94), !dbg !147
  %i96 = load i64, ptr %i, align 8, !dbg !116
  %add97 = add i64 %i96, 1, !dbg !116
  store i64 %add97, ptr %i, align 8, !dbg !116
  br label %while.cond, !dbg !116

then100:                                          ; preds = %while.end
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64) to ptr)), !dbg !116
  call void @__libc_exit(i32 1), !dbg !116
  br label %merge102, !dbg !116

else101:                                          ; preds = %while.end
  br label %merge102, !dbg !116

merge102:                                         ; preds = %else101, %then100
  %ifval103 = phi i64 [ 0, %then100 ], [ 0, %else101 ], !dbg !116
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64) to ptr)), !dbg !116
  %file_count104 = load i64, ptr %file_count, align 8, !dbg !116
  %call105 = call ptr @__vela_i64_to_string(i64 %file_count104), !dbg !116
  %r.nat106 = ptrtoint ptr %call105 to i64, !dbg !116
  %a.ptr107 = inttoptr i64 %r.nat106 to ptr, !dbg !116
  call void @eprint(ptr %a.ptr107), !dbg !116
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64) to ptr)), !dbg !116
  %error_count108 = load i64, ptr %error_count, align 8, !dbg !116
  %gt109 = icmp sgt i64 %error_count108, 0, !dbg !116
  %gt.i64110 = zext i1 %gt109 to i64, !dbg !116
  %cond111 = trunc i64 %gt.i64110 to i1, !dbg !116
  br i1 %cond111, label %then112, label %else113, !dbg !116

then112:                                          ; preds = %merge102
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64) to ptr)), !dbg !116
  %error_count115 = load i64, ptr %error_count, align 8, !dbg !116
  %call116 = call ptr @__vela_i64_to_string(i64 %error_count115), !dbg !116
  %r.nat117 = ptrtoint ptr %call116 to i64, !dbg !116
  %a.ptr118 = inttoptr i64 %r.nat117 to ptr, !dbg !116
  call void @eprint(ptr %a.ptr118), !dbg !116
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64) to ptr)), !dbg !116
  call void @__libc_exit(i32 1), !dbg !116
  br label %merge114, !dbg !116

else113:                                          ; preds = %merge102
  br label %merge114, !dbg !116

merge114:                                         ; preds = %else113, %then112
  %ifval119 = phi i64 [ 0, %then112 ], [ 0, %else113 ], !dbg !116
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64) to ptr)), !dbg !116
  ret void, !dbg !116
}

declare i64 @read_file(i64, i64)

declare i64 @Parser.new(i64, i64)

declare i64 @List.new()

declare i64 @Parser.parse_file(i64, i64, i64)

declare i64 @Parser.error_count(i64)

declare i64 @CodegenCtx.new(i64, i64)

declare i64 @CodegenCtx.__field_set_test_mode(i64, i64)

declare i64 @CodegenCtx.__field_set_test_filter(i64, i64)

declare i64 @register_all_enum_types(i64)

declare i64 @codegen_decls(i64, i64)

declare i64 @CodegenCtx.finalize_debug(i64)

declare i64 @make_output_path(i64, i64)

declare i64 @CodegenCtx.get_module(i64)

declare i64 @CodegenCtx.dispose(i64)

define void @__vela_user_main() !dbg !148 {
entry:
  %call = call i32 @__vela_get_argc(), !dbg !237
  %p.nat = sext i32 %call to i64, !dbg !237
  %argc = alloca i64, align 8, !dbg !237
  store i64 %p.nat, ptr %argc, align 8, !dbg !237
    #dbg_declare(ptr %argc, !150, !DIExpression(), !238)
  %lt = icmp slt i64 %p.nat, 2, !dbg !237
  %lt.i64 = zext i1 %lt to i64, !dbg !237
  %cond = trunc i64 %lt.i64 to i1, !dbg !237
  br i1 %cond, label %then, label %else, !dbg !237

then:                                             ; preds = %entry
  %call1 = call i64 @print_usage(), !dbg !237
  call void @__libc_exit(i32 1), !dbg !237
  br label %merge, !dbg !237

else:                                             ; preds = %entry
  br label %merge, !dbg !237

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 0, %then ], [ 0, %else ], !dbg !237
  %call2 = call ptr @make_arg_string(i32 1), !dbg !239
  %r.nat = ptrtoint ptr %call2 to i64, !dbg !239
  %first_arg = alloca i64, align 8, !dbg !239
  store i64 %r.nat, ptr %first_arg, align 8, !dbg !239
    #dbg_declare(ptr %first_arg, !151, !DIExpression(), !240)
  %streq = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !239
  %cond3 = trunc i64 %streq to i1, !dbg !239
  br i1 %cond3, label %then4, label %else5, !dbg !239

then4:                                            ; preds = %merge
  %a.i32 = trunc i64 %p.nat to i32, !dbg !239
  call void @run_fmt(i32 %a.i32), !dbg !239
  ret void, !dbg !241

else5:                                            ; preds = %merge
  br label %merge6, !dbg !241

merge6:                                           ; preds = %else5
  %streq7 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !241
  %cond8 = trunc i64 %streq7 to i1, !dbg !241
  br i1 %cond8, label %then9, label %else10, !dbg !241

then9:                                            ; preds = %merge6
  %a.i3212 = trunc i64 %p.nat to i32, !dbg !241
  call void @run_mod(i32 %a.i3212), !dbg !241
  ret void, !dbg !242

else10:                                           ; preds = %merge6
  br label %merge11, !dbg !242

merge11:                                          ; preds = %else10
  %streq13 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !242
  %cond14 = trunc i64 %streq13 to i1, !dbg !242
  br i1 %cond14, label %then15, label %else16, !dbg !242

then15:                                           ; preds = %merge11
  %a.i3218 = trunc i64 %p.nat to i32, !dbg !242
  call void @run_lint(i32 %a.i3218), !dbg !242
  ret void, !dbg !243

else16:                                           ; preds = %merge11
  br label %merge17, !dbg !243

merge17:                                          ; preds = %else16
  %streq19 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !243
  %cond20 = trunc i64 %streq19 to i1, !dbg !243
  br i1 %cond20, label %then21, label %else22, !dbg !243

then21:                                           ; preds = %merge17
  %a.i3224 = trunc i64 %p.nat to i32, !dbg !243
  call void @run_features(i32 %a.i3224), !dbg !243
  ret void, !dbg !244

else22:                                           ; preds = %merge17
  br label %merge23, !dbg !244

merge23:                                          ; preds = %else22
  %streq25 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !244
  %cond26 = trunc i64 %streq25 to i1, !dbg !244
  br i1 %cond26, label %then27, label %else28, !dbg !244

then27:                                           ; preds = %merge23
  %a.i3230 = trunc i64 %p.nat to i32, !dbg !244
  call void @run_configure(i32 %a.i3230), !dbg !244
  ret void, !dbg !245

else28:                                           ; preds = %merge23
  br label %merge29, !dbg !245

merge29:                                          ; preds = %else28
  %streq31 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !245
  %cond32 = trunc i64 %streq31 to i1, !dbg !245
  br i1 %cond32, label %then33, label %else34, !dbg !245

then33:                                           ; preds = %merge29
  call void @run_net_test(i64 %p.nat), !dbg !245
  ret void, !dbg !246

else34:                                           ; preds = %merge29
  br label %merge35, !dbg !246

merge35:                                          ; preds = %else34
  %streq36 = call i64 @str_eq(i64 %r.nat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !246
  %cond37 = trunc i64 %streq36 to i1, !dbg !246
  br i1 %cond37, label %then38, label %else39, !dbg !246

then38:                                           ; preds = %merge35
  call void @run_lsp(), !dbg !246
  ret void, !dbg !247

else39:                                           ; preds = %merge35
  br label %merge40, !dbg !247

merge40:                                          ; preds = %else39
  %a.i3241 = trunc i64 %p.nat to i32, !dbg !248
  %call42 = call ptr @parse_cli(i32 %a.i3241), !dbg !248
  %r.nat43 = ptrtoint ptr %call42 to i64, !dbg !248
  %opts = alloca i64, align 8, !dbg !248
  store i64 %r.nat43, ptr %opts, align 8, !dbg !248
    #dbg_declare(ptr %opts, !152, !DIExpression(), !249)
  %s.ptr = inttoptr i64 %r.nat43 to ptr, !dbg !248
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !248
  %show_version = load i64, ptr %field, align 8, !dbg !248
  %cond44 = trunc i64 %show_version to i1, !dbg !248
  br i1 %cond44, label %then45, label %else46, !dbg !248

then45:                                           ; preds = %merge40
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64) to ptr)), !dbg !248
  ret void, !dbg !250

else46:                                           ; preds = %merge40
  br label %merge47, !dbg !250

merge47:                                          ; preds = %else46
  %s.ptr48 = inttoptr i64 %r.nat43 to ptr, !dbg !250
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 7, !dbg !250
  %show_help = load i64, ptr %field49, align 8, !dbg !250
  %cond50 = trunc i64 %show_help to i1, !dbg !250
  br i1 %cond50, label %then51, label %else52, !dbg !250

then51:                                           ; preds = %merge47
  %call54 = call i64 @print_usage(), !dbg !250
  ret void, !dbg !251

else52:                                           ; preds = %merge47
  br label %merge53, !dbg !251

merge53:                                          ; preds = %else52
  %s.ptr55 = inttoptr i64 %r.nat43 to ptr, !dbg !251
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 0, !dbg !251
  %input_path = load i64, ptr %field56, align 8, !dbg !251
  %streq57 = call i64 @str_eq(i64 %input_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !251
  %cond58 = trunc i64 %streq57 to i1, !dbg !251
  br i1 %cond58, label %then59, label %else60, !dbg !251

then59:                                           ; preds = %merge53
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64) to ptr)), !dbg !251
  %call62 = call i64 @print_usage(), !dbg !251
  call void @__libc_exit(i32 1), !dbg !251
  br label %merge61, !dbg !251

else60:                                           ; preds = %merge53
  br label %merge61, !dbg !251

merge61:                                          ; preds = %else60, %then59
  %ifval63 = phi i64 [ 0, %then59 ], [ 0, %else60 ], !dbg !251
  %s.ptr64 = inttoptr i64 %r.nat43 to ptr, !dbg !251
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 9, !dbg !251
  %test_filter = load i64, ptr %field65, align 8, !dbg !251
  %streq66 = call i64 @str_eq(i64 %test_filter, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !251
  %strne.cmp = icmp eq i64 %streq66, 0, !dbg !251
  %strne = zext i1 %strne.cmp to i64, !dbg !251
  %cond67 = trunc i64 %strne to i1, !dbg !251
  br i1 %cond67, label %then68, label %else69, !dbg !251

then68:                                           ; preds = %merge61
  %s.ptr71 = inttoptr i64 %r.nat43 to ptr, !dbg !251
  %field72 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr71, i32 0, i32 8, !dbg !251
  %test_mode = load i64, ptr %field72, align 8, !dbg !251
  %not.cmp = icmp eq i64 %test_mode, 0, !dbg !251
  %not = zext i1 %not.cmp to i64, !dbg !251
  %cond73 = trunc i64 %not to i1, !dbg !251
  br i1 %cond73, label %then74, label %else75, !dbg !251

else69:                                           ; preds = %merge61
  br label %merge70, !dbg !251

merge70:                                          ; preds = %else69, %merge76
  %ifval78 = phi i64 [ %ifval77, %merge76 ], [ 0, %else69 ], !dbg !251
  %triple = alloca ptr, align 8, !dbg !252
  %s.ptr79 = inttoptr i64 %r.nat43 to ptr, !dbg !252
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 3, !dbg !252
  %target_triple = load i64, ptr %field80, align 8, !dbg !252
  store i64 %target_triple, ptr %triple, align 8, !dbg !252
    #dbg_declare(ptr %triple, !153, !DIExpression(), !253)
  %triple81 = load ptr, ptr %triple, align 8, !dbg !252
  %v.i64 = ptrtoint ptr %triple81 to i64, !dbg !252
  %streq82 = call i64 @str_eq(i64 %v.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !252
  %cond83 = trunc i64 %streq82 to i1, !dbg !252
  br i1 %cond83, label %then84, label %else85, !dbg !252

then74:                                           ; preds = %then68
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64) to ptr)), !dbg !251
  call void @__libc_exit(i32 1), !dbg !251
  br label %merge76, !dbg !251

else75:                                           ; preds = %then68
  br label %merge76, !dbg !251

merge76:                                          ; preds = %else75, %then74
  %ifval77 = phi i64 [ 0, %then74 ], [ 0, %else75 ], !dbg !251
  br label %merge70, !dbg !251

then84:                                           ; preds = %merge70
  %call87 = call i64 @default_target_triple(), !dbg !254
  store i64 %call87, ptr %triple, align 8, !dbg !254
  br label %merge86, !dbg !254

else85:                                           ; preds = %merge70
  br label %merge86, !dbg !254

merge86:                                          ; preds = %else85, %then84
  %ifval88 = phi i64 [ %call87, %then84 ], [ 0, %else85 ], !dbg !254
  %s.ptr89 = inttoptr i64 %r.nat43 to ptr, !dbg !254
  %field90 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr89, i32 0, i32 4, !dbg !254
  %emit_mode = load i64, ptr %field90, align 8, !dbg !254
  %streq91 = call i64 @str_eq(i64 %emit_mode, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !254
  %strne.cmp92 = icmp eq i64 %streq91, 0, !dbg !254
  %strne93 = zext i1 %strne.cmp92 to i64, !dbg !254
  %cond94 = trunc i64 %strne93 to i1, !dbg !254
  br i1 %cond94, label %then95, label %else96, !dbg !254

then95:                                           ; preds = %merge86
  %s.ptr98 = inttoptr i64 %r.nat43 to ptr, !dbg !254
  %field99 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr98, i32 0, i32 4, !dbg !254
  %emit_mode100 = load i64, ptr %field99, align 8, !dbg !254
  %streq101 = call i64 @str_eq(i64 %emit_mode100, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !254
  %strne.cmp102 = icmp eq i64 %streq101, 0, !dbg !254
  %strne103 = zext i1 %strne.cmp102 to i64, !dbg !254
  %cond104 = trunc i64 %strne103 to i1, !dbg !254
  br i1 %cond104, label %then105, label %else106, !dbg !254

else96:                                           ; preds = %merge86
  br label %merge97, !dbg !254

merge97:                                          ; preds = %else96, %merge107
  %ifval142 = phi i64 [ %ifval141, %merge107 ], [ 0, %else96 ], !dbg !254
  %s.ptr143 = inttoptr i64 %r.nat43 to ptr, !dbg !254
  %field144 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 5, !dbg !254
  %emit_dir = load i64, ptr %field144, align 8, !dbg !254
  %streq145 = call i64 @str_eq(i64 %emit_dir, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !254
  %strne.cmp146 = icmp eq i64 %streq145, 0, !dbg !254
  %strne147 = zext i1 %strne.cmp146 to i64, !dbg !254
  %cond148 = trunc i64 %strne147 to i1, !dbg !254
  br i1 %cond148, label %then149, label %else150, !dbg !254

then105:                                          ; preds = %then95
  %s.ptr108 = inttoptr i64 %r.nat43 to ptr, !dbg !254
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 4, !dbg !254
  %emit_mode110 = load i64, ptr %field109, align 8, !dbg !254
  %streq111 = call i64 @str_eq(i64 %emit_mode110, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !254
  %strne.cmp112 = icmp eq i64 %streq111, 0, !dbg !254
  %strne113 = zext i1 %strne.cmp112 to i64, !dbg !254
  %cond114 = trunc i64 %strne113 to i1, !dbg !254
  br i1 %cond114, label %then115, label %else116, !dbg !254

else106:                                          ; preds = %then95
  br label %merge107, !dbg !254

merge107:                                         ; preds = %else106, %merge117
  %ifval141 = phi i64 [ %ifval140, %merge117 ], [ 0, %else106 ], !dbg !254
  br label %merge97, !dbg !254

then115:                                          ; preds = %then105
  %s.ptr118 = inttoptr i64 %r.nat43 to ptr, !dbg !254
  %field119 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr118, i32 0, i32 4, !dbg !254
  %emit_mode120 = load i64, ptr %field119, align 8, !dbg !254
  %streq121 = call i64 @str_eq(i64 %emit_mode120, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !254
  %strne.cmp122 = icmp eq i64 %streq121, 0, !dbg !254
  %strne123 = zext i1 %strne.cmp122 to i64, !dbg !254
  %cond124 = trunc i64 %strne123 to i1, !dbg !254
  br i1 %cond124, label %then125, label %else126, !dbg !254

else116:                                          ; preds = %then105
  br label %merge117, !dbg !254

merge117:                                         ; preds = %else116, %merge127
  %ifval140 = phi i64 [ %ifval139, %merge127 ], [ 0, %else116 ], !dbg !254
  br label %merge107, !dbg !254

then125:                                          ; preds = %then115
  %s.ptr128 = inttoptr i64 %r.nat43 to ptr, !dbg !254
  %field129 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 4, !dbg !254
  %emit_mode130 = load i64, ptr %field129, align 8, !dbg !254
  %streq131 = call i64 @str_eq(i64 %emit_mode130, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !254
  %strne.cmp132 = icmp eq i64 %streq131, 0, !dbg !254
  %strne133 = zext i1 %strne.cmp132 to i64, !dbg !254
  %cond134 = trunc i64 %strne133 to i1, !dbg !254
  br i1 %cond134, label %then135, label %else136, !dbg !254

else126:                                          ; preds = %then115
  br label %merge127, !dbg !254

merge127:                                         ; preds = %else126, %merge137
  %ifval139 = phi i64 [ %ifval138, %merge137 ], [ 0, %else126 ], !dbg !254
  br label %merge117, !dbg !254

then135:                                          ; preds = %then125
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [76 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64) to ptr)), !dbg !254
  call void @__libc_exit(i32 1), !dbg !254
  br label %merge137, !dbg !254

else136:                                          ; preds = %then125
  br label %merge137, !dbg !254

merge137:                                         ; preds = %else136, %then135
  %ifval138 = phi i64 [ 0, %then135 ], [ 0, %else136 ], !dbg !254
  br label %merge127, !dbg !254

then149:                                          ; preds = %merge97
  %s.ptr152 = inttoptr i64 %r.nat43 to ptr, !dbg !254
  %field153 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr152, i32 0, i32 5, !dbg !254
  %emit_dir154 = load i64, ptr %field153, align 8, !dbg !254
  %triple155 = load ptr, ptr %triple, align 8, !dbg !254
  %v.i64156 = ptrtoint ptr %triple155 to i64, !dbg !254
  %s.ptr157 = inttoptr i64 %r.nat43 to ptr, !dbg !254
  %field158 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr157, i32 0, i32 13, !dbg !254
  %typed_abi = load i64, ptr %field158, align 8, !dbg !254
  %s.ptr159 = inttoptr i64 %r.nat43 to ptr, !dbg !254
  %field160 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr159, i32 0, i32 8, !dbg !254
  %test_mode161 = load i64, ptr %field160, align 8, !dbg !254
  %s.ptr162 = inttoptr i64 %r.nat43 to ptr, !dbg !254
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr162, i32 0, i32 9, !dbg !254
  %test_filter164 = load i64, ptr %field163, align 8, !dbg !254
  %a.i32165 = trunc i64 %p.nat to i32, !dbg !254
  %a.ptr = inttoptr i64 %emit_dir154 to ptr, !dbg !254
  %a.ptr166 = inttoptr i64 %v.i64156 to ptr, !dbg !254
  %a.i1 = trunc i64 %typed_abi to i1, !dbg !254
  %a.i1167 = trunc i64 %test_mode161 to i1, !dbg !254
  %a.ptr168 = inttoptr i64 %test_filter164 to ptr, !dbg !254
  call void @compile_multi(i32 %a.i32165, ptr %a.ptr, ptr %a.ptr166, i1 %a.i1, i1 %a.i1167, ptr %a.ptr168), !dbg !254
  ret void, !dbg !255

else150:                                          ; preds = %merge97
  br label %merge151, !dbg !255

merge151:                                         ; preds = %else150
  %s.ptr169 = inttoptr i64 %r.nat43 to ptr, !dbg !256
  %field170 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr169, i32 0, i32 0, !dbg !256
  %input_path171 = load i64, ptr %field170, align 8, !dbg !256
  %path = alloca i64, align 8, !dbg !256
  store i64 %input_path171, ptr %path, align 8, !dbg !256
    #dbg_declare(ptr %path, !154, !DIExpression(), !257)
  %s.ptr172 = inttoptr i64 %r.nat43 to ptr, !dbg !258
  %field173 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 1, !dbg !258
  %input_cstr = load i64, ptr %field173, align 8, !dbg !258
  %call174 = call i64 @read_file(i64 %input_cstr, i64 %input_path171), !dbg !258
  %source = alloca i64, align 8, !dbg !258
  store i64 %call174, ptr %source, align 8, !dbg !258
    #dbg_declare(ptr %source, !155, !DIExpression(), !259)
  %parse_total = alloca i64, align 8, !dbg !260
  store i64 2, ptr %parse_total, align 8, !dbg !260
    #dbg_declare(ptr %parse_total, !156, !DIExpression(), !261)
  %s.ptr175 = inttoptr i64 %r.nat43 to ptr, !dbg !260
  %field176 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr175, i32 0, i32 4, !dbg !260
  %emit_mode177 = load i64, ptr %field176, align 8, !dbg !260
  %streq178 = call i64 @str_eq(i64 %emit_mode177, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !260
  %or.l = trunc i64 %streq178 to i1, !dbg !260
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !260

or.rhs:                                           ; preds = %merge151
  %s.ptr179 = inttoptr i64 %r.nat43 to ptr, !dbg !260
  %field180 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 4, !dbg !260
  %emit_mode181 = load i64, ptr %field180, align 8, !dbg !260
  %streq182 = call i64 @str_eq(i64 %emit_mode181, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !260
  br label %or.merge, !dbg !260

or.merge:                                         ; preds = %or.rhs, %merge151
  %or = phi i64 [ 1, %merge151 ], [ %streq182, %or.rhs ], !dbg !260
  %cond183 = trunc i64 %or to i1, !dbg !260
  br i1 %cond183, label %then184, label %else185, !dbg !260

then184:                                          ; preds = %or.merge
  %s.ptr187 = inttoptr i64 %r.nat43 to ptr, !dbg !260
  %field188 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr187, i32 0, i32 4, !dbg !260
  %emit_mode189 = load i64, ptr %field188, align 8, !dbg !260
  %streq190 = call i64 @str_eq(i64 %emit_mode189, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !260
  %cond191 = trunc i64 %streq190 to i1, !dbg !260
  br i1 %cond191, label %then192, label %else193, !dbg !260

else185:                                          ; preds = %or.merge
  %s.ptr205 = inttoptr i64 %r.nat43 to ptr, !dbg !262
  %field206 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr205, i32 0, i32 10, !dbg !262
  %check_only = load i64, ptr %field206, align 8, !dbg !262
  %cond207 = trunc i64 %check_only to i1, !dbg !262
  br i1 %cond207, label %then208, label %else209, !dbg !262

merge186:                                         ; preds = %merge210, %merge203
  %ifval226 = phi i64 [ %ifval204, %merge203 ], [ %ifval225, %merge210 ], !dbg !263
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64) to ptr)), !dbg !263
  %parse_total227 = load i64, ptr %parse_total, align 8, !dbg !263
  %call228 = call ptr @__vela_i64_to_string(i64 %parse_total227), !dbg !263
  %r.nat229 = ptrtoint ptr %call228 to i64, !dbg !263
  %a.ptr230 = inttoptr i64 %r.nat229 to ptr, !dbg !263
  call void @eprint(ptr %a.ptr230), !dbg !263
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64) to ptr)), !dbg !263
  %parser = alloca i64, align 8, !dbg !264
  %call231 = call i64 @Parser.new(i64 %call174, i64 %input_path171), !dbg !264
  store i64 %call231, ptr %parser, align 8, !dbg !264
    #dbg_declare(ptr %parser, !157, !DIExpression(), !265)
  %decls = alloca i64, align 8, !dbg !266
  %call232 = call i64 @List.new(), !dbg !266
  store i64 %call232, ptr %decls, align 8, !dbg !266
    #dbg_declare(ptr %decls, !158, !DIExpression(), !267)
  %parser233 = load i64, ptr %parser, align 8, !dbg !266
  %decls234 = load i64, ptr %decls, align 8, !dbg !266
  %call235 = call i64 @Parser.parse_file(i64 %parser233, i64 %input_path171, i64 %decls234), !dbg !266
  %parser236 = load i64, ptr %parser, align 8, !dbg !266
  %call237 = call i64 @Parser.error_count(i64 %parser236), !dbg !266
  %gt = icmp sgt i64 %call237, 0, !dbg !266
  %gt.i64 = zext i1 %gt to i64, !dbg !266
  %cond238 = trunc i64 %gt.i64 to i1, !dbg !266
  br i1 %cond238, label %then239, label %else240, !dbg !266

then192:                                          ; preds = %then184
  store i64 2, ptr %parse_total, align 8, !dbg !268
  br label %merge194, !dbg !268

else193:                                          ; preds = %then184
  br label %merge194, !dbg !268

merge194:                                         ; preds = %else193, %then192
  %ifval195 = phi i64 [ 2, %then192 ], [ 0, %else193 ], !dbg !268
  %s.ptr196 = inttoptr i64 %r.nat43 to ptr, !dbg !268
  %field197 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr196, i32 0, i32 4, !dbg !268
  %emit_mode198 = load i64, ptr %field197, align 8, !dbg !268
  %streq199 = call i64 @str_eq(i64 %emit_mode198, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !268
  %cond200 = trunc i64 %streq199 to i1, !dbg !268
  br i1 %cond200, label %then201, label %else202, !dbg !268

then201:                                          ; preds = %merge194
  store i64 4, ptr %parse_total, align 8, !dbg !262
  br label %merge203, !dbg !262

else202:                                          ; preds = %merge194
  br label %merge203, !dbg !262

merge203:                                         ; preds = %else202, %then201
  %ifval204 = phi i64 [ 4, %then201 ], [ 0, %else202 ], !dbg !262
  br label %merge186, !dbg !262

then208:                                          ; preds = %else185
  store i64 2, ptr %parse_total, align 8, !dbg !269
  br label %merge210, !dbg !269

else209:                                          ; preds = %else185
  %s.ptr211 = inttoptr i64 %r.nat43 to ptr, !dbg !269
  %field212 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr211, i32 0, i32 14, !dbg !269
  %enable_hir = load i64, ptr %field212, align 8, !dbg !269
  %cond213 = trunc i64 %enable_hir to i1, !dbg !269
  br i1 %cond213, label %then214, label %else215, !dbg !269

merge210:                                         ; preds = %merge223, %then208
  %ifval225 = phi i64 [ 2, %then208 ], [ %ifval224, %merge223 ], !dbg !263
  br label %merge186, !dbg !263

then214:                                          ; preds = %else209
  store i64 3, ptr %parse_total, align 8, !dbg !270
  br label %merge216, !dbg !270

else215:                                          ; preds = %else209
  br label %merge216, !dbg !270

merge216:                                         ; preds = %else215, %then214
  %ifval217 = phi i64 [ 3, %then214 ], [ 0, %else215 ], !dbg !270
  %s.ptr218 = inttoptr i64 %r.nat43 to ptr, !dbg !270
  %field219 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr218, i32 0, i32 15, !dbg !270
  %enable_mir = load i64, ptr %field219, align 8, !dbg !270
  %cond220 = trunc i64 %enable_mir to i1, !dbg !270
  br i1 %cond220, label %then221, label %else222, !dbg !270

then221:                                          ; preds = %merge216
  store i64 4, ptr %parse_total, align 8, !dbg !263
  br label %merge223, !dbg !263

else222:                                          ; preds = %merge216
  br label %merge223, !dbg !263

merge223:                                         ; preds = %else222, %then221
  %ifval224 = phi i64 [ 4, %then221 ], [ 0, %else222 ], !dbg !263
  br label %merge210, !dbg !263

then239:                                          ; preds = %merge186
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64) to ptr)), !dbg !266
  call void @__libc_exit(i32 1), !dbg !266
  br label %merge241, !dbg !266

else240:                                          ; preds = %merge186
  br label %merge241, !dbg !266

merge241:                                         ; preds = %else240, %then239
  %ifval242 = phi i64 [ 0, %then239 ], [ 0, %else240 ], !dbg !266
  %decls243 = load i64, ptr %decls, align 8, !dbg !266
  %call244 = call i64 @List.len(i64 %decls243), !dbg !266
  %eq = icmp eq i64 %call244, 0, !dbg !266
  %eq.i64 = zext i1 %eq to i64, !dbg !266
  %cond245 = trunc i64 %eq.i64 to i1, !dbg !266
  br i1 %cond245, label %then246, label %else247, !dbg !266

then246:                                          ; preds = %merge241
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [37 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64) to ptr)), !dbg !266
  br label %merge248, !dbg !266

else247:                                          ; preds = %merge241
  br label %merge248, !dbg !266

merge248:                                         ; preds = %else247, %then246
  %ifval249 = phi i64 [ 0, %then246 ], [ 0, %else247 ], !dbg !266
  %s.ptr250 = inttoptr i64 %r.nat43 to ptr, !dbg !266
  %field251 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr250, i32 0, i32 4, !dbg !266
  %emit_mode252 = load i64, ptr %field251, align 8, !dbg !266
  %streq253 = call i64 @str_eq(i64 %emit_mode252, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !266
  %cond254 = trunc i64 %streq253 to i1, !dbg !266
  br i1 %cond254, label %then255, label %else256, !dbg !266

then255:                                          ; preds = %merge248
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !271
  %field258 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !271
  store i64 %input_path171, ptr %field258, align 8, !dbg !271
  %decls259 = load i64, ptr %decls, align 8, !dbg !271
  %field260 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !271
  store i64 %decls259, ptr %field260, align 8, !dbg !271
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !271
  %file = alloca i64, align 8, !dbg !271
  store i64 %struct.i64, ptr %file, align 8, !dbg !271
    #dbg_declare(ptr %file, !159, !DIExpression(), !272)
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64) to ptr)), !dbg !271
  %lowerer = alloca i64, align 8, !dbg !273
  %call261 = call i64 @Lowerer.new(), !dbg !273
  store i64 %call261, ptr %lowerer, align 8, !dbg !273
    #dbg_declare(ptr %lowerer, !160, !DIExpression(), !274)
  %hir = alloca i64, align 8, !dbg !275
  %lowerer262 = load i64, ptr %lowerer, align 8, !dbg !275
  %call263 = call i64 @Lowerer.lower_file(i64 %lowerer262, i64 %struct.i64), !dbg !275
  store i64 %call263, ptr %hir, align 8, !dbg !275
    #dbg_declare(ptr %hir, !161, !DIExpression(), !276)
  %lowerer264 = load i64, ptr %lowerer, align 8, !dbg !277
  %call265 = call i64 @Lowerer.get_errors(i64 %lowerer264), !dbg !277
  %low_errors = alloca i64, align 8, !dbg !277
  store i64 %call265, ptr %low_errors, align 8, !dbg !277
    #dbg_declare(ptr %low_errors, !162, !DIExpression(), !278)
  %call266 = call i64 @List.len(i64 %call265), !dbg !279
  %low_err_count = alloca i64, align 8, !dbg !279
  store i64 %call266, ptr %low_err_count, align 8, !dbg !279
    #dbg_declare(ptr %low_err_count, !163, !DIExpression(), !280)
  %gt267 = icmp sgt i64 %call266, 0, !dbg !279
  %gt.i64268 = zext i1 %gt267 to i64, !dbg !279
  %cond269 = trunc i64 %gt.i64268 to i1, !dbg !279
  br i1 %cond269, label %then270, label %else271, !dbg !279

else256:                                          ; preds = %merge248
  br label %merge257, !dbg !281

merge257:                                         ; preds = %else256
  %s.ptr304 = inttoptr i64 %r.nat43 to ptr, !dbg !281
  %field305 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr304, i32 0, i32 4, !dbg !281
  %emit_mode306 = load i64, ptr %field305, align 8, !dbg !281
  %streq307 = call i64 @str_eq(i64 %emit_mode306, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !281
  %cond308 = trunc i64 %streq307 to i1, !dbg !281
  br i1 %cond308, label %then309, label %else310, !dbg !281

then270:                                          ; preds = %then255
  %ei = alloca i64, align 8, !dbg !282
  store i64 0, ptr %ei, align 8, !dbg !282
    #dbg_declare(ptr %ei, !164, !DIExpression(), !283)
  br label %while.cond, !dbg !284

else271:                                          ; preds = %then255
  br label %merge272, !dbg !285

merge272:                                         ; preds = %else271, %while.end
  %ifval280 = phi i64 [ 0, %while.end ], [ 0, %else271 ], !dbg !285
  %ds = alloca i64, align 8, !dbg !286
  %call281 = call i64 @HirDesugar.new(), !dbg !286
  store i64 %call281, ptr %ds, align 8, !dbg !286
    #dbg_declare(ptr %ds, !165, !DIExpression(), !287)
  %ds282 = load i64, ptr %ds, align 8, !dbg !286
  %hir283 = load i64, ptr %hir, align 8, !dbg !286
  %call284 = call i64 @HirDesugar.run(i64 %ds282, i64 %hir283), !dbg !286
  %ds285 = load i64, ptr %ds, align 8, !dbg !288
  %call286 = call i64 @HirDesugar.changes(i64 %ds285), !dbg !288
  %n_changes = alloca i64, align 8, !dbg !288
  store i64 %call286, ptr %n_changes, align 8, !dbg !288
    #dbg_declare(ptr %n_changes, !166, !DIExpression(), !289)
  %lowerer287 = load i64, ptr %lowerer, align 8, !dbg !290
  %call288 = call i64 @Lowerer.get_decl_count(i64 %lowerer287), !dbg !290
  %n_decls = alloca i64, align 8, !dbg !290
  store i64 %call288, ptr %n_decls, align 8, !dbg !290
    #dbg_declare(ptr %n_decls, !167, !DIExpression(), !291)
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64) to ptr)), !dbg !290
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64) to ptr)), !dbg !290
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64) to ptr)), !dbg !290
  %call289 = call ptr @__vela_i64_to_string(i64 %call288), !dbg !290
  %r.nat290 = ptrtoint ptr %call289 to i64, !dbg !290
  %a.ptr291 = inttoptr i64 %r.nat290 to ptr, !dbg !290
  call void @println(ptr %a.ptr291), !dbg !290
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64) to ptr)), !dbg !290
  %call292 = call ptr @__vela_i64_to_string(i64 %call286), !dbg !290
  %r.nat293 = ptrtoint ptr %call292 to i64, !dbg !290
  %a.ptr294 = inttoptr i64 %r.nat293 to ptr, !dbg !290
  call void @println(ptr %a.ptr294), !dbg !290
  %s.ptr295 = inttoptr i64 %r.nat43 to ptr, !dbg !290
  %field296 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr295, i32 0, i32 11, !dbg !290
  %dump_hir = load i64, ptr %field296, align 8, !dbg !290
  %cond297 = trunc i64 %dump_hir to i1, !dbg !290
  br i1 %cond297, label %then298, label %else299, !dbg !290

while.cond:                                       ; preds = %while.body, %then270
  %ei273 = load i64, ptr %ei, align 8, !dbg !284
  %lt274 = icmp slt i64 %ei273, %call266, !dbg !284
  %lt.i64275 = zext i1 %lt274 to i64, !dbg !284
  %cond276 = trunc i64 %lt.i64275 to i1, !dbg !284
  br i1 %cond276, label %while.body, label %while.end, !dbg !284

while.body:                                       ; preds = %while.cond
  %ei277 = load i64, ptr %ei, align 8, !dbg !284
  %idx = call i64 @List.__index(i64 %call265, i64 %ei277), !dbg !284
  %a.ptr278 = inttoptr i64 %idx to ptr, !dbg !284
  call void @eprintln(ptr %a.ptr278), !dbg !284
  %ei279 = load i64, ptr %ei, align 8, !dbg !285
  %add = add i64 %ei279, 1, !dbg !285
  store i64 %add, ptr %ei, align 8, !dbg !285
  br label %while.cond, !dbg !285

while.end:                                        ; preds = %while.cond
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64) to ptr)), !dbg !285
  call void @__libc_exit(i32 1), !dbg !285
  br label %merge272, !dbg !285

then298:                                          ; preds = %merge272
  %lowerer301 = load i64, ptr %lowerer, align 8, !dbg !290
  %call302 = call i64 @print_hir_decl_names(i64 %lowerer301), !dbg !290
  br label %merge300, !dbg !290

else299:                                          ; preds = %merge272
  br label %merge300, !dbg !290

merge300:                                         ; preds = %else299, %then298
  %ifval303 = phi i64 [ %call302, %then298 ], [ 0, %else299 ], !dbg !290
  ret void, !dbg !281

then309:                                          ; preds = %merge257
  %struct312 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !292
  %field313 = getelementptr inbounds nuw { i64, i64 }, ptr %struct312, i32 0, i32 0, !dbg !292
  store i64 %input_path171, ptr %field313, align 8, !dbg !292
  %decls314 = load i64, ptr %decls, align 8, !dbg !292
  %field315 = getelementptr inbounds nuw { i64, i64 }, ptr %struct312, i32 0, i32 1, !dbg !292
  store i64 %decls314, ptr %field315, align 8, !dbg !292
  %struct.i64316 = ptrtoint ptr %struct312 to i64, !dbg !292
  %file317 = alloca i64, align 8, !dbg !292
  store i64 %struct.i64316, ptr %file317, align 8, !dbg !292
    #dbg_declare(ptr %file317, !168, !DIExpression(), !293)
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64) to ptr)), !dbg !292
  %lowerer318 = alloca i64, align 8, !dbg !294
  %call319 = call i64 @Lowerer.new(), !dbg !294
  store i64 %call319, ptr %lowerer318, align 8, !dbg !294
    #dbg_declare(ptr %lowerer318, !169, !DIExpression(), !295)
  %lowerer320 = load i64, ptr %lowerer318, align 8, !dbg !294
  %call321 = call i64 @Lowerer.lower_file(i64 %lowerer320, i64 %struct.i64316), !dbg !294
  %lowerer322 = load i64, ptr %lowerer318, align 8, !dbg !296
  %call323 = call i64 @Lowerer.get_errors(i64 %lowerer322), !dbg !296
  %low_errors324 = alloca i64, align 8, !dbg !296
  store i64 %call323, ptr %low_errors324, align 8, !dbg !296
    #dbg_declare(ptr %low_errors324, !170, !DIExpression(), !297)
  %call325 = call i64 @List.len(i64 %call323), !dbg !298
  %low_err_count326 = alloca i64, align 8, !dbg !298
  store i64 %call325, ptr %low_err_count326, align 8, !dbg !298
    #dbg_declare(ptr %low_err_count326, !171, !DIExpression(), !299)
  %gt327 = icmp sgt i64 %call325, 0, !dbg !298
  %gt.i64328 = zext i1 %gt327 to i64, !dbg !298
  %cond329 = trunc i64 %gt.i64328 to i1, !dbg !298
  br i1 %cond329, label %then330, label %else331, !dbg !298

else310:                                          ; preds = %merge257
  br label %merge311, !dbg !300

merge311:                                         ; preds = %else310
  %s.ptr554 = inttoptr i64 %r.nat43 to ptr, !dbg !300
  %field555 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr554, i32 0, i32 11, !dbg !300
  %dump_hir556 = load i64, ptr %field555, align 8, !dbg !300
  %cond557 = trunc i64 %dump_hir556 to i1, !dbg !300
  br i1 %cond557, label %then558, label %else559, !dbg !300

then330:                                          ; preds = %then309
  %ei333 = alloca i64, align 8, !dbg !301
  store i64 0, ptr %ei333, align 8, !dbg !301
    #dbg_declare(ptr %ei333, !172, !DIExpression(), !302)
  br label %while.cond334, !dbg !303

else331:                                          ; preds = %then309
  br label %merge332, !dbg !304

merge332:                                         ; preds = %else331, %while.end336
  %ifval346 = phi i64 [ 0, %while.end336 ], [ 0, %else331 ], !dbg !304
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64) to ptr)), !dbg !304
  %fn_count = alloca i64, align 8, !dbg !305
  store i64 0, ptr %fn_count, align 8, !dbg !305
    #dbg_declare(ptr %fn_count, !173, !DIExpression(), !306)
  %total_blocks = alloca i64, align 8, !dbg !307
  store i64 0, ptr %total_blocks, align 8, !dbg !307
    #dbg_declare(ptr %total_blocks, !174, !DIExpression(), !308)
  %total_stmts = alloca i64, align 8, !dbg !309
  store i64 0, ptr %total_stmts, align 8, !dbg !309
    #dbg_declare(ptr %total_stmts, !175, !DIExpression(), !310)
  %lowerer347 = load i64, ptr %lowerer318, align 8, !dbg !311
  %call348 = call i64 @Lowerer.get_decl_count(i64 %lowerer347), !dbg !311
  %n_decls349 = alloca i64, align 8, !dbg !311
  store i64 %call348, ptr %n_decls349, align 8, !dbg !311
    #dbg_declare(ptr %n_decls349, !176, !DIExpression(), !312)
  %di = alloca i64, align 8, !dbg !313
  store i64 0, ptr %di, align 8, !dbg !313
    #dbg_declare(ptr %di, !177, !DIExpression(), !314)
  br label %while.cond350, !dbg !315

while.cond334:                                    ; preds = %while.body335, %then330
  %ei337 = load i64, ptr %ei333, align 8, !dbg !303
  %lt338 = icmp slt i64 %ei337, %call325, !dbg !303
  %lt.i64339 = zext i1 %lt338 to i64, !dbg !303
  %cond340 = trunc i64 %lt.i64339 to i1, !dbg !303
  br i1 %cond340, label %while.body335, label %while.end336, !dbg !303

while.body335:                                    ; preds = %while.cond334
  %ei341 = load i64, ptr %ei333, align 8, !dbg !303
  %idx342 = call i64 @List.__index(i64 %call323, i64 %ei341), !dbg !303
  %a.ptr343 = inttoptr i64 %idx342 to ptr, !dbg !303
  call void @eprintln(ptr %a.ptr343), !dbg !303
  %ei344 = load i64, ptr %ei333, align 8, !dbg !304
  %add345 = add i64 %ei344, 1, !dbg !304
  store i64 %add345, ptr %ei333, align 8, !dbg !304
  br label %while.cond334, !dbg !304

while.end336:                                     ; preds = %while.cond334
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64) to ptr)), !dbg !304
  call void @__libc_exit(i32 1), !dbg !304
  br label %merge332, !dbg !304

while.cond350:                                    ; preds = %match.end, %merge332
  %di353 = load i64, ptr %di, align 8, !dbg !315
  %lt354 = icmp slt i64 %di353, %call348, !dbg !315
  %lt.i64355 = zext i1 %lt354 to i64, !dbg !315
  %cond356 = trunc i64 %lt.i64355 to i1, !dbg !315
  br i1 %cond356, label %while.body351, label %while.end352, !dbg !315

while.body351:                                    ; preds = %while.cond350
  %lowerer357 = load i64, ptr %lowerer318, align 8, !dbg !316
  %di358 = load i64, ptr %di, align 8, !dbg !316
  %call359 = call i64 @Lowerer.get_decl(i64 %lowerer357, i64 %di358), !dbg !316
  %d = alloca i64, align 8, !dbg !316
  store i64 %call359, ptr %d, align 8, !dbg !316
    #dbg_declare(ptr %d, !178, !DIExpression(), !317)
  %match.res = alloca i64, align 8, !dbg !316
  store i64 0, ptr %match.res, align 8, !dbg !316
  %is.null = icmp eq i64 %call359, 0, !dbg !316
  br i1 %is.null, label %tag.null, label %tag.gep, !dbg !316

while.end352:                                     ; preds = %while.cond350
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64) to ptr)), !dbg !318
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64) to ptr)), !dbg !318
  %cfg_total_loops = alloca i64, align 8, !dbg !319
  store i64 0, ptr %cfg_total_loops, align 8, !dbg !319
    #dbg_declare(ptr %cfg_total_loops, !181, !DIExpression(), !320)
  %cfg_total_reachable = alloca i64, align 8, !dbg !321
  store i64 0, ptr %cfg_total_reachable, align 8, !dbg !321
    #dbg_declare(ptr %cfg_total_reachable, !182, !DIExpression(), !322)
  store i64 0, ptr %di, align 8, !dbg !323
  br label %while.cond430, !dbg !324

tag.gep:                                          ; preds = %while.body351
  %subj.ptr = inttoptr i64 %call359 to ptr, !dbg !316
  %tag.ptr = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr, i32 0, i32 0, !dbg !316
  %tag.i8 = load i8, ptr %tag.ptr, align 1, !dbg !316
  %tag.ext = zext i8 %tag.i8 to i64, !dbg !316
  br label %tag.done, !dbg !316

tag.null:                                         ; preds = %while.body351
  %tag.mask = and i64 %call359, 255, !dbg !316
  br label %tag.done, !dbg !316

tag.done:                                         ; preds = %tag.null, %tag.gep
  %tag = phi i64 [ %tag.ext, %tag.gep ], [ %tag.mask, %tag.null ], !dbg !316
  %ctor.ptr = call ptr @HirDecl.Fn(), !dbg !316
  %ctag.ptr = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr, i32 0, i32 0, !dbg !316
  %ctag.i8 = load i8, ptr %ctag.ptr, align 1, !dbg !316
  %ctag = zext i8 %ctag.i8 to i64, !dbg !316
  %match.cmp = icmp eq i64 %tag, %ctag, !dbg !316
  br i1 %match.cmp, label %match.arm, label %match.next, !dbg !316

match.end:                                        ; preds = %match.arm419, %match.next415, %match.arm409, %match.arm399, %match.arm389, %merge375
  %match.val = load i64, ptr %match.res, align 8, !dbg !325
  %di428 = load i64, ptr %di, align 8, !dbg !318
  %add429 = add i64 %di428, 1, !dbg !318
  store i64 %add429, ptr %di, align 8, !dbg !318
  br label %while.cond350, !dbg !318

match.arm:                                        ; preds = %tag.done
  %subj.ptr2 = inttoptr i64 %call359 to ptr, !dbg !316
  %pay.ptr = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2, i32 0, i32 1, !dbg !316
  %payload = load i64, ptr %pay.ptr, align 8, !dbg !316
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64) to ptr)), !dbg !316
  %xm.ptr = inttoptr i64 %payload to ptr, !dbg !316
  %fget = call i64 @FnHirDecl.__field_get_name(ptr %xm.ptr), !dbg !316
  %a.ptr360 = inttoptr i64 %fget to ptr, !dbg !316
  call void @eprintln(ptr %a.ptr360), !dbg !316
  %call361 = call i64 @mir_build(i64 %payload), !dbg !316
  %call362 = call i64 @mir_result_blocks(), !dbg !326
  %bcount = alloca i64, align 8, !dbg !326
  store i64 %call362, ptr %bcount, align 8, !dbg !326
    #dbg_declare(ptr %bcount, !179, !DIExpression(), !327)
  %call363 = call i64 @mir_result_stmts(), !dbg !328
  %scount = alloca i64, align 8, !dbg !328
  store i64 %call363, ptr %scount, align 8, !dbg !328
    #dbg_declare(ptr %scount, !180, !DIExpression(), !329)
  %fn_count364 = load i64, ptr %fn_count, align 8, !dbg !330
  %add365 = add i64 %fn_count364, 1, !dbg !330
  store i64 %add365, ptr %fn_count, align 8, !dbg !330
  %total_blocks366 = load i64, ptr %total_blocks, align 8, !dbg !331
  %add367 = add i64 %total_blocks366, %call362, !dbg !331
  store i64 %add367, ptr %total_blocks, align 8, !dbg !331
  %total_stmts368 = load i64, ptr %total_stmts, align 8, !dbg !325
  %add369 = add i64 %total_stmts368, %call363, !dbg !325
  store i64 %add369, ptr %total_stmts, align 8, !dbg !325
  %s.ptr370 = inttoptr i64 %r.nat43 to ptr, !dbg !325
  %field371 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr370, i32 0, i32 12, !dbg !325
  %dump_mir = load i64, ptr %field371, align 8, !dbg !325
  %cond372 = trunc i64 %dump_mir to i1, !dbg !325
  br i1 %cond372, label %then373, label %else374, !dbg !325

match.next:                                       ; preds = %tag.done
  %ctor.ptr390 = call ptr @HirDecl.Struct(), !dbg !325
  %ctag.ptr391 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr390, i32 0, i32 0, !dbg !325
  %ctag.i8392 = load i8, ptr %ctag.ptr391, align 1, !dbg !325
  %ctag393 = zext i8 %ctag.i8392 to i64, !dbg !325
  %match.cmp394 = icmp eq i64 %tag, %ctag393, !dbg !325
  br i1 %match.cmp394, label %match.arm389, label %match.next395, !dbg !325

then373:                                          ; preds = %match.arm
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr)), !dbg !325
  %call376 = call i64 @mir_result_fn_name(), !dbg !325
  %a.ptr377 = inttoptr i64 %call376 to ptr, !dbg !325
  call void @eprint(ptr %a.ptr377), !dbg !325
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr)), !dbg !325
  %call378 = call ptr @__vela_i64_to_string(i64 %call362), !dbg !325
  %r.nat379 = ptrtoint ptr %call378 to i64, !dbg !325
  %a.ptr380 = inttoptr i64 %r.nat379 to ptr, !dbg !325
  call void @eprint(ptr %a.ptr380), !dbg !325
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr)), !dbg !325
  %call381 = call i64 @mir_result_locals(), !dbg !325
  %call382 = call ptr @__vela_i64_to_string(i64 %call381), !dbg !325
  %r.nat383 = ptrtoint ptr %call382 to i64, !dbg !325
  %a.ptr384 = inttoptr i64 %r.nat383 to ptr, !dbg !325
  call void @eprint(ptr %a.ptr384), !dbg !325
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64) to ptr)), !dbg !325
  %call385 = call ptr @__vela_i64_to_string(i64 %call363), !dbg !325
  %r.nat386 = ptrtoint ptr %call385 to i64, !dbg !325
  %a.ptr387 = inttoptr i64 %r.nat386 to ptr, !dbg !325
  call void @eprintln(ptr %a.ptr387), !dbg !325
  br label %merge375, !dbg !325

else374:                                          ; preds = %match.arm
  br label %merge375, !dbg !325

merge375:                                         ; preds = %else374, %then373
  %ifval388 = phi i64 [ 0, %then373 ], [ 0, %else374 ], !dbg !325
  store i64 %ifval388, ptr %match.res, align 8, !dbg !325
  br label %match.end, !dbg !325

match.arm389:                                     ; preds = %match.next
  %subj.ptr2396 = inttoptr i64 %call359 to ptr, !dbg !325
  %pay.ptr397 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2396, i32 0, i32 1, !dbg !325
  %payload398 = load i64, ptr %pay.ptr397, align 8, !dbg !325
  br label %match.end, !dbg !325

match.next395:                                    ; preds = %match.next
  %ctor.ptr400 = call ptr @HirDecl.Enum(), !dbg !325
  %ctag.ptr401 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr400, i32 0, i32 0, !dbg !325
  %ctag.i8402 = load i8, ptr %ctag.ptr401, align 1, !dbg !325
  %ctag403 = zext i8 %ctag.i8402 to i64, !dbg !325
  %match.cmp404 = icmp eq i64 %tag, %ctag403, !dbg !325
  br i1 %match.cmp404, label %match.arm399, label %match.next405, !dbg !325

match.arm399:                                     ; preds = %match.next395
  %subj.ptr2406 = inttoptr i64 %call359 to ptr, !dbg !325
  %pay.ptr407 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2406, i32 0, i32 1, !dbg !325
  %payload408 = load i64, ptr %pay.ptr407, align 8, !dbg !325
  br label %match.end, !dbg !325

match.next405:                                    ; preds = %match.next395
  %ctor.ptr410 = call ptr @HirDecl.Impl(), !dbg !325
  %ctag.ptr411 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr410, i32 0, i32 0, !dbg !325
  %ctag.i8412 = load i8, ptr %ctag.ptr411, align 1, !dbg !325
  %ctag413 = zext i8 %ctag.i8412 to i64, !dbg !325
  %match.cmp414 = icmp eq i64 %tag, %ctag413, !dbg !325
  br i1 %match.cmp414, label %match.arm409, label %match.next415, !dbg !325

match.arm409:                                     ; preds = %match.next405
  %subj.ptr2416 = inttoptr i64 %call359 to ptr, !dbg !325
  %pay.ptr417 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2416, i32 0, i32 1, !dbg !325
  %payload418 = load i64, ptr %pay.ptr417, align 8, !dbg !325
  br label %match.end, !dbg !325

match.next415:                                    ; preds = %match.next405
  %ctor.ptr420 = call ptr @HirDecl.Trait(), !dbg !325
  %ctag.ptr421 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr420, i32 0, i32 0, !dbg !325
  %ctag.i8422 = load i8, ptr %ctag.ptr421, align 1, !dbg !325
  %ctag423 = zext i8 %ctag.i8422 to i64, !dbg !325
  %match.cmp424 = icmp eq i64 %tag, %ctag423, !dbg !325
  br i1 %match.cmp424, label %match.arm419, label %match.end, !dbg !325

match.arm419:                                     ; preds = %match.next415
  %subj.ptr2425 = inttoptr i64 %call359 to ptr, !dbg !325
  %pay.ptr426 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2425, i32 0, i32 1, !dbg !325
  %payload427 = load i64, ptr %pay.ptr426, align 8, !dbg !325
  br label %match.end, !dbg !325

while.cond430:                                    ; preds = %match.end452, %while.end352
  %di433 = load i64, ptr %di, align 8, !dbg !324
  %lt434 = icmp slt i64 %di433, %call348, !dbg !324
  %lt.i64435 = zext i1 %lt434 to i64, !dbg !324
  %cond436 = trunc i64 %lt.i64435 to i1, !dbg !324
  br i1 %cond436, label %while.body431, label %while.end432, !dbg !324

while.body431:                                    ; preds = %while.cond430
  %lowerer437 = load i64, ptr %lowerer318, align 8, !dbg !332
  %di438 = load i64, ptr %di, align 8, !dbg !332
  %call439 = call i64 @Lowerer.get_decl(i64 %lowerer437, i64 %di438), !dbg !332
  %d440 = alloca i64, align 8, !dbg !332
  store i64 %call439, ptr %d440, align 8, !dbg !332
    #dbg_declare(ptr %d440, !183, !DIExpression(), !333)
  %match.res441 = alloca i64, align 8, !dbg !332
  store i64 0, ptr %match.res441, align 8, !dbg !332
  %is.null442 = icmp eq i64 %call439, 0, !dbg !332
  br i1 %is.null442, label %tag.null444, label %tag.gep443, !dbg !332

while.end432:                                     ; preds = %while.cond430
  call void @println(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64) to ptr)), !dbg !334
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64) to ptr)), !dbg !334
  %fn_count534 = load i64, ptr %fn_count, align 8, !dbg !334
  %call535 = call ptr @__vela_i64_to_string(i64 %fn_count534), !dbg !334
  %r.nat536 = ptrtoint ptr %call535 to i64, !dbg !334
  %a.ptr537 = inttoptr i64 %r.nat536 to ptr, !dbg !334
  call void @println(ptr %a.ptr537), !dbg !334
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64) to ptr)), !dbg !334
  %total_blocks538 = load i64, ptr %total_blocks, align 8, !dbg !334
  %call539 = call ptr @__vela_i64_to_string(i64 %total_blocks538), !dbg !334
  %r.nat540 = ptrtoint ptr %call539 to i64, !dbg !334
  %a.ptr541 = inttoptr i64 %r.nat540 to ptr, !dbg !334
  call void @println(ptr %a.ptr541), !dbg !334
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64) to ptr)), !dbg !334
  %total_stmts542 = load i64, ptr %total_stmts, align 8, !dbg !334
  %call543 = call ptr @__vela_i64_to_string(i64 %total_stmts542), !dbg !334
  %r.nat544 = ptrtoint ptr %call543 to i64, !dbg !334
  %a.ptr545 = inttoptr i64 %r.nat544 to ptr, !dbg !334
  call void @println(ptr %a.ptr545), !dbg !334
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64) to ptr)), !dbg !334
  %cfg_total_loops546 = load i64, ptr %cfg_total_loops, align 8, !dbg !334
  %call547 = call ptr @__vela_i64_to_string(i64 %cfg_total_loops546), !dbg !334
  %r.nat548 = ptrtoint ptr %call547 to i64, !dbg !334
  %a.ptr549 = inttoptr i64 %r.nat548 to ptr, !dbg !334
  call void @println(ptr %a.ptr549), !dbg !334
  call void @print(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64) to ptr)), !dbg !334
  %cfg_total_reachable550 = load i64, ptr %cfg_total_reachable, align 8, !dbg !334
  %call551 = call ptr @__vela_i64_to_string(i64 %cfg_total_reachable550), !dbg !334
  %r.nat552 = ptrtoint ptr %call551 to i64, !dbg !334
  %a.ptr553 = inttoptr i64 %r.nat552 to ptr, !dbg !334
  call void @println(ptr %a.ptr553), !dbg !334
  ret void, !dbg !300

tag.gep443:                                       ; preds = %while.body431
  %subj.ptr446 = inttoptr i64 %call439 to ptr, !dbg !332
  %tag.ptr447 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr446, i32 0, i32 0, !dbg !332
  %tag.i8448 = load i8, ptr %tag.ptr447, align 1, !dbg !332
  %tag.ext449 = zext i8 %tag.i8448 to i64, !dbg !332
  br label %tag.done445, !dbg !332

tag.null444:                                      ; preds = %while.body431
  %tag.mask450 = and i64 %call439, 255, !dbg !332
  br label %tag.done445, !dbg !332

tag.done445:                                      ; preds = %tag.null444, %tag.gep443
  %tag451 = phi i64 [ %tag.ext449, %tag.gep443 ], [ %tag.mask450, %tag.null444 ], !dbg !332
  %ctor.ptr454 = call ptr @HirDecl.Fn(), !dbg !332
  %ctag.ptr455 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr454, i32 0, i32 0, !dbg !332
  %ctag.i8456 = load i8, ptr %ctag.ptr455, align 1, !dbg !332
  %ctag457 = zext i8 %ctag.i8456 to i64, !dbg !332
  %match.cmp458 = icmp eq i64 %tag451, %ctag457, !dbg !332
  br i1 %match.cmp458, label %match.arm453, label %match.next459, !dbg !332

match.end452:                                     ; preds = %match.arm522, %match.next518, %match.arm512, %match.arm502, %match.arm492, %merge476
  %match.val531 = load i64, ptr %match.res441, align 8, !dbg !335
  %di532 = load i64, ptr %di, align 8, !dbg !334
  %add533 = add i64 %di532, 1, !dbg !334
  store i64 %add533, ptr %di, align 8, !dbg !334
  br label %while.cond430, !dbg !334

match.arm453:                                     ; preds = %tag.done445
  %subj.ptr2460 = inttoptr i64 %call439 to ptr, !dbg !332
  %pay.ptr461 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2460, i32 0, i32 1, !dbg !332
  %payload462 = load i64, ptr %pay.ptr461, align 8, !dbg !332
  %call463 = call i64 @mir_build_and_cfg(i64 %payload462), !dbg !332
  %cfg_total_loops464 = load i64, ptr %cfg_total_loops, align 8, !dbg !336
  %call465 = call i64 @cfg_result_loops(), !dbg !336
  %add466 = add i64 %cfg_total_loops464, %call465, !dbg !336
  store i64 %add466, ptr %cfg_total_loops, align 8, !dbg !336
  %cfg_total_reachable467 = load i64, ptr %cfg_total_reachable, align 8, !dbg !335
  %call468 = call i64 @cfg_result_reachable(), !dbg !335
  %add469 = add i64 %cfg_total_reachable467, %call468, !dbg !335
  store i64 %add469, ptr %cfg_total_reachable, align 8, !dbg !335
  %s.ptr470 = inttoptr i64 %r.nat43 to ptr, !dbg !335
  %field471 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr470, i32 0, i32 12, !dbg !335
  %dump_mir472 = load i64, ptr %field471, align 8, !dbg !335
  %cond473 = trunc i64 %dump_mir472 to i1, !dbg !335
  br i1 %cond473, label %then474, label %else475, !dbg !335

match.next459:                                    ; preds = %tag.done445
  %ctor.ptr493 = call ptr @HirDecl.Struct(), !dbg !335
  %ctag.ptr494 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr493, i32 0, i32 0, !dbg !335
  %ctag.i8495 = load i8, ptr %ctag.ptr494, align 1, !dbg !335
  %ctag496 = zext i8 %ctag.i8495 to i64, !dbg !335
  %match.cmp497 = icmp eq i64 %tag451, %ctag496, !dbg !335
  br i1 %match.cmp497, label %match.arm492, label %match.next498, !dbg !335

then474:                                          ; preds = %match.arm453
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64) to ptr)), !dbg !335
  %call477 = call i64 @mir_result_fn_name(), !dbg !335
  %a.ptr478 = inttoptr i64 %call477 to ptr, !dbg !335
  call void @eprint(ptr %a.ptr478), !dbg !335
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64) to ptr)), !dbg !335
  %call479 = call i64 @cfg_result_reachable(), !dbg !335
  %call480 = call ptr @__vela_i64_to_string(i64 %call479), !dbg !335
  %r.nat481 = ptrtoint ptr %call480 to i64, !dbg !335
  %a.ptr482 = inttoptr i64 %r.nat481 to ptr, !dbg !335
  call void @eprint(ptr %a.ptr482), !dbg !335
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64) to ptr)), !dbg !335
  %call483 = call i64 @cfg_result_blocks(), !dbg !335
  %call484 = call ptr @__vela_i64_to_string(i64 %call483), !dbg !335
  %r.nat485 = ptrtoint ptr %call484 to i64, !dbg !335
  %a.ptr486 = inttoptr i64 %r.nat485 to ptr, !dbg !335
  call void @eprint(ptr %a.ptr486), !dbg !335
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64) to ptr)), !dbg !335
  %call487 = call i64 @cfg_result_loops(), !dbg !335
  %call488 = call ptr @__vela_i64_to_string(i64 %call487), !dbg !335
  %r.nat489 = ptrtoint ptr %call488 to i64, !dbg !335
  %a.ptr490 = inttoptr i64 %r.nat489 to ptr, !dbg !335
  call void @eprintln(ptr %a.ptr490), !dbg !335
  br label %merge476, !dbg !335

else475:                                          ; preds = %match.arm453
  br label %merge476, !dbg !335

merge476:                                         ; preds = %else475, %then474
  %ifval491 = phi i64 [ 0, %then474 ], [ 0, %else475 ], !dbg !335
  store i64 %ifval491, ptr %match.res441, align 8, !dbg !335
  br label %match.end452, !dbg !335

match.arm492:                                     ; preds = %match.next459
  %subj.ptr2499 = inttoptr i64 %call439 to ptr, !dbg !335
  %pay.ptr500 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2499, i32 0, i32 1, !dbg !335
  %payload501 = load i64, ptr %pay.ptr500, align 8, !dbg !335
  br label %match.end452, !dbg !335

match.next498:                                    ; preds = %match.next459
  %ctor.ptr503 = call ptr @HirDecl.Enum(), !dbg !335
  %ctag.ptr504 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr503, i32 0, i32 0, !dbg !335
  %ctag.i8505 = load i8, ptr %ctag.ptr504, align 1, !dbg !335
  %ctag506 = zext i8 %ctag.i8505 to i64, !dbg !335
  %match.cmp507 = icmp eq i64 %tag451, %ctag506, !dbg !335
  br i1 %match.cmp507, label %match.arm502, label %match.next508, !dbg !335

match.arm502:                                     ; preds = %match.next498
  %subj.ptr2509 = inttoptr i64 %call439 to ptr, !dbg !335
  %pay.ptr510 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2509, i32 0, i32 1, !dbg !335
  %payload511 = load i64, ptr %pay.ptr510, align 8, !dbg !335
  br label %match.end452, !dbg !335

match.next508:                                    ; preds = %match.next498
  %ctor.ptr513 = call ptr @HirDecl.Impl(), !dbg !335
  %ctag.ptr514 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr513, i32 0, i32 0, !dbg !335
  %ctag.i8515 = load i8, ptr %ctag.ptr514, align 1, !dbg !335
  %ctag516 = zext i8 %ctag.i8515 to i64, !dbg !335
  %match.cmp517 = icmp eq i64 %tag451, %ctag516, !dbg !335
  br i1 %match.cmp517, label %match.arm512, label %match.next518, !dbg !335

match.arm512:                                     ; preds = %match.next508
  %subj.ptr2519 = inttoptr i64 %call439 to ptr, !dbg !335
  %pay.ptr520 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2519, i32 0, i32 1, !dbg !335
  %payload521 = load i64, ptr %pay.ptr520, align 8, !dbg !335
  br label %match.end452, !dbg !335

match.next518:                                    ; preds = %match.next508
  %ctor.ptr523 = call ptr @HirDecl.Trait(), !dbg !335
  %ctag.ptr524 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr523, i32 0, i32 0, !dbg !335
  %ctag.i8525 = load i8, ptr %ctag.ptr524, align 1, !dbg !335
  %ctag526 = zext i8 %ctag.i8525 to i64, !dbg !335
  %match.cmp527 = icmp eq i64 %tag451, %ctag526, !dbg !335
  br i1 %match.cmp527, label %match.arm522, label %match.end452, !dbg !335

match.arm522:                                     ; preds = %match.next518
  %subj.ptr2528 = inttoptr i64 %call439 to ptr, !dbg !335
  %pay.ptr529 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2528, i32 0, i32 1, !dbg !335
  %payload530 = load i64, ptr %pay.ptr529, align 8, !dbg !335
  br label %match.end452, !dbg !335

then558:                                          ; preds = %merge311
  %struct561 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !337
  %field562 = getelementptr inbounds nuw { i64, i64 }, ptr %struct561, i32 0, i32 0, !dbg !337
  store i64 %input_path171, ptr %field562, align 8, !dbg !337
  %decls563 = load i64, ptr %decls, align 8, !dbg !337
  %field564 = getelementptr inbounds nuw { i64, i64 }, ptr %struct561, i32 0, i32 1, !dbg !337
  store i64 %decls563, ptr %field564, align 8, !dbg !337
  %struct.i64565 = ptrtoint ptr %struct561 to i64, !dbg !337
  %file566 = alloca i64, align 8, !dbg !337
  store i64 %struct.i64565, ptr %file566, align 8, !dbg !337
    #dbg_declare(ptr %file566, !184, !DIExpression(), !338)
  %lowerer567 = alloca i64, align 8, !dbg !339
  %call568 = call i64 @Lowerer.new(), !dbg !339
  store i64 %call568, ptr %lowerer567, align 8, !dbg !339
    #dbg_declare(ptr %lowerer567, !185, !DIExpression(), !340)
  %lowerer569 = load i64, ptr %lowerer567, align 8, !dbg !339
  %call570 = call i64 @Lowerer.lower_file(i64 %lowerer569, i64 %struct.i64565), !dbg !339
  %lowerer571 = load i64, ptr %lowerer567, align 8, !dbg !339
  %call572 = call i64 @print_hir_decl_names(i64 %lowerer571), !dbg !339
  br label %merge560, !dbg !339

else559:                                          ; preds = %merge311
  br label %merge560, !dbg !339

merge560:                                         ; preds = %else559, %then558
  %ifval573 = phi i64 [ %call572, %then558 ], [ 0, %else559 ], !dbg !339
  %s.ptr574 = inttoptr i64 %r.nat43 to ptr, !dbg !339
  %field575 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr574, i32 0, i32 12, !dbg !339
  %dump_mir576 = load i64, ptr %field575, align 8, !dbg !339
  %cond577 = trunc i64 %dump_mir576 to i1, !dbg !339
  br i1 %cond577, label %then578, label %else579, !dbg !339

then578:                                          ; preds = %merge560
  %struct581 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !341
  %field582 = getelementptr inbounds nuw { i64, i64 }, ptr %struct581, i32 0, i32 0, !dbg !341
  store i64 %input_path171, ptr %field582, align 8, !dbg !341
  %decls583 = load i64, ptr %decls, align 8, !dbg !341
  %field584 = getelementptr inbounds nuw { i64, i64 }, ptr %struct581, i32 0, i32 1, !dbg !341
  store i64 %decls583, ptr %field584, align 8, !dbg !341
  %struct.i64585 = ptrtoint ptr %struct581 to i64, !dbg !341
  %file586 = alloca i64, align 8, !dbg !341
  store i64 %struct.i64585, ptr %file586, align 8, !dbg !341
    #dbg_declare(ptr %file586, !186, !DIExpression(), !342)
  %lowerer587 = alloca i64, align 8, !dbg !343
  %call588 = call i64 @Lowerer.new(), !dbg !343
  store i64 %call588, ptr %lowerer587, align 8, !dbg !343
    #dbg_declare(ptr %lowerer587, !187, !DIExpression(), !344)
  %lowerer589 = load i64, ptr %lowerer587, align 8, !dbg !343
  %call590 = call i64 @Lowerer.lower_file(i64 %lowerer589, i64 %struct.i64585), !dbg !343
  %lowerer591 = load i64, ptr %lowerer587, align 8, !dbg !345
  %call592 = call i64 @Lowerer.get_decl_count(i64 %lowerer591), !dbg !345
  %n_decls593 = alloca i64, align 8, !dbg !345
  store i64 %call592, ptr %n_decls593, align 8, !dbg !345
    #dbg_declare(ptr %n_decls593, !188, !DIExpression(), !346)
  %di594 = alloca i64, align 8, !dbg !347
  store i64 0, ptr %di594, align 8, !dbg !347
    #dbg_declare(ptr %di594, !189, !DIExpression(), !348)
  br label %while.cond595, !dbg !349

else579:                                          ; preds = %merge560
  br label %merge580, !dbg !350

merge580:                                         ; preds = %else579, %while.end597
  %ifval685 = phi i64 [ 0, %while.end597 ], [ 0, %else579 ], !dbg !350
  %s.ptr686 = inttoptr i64 %r.nat43 to ptr, !dbg !350
  %field687 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr686, i32 0, i32 10, !dbg !350
  %check_only688 = load i64, ptr %field687, align 8, !dbg !350
  %cond689 = trunc i64 %check_only688 to i1, !dbg !350
  br i1 %cond689, label %then690, label %else691, !dbg !350

while.cond595:                                    ; preds = %match.end617, %then578
  %di598 = load i64, ptr %di594, align 8, !dbg !349
  %lt599 = icmp slt i64 %di598, %call592, !dbg !349
  %lt.i64600 = zext i1 %lt599 to i64, !dbg !349
  %cond601 = trunc i64 %lt.i64600 to i1, !dbg !349
  br i1 %cond601, label %while.body596, label %while.end597, !dbg !349

while.body596:                                    ; preds = %while.cond595
  %lowerer602 = load i64, ptr %lowerer587, align 8, !dbg !351
  %di603 = load i64, ptr %di594, align 8, !dbg !351
  %call604 = call i64 @Lowerer.get_decl(i64 %lowerer602, i64 %di603), !dbg !351
  %d605 = alloca i64, align 8, !dbg !351
  store i64 %call604, ptr %d605, align 8, !dbg !351
    #dbg_declare(ptr %d605, !190, !DIExpression(), !352)
  %match.res606 = alloca i64, align 8, !dbg !351
  store i64 0, ptr %match.res606, align 8, !dbg !351
  %is.null607 = icmp eq i64 %call604, 0, !dbg !351
  br i1 %is.null607, label %tag.null609, label %tag.gep608, !dbg !351

while.end597:                                     ; preds = %while.cond595
  br label %merge580, !dbg !350

tag.gep608:                                       ; preds = %while.body596
  %subj.ptr611 = inttoptr i64 %call604 to ptr, !dbg !351
  %tag.ptr612 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr611, i32 0, i32 0, !dbg !351
  %tag.i8613 = load i8, ptr %tag.ptr612, align 1, !dbg !351
  %tag.ext614 = zext i8 %tag.i8613 to i64, !dbg !351
  br label %tag.done610, !dbg !351

tag.null609:                                      ; preds = %while.body596
  %tag.mask615 = and i64 %call604, 255, !dbg !351
  br label %tag.done610, !dbg !351

tag.done610:                                      ; preds = %tag.null609, %tag.gep608
  %tag616 = phi i64 [ %tag.ext614, %tag.gep608 ], [ %tag.mask615, %tag.null609 ], !dbg !351
  %ctor.ptr619 = call ptr @HirDecl.Fn(), !dbg !351
  %ctag.ptr620 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr619, i32 0, i32 0, !dbg !351
  %ctag.i8621 = load i8, ptr %ctag.ptr620, align 1, !dbg !351
  %ctag622 = zext i8 %ctag.i8621 to i64, !dbg !351
  %match.cmp623 = icmp eq i64 %tag616, %ctag622, !dbg !351
  br i1 %match.cmp623, label %match.arm618, label %match.next624, !dbg !351

match.end617:                                     ; preds = %match.arm673, %match.next669, %match.arm663, %match.arm653, %match.arm643, %match.arm618
  %match.val682 = load i64, ptr %match.res606, align 8, !dbg !351
  %di683 = load i64, ptr %di594, align 8, !dbg !350
  %add684 = add i64 %di683, 1, !dbg !350
  store i64 %add684, ptr %di594, align 8, !dbg !350
  br label %while.cond595, !dbg !350

match.arm618:                                     ; preds = %tag.done610
  %subj.ptr2625 = inttoptr i64 %call604 to ptr, !dbg !351
  %pay.ptr626 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2625, i32 0, i32 1, !dbg !351
  %payload627 = load i64, ptr %pay.ptr626, align 8, !dbg !351
  %call628 = call i64 @mir_build(i64 %payload627), !dbg !351
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64) to ptr)), !dbg !351
  %call629 = call i64 @mir_result_fn_name(), !dbg !351
  %a.ptr630 = inttoptr i64 %call629 to ptr, !dbg !351
  call void @eprint(ptr %a.ptr630), !dbg !351
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64) to ptr)), !dbg !351
  %call631 = call i64 @mir_result_blocks(), !dbg !351
  %call632 = call ptr @__vela_i64_to_string(i64 %call631), !dbg !351
  %r.nat633 = ptrtoint ptr %call632 to i64, !dbg !351
  %a.ptr634 = inttoptr i64 %r.nat633 to ptr, !dbg !351
  call void @eprint(ptr %a.ptr634), !dbg !351
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64) to ptr)), !dbg !351
  %call635 = call i64 @mir_result_locals(), !dbg !351
  %call636 = call ptr @__vela_i64_to_string(i64 %call635), !dbg !351
  %r.nat637 = ptrtoint ptr %call636 to i64, !dbg !351
  %a.ptr638 = inttoptr i64 %r.nat637 to ptr, !dbg !351
  call void @eprint(ptr %a.ptr638), !dbg !351
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64) to ptr)), !dbg !351
  %call639 = call i64 @mir_result_stmts(), !dbg !351
  %call640 = call ptr @__vela_i64_to_string(i64 %call639), !dbg !351
  %r.nat641 = ptrtoint ptr %call640 to i64, !dbg !351
  %a.ptr642 = inttoptr i64 %r.nat641 to ptr, !dbg !351
  call void @eprintln(ptr %a.ptr642), !dbg !351
  store i64 0, ptr %match.res606, align 8, !dbg !351
  br label %match.end617, !dbg !351

match.next624:                                    ; preds = %tag.done610
  %ctor.ptr644 = call ptr @HirDecl.Struct(), !dbg !351
  %ctag.ptr645 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr644, i32 0, i32 0, !dbg !351
  %ctag.i8646 = load i8, ptr %ctag.ptr645, align 1, !dbg !351
  %ctag647 = zext i8 %ctag.i8646 to i64, !dbg !351
  %match.cmp648 = icmp eq i64 %tag616, %ctag647, !dbg !351
  br i1 %match.cmp648, label %match.arm643, label %match.next649, !dbg !351

match.arm643:                                     ; preds = %match.next624
  %subj.ptr2650 = inttoptr i64 %call604 to ptr, !dbg !351
  %pay.ptr651 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2650, i32 0, i32 1, !dbg !351
  %payload652 = load i64, ptr %pay.ptr651, align 8, !dbg !351
  br label %match.end617, !dbg !351

match.next649:                                    ; preds = %match.next624
  %ctor.ptr654 = call ptr @HirDecl.Enum(), !dbg !351
  %ctag.ptr655 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr654, i32 0, i32 0, !dbg !351
  %ctag.i8656 = load i8, ptr %ctag.ptr655, align 1, !dbg !351
  %ctag657 = zext i8 %ctag.i8656 to i64, !dbg !351
  %match.cmp658 = icmp eq i64 %tag616, %ctag657, !dbg !351
  br i1 %match.cmp658, label %match.arm653, label %match.next659, !dbg !351

match.arm653:                                     ; preds = %match.next649
  %subj.ptr2660 = inttoptr i64 %call604 to ptr, !dbg !351
  %pay.ptr661 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2660, i32 0, i32 1, !dbg !351
  %payload662 = load i64, ptr %pay.ptr661, align 8, !dbg !351
  br label %match.end617, !dbg !351

match.next659:                                    ; preds = %match.next649
  %ctor.ptr664 = call ptr @HirDecl.Impl(), !dbg !351
  %ctag.ptr665 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr664, i32 0, i32 0, !dbg !351
  %ctag.i8666 = load i8, ptr %ctag.ptr665, align 1, !dbg !351
  %ctag667 = zext i8 %ctag.i8666 to i64, !dbg !351
  %match.cmp668 = icmp eq i64 %tag616, %ctag667, !dbg !351
  br i1 %match.cmp668, label %match.arm663, label %match.next669, !dbg !351

match.arm663:                                     ; preds = %match.next659
  %subj.ptr2670 = inttoptr i64 %call604 to ptr, !dbg !351
  %pay.ptr671 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2670, i32 0, i32 1, !dbg !351
  %payload672 = load i64, ptr %pay.ptr671, align 8, !dbg !351
  br label %match.end617, !dbg !351

match.next669:                                    ; preds = %match.next659
  %ctor.ptr674 = call ptr @HirDecl.Trait(), !dbg !351
  %ctag.ptr675 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr674, i32 0, i32 0, !dbg !351
  %ctag.i8676 = load i8, ptr %ctag.ptr675, align 1, !dbg !351
  %ctag677 = zext i8 %ctag.i8676 to i64, !dbg !351
  %match.cmp678 = icmp eq i64 %tag616, %ctag677, !dbg !351
  br i1 %match.cmp678, label %match.arm673, label %match.end617, !dbg !351

match.arm673:                                     ; preds = %match.next669
  %subj.ptr2679 = inttoptr i64 %call604 to ptr, !dbg !351
  %pay.ptr680 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2679, i32 0, i32 1, !dbg !351
  %payload681 = load i64, ptr %pay.ptr680, align 8, !dbg !351
  br label %match.end617, !dbg !351

then690:                                          ; preds = %merge580
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64) to ptr)), !dbg !350
  %parse_total693 = load i64, ptr %parse_total, align 8, !dbg !350
  %call694 = call ptr @__vela_i64_to_string(i64 %parse_total693), !dbg !350
  %r.nat695 = ptrtoint ptr %call694 to i64, !dbg !350
  %a.ptr696 = inttoptr i64 %r.nat695 to ptr, !dbg !350
  call void @eprint(ptr %a.ptr696), !dbg !350
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64) to ptr)), !dbg !350
  %struct697 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !353
  %field698 = getelementptr inbounds nuw { i64, i64 }, ptr %struct697, i32 0, i32 0, !dbg !353
  store i64 %input_path171, ptr %field698, align 8, !dbg !353
  %decls699 = load i64, ptr %decls, align 8, !dbg !353
  %field700 = getelementptr inbounds nuw { i64, i64 }, ptr %struct697, i32 0, i32 1, !dbg !353
  store i64 %decls699, ptr %field700, align 8, !dbg !353
  %struct.i64701 = ptrtoint ptr %struct697 to i64, !dbg !353
  %file702 = alloca i64, align 8, !dbg !353
  store i64 %struct.i64701, ptr %file702, align 8, !dbg !353
    #dbg_declare(ptr %file702, !191, !DIExpression(), !354)
  %chk = alloca i64, align 8, !dbg !355
  %call703 = call i64 @Checker.new(), !dbg !355
  store i64 %call703, ptr %chk, align 8, !dbg !355
    #dbg_declare(ptr %chk, !192, !DIExpression(), !356)
  %chk704 = load i64, ptr %chk, align 8, !dbg !355
  %call705 = call i64 @Checker.check(i64 %chk704, i64 %struct.i64701), !dbg !355
  %chk706 = load i64, ptr %chk, align 8, !dbg !357
  %call707 = call i64 @Checker.get_warnings(i64 %chk706), !dbg !357
  %warnings = alloca i64, align 8, !dbg !357
  store i64 %call707, ptr %warnings, align 8, !dbg !357
    #dbg_declare(ptr %warnings, !193, !DIExpression(), !358)
  %call708 = call i64 @List.len(i64 %call707), !dbg !359
  %warn_count = alloca i64, align 8, !dbg !359
  store i64 %call708, ptr %warn_count, align 8, !dbg !359
    #dbg_declare(ptr %warn_count, !194, !DIExpression(), !360)
  %gt709 = icmp sgt i64 %call708, 0, !dbg !359
  %gt.i64710 = zext i1 %gt709 to i64, !dbg !359
  %cond711 = trunc i64 %gt.i64710 to i1, !dbg !359
  br i1 %cond711, label %then712, label %else713, !dbg !359

else691:                                          ; preds = %merge580
  br label %merge692, !dbg !361

merge692:                                         ; preds = %else691
  %total_phases = alloca i64, align 8, !dbg !362
  store i64 2, ptr %total_phases, align 8, !dbg !362
    #dbg_declare(ptr %total_phases, !201, !DIExpression(), !363)
  %run_hir = alloca i64, align 8, !dbg !364
  store i64 0, ptr %run_hir, align 8, !dbg !364
    #dbg_declare(ptr %run_hir, !202, !DIExpression(), !365)
  %s.ptr751 = inttoptr i64 %r.nat43 to ptr, !dbg !364
  %field752 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr751, i32 0, i32 14, !dbg !364
  %enable_hir753 = load i64, ptr %field752, align 8, !dbg !364
  %cond754 = trunc i64 %enable_hir753 to i1, !dbg !364
  br i1 %cond754, label %then755, label %else756, !dbg !364

then712:                                          ; preds = %then690
  %wi = alloca i64, align 8, !dbg !366
  store i64 0, ptr %wi, align 8, !dbg !366
    #dbg_declare(ptr %wi, !195, !DIExpression(), !367)
  br label %while.cond715, !dbg !368

else713:                                          ; preds = %then690
  br label %merge714, !dbg !369

merge714:                                         ; preds = %else713, %while.end717
  %ifval727 = phi i64 [ 0, %while.end717 ], [ 0, %else713 ], !dbg !369
  %chk728 = load i64, ptr %chk, align 8, !dbg !370
  %call729 = call i64 @Checker.get_errors(i64 %chk728), !dbg !370
  %errors = alloca i64, align 8, !dbg !370
  store i64 %call729, ptr %errors, align 8, !dbg !370
    #dbg_declare(ptr %errors, !197, !DIExpression(), !371)
  %call730 = call i64 @List.len(i64 %call729), !dbg !372
  %err_count = alloca i64, align 8, !dbg !372
  store i64 %call730, ptr %err_count, align 8, !dbg !372
    #dbg_declare(ptr %err_count, !198, !DIExpression(), !373)
  %gt731 = icmp sgt i64 %call730, 0, !dbg !372
  %gt.i64732 = zext i1 %gt731 to i64, !dbg !372
  %cond733 = trunc i64 %gt.i64732 to i1, !dbg !372
  br i1 %cond733, label %then734, label %else735, !dbg !372

while.cond715:                                    ; preds = %while.body716, %then712
  %wi718 = load i64, ptr %wi, align 8, !dbg !368
  %lt719 = icmp slt i64 %wi718, %call708, !dbg !368
  %lt.i64720 = zext i1 %lt719 to i64, !dbg !368
  %cond721 = trunc i64 %lt.i64720 to i1, !dbg !368
  br i1 %cond721, label %while.body716, label %while.end717, !dbg !368

while.body716:                                    ; preds = %while.cond715
  %wi722 = load i64, ptr %wi, align 8, !dbg !374
  %idx723 = call i64 @List.__index(i64 %call707, i64 %wi722), !dbg !374
  %wmsg = alloca i64, align 8, !dbg !374
  store i64 %idx723, ptr %wmsg, align 8, !dbg !374
    #dbg_declare(ptr %wmsg, !196, !DIExpression(), !375)
  %a.ptr724 = inttoptr i64 %idx723 to ptr, !dbg !374
  call void @eprintln(ptr %a.ptr724), !dbg !374
  %wi725 = load i64, ptr %wi, align 8, !dbg !369
  %add726 = add i64 %wi725, 1, !dbg !369
  store i64 %add726, ptr %wi, align 8, !dbg !369
  br label %while.cond715, !dbg !369

while.end717:                                     ; preds = %while.cond715
  br label %merge714, !dbg !369

then734:                                          ; preds = %merge714
  %ei737 = alloca i64, align 8, !dbg !376
  store i64 0, ptr %ei737, align 8, !dbg !376
    #dbg_declare(ptr %ei737, !199, !DIExpression(), !377)
  br label %while.cond738, !dbg !378

else735:                                          ; preds = %merge714
  br label %merge736, !dbg !379

merge736:                                         ; preds = %else735, %while.end740
  %ifval750 = phi i64 [ 0, %while.end740 ], [ 0, %else735 ], !dbg !379
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64) to ptr)), !dbg !379
  ret void, !dbg !361

while.cond738:                                    ; preds = %while.body739, %then734
  %ei741 = load i64, ptr %ei737, align 8, !dbg !378
  %lt742 = icmp slt i64 %ei741, %call730, !dbg !378
  %lt.i64743 = zext i1 %lt742 to i64, !dbg !378
  %cond744 = trunc i64 %lt.i64743 to i1, !dbg !378
  br i1 %cond744, label %while.body739, label %while.end740, !dbg !378

while.body739:                                    ; preds = %while.cond738
  %ei745 = load i64, ptr %ei737, align 8, !dbg !380
  %idx746 = call i64 @List.__index(i64 %call729, i64 %ei745), !dbg !380
  %msg = alloca i64, align 8, !dbg !380
  store i64 %idx746, ptr %msg, align 8, !dbg !380
    #dbg_declare(ptr %msg, !200, !DIExpression(), !381)
  %a.ptr747 = inttoptr i64 %idx746 to ptr, !dbg !380
  call void @eprintln(ptr %a.ptr747), !dbg !380
  %ei748 = load i64, ptr %ei737, align 8, !dbg !379
  %add749 = add i64 %ei748, 1, !dbg !379
  store i64 %add749, ptr %ei737, align 8, !dbg !379
  br label %while.cond738, !dbg !379

while.end740:                                     ; preds = %while.cond738
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64) to ptr)), !dbg !379
  call void @__libc_exit(i32 1), !dbg !379
  br label %merge736, !dbg !379

then755:                                          ; preds = %merge692
  store i64 1, ptr %run_hir, align 8, !dbg !382
  store i64 3, ptr %total_phases, align 8, !dbg !383
  br label %merge757, !dbg !383

else756:                                          ; preds = %merge692
  br label %merge757, !dbg !383

merge757:                                         ; preds = %else756, %then755
  %ifval758 = phi i64 [ 3, %then755 ], [ 0, %else756 ], !dbg !383
  %s.ptr759 = inttoptr i64 %r.nat43 to ptr, !dbg !383
  %field760 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr759, i32 0, i32 15, !dbg !383
  %enable_mir761 = load i64, ptr %field760, align 8, !dbg !383
  %cond762 = trunc i64 %enable_mir761 to i1, !dbg !383
  br i1 %cond762, label %then763, label %else764, !dbg !383

then763:                                          ; preds = %merge757
  store i64 1, ptr %run_hir, align 8, !dbg !384
  store i64 4, ptr %total_phases, align 8, !dbg !385
  br label %merge765, !dbg !385

else764:                                          ; preds = %merge757
  br label %merge765, !dbg !385

merge765:                                         ; preds = %else764, %then763
  %ifval766 = phi i64 [ 4, %then763 ], [ 0, %else764 ], !dbg !385
  %run_hir767 = load i64, ptr %run_hir, align 8, !dbg !385
  %eq768 = icmp eq i64 %run_hir767, 1, !dbg !385
  %eq.i64769 = zext i1 %eq768 to i64, !dbg !385
  %cond770 = trunc i64 %eq.i64769 to i1, !dbg !385
  br i1 %cond770, label %then771, label %else772, !dbg !385

then771:                                          ; preds = %merge765
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64) to ptr)), !dbg !385
  %total_phases774 = load i64, ptr %total_phases, align 8, !dbg !385
  %call775 = call ptr @__vela_i64_to_string(i64 %total_phases774), !dbg !385
  %r.nat776 = ptrtoint ptr %call775 to i64, !dbg !385
  %a.ptr777 = inttoptr i64 %r.nat776 to ptr, !dbg !385
  call void @eprint(ptr %a.ptr777), !dbg !385
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64) to ptr)), !dbg !385
  %struct778 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !386
  %field779 = getelementptr inbounds nuw { i64, i64 }, ptr %struct778, i32 0, i32 0, !dbg !386
  store i64 %input_path171, ptr %field779, align 8, !dbg !386
  %decls780 = load i64, ptr %decls, align 8, !dbg !386
  %field781 = getelementptr inbounds nuw { i64, i64 }, ptr %struct778, i32 0, i32 1, !dbg !386
  store i64 %decls780, ptr %field781, align 8, !dbg !386
  %struct.i64782 = ptrtoint ptr %struct778 to i64, !dbg !386
  %hir_file = alloca i64, align 8, !dbg !386
  store i64 %struct.i64782, ptr %hir_file, align 8, !dbg !386
    #dbg_declare(ptr %hir_file, !203, !DIExpression(), !387)
  %lowerer783 = alloca i64, align 8, !dbg !388
  %call784 = call i64 @Lowerer.new(), !dbg !388
  store i64 %call784, ptr %lowerer783, align 8, !dbg !388
    #dbg_declare(ptr %lowerer783, !204, !DIExpression(), !389)
  %lowerer785 = load i64, ptr %lowerer783, align 8, !dbg !388
  %call786 = call i64 @Lowerer.lower_file(i64 %lowerer785, i64 %struct.i64782), !dbg !388
  %lowerer787 = load i64, ptr %lowerer783, align 8, !dbg !390
  %call788 = call i64 @Lowerer.get_errors(i64 %lowerer787), !dbg !390
  %low_errors789 = alloca i64, align 8, !dbg !390
  store i64 %call788, ptr %low_errors789, align 8, !dbg !390
    #dbg_declare(ptr %low_errors789, !205, !DIExpression(), !391)
  %call790 = call i64 @List.len(i64 %call788), !dbg !392
  %low_err_count791 = alloca i64, align 8, !dbg !392
  store i64 %call790, ptr %low_err_count791, align 8, !dbg !392
    #dbg_declare(ptr %low_err_count791, !206, !DIExpression(), !393)
  %gt792 = icmp sgt i64 %call790, 0, !dbg !392
  %gt.i64793 = zext i1 %gt792 to i64, !dbg !392
  %cond794 = trunc i64 %gt.i64793 to i1, !dbg !392
  br i1 %cond794, label %then795, label %else796, !dbg !392

else772:                                          ; preds = %merge765
  br label %merge773, !dbg !394

merge773:                                         ; preds = %else772, %merge818
  %ifval993 = phi i64 [ %ifval992, %merge818 ], [ 0, %else772 ], !dbg !394
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64) to ptr)), !dbg !394
  %total_phases994 = load i64, ptr %total_phases, align 8, !dbg !394
  %call995 = call ptr @__vela_i64_to_string(i64 %total_phases994), !dbg !394
  %r.nat996 = ptrtoint ptr %call995 to i64, !dbg !394
  %a.ptr997 = inttoptr i64 %r.nat996 to ptr, !dbg !394
  call void @eprint(ptr %a.ptr997), !dbg !394
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64) to ptr)), !dbg !394
  %total_phases998 = load i64, ptr %total_phases, align 8, !dbg !394
  %call999 = call ptr @__vela_i64_to_string(i64 %total_phases998), !dbg !394
  %r.nat1000 = ptrtoint ptr %call999 to i64, !dbg !394
  %a.ptr1001 = inttoptr i64 %r.nat1000 to ptr, !dbg !394
  call void @eprint(ptr %a.ptr1001), !dbg !394
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64) to ptr)), !dbg !394
  %struct1002 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !395
  %field1003 = getelementptr inbounds nuw { i64, i64 }, ptr %struct1002, i32 0, i32 0, !dbg !395
  store i64 %input_path171, ptr %field1003, align 8, !dbg !395
  %decls1004 = load i64, ptr %decls, align 8, !dbg !395
  %field1005 = getelementptr inbounds nuw { i64, i64 }, ptr %struct1002, i32 0, i32 1, !dbg !395
  store i64 %decls1004, ptr %field1005, align 8, !dbg !395
  %struct.i641006 = ptrtoint ptr %struct1002 to i64, !dbg !395
  %file1007 = alloca i64, align 8, !dbg !395
  store i64 %struct.i641006, ptr %file1007, align 8, !dbg !395
    #dbg_declare(ptr %file1007, !226, !DIExpression(), !396)
  %ctx = alloca i64, align 8, !dbg !397
  %triple1008 = load ptr, ptr %triple, align 8, !dbg !397
  %v.i641009 = ptrtoint ptr %triple1008 to i64, !dbg !397
  %call1010 = call i64 @CodegenCtx.new(i64 %input_path171, i64 %v.i641009), !dbg !397
  store i64 %call1010, ptr %ctx, align 8, !dbg !397
    #dbg_declare(ptr %ctx, !227, !DIExpression(), !398)
  %s.ptr1011 = inttoptr i64 %r.nat43 to ptr, !dbg !397
  %field1012 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1011, i32 0, i32 8, !dbg !397
  %test_mode1013 = load i64, ptr %field1012, align 8, !dbg !397
  %cond1014 = trunc i64 %test_mode1013 to i1, !dbg !397
  br i1 %cond1014, label %then1015, label %else1016, !dbg !397

then795:                                          ; preds = %then771
  %ei798 = alloca i64, align 8, !dbg !399
  store i64 0, ptr %ei798, align 8, !dbg !399
    #dbg_declare(ptr %ei798, !207, !DIExpression(), !400)
  br label %while.cond799, !dbg !401

else796:                                          ; preds = %then771
  br label %merge797, !dbg !402

merge797:                                         ; preds = %else796, %while.end801
  %ifval811 = phi i64 [ 0, %while.end801 ], [ 0, %else796 ], !dbg !402
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64) to ptr)), !dbg !402
  %s.ptr812 = inttoptr i64 %r.nat43 to ptr, !dbg !402
  %field813 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr812, i32 0, i32 15, !dbg !402
  %enable_mir814 = load i64, ptr %field813, align 8, !dbg !402
  %cond815 = trunc i64 %enable_mir814 to i1, !dbg !402
  br i1 %cond815, label %then816, label %else817, !dbg !402

while.cond799:                                    ; preds = %while.body800, %then795
  %ei802 = load i64, ptr %ei798, align 8, !dbg !401
  %lt803 = icmp slt i64 %ei802, %call790, !dbg !401
  %lt.i64804 = zext i1 %lt803 to i64, !dbg !401
  %cond805 = trunc i64 %lt.i64804 to i1, !dbg !401
  br i1 %cond805, label %while.body800, label %while.end801, !dbg !401

while.body800:                                    ; preds = %while.cond799
  %ei806 = load i64, ptr %ei798, align 8, !dbg !401
  %idx807 = call i64 @List.__index(i64 %call788, i64 %ei806), !dbg !401
  %a.ptr808 = inttoptr i64 %idx807 to ptr, !dbg !401
  call void @eprintln(ptr %a.ptr808), !dbg !401
  %ei809 = load i64, ptr %ei798, align 8, !dbg !402
  %add810 = add i64 %ei809, 1, !dbg !402
  store i64 %add810, ptr %ei798, align 8, !dbg !402
  br label %while.cond799, !dbg !402

while.end801:                                     ; preds = %while.cond799
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64) to ptr)), !dbg !402
  call void @__libc_exit(i32 1), !dbg !402
  br label %merge797, !dbg !402

then816:                                          ; preds = %merge797
  %s.ptr819 = inttoptr i64 %r.nat43 to ptr, !dbg !402
  %field820 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr819, i32 0, i32 12, !dbg !402
  %dump_mir821 = load i64, ptr %field820, align 8, !dbg !402
  %cond822 = trunc i64 %dump_mir821 to i1, !dbg !402
  br i1 %cond822, label %then823, label %else824, !dbg !402

else817:                                          ; preds = %merge797
  br label %merge818, !dbg !394

merge818:                                         ; preds = %else817, %while.end838
  %ifval992 = phi i64 [ 0, %while.end838 ], [ 0, %else817 ], !dbg !394
  br label %merge773, !dbg !394

then823:                                          ; preds = %then816
  %call826 = call i64 @mir_set_verbose(i64 1), !dbg !402
  br label %merge825, !dbg !402

else824:                                          ; preds = %then816
  br label %merge825, !dbg !402

merge825:                                         ; preds = %else824, %then823
  %ifval827 = phi i64 [ %call826, %then823 ], [ 0, %else824 ], !dbg !402
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64) to ptr)), !dbg !402
  %total_phases828 = load i64, ptr %total_phases, align 8, !dbg !402
  %call829 = call ptr @__vela_i64_to_string(i64 %total_phases828), !dbg !402
  %r.nat830 = ptrtoint ptr %call829 to i64, !dbg !402
  %a.ptr831 = inttoptr i64 %r.nat830 to ptr, !dbg !402
  call void @eprint(ptr %a.ptr831), !dbg !402
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64) to ptr)), !dbg !402
  %mir_fn_count = alloca i64, align 8, !dbg !403
  store i64 0, ptr %mir_fn_count, align 8, !dbg !403
    #dbg_declare(ptr %mir_fn_count, !208, !DIExpression(), !404)
  %mir_total_blocks = alloca i64, align 8, !dbg !405
  store i64 0, ptr %mir_total_blocks, align 8, !dbg !405
    #dbg_declare(ptr %mir_total_blocks, !209, !DIExpression(), !406)
  %mir_total_reachable = alloca i64, align 8, !dbg !407
  store i64 0, ptr %mir_total_reachable, align 8, !dbg !407
    #dbg_declare(ptr %mir_total_reachable, !210, !DIExpression(), !408)
  %mir_total_loops = alloca i64, align 8, !dbg !409
  store i64 0, ptr %mir_total_loops, align 8, !dbg !409
    #dbg_declare(ptr %mir_total_loops, !211, !DIExpression(), !410)
  %mir_borrow_conflicts = alloca i64, align 8, !dbg !411
  store i64 0, ptr %mir_borrow_conflicts, align 8, !dbg !411
    #dbg_declare(ptr %mir_borrow_conflicts, !212, !DIExpression(), !412)
  %mir_borrow_packed = alloca i64, align 8, !dbg !413
  store i64 0, ptr %mir_borrow_packed, align 8, !dbg !413
    #dbg_declare(ptr %mir_borrow_packed, !213, !DIExpression(), !414)
  %mir_escape_packed = alloca i64, align 8, !dbg !415
  store i64 0, ptr %mir_escape_packed, align 8, !dbg !415
    #dbg_declare(ptr %mir_escape_packed, !214, !DIExpression(), !416)
  %mir_scope_violations = alloca i64, align 8, !dbg !417
  store i64 0, ptr %mir_scope_violations, align 8, !dbg !417
    #dbg_declare(ptr %mir_scope_violations, !215, !DIExpression(), !418)
  %mir_num_arenas = alloca i64, align 8, !dbg !419
  store i64 0, ptr %mir_num_arenas, align 8, !dbg !419
    #dbg_declare(ptr %mir_num_arenas, !216, !DIExpression(), !420)
  %lowerer832 = load i64, ptr %lowerer783, align 8, !dbg !421
  %call833 = call i64 @Lowerer.get_decl_count(i64 %lowerer832), !dbg !421
  %n_decls834 = alloca i64, align 8, !dbg !421
  store i64 %call833, ptr %n_decls834, align 8, !dbg !421
    #dbg_declare(ptr %n_decls834, !217, !DIExpression(), !422)
  %di835 = alloca i64, align 8, !dbg !423
  store i64 0, ptr %di835, align 8, !dbg !423
    #dbg_declare(ptr %di835, !218, !DIExpression(), !424)
  br label %while.cond836, !dbg !425

while.cond836:                                    ; preds = %match.end858, %merge825
  %di839 = load i64, ptr %di835, align 8, !dbg !425
  %lt840 = icmp slt i64 %di839, %call833, !dbg !425
  %lt.i64841 = zext i1 %lt840 to i64, !dbg !425
  %cond842 = trunc i64 %lt.i64841 to i1, !dbg !425
  br i1 %cond842, label %while.body837, label %while.end838, !dbg !425

while.body837:                                    ; preds = %while.cond836
  %lowerer843 = load i64, ptr %lowerer783, align 8, !dbg !426
  %di844 = load i64, ptr %di835, align 8, !dbg !426
  %call845 = call i64 @Lowerer.get_decl(i64 %lowerer843, i64 %di844), !dbg !426
  %d846 = alloca i64, align 8, !dbg !426
  store i64 %call845, ptr %d846, align 8, !dbg !426
    #dbg_declare(ptr %d846, !219, !DIExpression(), !427)
  %match.res847 = alloca i64, align 8, !dbg !426
  store i64 0, ptr %match.res847, align 8, !dbg !426
  %is.null848 = icmp eq i64 %call845, 0, !dbg !426
  br i1 %is.null848, label %tag.null850, label %tag.gep849, !dbg !426

while.end838:                                     ; preds = %while.cond836
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64) to ptr)), !dbg !428
  %mir_fn_count939 = load i64, ptr %mir_fn_count, align 8, !dbg !428
  %call940 = call ptr @__vela_i64_to_string(i64 %mir_fn_count939), !dbg !428
  %r.nat941 = ptrtoint ptr %call940 to i64, !dbg !428
  %a.ptr942 = inttoptr i64 %r.nat941 to ptr, !dbg !428
  call void @eprint(ptr %a.ptr942), !dbg !428
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64) to ptr)), !dbg !428
  %mir_total_blocks943 = load i64, ptr %mir_total_blocks, align 8, !dbg !428
  %call944 = call ptr @__vela_i64_to_string(i64 %mir_total_blocks943), !dbg !428
  %r.nat945 = ptrtoint ptr %call944 to i64, !dbg !428
  %a.ptr946 = inttoptr i64 %r.nat945 to ptr, !dbg !428
  call void @eprint(ptr %a.ptr946), !dbg !428
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64) to ptr)), !dbg !428
  %mir_total_loops947 = load i64, ptr %mir_total_loops, align 8, !dbg !428
  %call948 = call ptr @__vela_i64_to_string(i64 %mir_total_loops947), !dbg !428
  %r.nat949 = ptrtoint ptr %call948 to i64, !dbg !428
  %a.ptr950 = inttoptr i64 %r.nat949 to ptr, !dbg !428
  call void @eprint(ptr %a.ptr950), !dbg !428
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64) to ptr)), !dbg !428
  %mir_total_blocks951 = load i64, ptr %mir_total_blocks, align 8, !dbg !428
  %mir_total_reachable952 = load i64, ptr %mir_total_reachable, align 8, !dbg !428
  %sub = sub i64 %mir_total_blocks951, %mir_total_reachable952, !dbg !428
  %call953 = call ptr @__vela_i64_to_string(i64 %sub), !dbg !428
  %r.nat954 = ptrtoint ptr %call953 to i64, !dbg !428
  %a.ptr955 = inttoptr i64 %r.nat954 to ptr, !dbg !428
  call void @eprint(ptr %a.ptr955), !dbg !428
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64) to ptr)), !dbg !428
  %mir_borrow_packed956 = load i64, ptr %mir_borrow_packed, align 8, !dbg !429
  %and = and i64 %mir_borrow_packed956, 4294967295, !dbg !429
  %borrow_total = alloca i64, align 8, !dbg !429
  store i64 %and, ptr %borrow_total, align 8, !dbg !429
    #dbg_declare(ptr %borrow_total, !220, !DIExpression(), !430)
  %mir_borrow_packed957 = load i64, ptr %mir_borrow_packed, align 8, !dbg !431
  %shr = ashr i64 %mir_borrow_packed957, 32, !dbg !431
  %borrow_mut = alloca i64, align 8, !dbg !431
  store i64 %shr, ptr %borrow_mut, align 8, !dbg !431
    #dbg_declare(ptr %borrow_mut, !221, !DIExpression(), !432)
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64) to ptr)), !dbg !431
  %call958 = call ptr @__vela_i64_to_string(i64 %and), !dbg !431
  %r.nat959 = ptrtoint ptr %call958 to i64, !dbg !431
  %a.ptr960 = inttoptr i64 %r.nat959 to ptr, !dbg !431
  call void @eprint(ptr %a.ptr960), !dbg !431
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64) to ptr)), !dbg !431
  %call961 = call ptr @__vela_i64_to_string(i64 %shr), !dbg !431
  %r.nat962 = ptrtoint ptr %call961 to i64, !dbg !431
  %a.ptr963 = inttoptr i64 %r.nat962 to ptr, !dbg !431
  call void @eprint(ptr %a.ptr963), !dbg !431
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64) to ptr)), !dbg !431
  %mir_borrow_conflicts964 = load i64, ptr %mir_borrow_conflicts, align 8, !dbg !433
  %and965 = and i64 %mir_borrow_conflicts964, 4294967295, !dbg !433
  %borrow_conflicts = alloca i64, align 8, !dbg !433
  store i64 %and965, ptr %borrow_conflicts, align 8, !dbg !433
    #dbg_declare(ptr %borrow_conflicts, !222, !DIExpression(), !434)
  %mir_borrow_conflicts966 = load i64, ptr %mir_borrow_conflicts, align 8, !dbg !435
  %shr967 = ashr i64 %mir_borrow_conflicts966, 32, !dbg !435
  %lifetime_violations = alloca i64, align 8, !dbg !435
  store i64 %shr967, ptr %lifetime_violations, align 8, !dbg !435
    #dbg_declare(ptr %lifetime_violations, !223, !DIExpression(), !436)
  %call968 = call ptr @__vela_i64_to_string(i64 %and965), !dbg !435
  %r.nat969 = ptrtoint ptr %call968 to i64, !dbg !435
  %a.ptr970 = inttoptr i64 %r.nat969 to ptr, !dbg !435
  call void @eprint(ptr %a.ptr970), !dbg !435
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64) to ptr)), !dbg !435
  %mir_escape_packed971 = load i64, ptr %mir_escape_packed, align 8, !dbg !437
  %shr972 = ashr i64 %mir_escape_packed971, 32, !dbg !437
  %escape_total = alloca i64, align 8, !dbg !437
  store i64 %shr972, ptr %escape_total, align 8, !dbg !437
    #dbg_declare(ptr %escape_total, !224, !DIExpression(), !438)
  %mir_escape_packed973 = load i64, ptr %mir_escape_packed, align 8, !dbg !394
  %and974 = and i64 %mir_escape_packed973, 4294967295, !dbg !394
  %escape_promotable = alloca i64, align 8, !dbg !394
  store i64 %and974, ptr %escape_promotable, align 8, !dbg !394
    #dbg_declare(ptr %escape_promotable, !225, !DIExpression(), !439)
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64) to ptr)), !dbg !394
  %call975 = call ptr @__vela_i64_to_string(i64 %shr972), !dbg !394
  %r.nat976 = ptrtoint ptr %call975 to i64, !dbg !394
  %a.ptr977 = inttoptr i64 %r.nat976 to ptr, !dbg !394
  call void @eprint(ptr %a.ptr977), !dbg !394
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64) to ptr)), !dbg !394
  %call978 = call ptr @__vela_i64_to_string(i64 %and974), !dbg !394
  %r.nat979 = ptrtoint ptr %call978 to i64, !dbg !394
  %a.ptr980 = inttoptr i64 %r.nat979 to ptr, !dbg !394
  call void @eprint(ptr %a.ptr980), !dbg !394
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64) to ptr)), !dbg !394
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64) to ptr)), !dbg !394
  %call981 = call ptr @__vela_i64_to_string(i64 %shr967), !dbg !394
  %r.nat982 = ptrtoint ptr %call981 to i64, !dbg !394
  %a.ptr983 = inttoptr i64 %r.nat982 to ptr, !dbg !394
  call void @eprint(ptr %a.ptr983), !dbg !394
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64) to ptr)), !dbg !394
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64) to ptr)), !dbg !394
  %mir_scope_violations984 = load i64, ptr %mir_scope_violations, align 8, !dbg !394
  %call985 = call ptr @__vela_i64_to_string(i64 %mir_scope_violations984), !dbg !394
  %r.nat986 = ptrtoint ptr %call985 to i64, !dbg !394
  %a.ptr987 = inttoptr i64 %r.nat986 to ptr, !dbg !394
  call void @eprint(ptr %a.ptr987), !dbg !394
  call void @eprint(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64) to ptr)), !dbg !394
  %mir_num_arenas988 = load i64, ptr %mir_num_arenas, align 8, !dbg !394
  %call989 = call ptr @__vela_i64_to_string(i64 %mir_num_arenas988), !dbg !394
  %r.nat990 = ptrtoint ptr %call989 to i64, !dbg !394
  %a.ptr991 = inttoptr i64 %r.nat990 to ptr, !dbg !394
  call void @eprint(ptr %a.ptr991), !dbg !394
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64) to ptr)), !dbg !394
  br label %merge818, !dbg !394

tag.gep849:                                       ; preds = %while.body837
  %subj.ptr852 = inttoptr i64 %call845 to ptr, !dbg !426
  %tag.ptr853 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr852, i32 0, i32 0, !dbg !426
  %tag.i8854 = load i8, ptr %tag.ptr853, align 1, !dbg !426
  %tag.ext855 = zext i8 %tag.i8854 to i64, !dbg !426
  br label %tag.done851, !dbg !426

tag.null850:                                      ; preds = %while.body837
  %tag.mask856 = and i64 %call845, 255, !dbg !426
  br label %tag.done851, !dbg !426

tag.done851:                                      ; preds = %tag.null850, %tag.gep849
  %tag857 = phi i64 [ %tag.ext855, %tag.gep849 ], [ %tag.mask856, %tag.null850 ], !dbg !426
  %ctor.ptr860 = call ptr @HirDecl.Fn(), !dbg !426
  %ctag.ptr861 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr860, i32 0, i32 0, !dbg !426
  %ctag.i8862 = load i8, ptr %ctag.ptr861, align 1, !dbg !426
  %ctag863 = zext i8 %ctag.i8862 to i64, !dbg !426
  %match.cmp864 = icmp eq i64 %tag857, %ctag863, !dbg !426
  br i1 %match.cmp864, label %match.arm859, label %match.next865, !dbg !426

match.end858:                                     ; preds = %match.arm927, %match.next923, %match.arm917, %match.arm907, %match.arm897, %match.arm859
  %match.val936 = load i64, ptr %match.res847, align 8, !dbg !440
  %di937 = load i64, ptr %di835, align 8, !dbg !428
  %add938 = add i64 %di937, 1, !dbg !428
  store i64 %add938, ptr %di835, align 8, !dbg !428
  br label %while.cond836, !dbg !428

match.arm859:                                     ; preds = %tag.done851
  %subj.ptr2866 = inttoptr i64 %call845 to ptr, !dbg !426
  %pay.ptr867 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2866, i32 0, i32 1, !dbg !426
  %payload868 = load i64, ptr %pay.ptr867, align 8, !dbg !426
  %call869 = call i64 @mir_build_and_cfg(i64 %payload868), !dbg !426
  %call870 = call i64 @mir_run_passes(), !dbg !426
  %mir_fn_count871 = load i64, ptr %mir_fn_count, align 8, !dbg !441
  %add872 = add i64 %mir_fn_count871, 1, !dbg !441
  store i64 %add872, ptr %mir_fn_count, align 8, !dbg !441
  %mir_total_blocks873 = load i64, ptr %mir_total_blocks, align 8, !dbg !442
  %call874 = call i64 @mir_result_blocks(), !dbg !442
  %add875 = add i64 %mir_total_blocks873, %call874, !dbg !442
  store i64 %add875, ptr %mir_total_blocks, align 8, !dbg !442
  %mir_total_loops876 = load i64, ptr %mir_total_loops, align 8, !dbg !443
  %call877 = call i64 @cfg_result_loops(), !dbg !443
  %add878 = add i64 %mir_total_loops876, %call877, !dbg !443
  store i64 %add878, ptr %mir_total_loops, align 8, !dbg !443
  %mir_total_reachable879 = load i64, ptr %mir_total_reachable, align 8, !dbg !444
  %call880 = call i64 @cfg_result_reachable(), !dbg !444
  %add881 = add i64 %mir_total_reachable879, %call880, !dbg !444
  store i64 %add881, ptr %mir_total_reachable, align 8, !dbg !444
  %mir_borrow_conflicts882 = load i64, ptr %mir_borrow_conflicts, align 8, !dbg !445
  %call883 = call i64 @pass_borrow_errors(), !dbg !445
  %add884 = add i64 %mir_borrow_conflicts882, %call883, !dbg !445
  store i64 %add884, ptr %mir_borrow_conflicts, align 8, !dbg !445
  %mir_borrow_packed885 = load i64, ptr %mir_borrow_packed, align 8, !dbg !446
  %call886 = call i64 @pass_lifetime_errors(), !dbg !446
  %add887 = add i64 %mir_borrow_packed885, %call886, !dbg !446
  store i64 %add887, ptr %mir_borrow_packed, align 8, !dbg !446
  %mir_escape_packed888 = load i64, ptr %mir_escape_packed, align 8, !dbg !447
  %call889 = call i64 @pass_escape_promotable(), !dbg !447
  %add890 = add i64 %mir_escape_packed888, %call889, !dbg !447
  store i64 %add890, ptr %mir_escape_packed, align 8, !dbg !447
  %mir_scope_violations891 = load i64, ptr %mir_scope_violations, align 8, !dbg !448
  %call892 = call i64 @pass_scope_violations(), !dbg !448
  %add893 = add i64 %mir_scope_violations891, %call892, !dbg !448
  store i64 %add893, ptr %mir_scope_violations, align 8, !dbg !448
  %mir_num_arenas894 = load i64, ptr %mir_num_arenas, align 8, !dbg !440
  %call895 = call i64 @pass_num_arenas(), !dbg !440
  %add896 = add i64 %mir_num_arenas894, %call895, !dbg !440
  store i64 %add896, ptr %mir_num_arenas, align 8, !dbg !440
  store i64 %add896, ptr %match.res847, align 8, !dbg !440
  br label %match.end858, !dbg !440

match.next865:                                    ; preds = %tag.done851
  %ctor.ptr898 = call ptr @HirDecl.Struct(), !dbg !440
  %ctag.ptr899 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr898, i32 0, i32 0, !dbg !440
  %ctag.i8900 = load i8, ptr %ctag.ptr899, align 1, !dbg !440
  %ctag901 = zext i8 %ctag.i8900 to i64, !dbg !440
  %match.cmp902 = icmp eq i64 %tag857, %ctag901, !dbg !440
  br i1 %match.cmp902, label %match.arm897, label %match.next903, !dbg !440

match.arm897:                                     ; preds = %match.next865
  %subj.ptr2904 = inttoptr i64 %call845 to ptr, !dbg !440
  %pay.ptr905 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2904, i32 0, i32 1, !dbg !440
  %payload906 = load i64, ptr %pay.ptr905, align 8, !dbg !440
  br label %match.end858, !dbg !440

match.next903:                                    ; preds = %match.next865
  %ctor.ptr908 = call ptr @HirDecl.Enum(), !dbg !440
  %ctag.ptr909 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr908, i32 0, i32 0, !dbg !440
  %ctag.i8910 = load i8, ptr %ctag.ptr909, align 1, !dbg !440
  %ctag911 = zext i8 %ctag.i8910 to i64, !dbg !440
  %match.cmp912 = icmp eq i64 %tag857, %ctag911, !dbg !440
  br i1 %match.cmp912, label %match.arm907, label %match.next913, !dbg !440

match.arm907:                                     ; preds = %match.next903
  %subj.ptr2914 = inttoptr i64 %call845 to ptr, !dbg !440
  %pay.ptr915 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2914, i32 0, i32 1, !dbg !440
  %payload916 = load i64, ptr %pay.ptr915, align 8, !dbg !440
  br label %match.end858, !dbg !440

match.next913:                                    ; preds = %match.next903
  %ctor.ptr918 = call ptr @HirDecl.Impl(), !dbg !440
  %ctag.ptr919 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr918, i32 0, i32 0, !dbg !440
  %ctag.i8920 = load i8, ptr %ctag.ptr919, align 1, !dbg !440
  %ctag921 = zext i8 %ctag.i8920 to i64, !dbg !440
  %match.cmp922 = icmp eq i64 %tag857, %ctag921, !dbg !440
  br i1 %match.cmp922, label %match.arm917, label %match.next923, !dbg !440

match.arm917:                                     ; preds = %match.next913
  %subj.ptr2924 = inttoptr i64 %call845 to ptr, !dbg !440
  %pay.ptr925 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2924, i32 0, i32 1, !dbg !440
  %payload926 = load i64, ptr %pay.ptr925, align 8, !dbg !440
  br label %match.end858, !dbg !440

match.next923:                                    ; preds = %match.next913
  %ctor.ptr928 = call ptr @HirDecl.Trait(), !dbg !440
  %ctag.ptr929 = getelementptr inbounds nuw %HirDecl, ptr %ctor.ptr928, i32 0, i32 0, !dbg !440
  %ctag.i8930 = load i8, ptr %ctag.ptr929, align 1, !dbg !440
  %ctag931 = zext i8 %ctag.i8930 to i64, !dbg !440
  %match.cmp932 = icmp eq i64 %tag857, %ctag931, !dbg !440
  br i1 %match.cmp932, label %match.arm927, label %match.end858, !dbg !440

match.arm927:                                     ; preds = %match.next923
  %subj.ptr2933 = inttoptr i64 %call845 to ptr, !dbg !440
  %pay.ptr934 = getelementptr inbounds nuw %HirDecl, ptr %subj.ptr2933, i32 0, i32 1, !dbg !440
  %payload935 = load i64, ptr %pay.ptr934, align 8, !dbg !440
  br label %match.end858, !dbg !440

then1015:                                         ; preds = %merge773
  %ctx1018 = load i64, ptr %ctx, align 8, !dbg !449
  %fset = call i64 @CodegenCtx.__field_set_test_mode(i64 %ctx1018, i64 1), !dbg !449
  %s.ptr1019 = inttoptr i64 %r.nat43 to ptr, !dbg !450
  %field1020 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1019, i32 0, i32 9, !dbg !450
  %test_filter1021 = load i64, ptr %field1020, align 8, !dbg !450
  %ctx1022 = load i64, ptr %ctx, align 8, !dbg !450
  %fset1023 = call i64 @CodegenCtx.__field_set_test_filter(i64 %ctx1022, i64 %test_filter1021), !dbg !450
  br label %merge1017, !dbg !450

else1016:                                         ; preds = %merge773
  br label %merge1017, !dbg !450

merge1017:                                        ; preds = %else1016, %then1015
  %ifval1024 = phi i64 [ %test_filter1021, %then1015 ], [ 0, %else1016 ], !dbg !450
  %s.ptr1025 = inttoptr i64 %r.nat43 to ptr, !dbg !450
  %field1026 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1025, i32 0, i32 13, !dbg !450
  %typed_abi1027 = load i64, ptr %field1026, align 8, !dbg !450
  %cond1028 = trunc i64 %typed_abi1027 to i1, !dbg !450
  br i1 %cond1028, label %then1029, label %else1030, !dbg !450

then1029:                                         ; preds = %merge1017
  call void @abi_set_typed(i64 1), !dbg !450
  br label %merge1031, !dbg !450

else1030:                                         ; preds = %merge1017
  br label %merge1031, !dbg !450

merge1031:                                        ; preds = %else1030, %then1029
  %ifval1032 = phi i64 [ 0, %then1029 ], [ 0, %else1030 ], !dbg !450
  %ctx1033 = load i64, ptr %ctx, align 8, !dbg !450
  %call1034 = call i64 @register_all_enum_types(i64 %ctx1033), !dbg !450
  %ctx1035 = load i64, ptr %ctx, align 8, !dbg !450
  %decls1036 = load i64, ptr %decls, align 8, !dbg !450
  %call1037 = call i64 @codegen_decls(i64 %ctx1035, i64 %decls1036), !dbg !450
  %ctx1038 = load i64, ptr %ctx, align 8, !dbg !450
  %call1039 = call i64 @CodegenCtx.finalize_debug(i64 %ctx1038), !dbg !450
  %ctx1040 = load i64, ptr %ctx, align 8, !dbg !451
  %call1041 = call i64 @CodegenCtx.get_module(i64 %ctx1040), !dbg !451
  %m = alloca i64, align 8, !dbg !451
  store i64 %call1041, ptr %m, align 8, !dbg !451
    #dbg_declare(ptr %m, !228, !DIExpression(), !452)
  %s.ptr1042 = inttoptr i64 %r.nat43 to ptr, !dbg !451
  %field1043 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1042, i32 0, i32 4, !dbg !451
  %emit_mode1044 = load i64, ptr %field1043, align 8, !dbg !451
  %streq1045 = call i64 @str_eq(i64 %emit_mode1044, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64)), !dbg !451
  %cond1046 = trunc i64 %streq1045 to i1, !dbg !451
  br i1 %cond1046, label %then1047, label %else1048, !dbg !451

then1047:                                         ; preds = %merge1031
  %s.ptr1050 = inttoptr i64 %r.nat43 to ptr, !dbg !451
  %field1051 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1050, i32 0, i32 2, !dbg !451
  %output_path = load i64, ptr %field1051, align 8, !dbg !451
  %streq1052 = call i64 @str_eq(i64 %output_path, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.146, i32 0, i32 1) to i64)), !dbg !451
  %cond1053 = trunc i64 %streq1052 to i1, !dbg !451
  br i1 %cond1053, label %then1054, label %else1055, !dbg !451

else1048:                                         ; preds = %merge1031
  %s.ptr1077 = inttoptr i64 %r.nat43 to ptr, !dbg !453
  %field1078 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1077, i32 0, i32 4, !dbg !453
  %emit_mode1079 = load i64, ptr %field1078, align 8, !dbg !453
  %streq1080 = call i64 @str_eq(i64 %emit_mode1079, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.150, i32 0, i32 1) to i64)), !dbg !453
  %cond1081 = trunc i64 %streq1080 to i1, !dbg !453
  br i1 %cond1081, label %then1082, label %else1083, !dbg !453

merge1049:                                        ; preds = %merge1084, %merge1075
  %ifval1155 = phi i64 [ %ifval1076, %merge1075 ], [ %ifval1154, %merge1084 ], !dbg !454
  %ctx1156 = load i64, ptr %ctx, align 8, !dbg !454
  %call1157 = call i64 @CodegenCtx.dispose(i64 %ctx1156), !dbg !454
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.157, i32 0, i32 1) to i64) to ptr)), !dbg !454
  ret void, !dbg !454

then1054:                                         ; preds = %then1047
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.147, i32 0, i32 1) to i64) to ptr)), !dbg !451
  call void @__libc_exit(i32 1), !dbg !451
  br label %merge1056, !dbg !451

else1055:                                         ; preds = %then1047
  br label %merge1056, !dbg !451

merge1056:                                        ; preds = %else1055, %then1054
  %ifval1057 = phi i64 [ 0, %then1054 ], [ 0, %else1055 ], !dbg !451
  %ctx1058 = load i64, ptr %ctx, align 8, !dbg !455
  %call1059 = call i64 @CodegenCtx.get_target_machine(i64 %ctx1058), !dbg !455
  %tm = alloca i64, align 8, !dbg !455
  store i64 %call1059, ptr %tm, align 8, !dbg !455
    #dbg_declare(ptr %tm, !229, !DIExpression(), !456)
  %eq1060 = icmp eq i64 %call1059, 0, !dbg !455
  %eq.i641061 = zext i1 %eq1060 to i64, !dbg !455
  %cond1062 = trunc i64 %eq.i641061 to i1, !dbg !455
  br i1 %cond1062, label %then1063, label %else1064, !dbg !455

then1063:                                         ; preds = %merge1056
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [51 x i8] }>, ptr @.vstr.148, i32 0, i32 1) to i64) to ptr)), !dbg !455
  call void @__libc_exit(i32 1), !dbg !455
  br label %merge1065, !dbg !455

else1064:                                         ; preds = %merge1056
  br label %merge1065, !dbg !455

merge1065:                                        ; preds = %else1064, %then1063
  %ifval1066 = phi i64 [ 0, %then1063 ], [ 0, %else1064 ], !dbg !455
  %s.ptr1067 = inttoptr i64 %r.nat43 to ptr, !dbg !453
  %field1068 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1067, i32 0, i32 2, !dbg !453
  %output_path1069 = load i64, ptr %field1068, align 8, !dbg !453
  %a.ptr1070 = inttoptr i64 %output_path1069 to ptr, !dbg !453
  %call1071 = call i64 @emit_to_file(i64 %call1059, i64 %call1041, ptr %a.ptr1070, i64 1), !dbg !453
  %rc = alloca i64, align 8, !dbg !453
  store i64 %call1071, ptr %rc, align 8, !dbg !453
    #dbg_declare(ptr %rc, !230, !DIExpression(), !457)
  %ne = icmp ne i64 %call1071, 0, !dbg !453
  %ne.i64 = zext i1 %ne to i64, !dbg !453
  %cond1072 = trunc i64 %ne.i64 to i1, !dbg !453
  br i1 %cond1072, label %then1073, label %else1074, !dbg !453

then1073:                                         ; preds = %merge1065
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.149, i32 0, i32 1) to i64) to ptr)), !dbg !453
  call void @__libc_exit(i32 1), !dbg !453
  br label %merge1075, !dbg !453

else1074:                                         ; preds = %merge1065
  br label %merge1075, !dbg !453

merge1075:                                        ; preds = %else1074, %then1073
  %ifval1076 = phi i64 [ 0, %then1073 ], [ 0, %else1074 ], !dbg !453
  br label %merge1049, !dbg !453

then1082:                                         ; preds = %else1048
  %s.ptr1085 = inttoptr i64 %r.nat43 to ptr, !dbg !453
  %field1086 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1085, i32 0, i32 2, !dbg !453
  %output_path1087 = load i64, ptr %field1086, align 8, !dbg !453
  %streq1088 = call i64 @str_eq(i64 %output_path1087, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.151, i32 0, i32 1) to i64)), !dbg !453
  %cond1089 = trunc i64 %streq1088 to i1, !dbg !453
  br i1 %cond1089, label %then1090, label %else1091, !dbg !453

else1083:                                         ; preds = %else1048
  %s.ptr1117 = inttoptr i64 %r.nat43 to ptr, !dbg !458
  %field1118 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1117, i32 0, i32 2, !dbg !458
  %output_path1119 = load i64, ptr %field1118, align 8, !dbg !458
  %streq1120 = call i64 @str_eq(i64 %output_path1119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.155, i32 0, i32 1) to i64)), !dbg !458
  %strne.cmp1121 = icmp eq i64 %streq1120, 0, !dbg !458
  %strne1122 = zext i1 %strne.cmp1121 to i64, !dbg !458
  %cond1123 = trunc i64 %strne1122 to i1, !dbg !458
  br i1 %cond1123, label %then1124, label %else1125, !dbg !458

merge1084:                                        ; preds = %merge1126, %merge1115
  %ifval1154 = phi i64 [ %ifval1116, %merge1115 ], [ %ifval1153, %merge1126 ], !dbg !454
  br label %merge1049, !dbg !454

then1090:                                         ; preds = %then1082
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.152, i32 0, i32 1) to i64) to ptr)), !dbg !453
  call void @__libc_exit(i32 1), !dbg !453
  br label %merge1092, !dbg !453

else1091:                                         ; preds = %then1082
  br label %merge1092, !dbg !453

merge1092:                                        ; preds = %else1091, %then1090
  %ifval1093 = phi i64 [ 0, %then1090 ], [ 0, %else1091 ], !dbg !453
  %ctx1094 = load i64, ptr %ctx, align 8, !dbg !459
  %call1095 = call i64 @CodegenCtx.get_target_machine(i64 %ctx1094), !dbg !459
  %tm1096 = alloca i64, align 8, !dbg !459
  store i64 %call1095, ptr %tm1096, align 8, !dbg !459
    #dbg_declare(ptr %tm1096, !231, !DIExpression(), !460)
  %eq1097 = icmp eq i64 %call1095, 0, !dbg !459
  %eq.i641098 = zext i1 %eq1097 to i64, !dbg !459
  %cond1099 = trunc i64 %eq.i641098 to i1, !dbg !459
  br i1 %cond1099, label %then1100, label %else1101, !dbg !459

then1100:                                         ; preds = %merge1092
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [53 x i8] }>, ptr @.vstr.153, i32 0, i32 1) to i64) to ptr)), !dbg !459
  call void @__libc_exit(i32 1), !dbg !459
  br label %merge1102, !dbg !459

else1101:                                         ; preds = %merge1092
  br label %merge1102, !dbg !459

merge1102:                                        ; preds = %else1101, %then1100
  %ifval1103 = phi i64 [ 0, %then1100 ], [ 0, %else1101 ], !dbg !459
  %s.ptr1104 = inttoptr i64 %r.nat43 to ptr, !dbg !458
  %field1105 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1104, i32 0, i32 2, !dbg !458
  %output_path1106 = load i64, ptr %field1105, align 8, !dbg !458
  %a.ptr1107 = inttoptr i64 %output_path1106 to ptr, !dbg !458
  %call1108 = call i64 @emit_to_file(i64 %call1095, i64 %call1041, ptr %a.ptr1107, i64 0), !dbg !458
  %rc1109 = alloca i64, align 8, !dbg !458
  store i64 %call1108, ptr %rc1109, align 8, !dbg !458
    #dbg_declare(ptr %rc1109, !232, !DIExpression(), !461)
  %ne1110 = icmp ne i64 %call1108, 0, !dbg !458
  %ne.i641111 = zext i1 %ne1110 to i64, !dbg !458
  %cond1112 = trunc i64 %ne.i641111 to i1, !dbg !458
  br i1 %cond1112, label %then1113, label %else1114, !dbg !458

then1113:                                         ; preds = %merge1102
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.154, i32 0, i32 1) to i64) to ptr)), !dbg !458
  call void @__libc_exit(i32 1), !dbg !458
  br label %merge1115, !dbg !458

else1114:                                         ; preds = %merge1102
  br label %merge1115, !dbg !458

merge1115:                                        ; preds = %else1114, %then1113
  %ifval1116 = phi i64 [ 0, %then1113 ], [ 0, %else1114 ], !dbg !458
  br label %merge1084, !dbg !458

then1124:                                         ; preds = %else1083
  %call1127 = call ptr @__vela_page_alloc(i64 8), !dbg !462
  %r.nat1128 = ptrtoint ptr %call1127 to i64, !dbg !462
  %err_buf = alloca i64, align 8, !dbg !462
  store i64 %r.nat1128, ptr %err_buf, align 8, !dbg !462
    #dbg_declare(ptr %err_buf, !233, !DIExpression(), !463)
  %s.ptr1129 = inttoptr i64 %r.nat43 to ptr, !dbg !464
  %field1130 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr1129, i32 0, i32 2, !dbg !464
  %output_path1131 = load i64, ptr %field1130, align 8, !dbg !464
  %a.ptr1132 = inttoptr i64 %output_path1131 to ptr, !dbg !464
  %call1133 = call i64 @LLVMPrintModuleToFile(i64 %call1041, ptr %a.ptr1132, i64 %r.nat1128), !dbg !464
  %result = alloca i64, align 8, !dbg !464
  store i64 %call1133, ptr %result, align 8, !dbg !464
    #dbg_declare(ptr %result, !234, !DIExpression(), !465)
  %ne1134 = icmp ne i64 %call1133, 0, !dbg !464
  %ne.i641135 = zext i1 %ne1134 to i64, !dbg !464
  %cond1136 = trunc i64 %ne.i641135 to i1, !dbg !464
  br i1 %cond1136, label %then1137, label %else1138, !dbg !464

else1125:                                         ; preds = %else1083
  %ctx1141 = load i64, ptr %ctx, align 8, !dbg !466
  %call1142 = call i64 @CodegenCtx.print_ir(i64 %ctx1141), !dbg !466
  %ir_msg = alloca i64, align 8, !dbg !466
  store i64 %call1142, ptr %ir_msg, align 8, !dbg !466
    #dbg_declare(ptr %ir_msg, !235, !DIExpression(), !467)
  %ne1143 = icmp ne i64 %call1142, 0, !dbg !466
  %ne.i641144 = zext i1 %ne1143 to i64, !dbg !466
  %cond1145 = trunc i64 %ne.i641144 to i1, !dbg !466
  br i1 %cond1145, label %then1146, label %else1147, !dbg !466

merge1126:                                        ; preds = %merge1148, %merge1139
  %ifval1153 = phi i64 [ %ifval1140, %merge1139 ], [ %ifval1152, %merge1148 ], !dbg !454
  br label %merge1084, !dbg !454

then1137:                                         ; preds = %then1124
  call void @eprintln(ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.156, i32 0, i32 1) to i64) to ptr)), !dbg !464
  call void @__libc_exit(i32 1), !dbg !464
  br label %merge1139, !dbg !464

else1138:                                         ; preds = %then1124
  br label %merge1139, !dbg !464

merge1139:                                        ; preds = %else1138, %then1137
  %ifval1140 = phi i64 [ 0, %then1137 ], [ 0, %else1138 ], !dbg !464
  br label %merge1126, !dbg !464

then1146:                                         ; preds = %else1125
  %call1149 = call ptr @__vela_raw_cstr(i64 %call1142), !dbg !454
  %r.nat1150 = ptrtoint ptr %call1149 to i64, !dbg !454
  %ir_str = alloca i64, align 8, !dbg !454
  store i64 %r.nat1150, ptr %ir_str, align 8, !dbg !454
    #dbg_declare(ptr %ir_str, !236, !DIExpression(), !468)
  %a.ptr1151 = inttoptr i64 %r.nat1150 to ptr, !dbg !454
  call void @print(ptr %a.ptr1151), !dbg !454
  call void @LLVMDisposeMessage(i64 %call1142), !dbg !454
  br label %merge1148, !dbg !454

else1147:                                         ; preds = %else1125
  br label %merge1148, !dbg !454

merge1148:                                        ; preds = %else1147, %then1146
  %ifval1152 = phi i64 [ 0, %then1146 ], [ 0, %else1147 ], !dbg !454
  br label %merge1126, !dbg !454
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
!5 = !DILocation(line: 96, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "parse_cli", linkageName: "parse_cli", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !7)
!7 = !{!8, !10, !11}
!8 = !DILocalVariable(name: "opts", scope: !6, file: !1, line: 100, type: !9)
!9 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!10 = !DILocalVariable(name: "i", scope: !6, file: !1, line: 120, type: !9)
!11 = !DILocalVariable(name: "arg", scope: !6, file: !1, line: 122, type: !9)
!12 = !DILocation(line: 100, column: 5, scope: !6)
!13 = !DILocation(line: 100, scope: !6)
!14 = !DILocation(line: 120, column: 5, scope: !6)
!15 = !DILocation(line: 120, scope: !6)
!16 = !DILocation(line: 121, column: 5, scope: !6)
!17 = !DILocation(line: 122, column: 9, scope: !6)
!18 = !DILocation(line: 122, scope: !6)
!19 = !DILocation(line: 256, column: 5, scope: !6)
!20 = !DILocation(line: 125, column: 31, scope: !6)
!21 = !DILocation(line: 126, column: 13, scope: !6)
!22 = !DILocation(line: 129, column: 28, scope: !6)
!23 = !DILocation(line: 130, column: 13, scope: !6)
!24 = !DILocation(line: 133, column: 15, scope: !6)
!25 = !DILocation(line: 140, column: 13, scope: !6)
!26 = !DILocation(line: 138, column: 30, scope: !6)
!27 = !DILocation(line: 139, column: 15, scope: !6)
!28 = !DILocation(line: 143, column: 15, scope: !6)
!29 = !DILocation(line: 150, column: 13, scope: !6)
!30 = !DILocation(line: 148, column: 32, scope: !6)
!31 = !DILocation(line: 149, column: 15, scope: !6)
!32 = !DILocation(line: 153, column: 15, scope: !6)
!33 = !DILocation(line: 160, column: 13, scope: !6)
!34 = !DILocation(line: 158, column: 28, scope: !6)
!35 = !DILocation(line: 159, column: 15, scope: !6)
!36 = !DILocation(line: 163, column: 28, scope: !6)
!37 = !DILocation(line: 164, column: 15, scope: !6)
!38 = !DILocation(line: 165, column: 13, scope: !6)
!39 = !DILocation(line: 168, column: 29, scope: !6)
!40 = !DILocation(line: 169, column: 15, scope: !6)
!41 = !DILocation(line: 170, column: 13, scope: !6)
!42 = !DILocation(line: 173, column: 27, scope: !6)
!43 = !DILocation(line: 174, column: 15, scope: !6)
!44 = !DILocation(line: 175, column: 13, scope: !6)
!45 = !DILocation(line: 178, column: 27, scope: !6)
!46 = !DILocation(line: 179, column: 15, scope: !6)
!47 = !DILocation(line: 180, column: 13, scope: !6)
!48 = !DILocation(line: 183, column: 28, scope: !6)
!49 = !DILocation(line: 184, column: 15, scope: !6)
!50 = !DILocation(line: 185, column: 13, scope: !6)
!51 = !DILocation(line: 188, column: 28, scope: !6)
!52 = !DILocation(line: 189, column: 15, scope: !6)
!53 = !DILocation(line: 190, column: 13, scope: !6)
!54 = !DILocation(line: 193, column: 29, scope: !6)
!55 = !DILocation(line: 194, column: 29, scope: !6)
!56 = !DILocation(line: 195, column: 15, scope: !6)
!57 = !DILocation(line: 196, column: 13, scope: !6)
!58 = !DILocation(line: 199, column: 29, scope: !6)
!59 = !DILocation(line: 200, column: 15, scope: !6)
!60 = !DILocation(line: 201, column: 13, scope: !6)
!61 = !DILocation(line: 204, column: 25, scope: !6)
!62 = !DILocation(line: 205, column: 29, scope: !6)
!63 = !DILocation(line: 206, column: 15, scope: !6)
!64 = !DILocation(line: 207, column: 13, scope: !6)
!65 = !DILocation(line: 210, column: 29, scope: !6)
!66 = !DILocation(line: 211, column: 15, scope: !6)
!67 = !DILocation(line: 212, column: 13, scope: !6)
!68 = !DILocation(line: 215, column: 15, scope: !6)
!69 = !DILocation(line: 222, column: 13, scope: !6)
!70 = !DILocation(line: 220, column: 30, scope: !6)
!71 = !DILocation(line: 221, column: 15, scope: !6)
!72 = !DILocation(line: 225, column: 15, scope: !6)
!73 = !DILocation(line: 232, column: 13, scope: !6)
!74 = !DILocation(line: 230, column: 27, scope: !6)
!75 = !DILocation(line: 231, column: 15, scope: !6)
!76 = !DILocation(line: 242, column: 17, scope: !6)
!77 = !DILocation(line: 241, column: 19, scope: !6)
!78 = !DILocation(line: 249, column: 29, scope: !6)
!79 = !DILocation(line: 250, column: 29, scope: !6)
!80 = !DILocation(line: 254, column: 11, scope: !6)
!81 = distinct !DISubprogram(name: "is_valued_flag", linkageName: "is_valued_flag", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!82 = !DILocation(line: 267, column: 22, scope: !81)
!83 = !DILocation(line: 268, column: 28, scope: !81)
!84 = !DILocation(line: 269, column: 26, scope: !81)
!85 = !DILocation(line: 270, column: 33, scope: !81)
!86 = !DILocation(line: 271, column: 30, scope: !81)
!87 = !DILocation(line: 272, column: 28, scope: !81)
!88 = !DILocation(line: 273, column: 29, scope: !81)
!89 = !DILocation(line: 274, column: 28, scope: !81)
!90 = !DILocation(line: 275, column: 5, scope: !81)
!91 = distinct !DISubprogram(name: "compile_multi", linkageName: "compile_multi", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !92)
!92 = !{!93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106}
!93 = !DILocalVariable(name: "file_count", scope: !91, file: !1, line: 282, type: !9)
!94 = !DILocalVariable(name: "error_count", scope: !91, file: !1, line: 283, type: !9)
!95 = !DILocalVariable(name: "i", scope: !91, file: !1, line: 284, type: !9)
!96 = !DILocalVariable(name: "arg", scope: !91, file: !1, line: 286, type: !9)
!97 = !DILocalVariable(name: "fpath", scope: !91, file: !1, line: 296, type: !9)
!98 = !DILocalVariable(name: "fcstr", scope: !91, file: !1, line: 297, type: !9)
!99 = !DILocalVariable(name: "fsource", scope: !91, file: !1, line: 303, type: !9)
!100 = !DILocalVariable(name: "fparser", scope: !91, file: !1, line: 304, type: !9)
!101 = !DILocalVariable(name: "fdecls", scope: !91, file: !1, line: 305, type: !9)
!102 = !DILocalVariable(name: "fctx", scope: !91, file: !1, line: 314, type: !9)
!103 = !DILocalVariable(name: "fout", scope: !91, file: !1, line: 322, type: !9)
!104 = !DILocalVariable(name: "fm", scope: !91, file: !1, line: 323, type: !9)
!105 = !DILocalVariable(name: "ferr", scope: !91, file: !1, line: 324, type: !9)
!106 = !DILocalVariable(name: "frc", scope: !91, file: !1, line: 326, type: !9)
!107 = !DILocation(line: 282, column: 5, scope: !91)
!108 = !DILocation(line: 282, scope: !91)
!109 = !DILocation(line: 283, column: 5, scope: !91)
!110 = !DILocation(line: 283, scope: !91)
!111 = !DILocation(line: 284, column: 5, scope: !91)
!112 = !DILocation(line: 284, scope: !91)
!113 = !DILocation(line: 285, column: 5, scope: !91)
!114 = !DILocation(line: 286, column: 9, scope: !91)
!115 = !DILocation(line: 286, scope: !91)
!116 = !DILocation(line: 333, column: 11, scope: !91)
!117 = !DILocation(line: 288, column: 15, scope: !91)
!118 = !DILocation(line: 289, column: 13, scope: !91)
!119 = !DILocation(line: 292, column: 15, scope: !91)
!120 = !DILocation(line: 293, column: 13, scope: !91)
!121 = !DILocation(line: 296, column: 9, scope: !91)
!122 = !DILocation(line: 296, scope: !91)
!123 = !DILocation(line: 297, column: 9, scope: !91)
!124 = !DILocation(line: 297, scope: !91)
!125 = !DILocation(line: 298, column: 20, scope: !91)
!126 = !DILocation(line: 303, column: 9, scope: !91)
!127 = !DILocation(line: 303, scope: !91)
!128 = !DILocation(line: 304, column: 9, scope: !91)
!129 = !DILocation(line: 304, scope: !91)
!130 = !DILocation(line: 305, column: 9, scope: !91)
!131 = !DILocation(line: 305, scope: !91)
!132 = !DILocation(line: 310, column: 25, scope: !91)
!133 = !DILocation(line: 311, column: 15, scope: !91)
!134 = !DILocation(line: 312, column: 13, scope: !91)
!135 = !DILocation(line: 314, column: 9, scope: !91)
!136 = !DILocation(line: 314, scope: !91)
!137 = !DILocation(line: 316, column: 28, scope: !91)
!138 = !DILocation(line: 317, column: 30, scope: !91)
!139 = !DILocation(line: 322, column: 9, scope: !91)
!140 = !DILocation(line: 322, scope: !91)
!141 = !DILocation(line: 323, column: 9, scope: !91)
!142 = !DILocation(line: 323, scope: !91)
!143 = !DILocation(line: 324, column: 9, scope: !91)
!144 = !DILocation(line: 324, scope: !91)
!145 = !DILocation(line: 326, column: 9, scope: !91)
!146 = !DILocation(line: 326, scope: !91)
!147 = !DILocation(line: 330, column: 25, scope: !91)
!148 = distinct !DISubprogram(name: "__vela_user_main", linkageName: "__vela_user_main", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !149)
!149 = !{!150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !182, !183, !184, !185, !186, !187, !188, !189, !190, !191, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204, !205, !206, !207, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218, !219, !220, !221, !222, !223, !224, !225, !226, !227, !228, !229, !230, !231, !232, !233, !234, !235, !236}
!150 = !DILocalVariable(name: "argc", scope: !148, file: !1, line: 356, type: !9)
!151 = !DILocalVariable(name: "first_arg", scope: !148, file: !1, line: 363, type: !9)
!152 = !DILocalVariable(name: "opts", scope: !148, file: !1, line: 393, type: !9)
!153 = !DILocalVariable(name: "triple", scope: !148, file: !1, line: 419, type: !9)
!154 = !DILocalVariable(name: "path", scope: !148, file: !1, line: 444, type: !9)
!155 = !DILocalVariable(name: "source", scope: !148, file: !1, line: 445, type: !9)
!156 = !DILocalVariable(name: "parse_total", scope: !148, file: !1, line: 449, type: !9)
!157 = !DILocalVariable(name: "parser", scope: !148, file: !1, line: 473, type: !9)
!158 = !DILocalVariable(name: "decls", scope: !148, file: !1, line: 474, type: !9)
!159 = !DILocalVariable(name: "file", scope: !148, file: !1, line: 488, type: !9)
!160 = !DILocalVariable(name: "lowerer", scope: !148, file: !1, line: 490, type: !9)
!161 = !DILocalVariable(name: "hir", scope: !148, file: !1, line: 491, type: !9)
!162 = !DILocalVariable(name: "low_errors", scope: !148, file: !1, line: 492, type: !9)
!163 = !DILocalVariable(name: "low_err_count", scope: !148, file: !1, line: 493, type: !9)
!164 = !DILocalVariable(name: "ei", scope: !148, file: !1, line: 495, type: !9)
!165 = !DILocalVariable(name: "ds", scope: !148, file: !1, line: 504, type: !9)
!166 = !DILocalVariable(name: "n_changes", scope: !148, file: !1, line: 506, type: !9)
!167 = !DILocalVariable(name: "n_decls", scope: !148, file: !1, line: 508, type: !9)
!168 = !DILocalVariable(name: "file", scope: !148, file: !1, line: 523, type: !9)
!169 = !DILocalVariable(name: "lowerer", scope: !148, file: !1, line: 525, type: !9)
!170 = !DILocalVariable(name: "low_errors", scope: !148, file: !1, line: 527, type: !9)
!171 = !DILocalVariable(name: "low_err_count", scope: !148, file: !1, line: 528, type: !9)
!172 = !DILocalVariable(name: "ei", scope: !148, file: !1, line: 530, type: !9)
!173 = !DILocalVariable(name: "fn_count", scope: !148, file: !1, line: 540, type: !9)
!174 = !DILocalVariable(name: "total_blocks", scope: !148, file: !1, line: 541, type: !9)
!175 = !DILocalVariable(name: "total_stmts", scope: !148, file: !1, line: 542, type: !9)
!176 = !DILocalVariable(name: "n_decls", scope: !148, file: !1, line: 543, type: !9)
!177 = !DILocalVariable(name: "di", scope: !148, file: !1, line: 544, type: !9)
!178 = !DILocalVariable(name: "d", scope: !148, file: !1, line: 546, type: !9)
!179 = !DILocalVariable(name: "bcount", scope: !148, file: !1, line: 552, type: !9)
!180 = !DILocalVariable(name: "scount", scope: !148, file: !1, line: 553, type: !9)
!181 = !DILocalVariable(name: "cfg_total_loops", scope: !148, file: !1, line: 579, type: !9)
!182 = !DILocalVariable(name: "cfg_total_reachable", scope: !148, file: !1, line: 580, type: !9)
!183 = !DILocalVariable(name: "d", scope: !148, file: !1, line: 583, type: !9)
!184 = !DILocalVariable(name: "file", scope: !148, file: !1, line: 623, type: !9)
!185 = !DILocalVariable(name: "lowerer", scope: !148, file: !1, line: 624, type: !9)
!186 = !DILocalVariable(name: "file", scope: !148, file: !1, line: 632, type: !9)
!187 = !DILocalVariable(name: "lowerer", scope: !148, file: !1, line: 633, type: !9)
!188 = !DILocalVariable(name: "n_decls", scope: !148, file: !1, line: 635, type: !9)
!189 = !DILocalVariable(name: "di", scope: !148, file: !1, line: 636, type: !9)
!190 = !DILocalVariable(name: "d", scope: !148, file: !1, line: 638, type: !9)
!191 = !DILocalVariable(name: "file", scope: !148, file: !1, line: 666, type: !9)
!192 = !DILocalVariable(name: "chk", scope: !148, file: !1, line: 667, type: !9)
!193 = !DILocalVariable(name: "warnings", scope: !148, file: !1, line: 670, type: !9)
!194 = !DILocalVariable(name: "warn_count", scope: !148, file: !1, line: 671, type: !9)
!195 = !DILocalVariable(name: "wi", scope: !148, file: !1, line: 673, type: !9)
!196 = !DILocalVariable(name: "wmsg", scope: !148, file: !1, line: 675, type: !9)
!197 = !DILocalVariable(name: "errors", scope: !148, file: !1, line: 680, type: !9)
!198 = !DILocalVariable(name: "err_count", scope: !148, file: !1, line: 681, type: !9)
!199 = !DILocalVariable(name: "ei", scope: !148, file: !1, line: 683, type: !9)
!200 = !DILocalVariable(name: "msg", scope: !148, file: !1, line: 685, type: !9)
!201 = !DILocalVariable(name: "total_phases", scope: !148, file: !1, line: 701, type: !9)
!202 = !DILocalVariable(name: "run_hir", scope: !148, file: !1, line: 702, type: !9)
!203 = !DILocalVariable(name: "hir_file", scope: !148, file: !1, line: 718, type: !9)
!204 = !DILocalVariable(name: "lowerer", scope: !148, file: !1, line: 719, type: !9)
!205 = !DILocalVariable(name: "low_errors", scope: !148, file: !1, line: 721, type: !9)
!206 = !DILocalVariable(name: "low_err_count", scope: !148, file: !1, line: 722, type: !9)
!207 = !DILocalVariable(name: "ei", scope: !148, file: !1, line: 724, type: !9)
!208 = !DILocalVariable(name: "mir_fn_count", scope: !148, file: !1, line: 743, type: !9)
!209 = !DILocalVariable(name: "mir_total_blocks", scope: !148, file: !1, line: 744, type: !9)
!210 = !DILocalVariable(name: "mir_total_reachable", scope: !148, file: !1, line: 745, type: !9)
!211 = !DILocalVariable(name: "mir_total_loops", scope: !148, file: !1, line: 746, type: !9)
!212 = !DILocalVariable(name: "mir_borrow_conflicts", scope: !148, file: !1, line: 747, type: !9)
!213 = !DILocalVariable(name: "mir_borrow_packed", scope: !148, file: !1, line: 748, type: !9)
!214 = !DILocalVariable(name: "mir_escape_packed", scope: !148, file: !1, line: 749, type: !9)
!215 = !DILocalVariable(name: "mir_scope_violations", scope: !148, file: !1, line: 750, type: !9)
!216 = !DILocalVariable(name: "mir_num_arenas", scope: !148, file: !1, line: 751, type: !9)
!217 = !DILocalVariable(name: "n_decls", scope: !148, file: !1, line: 752, type: !9)
!218 = !DILocalVariable(name: "di", scope: !148, file: !1, line: 753, type: !9)
!219 = !DILocalVariable(name: "d", scope: !148, file: !1, line: 755, type: !9)
!220 = !DILocalVariable(name: "borrow_total", scope: !148, file: !1, line: 788, type: !9)
!221 = !DILocalVariable(name: "borrow_mut", scope: !148, file: !1, line: 789, type: !9)
!222 = !DILocalVariable(name: "borrow_conflicts", scope: !148, file: !1, line: 796, type: !9)
!223 = !DILocalVariable(name: "lifetime_violations", scope: !148, file: !1, line: 797, type: !9)
!224 = !DILocalVariable(name: "escape_total", scope: !148, file: !1, line: 801, type: !9)
!225 = !DILocalVariable(name: "escape_promotable", scope: !148, file: !1, line: 802, type: !9)
!226 = !DILocalVariable(name: "file", scope: !148, file: !1, line: 826, type: !9)
!227 = !DILocalVariable(name: "ctx", scope: !148, file: !1, line: 827, type: !9)
!228 = !DILocalVariable(name: "m", scope: !148, file: !1, line: 841, type: !9)
!229 = !DILocalVariable(name: "tm", scope: !148, file: !1, line: 849, type: !9)
!230 = !DILocalVariable(name: "rc", scope: !148, file: !1, line: 855, type: !9)
!231 = !DILocalVariable(name: "tm", scope: !148, file: !1, line: 865, type: !9)
!232 = !DILocalVariable(name: "rc", scope: !148, file: !1, line: 871, type: !9)
!233 = !DILocalVariable(name: "err_buf", scope: !148, file: !1, line: 878, type: !9)
!234 = !DILocalVariable(name: "result", scope: !148, file: !1, line: 880, type: !9)
!235 = !DILocalVariable(name: "ir_msg", scope: !148, file: !1, line: 887, type: !9)
!236 = !DILocalVariable(name: "ir_str", scope: !148, file: !1, line: 889, type: !9)
!237 = !DILocation(line: 356, column: 5, scope: !148)
!238 = !DILocation(line: 356, scope: !148)
!239 = !DILocation(line: 363, column: 5, scope: !148)
!240 = !DILocation(line: 363, scope: !148)
!241 = !DILocation(line: 366, column: 9, scope: !148)
!242 = !DILocation(line: 370, column: 9, scope: !148)
!243 = !DILocation(line: 374, column: 9, scope: !148)
!244 = !DILocation(line: 378, column: 9, scope: !148)
!245 = !DILocation(line: 382, column: 9, scope: !148)
!246 = !DILocation(line: 386, column: 9, scope: !148)
!247 = !DILocation(line: 390, column: 9, scope: !148)
!248 = !DILocation(line: 393, column: 5, scope: !148)
!249 = !DILocation(line: 393, scope: !148)
!250 = !DILocation(line: 397, column: 9, scope: !148)
!251 = !DILocation(line: 401, column: 9, scope: !148)
!252 = !DILocation(line: 419, column: 5, scope: !148)
!253 = !DILocation(line: 419, scope: !148)
!254 = !DILocation(line: 421, column: 16, scope: !148)
!255 = !DILocation(line: 441, column: 9, scope: !148)
!256 = !DILocation(line: 444, column: 5, scope: !148)
!257 = !DILocation(line: 444, scope: !148)
!258 = !DILocation(line: 445, column: 5, scope: !148)
!259 = !DILocation(line: 445, scope: !148)
!260 = !DILocation(line: 449, column: 5, scope: !148)
!261 = !DILocation(line: 449, scope: !148)
!262 = !DILocation(line: 456, column: 25, scope: !148)
!263 = !DILocation(line: 466, column: 29, scope: !148)
!264 = !DILocation(line: 473, column: 5, scope: !148)
!265 = !DILocation(line: 473, scope: !148)
!266 = !DILocation(line: 474, column: 5, scope: !148)
!267 = !DILocation(line: 474, scope: !148)
!268 = !DILocation(line: 453, column: 25, scope: !148)
!269 = !DILocation(line: 460, column: 25, scope: !148)
!270 = !DILocation(line: 463, column: 29, scope: !148)
!271 = !DILocation(line: 488, column: 9, scope: !148)
!272 = !DILocation(line: 488, scope: !148)
!273 = !DILocation(line: 490, column: 9, scope: !148)
!274 = !DILocation(line: 490, scope: !148)
!275 = !DILocation(line: 491, column: 9, scope: !148)
!276 = !DILocation(line: 491, scope: !148)
!277 = !DILocation(line: 492, column: 9, scope: !148)
!278 = !DILocation(line: 492, scope: !148)
!279 = !DILocation(line: 493, column: 9, scope: !148)
!280 = !DILocation(line: 493, scope: !148)
!281 = !DILocation(line: 518, column: 9, scope: !148)
!282 = !DILocation(line: 495, column: 13, scope: !148)
!283 = !DILocation(line: 495, scope: !148)
!284 = !DILocation(line: 496, column: 13, scope: !148)
!285 = !DILocation(line: 498, column: 20, scope: !148)
!286 = !DILocation(line: 504, column: 9, scope: !148)
!287 = !DILocation(line: 504, scope: !148)
!288 = !DILocation(line: 506, column: 9, scope: !148)
!289 = !DILocation(line: 506, scope: !148)
!290 = !DILocation(line: 508, column: 9, scope: !148)
!291 = !DILocation(line: 508, scope: !148)
!292 = !DILocation(line: 523, column: 9, scope: !148)
!293 = !DILocation(line: 523, scope: !148)
!294 = !DILocation(line: 525, column: 9, scope: !148)
!295 = !DILocation(line: 525, scope: !148)
!296 = !DILocation(line: 527, column: 9, scope: !148)
!297 = !DILocation(line: 527, scope: !148)
!298 = !DILocation(line: 528, column: 9, scope: !148)
!299 = !DILocation(line: 528, scope: !148)
!300 = !DILocation(line: 619, column: 9, scope: !148)
!301 = !DILocation(line: 530, column: 13, scope: !148)
!302 = !DILocation(line: 530, scope: !148)
!303 = !DILocation(line: 531, column: 13, scope: !148)
!304 = !DILocation(line: 533, column: 20, scope: !148)
!305 = !DILocation(line: 540, column: 9, scope: !148)
!306 = !DILocation(line: 540, scope: !148)
!307 = !DILocation(line: 541, column: 9, scope: !148)
!308 = !DILocation(line: 541, scope: !148)
!309 = !DILocation(line: 542, column: 9, scope: !148)
!310 = !DILocation(line: 542, scope: !148)
!311 = !DILocation(line: 543, column: 9, scope: !148)
!312 = !DILocation(line: 543, scope: !148)
!313 = !DILocation(line: 544, column: 9, scope: !148)
!314 = !DILocation(line: 544, scope: !148)
!315 = !DILocation(line: 545, column: 9, scope: !148)
!316 = !DILocation(line: 546, column: 13, scope: !148)
!317 = !DILocation(line: 546, scope: !148)
!318 = !DILocation(line: 573, column: 16, scope: !148)
!319 = !DILocation(line: 579, column: 9, scope: !148)
!320 = !DILocation(line: 579, scope: !148)
!321 = !DILocation(line: 580, column: 9, scope: !148)
!322 = !DILocation(line: 580, scope: !148)
!323 = !DILocation(line: 581, column: 12, scope: !148)
!324 = !DILocation(line: 582, column: 9, scope: !148)
!325 = !DILocation(line: 556, column: 33, scope: !148)
!326 = !DILocation(line: 552, column: 21, scope: !148)
!327 = !DILocation(line: 552, scope: !148)
!328 = !DILocation(line: 553, column: 21, scope: !148)
!329 = !DILocation(line: 553, scope: !148)
!330 = !DILocation(line: 554, column: 30, scope: !148)
!331 = !DILocation(line: 555, column: 34, scope: !148)
!332 = !DILocation(line: 583, column: 13, scope: !148)
!333 = !DILocation(line: 583, scope: !148)
!334 = !DILocation(line: 605, column: 16, scope: !148)
!335 = !DILocation(line: 588, column: 41, scope: !148)
!336 = !DILocation(line: 587, column: 37, scope: !148)
!337 = !DILocation(line: 623, column: 9, scope: !148)
!338 = !DILocation(line: 623, scope: !148)
!339 = !DILocation(line: 624, column: 9, scope: !148)
!340 = !DILocation(line: 624, scope: !148)
!341 = !DILocation(line: 632, column: 9, scope: !148)
!342 = !DILocation(line: 632, scope: !148)
!343 = !DILocation(line: 633, column: 9, scope: !148)
!344 = !DILocation(line: 633, scope: !148)
!345 = !DILocation(line: 635, column: 9, scope: !148)
!346 = !DILocation(line: 635, scope: !148)
!347 = !DILocation(line: 636, column: 9, scope: !148)
!348 = !DILocation(line: 636, scope: !148)
!349 = !DILocation(line: 637, column: 9, scope: !148)
!350 = !DILocation(line: 656, column: 16, scope: !148)
!351 = !DILocation(line: 638, column: 13, scope: !148)
!352 = !DILocation(line: 638, scope: !148)
!353 = !DILocation(line: 666, column: 9, scope: !148)
!354 = !DILocation(line: 666, scope: !148)
!355 = !DILocation(line: 667, column: 9, scope: !148)
!356 = !DILocation(line: 667, scope: !148)
!357 = !DILocation(line: 670, column: 9, scope: !148)
!358 = !DILocation(line: 670, scope: !148)
!359 = !DILocation(line: 671, column: 9, scope: !148)
!360 = !DILocation(line: 671, scope: !148)
!361 = !DILocation(line: 693, column: 9, scope: !148)
!362 = !DILocation(line: 701, column: 5, scope: !148)
!363 = !DILocation(line: 701, scope: !148)
!364 = !DILocation(line: 702, column: 5, scope: !148)
!365 = !DILocation(line: 702, scope: !148)
!366 = !DILocation(line: 673, column: 13, scope: !148)
!367 = !DILocation(line: 673, scope: !148)
!368 = !DILocation(line: 674, column: 13, scope: !148)
!369 = !DILocation(line: 677, column: 20, scope: !148)
!370 = !DILocation(line: 680, column: 9, scope: !148)
!371 = !DILocation(line: 680, scope: !148)
!372 = !DILocation(line: 681, column: 9, scope: !148)
!373 = !DILocation(line: 681, scope: !148)
!374 = !DILocation(line: 675, column: 17, scope: !148)
!375 = !DILocation(line: 675, scope: !148)
!376 = !DILocation(line: 683, column: 13, scope: !148)
!377 = !DILocation(line: 683, scope: !148)
!378 = !DILocation(line: 684, column: 13, scope: !148)
!379 = !DILocation(line: 687, column: 20, scope: !148)
!380 = !DILocation(line: 685, column: 17, scope: !148)
!381 = !DILocation(line: 685, scope: !148)
!382 = !DILocation(line: 704, column: 17, scope: !148)
!383 = !DILocation(line: 705, column: 22, scope: !148)
!384 = !DILocation(line: 708, column: 17, scope: !148)
!385 = !DILocation(line: 709, column: 22, scope: !148)
!386 = !DILocation(line: 718, column: 9, scope: !148)
!387 = !DILocation(line: 718, scope: !148)
!388 = !DILocation(line: 719, column: 9, scope: !148)
!389 = !DILocation(line: 719, scope: !148)
!390 = !DILocation(line: 721, column: 9, scope: !148)
!391 = !DILocation(line: 721, scope: !148)
!392 = !DILocation(line: 722, column: 9, scope: !148)
!393 = !DILocation(line: 722, scope: !148)
!394 = !DILocation(line: 802, column: 13, scope: !148)
!395 = !DILocation(line: 826, column: 5, scope: !148)
!396 = !DILocation(line: 826, scope: !148)
!397 = !DILocation(line: 827, column: 5, scope: !148)
!398 = !DILocation(line: 827, scope: !148)
!399 = !DILocation(line: 724, column: 13, scope: !148)
!400 = !DILocation(line: 724, scope: !148)
!401 = !DILocation(line: 725, column: 13, scope: !148)
!402 = !DILocation(line: 727, column: 20, scope: !148)
!403 = !DILocation(line: 743, column: 13, scope: !148)
!404 = !DILocation(line: 743, scope: !148)
!405 = !DILocation(line: 744, column: 13, scope: !148)
!406 = !DILocation(line: 744, scope: !148)
!407 = !DILocation(line: 745, column: 13, scope: !148)
!408 = !DILocation(line: 745, scope: !148)
!409 = !DILocation(line: 746, column: 13, scope: !148)
!410 = !DILocation(line: 746, scope: !148)
!411 = !DILocation(line: 747, column: 13, scope: !148)
!412 = !DILocation(line: 747, scope: !148)
!413 = !DILocation(line: 748, column: 13, scope: !148)
!414 = !DILocation(line: 748, scope: !148)
!415 = !DILocation(line: 749, column: 13, scope: !148)
!416 = !DILocation(line: 749, scope: !148)
!417 = !DILocation(line: 750, column: 13, scope: !148)
!418 = !DILocation(line: 750, scope: !148)
!419 = !DILocation(line: 751, column: 13, scope: !148)
!420 = !DILocation(line: 751, scope: !148)
!421 = !DILocation(line: 752, column: 13, scope: !148)
!422 = !DILocation(line: 752, scope: !148)
!423 = !DILocation(line: 753, column: 13, scope: !148)
!424 = !DILocation(line: 753, scope: !148)
!425 = !DILocation(line: 754, column: 13, scope: !148)
!426 = !DILocation(line: 755, column: 17, scope: !148)
!427 = !DILocation(line: 755, scope: !148)
!428 = !DILocation(line: 775, column: 20, scope: !148)
!429 = !DILocation(line: 788, column: 13, scope: !148)
!430 = !DILocation(line: 788, scope: !148)
!431 = !DILocation(line: 789, column: 13, scope: !148)
!432 = !DILocation(line: 789, scope: !148)
!433 = !DILocation(line: 796, column: 13, scope: !148)
!434 = !DILocation(line: 796, scope: !148)
!435 = !DILocation(line: 797, column: 13, scope: !148)
!436 = !DILocation(line: 797, scope: !148)
!437 = !DILocation(line: 801, column: 13, scope: !148)
!438 = !DILocation(line: 801, scope: !148)
!439 = !DILocation(line: 802, scope: !148)
!440 = !DILocation(line: 768, column: 40, scope: !148)
!441 = !DILocation(line: 760, column: 38, scope: !148)
!442 = !DILocation(line: 761, column: 42, scope: !148)
!443 = !DILocation(line: 762, column: 41, scope: !148)
!444 = !DILocation(line: 763, column: 45, scope: !148)
!445 = !DILocation(line: 764, column: 46, scope: !148)
!446 = !DILocation(line: 765, column: 43, scope: !148)
!447 = !DILocation(line: 766, column: 43, scope: !148)
!448 = !DILocation(line: 767, column: 46, scope: !148)
!449 = !DILocation(line: 829, column: 23, scope: !148)
!450 = !DILocation(line: 830, column: 25, scope: !148)
!451 = !DILocation(line: 841, column: 5, scope: !148)
!452 = !DILocation(line: 841, scope: !148)
!453 = !DILocation(line: 855, column: 9, scope: !148)
!454 = !DILocation(line: 889, column: 13, scope: !148)
!455 = !DILocation(line: 849, column: 9, scope: !148)
!456 = !DILocation(line: 849, scope: !148)
!457 = !DILocation(line: 855, scope: !148)
!458 = !DILocation(line: 871, column: 9, scope: !148)
!459 = !DILocation(line: 865, column: 9, scope: !148)
!460 = !DILocation(line: 865, scope: !148)
!461 = !DILocation(line: 871, scope: !148)
!462 = !DILocation(line: 878, column: 9, scope: !148)
!463 = !DILocation(line: 878, scope: !148)
!464 = !DILocation(line: 880, column: 9, scope: !148)
!465 = !DILocation(line: 880, scope: !148)
!466 = !DILocation(line: 887, column: 9, scope: !148)
!467 = !DILocation(line: 887, scope: !148)
!468 = !DILocation(line: 889, scope: !148)

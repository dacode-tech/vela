; ModuleID = 'bootstrap/stage2/src/tools/mod/mod_cli.vl'
source_filename = "bootstrap/stage2/src/tools/mod/mod_cli.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.3 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.4 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.5 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c".\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.8 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.9 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.10 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"vela.mod\00" }>
@.vstr.11 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.12 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.13 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"Usage: vela mod <command> [options]\00" }>
@.vstr.14 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Commands:\00" }>
@.vstr.15 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"  init [name]     Create a new vela.mod manifest\00" }>
@.vstr.16 = internal constant <{ i64, [57 x i8] }> <{ i64 56, [57 x i8] c"  add <dep>       Add a dependency (e.g., @ns/pkg@1.0.0)\00" }>
@.vstr.17 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c"  tidy            Diff vela.mod vs source uses; (re)write vela.lock\00" }>
@.vstr.18 = internal constant <{ i64, [89 x i8] }> <{ i64 88, [89 x i8] c"  vendor          Vendor deps (--registry URL, --registry-fetch; env: VELA_REGISTRY_URL)\00" }>
@.vstr.19 = internal constant <{ i64, [93 x i8] }> <{ i64 92, [93 x i8] c"  resolve         Resolve all deps against registry (--registry URL; env: VELA_REGISTRY_URL)\00" }>
@.vstr.20 = internal constant <{ i64, [55 x i8] }> <{ i64 54, [55 x i8] c"  build [opts]    Compile every package in the project\00" }>
@.vstr.21 = internal constant <{ i64, [82 x i8] }> <{ i64 81, [82 x i8] c"                  --dry-run         Print compile plan and exit (no subprocesses)\00" }>
@.vstr.22 = internal constant <{ i64, [92 x i8] }> <{ i64 91, [92 x i8] c"                  --out-dir DIR     Override build output directory (default: <root>/build)\00" }>
@.vstr.23 = internal constant <{ i64, [96 x i8] }> <{ i64 95, [96 x i8] c"                  --cache-dir DIR   Persistent compile cache (default: $VELA_CACHE_DIR or none)\00" }>
@.vstr.24 = internal constant <{ i64, [92 x i8] }> <{ i64 91, [92 x i8] c"                  --velac PATH      Path to velac binary (default: $VELA_VELAC or 'velac2')\00" }>
@.vstr.25 = internal constant <{ i64, [68 x i8] }> <{ i64 67, [68 x i8] c"                  --verbose         Print one line per compile unit\00" }>
@.vstr.26 = internal constant <{ i64, [77 x i8] }> <{ i64 76, [77 x i8] c"                  --jobs N / -j N   Max concurrent compile units (default 1)\00" }>
@.vstr.27 = internal constant <{ i64, [84 x i8] }> <{ i64 83, [84 x i8] c"                  --rbe                  Enable remote build execution (RBE) [stub]\00" }>
@.vstr.28 = internal constant <{ i64, [80 x i8] }> <{ i64 79, [80 x i8] c"                  --rbe-config <path>    Load RBE workers/config from TOML file\00" }>
@.vstr.29 = internal constant <{ i64, [77 x i8] }> <{ i64 76, [77 x i8] c"                  --rbe-add-worker <s>   Register an RBE worker (repeatable)\00" }>
@.vstr.30 = internal constant <{ i64, [73 x i8] }> <{ i64 72, [73 x i8] c"                                         spec: [id@]host:port[:capacity]\00" }>
@.vstr.31 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.32 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"Examples:\00" }>
@.vstr.33 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"  vela mod init myproject\00" }>
@.vstr.34 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"  vela mod add @vela/http@0.9.0\00" }>
@.vstr.35 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"  vela mod build --dry-run\00" }>
@.vstr.36 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.37 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--registry\00" }>
@.vstr.38 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.39 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.40 = internal constant <{ i64, [64 x i8] }> <{ i64 63, [64 x i8] c"vela mod: --registry is only valid with the 'vendor' subcommand\00" }>
@.vstr.41 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"init\00" }>
@.vstr.42 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"add\00" }>
@.vstr.43 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"tidy\00" }>
@.vstr.44 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"vela mod tidy: \00" }>
@.vstr.45 = internal constant <{ i64, [16 x i8] }> <{ i64 15, [16 x i8] c"vela mod tidy: \00" }>
@.vstr.46 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" added, \00" }>
@.vstr.47 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" removed, \00" }>
@.vstr.48 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" unchanged\00" }>
@.vstr.49 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"vendor\00" }>
@.vstr.50 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"resolve\00" }>
@.vstr.51 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"build\00" }>
@.vstr.52 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--help\00" }>
@.vstr.53 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-h\00" }>
@.vstr.54 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"vela mod: unknown command: \00" }>
@.vstr.55 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"myproject\00" }>
@.vstr.56 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"vela.mod\00" }>
@.vstr.57 = internal constant <{ i64, [39 x i8] }> <{ i64 38, [39 x i8] c"vela mod init: vela.mod already exists\00" }>
@.vstr.58 = internal constant <{ i64, [47 x i8] }> <{ i64 46, [47 x i8] c"vela mod init: error: could not write vela.mod\00" }>
@.vstr.59 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"created vela.mod for \00" }>
@.vstr.60 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"vela mod add: missing dependency argument\00" }>
@.vstr.61 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"Usage: vela mod add @ns/pkg@version\00" }>
@.vstr.62 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.63 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.64 = internal constant <{ i64, [38 x i8] }> <{ i64 37, [38 x i8] c"vela mod add: invalid dependency name\00" }>
@.vstr.65 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.66 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"VELA_REGISTRY_URL\00" }>
@.vstr.67 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.68 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.69 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"vela.mod\00" }>
@.vstr.70 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.71 = internal constant <{ i64, [60 x i8] }> <{ i64 59, [60 x i8] c"vela mod add: no vela.mod found (run 'vela mod init' first)\00" }>
@.vstr.72 = internal constant <{ i64, [42 x i8] }> <{ i64 41, [42 x i8] c"vela mod add: dependency already exists: \00" }>
@.vstr.73 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"vela mod add: error: could not write vela.mod\00" }>
@.vstr.74 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"added \00" }>
@.vstr.75 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.76 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"@\00" }>
@.vstr.77 = internal constant <{ i64, [67 x i8] }> <{ i64 66, [67 x i8] c"vela mod build: --jobs requires a positive integer (1..256), got: \00" }>
@.vstr.78 = internal constant <{ i64, [67 x i8] }> <{ i64 66, [67 x i8] c"vela mod build: --jobs requires a positive integer (1..256), got: \00" }>
@.vstr.79 = internal constant <{ i64, [67 x i8] }> <{ i64 66, [67 x i8] c"vela mod build: --jobs requires a positive integer (1..256), got: \00" }>
@.vstr.80 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.81 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.82 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.83 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.84 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--dry-run\00" }>
@.vstr.85 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"--rbe\00" }>
@.vstr.86 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c"--rbe-config\00" }>
@.vstr.87 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"vela mod build: --rbe-config requires a value\00" }>
@.vstr.88 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"--rbe-add-worker\00" }>
@.vstr.89 = internal constant <{ i64, [50 x i8] }> <{ i64 49, [50 x i8] c"vela mod build: --rbe-add-worker requires a value\00" }>
@.vstr.90 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--verbose\00" }>
@.vstr.91 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-v\00" }>
@.vstr.92 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"--out-dir\00" }>
@.vstr.93 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"--out\00" }>
@.vstr.94 = internal constant <{ i64, [43 x i8] }> <{ i64 42, [43 x i8] c"vela mod build: --out-dir requires a value\00" }>
@.vstr.95 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"--cache-dir\00" }>
@.vstr.96 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"--cache\00" }>
@.vstr.97 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"vela mod build: --cache-dir requires a value\00" }>
@.vstr.98 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"--velac\00" }>
@.vstr.99 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"vela mod build: --velac requires a value\00" }>
@.vstr.100 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--jobs\00" }>
@.vstr.101 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-j\00" }>
@.vstr.102 = internal constant <{ i64, [40 x i8] }> <{ i64 39, [40 x i8] c"vela mod build: --jobs requires a value\00" }>
@.vstr.103 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--help\00" }>
@.vstr.104 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-h\00" }>
@.vstr.105 = internal constant <{ i64, [31 x i8] }> <{ i64 30, [31 x i8] c"vela mod build: unknown flag: \00" }>
@.vstr.106 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.107 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.108 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"vela mod build: \00" }>
@.vstr.109 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"vela mod build: \00" }>
@.vstr.110 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"vela mod build: \00" }>
@.vstr.111 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" built, \00" }>
@.vstr.112 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c" skipped, \00" }>
@.vstr.113 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" failed\00" }>
@.vstr.114 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.115 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--registry\00" }>
@.vstr.116 = internal constant <{ i64, [46 x i8] }> <{ i64 45, [46 x i8] c"vela mod resolve: --registry requires a value\00" }>
@.vstr.117 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--help\00" }>
@.vstr.118 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-h\00" }>
@.vstr.119 = internal constant <{ i64, [33 x i8] }> <{ i64 32, [33 x i8] c"vela mod resolve: unknown flag: \00" }>
@.vstr.120 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.121 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"VELA_REGISTRY_URL\00" }>
@.vstr.122 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"/vela.mod\00" }>
@.vstr.123 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.124 = internal constant <{ i64, [64 x i8] }> <{ i64 63, [64 x i8] c"vela mod resolve: no vela.mod found (run 'vela mod init' first)\00" }>
@.vstr.125 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"warning: \00" }>
@.vstr.126 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"vela mod resolve: no dependencies to resolve\00" }>
@.vstr.127 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"Resolved dependencies:\00" }>
@.vstr.128 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"  \00" }>
@.vstr.129 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" = \00" }>
@.vstr.130 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"error: \00" }>
@.vstr.131 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"vela mod resolve: resolution failed\00" }>
@.vstr.132 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.133 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"--registry-fetch\00" }>
@.vstr.134 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"--registry\00" }>
@.vstr.135 = internal constant <{ i64, [45 x i8] }> <{ i64 44, [45 x i8] c"vela mod vendor: --registry requires a value\00" }>
@.vstr.136 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"--help\00" }>
@.vstr.137 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"-h\00" }>
@.vstr.138 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"vela mod vendor: unknown flag: \00" }>
@.vstr.139 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.140 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"VELA_REGISTRY_URL\00" }>
@.vstr.141 = internal constant <{ i64, [69 x i8] }> <{ i64 68, [69 x i8] c"vela mod vendor: requires --registry-fetch (not yet supported) for: \00" }>
@.vstr.142 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.143 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"vela mod vendor: vendored \00" }>
@.vstr.144 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c" dependency trees (\00" }>
@.vstr.145 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" files)\00" }>

declare i64 @println(i64)

declare i64 @eprintln(i64)

declare i64 @eprint(i64)

declare i64 @print(i64)

declare i64 @__vela_get_argc()

declare i64 @__vela_get_arg_cstr(i64)

declare i64 @__libc_open(i64, i64, i64)

declare i64 @__libc_read(i64, i64, i64)

declare i64 @__libc_write(i64, i64, i64)

declare i64 @__libc_close(i64)

declare i64 @__libc_lseek(i64, i64, i64)

declare i64 @__libc_strlen(i64)

declare i64 @__libc_exit(i64)

declare i64 @__vela_page_alloc(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @__vela_i64_to_string(i64)

declare i64 @fmt_newline_str()

declare i64 @mod_create_file(i64)

declare i64 @mod_create_file_excl(i64)

declare i64 @getenv(i64)

declare i64 @run_mod_tidy(i64)

declare i64 @mod_tidy_ok(i64)

declare i64 @mod_tidy_error_msg(i64)

declare i64 @mod_tidy_added_count(i64)

declare i64 @mod_tidy_removed_count(i64)

declare i64 @mod_tidy_unchanged_count(i64)

declare i64 @run_mod_build(i64, i64, i64, i64, i64, i64, i64, i64, i64, i64)

declare i64 @mod_build_ok(i64)

declare i64 @mod_build_error_msg(i64)

declare i64 @mod_build_units_built(i64)

declare i64 @mod_build_units_skipped(i64)

declare i64 @mod_build_units_failed(i64)

declare i64 @mod_build_plan_text(i64)

declare i64 @default_velac_path()

declare i64 @mod_init(i64)

declare i64 @mod_add(i64, i64, i64)

declare i64 @mod_has_dep(i64, i64)

declare i64 @registry_resolve_latest_version(i64, i64)

declare i64 @mod_resolve_from_manifest(i64, i64)

declare i64 @mod_resolve_ok(i64)

declare i64 @mod_resolve_count(i64)

declare i64 @mod_resolve_name_at(i64, i64)

declare i64 @mod_resolve_version_at(i64, i64)

declare i64 @mod_resolve_error_count(i64)

declare i64 @mod_resolve_error_at(i64, i64)

declare i64 @mod_resolve_warning_count(i64)

declare i64 @mod_resolve_warning_at(i64, i64)

define internal i64 @scat(i64 %0, i64 %1) !dbg !2 {
entry:
  %a = alloca i64, align 8
  store i64 %0, ptr %a, align 8
  %b = alloca i64, align 8
  store i64 %1, ptr %b, align 8
  %a1 = load i64, ptr %a, align 8, !dbg !5, !tbaa !6
  %b2 = load i64, ptr %b, align 8, !dbg !5, !tbaa !6
  %call = call i64 @__vela_string_concat(i64 %a1, i64 %b2), !dbg !5
  ret i64 %call, !dbg !5
}

define internal i64 @mod_make_arg(i64 %0) !dbg !10 {
entry:
  %i = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %i, align 8, !dbg !5
  %i1 = load i64, ptr %i, align 8, !dbg !15, !tbaa !6
  %call = call i64 @__vela_get_arg_cstr(i64 %i1), !dbg !15
  %cstr = alloca i64, align 8, !dbg !15
  store i64 %call, ptr %cstr, align 8, !dbg !15
    #dbg_declare(ptr %cstr, !12, !DIExpression(), !16)
  %call2 = call i64 @__libc_strlen(i64 %call), !dbg !17
  %slen = alloca i64, align 8, !dbg !17
  store i64 %call2, ptr %slen, align 8, !dbg !17
    #dbg_declare(ptr %slen, !14, !DIExpression(), !18)
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call, i64 %call2), !dbg !19
  ret i64 %strlit, !dbg !19
}

declare i64 @__vela_string_from_ptr_len(i64, i64)

define internal i64 @mod_read_file(i64 %0) !dbg !20 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !19
  store i64 %0, ptr %path_cstr, align 8, !dbg !19
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !26, !tbaa !6
  %call = call i64 @__libc_open(i64 %path_cstr1, i64 0, i64 0), !dbg !26
  %fd = alloca i64, align 8, !dbg !26
  store i64 %call, ptr %fd, align 8, !dbg !26
    #dbg_declare(ptr %fd, !22, !DIExpression(), !27)
  %lt = icmp slt i64 %call, 0, !dbg !26
  %lt.i64 = zext i1 %lt to i64, !dbg !26
  %cond = trunc i64 %lt.i64 to i1, !dbg !26
  br i1 %cond, label %then, label %else, !dbg !26

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), !dbg !28

else:                                             ; preds = %entry
  br label %merge, !dbg !28

merge:                                            ; preds = %else
  %call2 = call i64 @__libc_lseek(i64 %call, i64 0, i64 2), !dbg !29
  %size = alloca i64, align 8, !dbg !29
  store i64 %call2, ptr %size, align 8, !dbg !29
    #dbg_declare(ptr %size, !23, !DIExpression(), !30)
  %call3 = call i64 @__libc_lseek(i64 %call, i64 0, i64 0), !dbg !29
  %le = icmp sle i64 %call2, 0, !dbg !29
  %le.i64 = zext i1 %le to i64, !dbg !29
  %cond4 = trunc i64 %le.i64 to i1, !dbg !29
  br i1 %cond4, label %then5, label %else6, !dbg !29

then5:                                            ; preds = %merge
  %call8 = call i64 @__libc_close(i64 %call), !dbg !29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !31

else6:                                            ; preds = %merge
  br label %merge7, !dbg !31

merge7:                                           ; preds = %else6
  %add = add i64 %call2, 1, !dbg !32
  %call9 = call i64 @__vela_page_alloc(i64 %add), !dbg !32
  %buf = alloca i64, align 8, !dbg !32
  store i64 %call9, ptr %buf, align 8, !dbg !32
    #dbg_declare(ptr %buf, !24, !DIExpression(), !33)
  %eq = icmp eq i64 %call9, 0, !dbg !32
  %eq.i64 = zext i1 %eq to i64, !dbg !32
  %cond10 = trunc i64 %eq.i64 to i1, !dbg !32
  br i1 %cond10, label %then11, label %else12, !dbg !32

then11:                                           ; preds = %merge7
  %call14 = call i64 @__libc_close(i64 %call), !dbg !32
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !34

else12:                                           ; preds = %merge7
  br label %merge13, !dbg !34

merge13:                                          ; preds = %else12
  %call15 = call i64 @__libc_read(i64 %call, i64 %call9, i64 %call2), !dbg !35
  %bytes_read = alloca i64, align 8, !dbg !35
  store i64 %call15, ptr %bytes_read, align 8, !dbg !35
    #dbg_declare(ptr %bytes_read, !25, !DIExpression(), !36)
  %call16 = call i64 @__libc_close(i64 %call), !dbg !35
  %lt17 = icmp slt i64 %call15, 0, !dbg !37
  %lt.i6418 = zext i1 %lt17 to i64, !dbg !37
  %cond19 = trunc i64 %lt.i6418 to i1, !dbg !37
  br i1 %cond19, label %then20, label %else21, !dbg !37

then20:                                           ; preds = %merge13
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !38

else21:                                           ; preds = %merge13
  br label %merge22, !dbg !38

merge22:                                          ; preds = %else21
  %add23 = add i64 %call9, %call15, !dbg !38
  %mul = mul i64 0, %add23, !dbg !38
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call9, i64 %call15), !dbg !39
  ret i64 %strlit, !dbg !39
}

define internal i64 @mod_write_file(i64 %0, i64 %1) !dbg !40 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %path_cstr, align 8, !dbg !39
  %content = alloca i64, align 8, !dbg !39
  store i64 %1, ptr %content, align 8, !dbg !39
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !46, !tbaa !6
  %call = call i64 @mod_create_file(i64 %path_cstr1), !dbg !46
  %fd = alloca i64, align 8, !dbg !46
  store i64 %call, ptr %fd, align 8, !dbg !46
    #dbg_declare(ptr %fd, !42, !DIExpression(), !47)
  %lt = icmp slt i64 %call, 0, !dbg !46
  %lt.i64 = zext i1 %lt to i64, !dbg !46
  %cond = trunc i64 %lt.i64 to i1, !dbg !46
  br i1 %cond, label %then, label %else, !dbg !46

then:                                             ; preds = %entry
  ret i64 0, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %content2 = load i64, ptr %content, align 8, !dbg !49, !tbaa !6
  %call3 = call i64 @__libc_strlen(i64 %content2), !dbg !49
  %clen = alloca i64, align 8, !dbg !49
  store i64 %call3, ptr %clen, align 8, !dbg !49
    #dbg_declare(ptr %clen, !43, !DIExpression(), !50)
  %total_written = alloca i64, align 8, !dbg !51
  store i64 0, ptr %total_written, align 8, !dbg !51, !tbaa !6
    #dbg_declare(ptr %total_written, !44, !DIExpression(), !52)
  br label %while.cond, !dbg !53

while.cond:                                       ; preds = %merge15, %merge
  %total_written4 = load i64, ptr %total_written, align 8, !dbg !53, !tbaa !6
  %lt5 = icmp slt i64 %total_written4, %call3, !dbg !53
  %lt.i646 = zext i1 %lt5 to i64, !dbg !53
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !53
  br i1 %cond7, label %while.body, label %while.end, !dbg !53

while.body:                                       ; preds = %while.cond
  %content8 = load i64, ptr %content, align 8, !dbg !54, !tbaa !6
  %total_written9 = load i64, ptr %total_written, align 8, !dbg !54, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 %content8, i64 %total_written9), !dbg !54
  %total_written10 = load i64, ptr %total_written, align 8, !dbg !54, !tbaa !6
  %sub = sub i64 %call3, %total_written10, !dbg !54
  %call11 = call i64 @__libc_write(i64 %call, i64 %concat, i64 %sub), !dbg !54
  %written = alloca i64, align 8, !dbg !54
  store i64 %call11, ptr %written, align 8, !dbg !54
    #dbg_declare(ptr %written, !45, !DIExpression(), !55)
  %le = icmp sle i64 %call11, 0, !dbg !54
  %le.i64 = zext i1 %le to i64, !dbg !54
  %cond12 = trunc i64 %le.i64 to i1, !dbg !54
  br i1 %cond12, label %then13, label %else14, !dbg !54

while.end:                                        ; preds = %while.cond
  %call18 = call i64 @__libc_close(i64 %call), !dbg !56
  ret i64 1, !dbg !57

then13:                                           ; preds = %while.body
  %call16 = call i64 @__libc_close(i64 %call), !dbg !54
  ret i64 0, !dbg !58

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !58

merge15:                                          ; preds = %else14
  %total_written17 = load i64, ptr %total_written, align 8, !dbg !56, !tbaa !6
  %add = add i64 %total_written17, %call11, !dbg !56
  store i64 %add, ptr %total_written, align 8, !dbg !56, !tbaa !6
  br label %while.cond, !dbg !56
}

define internal i64 @mod_write_new_file(i64 %0, i64 %1) !dbg !59 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !57
  store i64 %0, ptr %path_cstr, align 8, !dbg !57
  %content = alloca i64, align 8, !dbg !57
  store i64 %1, ptr %content, align 8, !dbg !57
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !65, !tbaa !6
  %call = call i64 @mod_create_file_excl(i64 %path_cstr1), !dbg !65
  %fd = alloca i64, align 8, !dbg !65
  store i64 %call, ptr %fd, align 8, !dbg !65
    #dbg_declare(ptr %fd, !61, !DIExpression(), !66)
  %lt = icmp slt i64 %call, 0, !dbg !65
  %lt.i64 = zext i1 %lt to i64, !dbg !65
  %cond = trunc i64 %lt.i64 to i1, !dbg !65
  br i1 %cond, label %then, label %else, !dbg !65

then:                                             ; preds = %entry
  ret i64 -1, !dbg !67

else:                                             ; preds = %entry
  br label %merge, !dbg !67

merge:                                            ; preds = %else
  %content2 = load i64, ptr %content, align 8, !dbg !68, !tbaa !6
  %call3 = call i64 @__libc_strlen(i64 %content2), !dbg !68
  %clen = alloca i64, align 8, !dbg !68
  store i64 %call3, ptr %clen, align 8, !dbg !68
    #dbg_declare(ptr %clen, !62, !DIExpression(), !69)
  %total_written = alloca i64, align 8, !dbg !70
  store i64 0, ptr %total_written, align 8, !dbg !70, !tbaa !6
    #dbg_declare(ptr %total_written, !63, !DIExpression(), !71)
  br label %while.cond, !dbg !72

while.cond:                                       ; preds = %merge15, %merge
  %total_written4 = load i64, ptr %total_written, align 8, !dbg !72, !tbaa !6
  %lt5 = icmp slt i64 %total_written4, %call3, !dbg !72
  %lt.i646 = zext i1 %lt5 to i64, !dbg !72
  %cond7 = trunc i64 %lt.i646 to i1, !dbg !72
  br i1 %cond7, label %while.body, label %while.end, !dbg !72

while.body:                                       ; preds = %while.cond
  %content8 = load i64, ptr %content, align 8, !dbg !73, !tbaa !6
  %total_written9 = load i64, ptr %total_written, align 8, !dbg !73, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 %content8, i64 %total_written9), !dbg !73
  %total_written10 = load i64, ptr %total_written, align 8, !dbg !73, !tbaa !6
  %sub = sub i64 %call3, %total_written10, !dbg !73
  %call11 = call i64 @__libc_write(i64 %call, i64 %concat, i64 %sub), !dbg !73
  %written = alloca i64, align 8, !dbg !73
  store i64 %call11, ptr %written, align 8, !dbg !73
    #dbg_declare(ptr %written, !64, !DIExpression(), !74)
  %le = icmp sle i64 %call11, 0, !dbg !73
  %le.i64 = zext i1 %le to i64, !dbg !73
  %cond12 = trunc i64 %le.i64 to i1, !dbg !73
  br i1 %cond12, label %then13, label %else14, !dbg !73

while.end:                                        ; preds = %while.cond
  %call18 = call i64 @__libc_close(i64 %call), !dbg !75
  ret i64 0, !dbg !76

then13:                                           ; preds = %while.body
  %call16 = call i64 @__libc_close(i64 %call), !dbg !73
  ret i64 -2, !dbg !77

else14:                                           ; preds = %while.body
  br label %merge15, !dbg !77

merge15:                                          ; preds = %else14
  %total_written17 = load i64, ptr %total_written, align 8, !dbg !75, !tbaa !6
  %add = add i64 %total_written17, %call11, !dbg !75
  store i64 %add, ptr %total_written, align 8, !dbg !75, !tbaa !6
  br label %while.cond, !dbg !75
}

define internal i64 @mod_file_exists(i64 %0) !dbg !78 {
entry:
  %path_cstr = alloca i64, align 8, !dbg !76
  store i64 %0, ptr %path_cstr, align 8, !dbg !76
  %path_cstr1 = load i64, ptr %path_cstr, align 8, !dbg !81, !tbaa !6
  %call = call i64 @__libc_open(i64 %path_cstr1, i64 0, i64 0), !dbg !81
  %fd = alloca i64, align 8, !dbg !81
  store i64 %call, ptr %fd, align 8, !dbg !81
    #dbg_declare(ptr %fd, !80, !DIExpression(), !82)
  %lt = icmp slt i64 %call, 0, !dbg !81
  %lt.i64 = zext i1 %lt to i64, !dbg !81
  %cond = trunc i64 %lt.i64 to i1, !dbg !81
  br i1 %cond, label %then, label %else, !dbg !81

then:                                             ; preds = %entry
  ret i64 0, !dbg !83

else:                                             ; preds = %entry
  br label %merge, !dbg !83

merge:                                            ; preds = %else
  %call2 = call i64 @__libc_close(i64 %call), !dbg !83
  ret i64 1, !dbg !84
}

define internal i64 @mod_cstr_path(i64 %0) !dbg !85 {
entry:
  %s = alloca i64, align 8, !dbg !84
  store i64 %0, ptr %s, align 8, !dbg !84
  %s1 = load i64, ptr %s, align 8, !dbg !86, !tbaa !6
  ret i64 %s1, !dbg !86
}

define internal i64 @mod_cli_cwd() !dbg !87 {
entry:
  %call = call i64 @fs_canonicalize(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64)), !dbg !90
  %path = alloca i64, align 8, !dbg !90
  store i64 %call, ptr %path, align 8, !dbg !90
    #dbg_declare(ptr %path, !89, !DIExpression(), !91)
  %call1 = call i64 @fs_path_ok(i64 %call), !dbg !90
  %cond = trunc i64 %call1 to i1, !dbg !90
  br i1 %cond, label %then, label %else, !dbg !90

then:                                             ; preds = %entry
  %call2 = call i64 @fs_path_value(i64 %call), !dbg !92
  ret i64 %call2, !dbg !92

else:                                             ; preds = %entry
  br label %merge, !dbg !92

merge:                                            ; preds = %else
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !93
}

declare i64 @fs_canonicalize(i64)

declare i64 @fs_path_ok(i64)

declare i64 @fs_path_value(i64)

define internal i64 @mod_join_not_supported(i64 %0) !dbg !94 {
entry:
  %result = alloca i64, align 8, !dbg !93
  store i64 %0, ptr %result, align 8, !dbg !93
  %out = alloca i64, align 8, !dbg !99
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !99, !tbaa !6
    #dbg_declare(ptr %out, !96, !DIExpression(), !100)
  %i = alloca i64, align 8, !dbg !101
  store i64 0, ptr %i, align 8, !dbg !101, !tbaa !6
    #dbg_declare(ptr %i, !97, !DIExpression(), !102)
  br label %while.cond, !dbg !103

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !103, !tbaa !6
  %result2 = load i64, ptr %result, align 8, !dbg !103, !tbaa !6
  %call = call i64 @mod_vendor_not_supported_count(i64 %result2), !dbg !103
  %lt = icmp slt i64 %i1, %call, !dbg !103
  %lt.i64 = zext i1 %lt to i64, !dbg !103
  %cond = trunc i64 %lt.i64 to i1, !dbg !103
  br i1 %cond, label %while.body, label %while.end, !dbg !103

while.body:                                       ; preds = %while.cond
  %result3 = load i64, ptr %result, align 8, !dbg !104, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !104, !tbaa !6
  %call5 = call i64 @mod_vendor_not_supported_at(i64 %result3, i64 %i4), !dbg !104
  %item = alloca i64, align 8, !dbg !104
  store i64 %call5, ptr %item, align 8, !dbg !104
    #dbg_declare(ptr %item, !98, !DIExpression(), !105)
  %out6 = load i64, ptr %out, align 8, !dbg !104, !tbaa !6
  %streq = call i64 @str_eq(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64)), !dbg !104
  %cond7 = trunc i64 %streq to i1, !dbg !104
  br i1 %cond7, label %then, label %else, !dbg !104

while.end:                                        ; preds = %while.cond
  %out11 = load i64, ptr %out, align 8, !dbg !106, !tbaa !6
  ret i64 %out11, !dbg !106

then:                                             ; preds = %while.body
  store i64 %call5, ptr %out, align 8, !dbg !107, !tbaa !6
  br label %merge, !dbg !107

else:                                             ; preds = %while.body
  %out8 = load i64, ptr %out, align 8, !dbg !108, !tbaa !6
  %concat = call i64 @__vela_string_concat(i64 %out8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64)), !dbg !108
  %concat9 = call i64 @__vela_string_concat(i64 %concat, i64 %call5), !dbg !108
  store i64 %concat9, ptr %out, align 8, !dbg !108, !tbaa !6
  br label %merge, !dbg !108

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call5, %then ], [ %concat9, %else ], !dbg !108
  %i10 = load i64, ptr %i, align 8, !dbg !109, !tbaa !6
  %add = add i64 %i10, 1, !dbg !109
  store i64 %add, ptr %i, align 8, !dbg !109, !tbaa !6
  br label %while.cond, !dbg !109
}

declare i64 @mod_vendor_not_supported_count(i64)

declare i64 @mod_vendor_not_supported_at(i64, i64)

declare i64 @str_eq(i64, i64)

define internal i64 @mod_cli_getenv_str(i64 %0) !dbg !110 {
entry:
  %name = alloca i64, align 8, !dbg !106
  store i64 %0, ptr %name, align 8, !dbg !106
  %name1 = load i64, ptr %name, align 8, !dbg !114, !tbaa !6
  %call = call i64 @getenv(i64 %name1), !dbg !114
  %raw = alloca i64, align 8, !dbg !114
  store i64 %call, ptr %raw, align 8, !dbg !114
    #dbg_declare(ptr %raw, !112, !DIExpression(), !115)
  %eq = icmp eq i64 %call, 0, !dbg !114
  %eq.i64 = zext i1 %eq to i64, !dbg !114
  %cond = trunc i64 %eq.i64 to i1, !dbg !114
  br i1 %cond, label %then, label %else, !dbg !114

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !116

else:                                             ; preds = %entry
  br label %merge, !dbg !116

merge:                                            ; preds = %else
  %call2 = call i64 @__libc_strlen(i64 %call), !dbg !117
  %slen = alloca i64, align 8, !dbg !117
  store i64 %call2, ptr %slen, align 8, !dbg !117
    #dbg_declare(ptr %slen, !113, !DIExpression(), !118)
  %strlit = call i64 @__vela_string_from_ptr_len(i64 %call, i64 %call2), !dbg !119
  ret i64 %strlit, !dbg !119
}

define internal i64 @mod_cli_manifest_registry_url(i64 %0) !dbg !120 {
entry:
  %project_root = alloca i64, align 8, !dbg !119
  store i64 %0, ptr %project_root, align 8, !dbg !119
  %project_root1 = load i64, ptr %project_root, align 8, !dbg !126, !tbaa !6
  %call = call i64 @fs_path_join(i64 %project_root1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64)), !dbg !126
  %manifest_path = alloca i64, align 8, !dbg !126
  store i64 %call, ptr %manifest_path, align 8, !dbg !126
    #dbg_declare(ptr %manifest_path, !122, !DIExpression(), !127)
  %call2 = call i64 @fs_read_file(i64 %call), !dbg !128
  %rd = alloca i64, align 8, !dbg !128
  store i64 %call2, ptr %rd, align 8, !dbg !128
    #dbg_declare(ptr %rd, !123, !DIExpression(), !129)
  %call3 = call i64 @fs_read_ok(i64 %call2), !dbg !128
  %not.cmp = icmp eq i64 %call3, 0, !dbg !128
  %not = zext i1 %not.cmp to i64, !dbg !128
  %cond = trunc i64 %not to i1, !dbg !128
  br i1 %cond, label %then, label %else, !dbg !128

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !130

else:                                             ; preds = %entry
  br label %merge, !dbg !130

merge:                                            ; preds = %else
  %call4 = call i64 @fs_read_contents(i64 %call2), !dbg !131
  %call5 = call i64 @parse_manifest_from_text(i64 %call4), !dbg !131
  %parsed = alloca i64, align 8, !dbg !131
  store i64 %call5, ptr %parsed, align 8, !dbg !131
    #dbg_declare(ptr %parsed, !124, !DIExpression(), !132)
  %call6 = call i64 @manifest_parse_ok(i64 %call5), !dbg !131
  %not.cmp7 = icmp eq i64 %call6, 0, !dbg !131
  %not8 = zext i1 %not.cmp7 to i64, !dbg !131
  %cond9 = trunc i64 %not8 to i1, !dbg !131
  br i1 %cond9, label %then10, label %else11, !dbg !131

then10:                                           ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !133

else11:                                           ; preds = %merge
  br label %merge12, !dbg !133

merge12:                                          ; preds = %else11
  %call13 = call i64 @manifest_parse_registry_url(i64 %call5), !dbg !134
  %u = alloca i64, align 8, !dbg !134
  store i64 %call13, ptr %u, align 8, !dbg !134
    #dbg_declare(ptr %u, !125, !DIExpression(), !135)
  ret i64 %call13, !dbg !136
}

declare i64 @fs_path_join(i64, i64)

declare i64 @fs_read_file(i64)

declare i64 @fs_read_ok(i64)

declare i64 @parse_manifest_from_text(i64)

declare i64 @fs_read_contents(i64)

declare i64 @manifest_parse_ok(i64)

declare i64 @manifest_parse_registry_url(i64)

define internal i64 @print_mod_help() !dbg !137 {
entry:
  %call = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64)), !dbg !136
  %call1 = call i64 @fmt_newline_str(), !dbg !140
  %nl = alloca i64, align 8, !dbg !140
  store i64 %call1, ptr %nl, align 8, !dbg !140
    #dbg_declare(ptr %nl, !139, !DIExpression(), !141)
  %call2 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64)), !dbg !140
  %call3 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64)), !dbg !140
  %call4 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [57 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64)), !dbg !140
  %call5 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64)), !dbg !140
  %call6 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [89 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64)), !dbg !140
  %call7 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [93 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64)), !dbg !140
  %call8 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [55 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !140
  %call9 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [82 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !140
  %call10 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [92 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !140
  %call11 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [96 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !140
  %call12 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [92 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !140
  %call13 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [68 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !140
  %call14 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [77 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64)), !dbg !140
  %call15 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [84 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !140
  %call16 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [80 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !140
  %call17 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [77 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !140
  %call18 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [73 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !140
  %call19 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !140
  %call20 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !140
  %call21 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !140
  %call22 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !140
  %call23 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !140
  ret i64 %call23, !dbg !140
}

define i64 @ModGlobalArgs.__field_get_cli_url(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !140
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !140
  %cli_url = load i64, ptr %f.ptr, align 8, !dbg !140
  ret i64 %cli_url, !dbg !140
}

define i64 @ModGlobalArgs.__field_set_cli_url(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !140
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !140
  store i64 %1, ptr %f.ptr, align 8, !dbg !140
  ret i64 0, !dbg !140
}

define i64 @ModGlobalArgs.__field_get_filtered(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !140
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !140
  %filtered = load i64, ptr %f.ptr, align 8, !dbg !140
  ret i64 %filtered, !dbg !140
}

define i64 @ModGlobalArgs.__field_set_filtered(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr, !dbg !140
  %f.ptr = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !140
  store i64 %1, ptr %f.ptr, align 8, !dbg !140
  ret i64 0, !dbg !140
}

define i64 @mod_global_args_url(i64 %0) !dbg !142 {
entry:
  %p = alloca i64, align 8, !dbg !140
  store i64 %0, ptr %p, align 8, !dbg !140
  %p1 = load i64, ptr %p, align 8, !dbg !143, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !143
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !143
  %cli_url = load i64, ptr %field, align 8, !dbg !143
  ret i64 %cli_url, !dbg !143
}

define i64 @mod_global_args_filtered_len(i64 %0) !dbg !144 {
entry:
  %p = alloca i64, align 8, !dbg !143
  store i64 %0, ptr %p, align 8, !dbg !143
  %p1 = load i64, ptr %p, align 8, !dbg !145, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !145
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !145
  %filtered = load i64, ptr %field, align 8, !dbg !145
  %call = call i64 @List.len(i64 %filtered), !dbg !145
  ret i64 %call, !dbg !145
}

declare i64 @List.len(i64)

define i64 @mod_global_args_filtered_at(i64 %0, i64 %1) !dbg !146 {
entry:
  %p = alloca i64, align 8, !dbg !145
  store i64 %0, ptr %p, align 8, !dbg !145
  %i = alloca i64, align 8, !dbg !145
  store i64 %1, ptr %i, align 8, !dbg !145
  %p1 = load i64, ptr %p, align 8, !dbg !150, !tbaa !6
  %s.ptr = inttoptr i64 %p1 to ptr, !dbg !150
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !150
  %filtered = load i64, ptr %field, align 8, !dbg !150
  %items = alloca i64, align 8, !dbg !150
  store i64 %filtered, ptr %items, align 8, !dbg !150
    #dbg_declare(ptr %items, !148, !DIExpression(), !151)
  %i2 = load i64, ptr %i, align 8, !dbg !152, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %filtered, i64 %i2), !dbg !152
  %item = alloca i64, align 8, !dbg !152
  store i64 %tget, ptr %item, align 8, !dbg !152
    #dbg_declare(ptr %item, !149, !DIExpression(), !153)
  ret i64 %tget, !dbg !154
}

declare i64 @__typed_list_get_8(i64, i64)

define i64 @extract_global_registry(i64 %0) !dbg !155 {
entry:
  %argv = alloca i64, align 8, !dbg !154
  store i64 %0, ptr %argv, align 8, !dbg !154
  %url = alloca i64, align 8, !dbg !165
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64), ptr %url, align 8, !dbg !165, !tbaa !6
    #dbg_declare(ptr %url, !157, !DIExpression(), !166)
  %out = alloca i64, align 8, !dbg !167
  %call = call i64 @List.new(), !dbg !167
  store i64 %call, ptr %out, align 8, !dbg !167, !tbaa !6
    #dbg_declare(ptr %out, !158, !DIExpression(), !168)
  %argv1 = load i64, ptr %argv, align 8, !dbg !169, !tbaa !6
  %tlen = call i64 @__typed_list_len(i64 %argv1), !dbg !169
  %n = alloca i64, align 8, !dbg !169
  store i64 %tlen, ptr %n, align 8, !dbg !169
    #dbg_declare(ptr %n, !159, !DIExpression(), !170)
  %k = alloca i64, align 8, !dbg !171
  store i64 0, ptr %k, align 8, !dbg !171, !tbaa !6
    #dbg_declare(ptr %k, !160, !DIExpression(), !172)
  %lt = icmp slt i64 %tlen, 3, !dbg !171
  %lt.i64 = zext i1 %lt to i64, !dbg !171
  %cond = trunc i64 %lt.i64 to i1, !dbg !171
  br i1 %cond, label %then, label %else, !dbg !171

then:                                             ; preds = %entry
  br label %while.cond, !dbg !173

else:                                             ; preds = %entry
  br label %merge, !dbg !174

merge:                                            ; preds = %else
  %out14 = load i64, ptr %out, align 8, !dbg !174, !tbaa !6
  %argv15 = load i64, ptr %argv, align 8, !dbg !174, !tbaa !6
  %tget16 = call i64 @__typed_list_get_8(i64 %argv15, i64 0), !dbg !174
  %call17 = call i64 @List.push(i64 %out14, i64 %tget16), !dbg !174
  %out18 = load i64, ptr %out, align 8, !dbg !174, !tbaa !6
  %argv19 = load i64, ptr %argv, align 8, !dbg !174, !tbaa !6
  %tget20 = call i64 @__typed_list_get_8(i64 %argv19, i64 1), !dbg !174
  %call21 = call i64 @List.push(i64 %out18, i64 %tget20), !dbg !174
  %i = alloca i64, align 8, !dbg !175
  store i64 2, ptr %i, align 8, !dbg !175, !tbaa !6
    #dbg_declare(ptr %i, !161, !DIExpression(), !176)
  %stopped = alloca i64, align 8, !dbg !177
  store i64 0, ptr %stopped, align 8, !dbg !177, !tbaa !6
    #dbg_declare(ptr %stopped, !162, !DIExpression(), !178)
  br label %while.cond22, !dbg !179

while.cond:                                       ; preds = %while.body, %then
  %k2 = load i64, ptr %k, align 8, !dbg !173, !tbaa !6
  %lt3 = icmp slt i64 %k2, %tlen, !dbg !173
  %lt.i644 = zext i1 %lt3 to i64, !dbg !173
  %cond5 = trunc i64 %lt.i644 to i1, !dbg !173
  br i1 %cond5, label %while.body, label %while.end, !dbg !173

while.body:                                       ; preds = %while.cond
  %out6 = load i64, ptr %out, align 8, !dbg !173, !tbaa !6
  %argv7 = load i64, ptr %argv, align 8, !dbg !173, !tbaa !6
  %k8 = load i64, ptr %k, align 8, !dbg !173, !tbaa !6
  %tget = call i64 @__typed_list_get_8(i64 %argv7, i64 %k8), !dbg !173
  %call9 = call i64 @List.push(i64 %out6, i64 %tget), !dbg !173
  %k10 = load i64, ptr %k, align 8, !dbg !180, !tbaa !6
  %add = add i64 %k10, 1, !dbg !180
  store i64 %add, ptr %k, align 8, !dbg !180, !tbaa !6
  br label %while.cond, !dbg !180

while.end:                                        ; preds = %while.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !174
  %url11 = load i64, ptr %url, align 8, !dbg !174, !tbaa !6
  %field = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !174
  store i64 %url11, ptr %field, align 8, !dbg !174
  %out12 = load i64, ptr %out, align 8, !dbg !174, !tbaa !6
  %field13 = getelementptr inbounds nuw { i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !174
  store i64 %out12, ptr %field13, align 8, !dbg !174
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !174
  ret i64 %struct.i64, !dbg !174

while.cond22:                                     ; preds = %merge36, %merge
  %i25 = load i64, ptr %i, align 8, !dbg !179, !tbaa !6
  %lt26 = icmp slt i64 %i25, %tlen, !dbg !179
  %lt.i6427 = zext i1 %lt26 to i64, !dbg !179
  %cond28 = trunc i64 %lt.i6427 to i1, !dbg !179
  br i1 %cond28, label %while.body23, label %while.end24, !dbg !179

while.body23:                                     ; preds = %while.cond22
  %argv29 = load i64, ptr %argv, align 8, !dbg !181, !tbaa !6
  %i30 = load i64, ptr %i, align 8, !dbg !181, !tbaa !6
  %tget31 = call i64 @__typed_list_get_8(i64 %argv29, i64 %i30), !dbg !181
  %a = alloca i64, align 8, !dbg !181
  store i64 %tget31, ptr %a, align 8, !dbg !181
    #dbg_declare(ptr %a, !163, !DIExpression(), !182)
  %stopped32 = load i64, ptr %stopped, align 8, !dbg !181, !tbaa !6
  %not.cmp = icmp eq i64 %stopped32, 0, !dbg !181
  %not = zext i1 %not.cmp to i64, !dbg !181
  %and.l = trunc i64 %not to i1, !dbg !181
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !181

while.end24:                                      ; preds = %while.cond22
  %struct73 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !183
  %url74 = load i64, ptr %url, align 8, !dbg !183, !tbaa !6
  %field75 = getelementptr inbounds nuw { i64, i64 }, ptr %struct73, i32 0, i32 0, !dbg !183
  store i64 %url74, ptr %field75, align 8, !dbg !183
  %out76 = load i64, ptr %out, align 8, !dbg !183, !tbaa !6
  %field77 = getelementptr inbounds nuw { i64, i64 }, ptr %struct73, i32 0, i32 1, !dbg !183
  store i64 %out76, ptr %field77, align 8, !dbg !183
  %struct.i6478 = ptrtoint ptr %struct73 to i64, !dbg !183
  ret i64 %struct.i6478, !dbg !183

and.rhs:                                          ; preds = %while.body23
  %streq = call i64 @str_eq(i64 %tget31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !181
  %and.r = trunc i64 %streq to i1, !dbg !181
  br label %and.merge, !dbg !181

and.merge:                                        ; preds = %and.rhs, %while.body23
  %and = phi i64 [ 0, %while.body23 ], [ %streq, %and.rhs ], !dbg !181
  %cond33 = trunc i64 %and to i1, !dbg !181
  br i1 %cond33, label %then34, label %else35, !dbg !181

then34:                                           ; preds = %and.merge
  %i37 = load i64, ptr %i, align 8, !dbg !181, !tbaa !6
  %add38 = add i64 %i37, 1, !dbg !181
  %ge = icmp sge i64 %add38, %tlen, !dbg !181
  %ge.i64 = zext i1 %ge to i64, !dbg !181
  %cond39 = trunc i64 %ge.i64 to i1, !dbg !181
  br i1 %cond39, label %then40, label %else41, !dbg !181

else35:                                           ; preds = %and.merge
  store i64 1, ptr %stopped, align 8, !dbg !184, !tbaa !6
  %out69 = load i64, ptr %out, align 8, !dbg !184, !tbaa !6
  %call70 = call i64 @List.push(i64 %out69, i64 %tget31), !dbg !184
  %i71 = load i64, ptr %i, align 8, !dbg !185, !tbaa !6
  %add72 = add i64 %i71, 1, !dbg !185
  store i64 %add72, ptr %i, align 8, !dbg !185, !tbaa !6
  br label %merge36, !dbg !185

merge36:                                          ; preds = %else35, %merge42
  %ifval = phi i64 [ %add68, %merge42 ], [ %add72, %else35 ], !dbg !185
  br label %while.cond22, !dbg !185

then40:                                           ; preds = %then34
  %out2 = alloca i64, align 8, !dbg !186
  %call43 = call i64 @List.new(), !dbg !186
  store i64 %call43, ptr %out2, align 8, !dbg !186, !tbaa !6
    #dbg_declare(ptr %out2, !164, !DIExpression(), !187)
  br label %while.cond44, !dbg !188

else41:                                           ; preds = %then34
  br label %merge42, !dbg !189

merge42:                                          ; preds = %else41
  %argv63 = load i64, ptr %argv, align 8, !dbg !190, !tbaa !6
  %i64 = load i64, ptr %i, align 8, !dbg !190, !tbaa !6
  %add65 = add i64 %i64, 1, !dbg !190
  %tget66 = call i64 @__typed_list_get_8(i64 %argv63, i64 %add65), !dbg !190
  store i64 %tget66, ptr %url, align 8, !dbg !190, !tbaa !6
  %i67 = load i64, ptr %i, align 8, !dbg !191, !tbaa !6
  %add68 = add i64 %i67, 2, !dbg !191
  store i64 %add68, ptr %i, align 8, !dbg !191, !tbaa !6
  br label %merge36, !dbg !191

while.cond44:                                     ; preds = %while.body45, %then40
  %k47 = load i64, ptr %k, align 8, !dbg !188, !tbaa !6
  %lt48 = icmp slt i64 %k47, %tlen, !dbg !188
  %lt.i6449 = zext i1 %lt48 to i64, !dbg !188
  %cond50 = trunc i64 %lt.i6449 to i1, !dbg !188
  br i1 %cond50, label %while.body45, label %while.end46, !dbg !188

while.body45:                                     ; preds = %while.cond44
  %out251 = load i64, ptr %out2, align 8, !dbg !188, !tbaa !6
  %argv52 = load i64, ptr %argv, align 8, !dbg !188, !tbaa !6
  %k53 = load i64, ptr %k, align 8, !dbg !188, !tbaa !6
  %tget54 = call i64 @__typed_list_get_8(i64 %argv52, i64 %k53), !dbg !188
  %call55 = call i64 @List.push(i64 %out251, i64 %tget54), !dbg !188
  %k56 = load i64, ptr %k, align 8, !dbg !192, !tbaa !6
  %add57 = add i64 %k56, 1, !dbg !192
  store i64 %add57, ptr %k, align 8, !dbg !192, !tbaa !6
  br label %while.cond44, !dbg !192

while.end46:                                      ; preds = %while.cond44
  %struct58 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64 }, ptr null, i32 1) to i32)), !dbg !189
  %field59 = getelementptr inbounds nuw { i64, i64 }, ptr %struct58, i32 0, i32 0, !dbg !189
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64), ptr %field59, align 8, !dbg !189
  %out260 = load i64, ptr %out2, align 8, !dbg !189, !tbaa !6
  %field61 = getelementptr inbounds nuw { i64, i64 }, ptr %struct58, i32 0, i32 1, !dbg !189
  store i64 %out260, ptr %field61, align 8, !dbg !189
  %struct.i6462 = ptrtoint ptr %struct58 to i64, !dbg !189
  ret i64 %struct.i6462, !dbg !189
}

declare i64 @List.new()

declare i64 @__typed_list_len(i64)

declare i64 @List.push(i64, i64)

declare noalias ptr @malloc(i32)

define internal i64 @mod_collect_argv(i64 %0) !dbg !193 {
entry:
  %argc = alloca i64, align 8, !dbg !183
  store i64 %0, ptr %argc, align 8, !dbg !183
  %out = alloca i64, align 8, !dbg !197
  %call = call i64 @List.new(), !dbg !197
  store i64 %call, ptr %out, align 8, !dbg !197, !tbaa !6
    #dbg_declare(ptr %out, !195, !DIExpression(), !198)
  %i = alloca i64, align 8, !dbg !199
  store i64 0, ptr %i, align 8, !dbg !199, !tbaa !6
    #dbg_declare(ptr %i, !196, !DIExpression(), !200)
  br label %while.cond, !dbg !201

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !201, !tbaa !6
  %argc2 = load i64, ptr %argc, align 8, !dbg !201, !tbaa !6
  %lt = icmp slt i64 %i1, %argc2, !dbg !201
  %lt.i64 = zext i1 %lt to i64, !dbg !201
  %cond = trunc i64 %lt.i64 to i1, !dbg !201
  br i1 %cond, label %while.body, label %while.end, !dbg !201

while.body:                                       ; preds = %while.cond
  %out3 = load i64, ptr %out, align 8, !dbg !201, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !201, !tbaa !6
  %call5 = call i64 @mod_make_arg(i64 %i4), !dbg !201
  %call6 = call i64 @List.push(i64 %out3, i64 %call5), !dbg !201
  %i7 = load i64, ptr %i, align 8, !dbg !202, !tbaa !6
  %add = add i64 %i7, 1, !dbg !202
  store i64 %add, ptr %i, align 8, !dbg !202, !tbaa !6
  br label %while.cond, !dbg !202

while.end:                                        ; preds = %while.cond
  %out8 = load i64, ptr %out, align 8, !dbg !203, !tbaa !6
  ret i64 %out8, !dbg !203
}

define internal i64 @mod_reject_global_registry(i64 %0) !dbg !204 {
entry:
  %cli_url_global = alloca i64, align 8, !dbg !203
  store i64 %0, ptr %cli_url_global, align 8, !dbg !203
  %cli_url_global1 = load i64, ptr %cli_url_global, align 8, !dbg !203, !tbaa !6
  %streq = call i64 @str_eq(i64 %cli_url_global1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !203
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !203
  %strne = zext i1 %strne.cmp to i64, !dbg !203
  %cond = trunc i64 %strne to i1, !dbg !203
  br i1 %cond, label %then, label %else, !dbg !203

then:                                             ; preds = %entry
  %call = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [64 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !203
  %call2 = call i64 @__libc_exit(i64 1), !dbg !203
  br label %merge, !dbg !203

else:                                             ; preds = %entry
  br label %merge, !dbg !203

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call2, %then ], [ 0, %else ], !dbg !203
  ret i64 %ifval, !dbg !203
}

define i64 @run_mod(i64 %0) !dbg !205 {
entry:
  %argc = alloca i64, align 8, !dbg !203
  store i64 %0, ptr %argc, align 8, !dbg !203
  %argc1 = load i64, ptr %argc, align 8, !dbg !203, !tbaa !6
  %lt = icmp slt i64 %argc1, 3, !dbg !203
  %lt.i64 = zext i1 %lt to i64, !dbg !203
  %cond = trunc i64 %lt.i64 to i1, !dbg !203
  br i1 %cond, label %then, label %else, !dbg !203

then:                                             ; preds = %entry
  %call = call i64 @print_mod_help(), !dbg !203
  ret i64 0, !dbg !213

else:                                             ; preds = %entry
  br label %merge, !dbg !213

merge:                                            ; preds = %else
  %argc2 = load i64, ptr %argc, align 8, !dbg !214, !tbaa !6
  %call3 = call i64 @mod_collect_argv(i64 %argc2), !dbg !214
  %argv = alloca i64, align 8, !dbg !214
  store i64 %call3, ptr %argv, align 8, !dbg !214
    #dbg_declare(ptr %argv, !207, !DIExpression(), !215)
  %call4 = call i64 @extract_global_registry(i64 %call3), !dbg !216
  %parsed = alloca i64, align 8, !dbg !216
  store i64 %call4, ptr %parsed, align 8, !dbg !216
    #dbg_declare(ptr %parsed, !208, !DIExpression(), !217)
  %call5 = call i64 @mod_global_args_url(i64 %call4), !dbg !218
  %cli_url_global = alloca i64, align 8, !dbg !218
  store i64 %call5, ptr %cli_url_global, align 8, !dbg !218
    #dbg_declare(ptr %cli_url_global, !209, !DIExpression(), !219)
  %call6 = call i64 @mod_global_args_filtered_len(i64 %call4), !dbg !220
  %flen = alloca i64, align 8, !dbg !220
  store i64 %call6, ptr %flen, align 8, !dbg !220
    #dbg_declare(ptr %flen, !210, !DIExpression(), !221)
  %lt7 = icmp slt i64 %call6, 3, !dbg !220
  %lt.i648 = zext i1 %lt7 to i64, !dbg !220
  %cond9 = trunc i64 %lt.i648 to i1, !dbg !220
  br i1 %cond9, label %then10, label %else11, !dbg !220

then10:                                           ; preds = %merge
  %call13 = call i64 @print_mod_help(), !dbg !220
  ret i64 0, !dbg !222

else11:                                           ; preds = %merge
  br label %merge12, !dbg !222

merge12:                                          ; preds = %else11
  %call14 = call i64 @mod_global_args_filtered_at(i64 %call4, i64 2), !dbg !223
  %subcmd = alloca i64, align 8, !dbg !223
  store i64 %call14, ptr %subcmd, align 8, !dbg !223
    #dbg_declare(ptr %subcmd, !211, !DIExpression(), !224)
  %streq = call i64 @str_eq(i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !223
  %cond15 = trunc i64 %streq to i1, !dbg !223
  br i1 %cond15, label %then16, label %else17, !dbg !223

then16:                                           ; preds = %merge12
  %call19 = call i64 @mod_reject_global_registry(i64 %call5), !dbg !223
  %argc20 = load i64, ptr %argc, align 8, !dbg !223, !tbaa !6
  %call21 = call i64 @run_mod_init(i64 %argc20), !dbg !223
  ret i64 0, !dbg !225

else17:                                           ; preds = %merge12
  br label %merge18, !dbg !225

merge18:                                          ; preds = %else17
  %streq22 = call i64 @str_eq(i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !225
  %cond23 = trunc i64 %streq22 to i1, !dbg !225
  br i1 %cond23, label %then24, label %else25, !dbg !225

then24:                                           ; preds = %merge18
  %call27 = call i64 @run_mod_add_args(i64 %call4, i64 %call5), !dbg !225
  ret i64 0, !dbg !226

else25:                                           ; preds = %merge18
  br label %merge26, !dbg !226

merge26:                                          ; preds = %else25
  %streq28 = call i64 @str_eq(i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !226
  %cond29 = trunc i64 %streq28 to i1, !dbg !226
  br i1 %cond29, label %then30, label %else31, !dbg !226

then30:                                           ; preds = %merge26
  %call33 = call i64 @mod_reject_global_registry(i64 %call5), !dbg !226
  %call34 = call i64 @mod_cli_cwd(), !dbg !227
  %call35 = call i64 @run_mod_tidy(i64 %call34), !dbg !227
  %tr = alloca i64, align 8, !dbg !227
  store i64 %call35, ptr %tr, align 8, !dbg !227
    #dbg_declare(ptr %tr, !212, !DIExpression(), !228)
  %call36 = call i64 @mod_tidy_ok(i64 %call35), !dbg !227
  %not.cmp = icmp eq i64 %call36, 0, !dbg !227
  %not = zext i1 %not.cmp to i64, !dbg !227
  %cond37 = trunc i64 %not to i1, !dbg !227
  br i1 %cond37, label %then38, label %else39, !dbg !227

else31:                                           ; preds = %merge26
  br label %merge32, !dbg !229

merge32:                                          ; preds = %else31
  %streq58 = call i64 @str_eq(i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !229
  %cond59 = trunc i64 %streq58 to i1, !dbg !229
  br i1 %cond59, label %then60, label %else61, !dbg !229

then38:                                           ; preds = %then30
  %call41 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !227
  %call42 = call i64 @mod_tidy_error_msg(i64 %call35), !dbg !227
  %call43 = call i64 @eprintln(i64 %call42), !dbg !227
  %call44 = call i64 @__libc_exit(i64 1), !dbg !227
  br label %merge40, !dbg !227

else39:                                           ; preds = %then30
  br label %merge40, !dbg !227

merge40:                                          ; preds = %else39, %then38
  %ifval = phi i64 [ %call44, %then38 ], [ 0, %else39 ], !dbg !227
  %call45 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [16 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !227
  %call46 = call i64 @mod_tidy_added_count(i64 %call35), !dbg !227
  %call47 = call i64 @__vela_i64_to_string(i64 %call46), !dbg !227
  %call48 = call i64 @eprint(i64 %call47), !dbg !227
  %call49 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !227
  %call50 = call i64 @mod_tidy_removed_count(i64 %call35), !dbg !227
  %call51 = call i64 @__vela_i64_to_string(i64 %call50), !dbg !227
  %call52 = call i64 @eprint(i64 %call51), !dbg !227
  %call53 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !227
  %call54 = call i64 @mod_tidy_unchanged_count(i64 %call35), !dbg !227
  %call55 = call i64 @__vela_i64_to_string(i64 %call54), !dbg !227
  %call56 = call i64 @eprint(i64 %call55), !dbg !227
  %call57 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !227
  ret i64 0, !dbg !229

then60:                                           ; preds = %merge32
  %call63 = call i64 @run_mod_vendor_cmd_args(i64 %call4, i64 %call5), !dbg !229
  ret i64 0, !dbg !230

else61:                                           ; preds = %merge32
  br label %merge62, !dbg !230

merge62:                                          ; preds = %else61
  %streq64 = call i64 @str_eq(i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !230
  %cond65 = trunc i64 %streq64 to i1, !dbg !230
  br i1 %cond65, label %then66, label %else67, !dbg !230

then66:                                           ; preds = %merge62
  %call69 = call i64 @run_mod_resolve_cmd(i64 %call4, i64 %call5), !dbg !230
  ret i64 0, !dbg !231

else67:                                           ; preds = %merge62
  br label %merge68, !dbg !231

merge68:                                          ; preds = %else67
  %streq70 = call i64 @str_eq(i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !231
  %cond71 = trunc i64 %streq70 to i1, !dbg !231
  br i1 %cond71, label %then72, label %else73, !dbg !231

then72:                                           ; preds = %merge68
  %call75 = call i64 @mod_reject_global_registry(i64 %call5), !dbg !231
  %argc76 = load i64, ptr %argc, align 8, !dbg !231, !tbaa !6
  %call77 = call i64 @run_mod_build_cmd(i64 %argc76), !dbg !231
  ret i64 0, !dbg !232

else73:                                           ; preds = %merge68
  br label %merge74, !dbg !232

merge74:                                          ; preds = %else73
  %streq78 = call i64 @str_eq(i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !232
  %or.l = trunc i64 %streq78 to i1, !dbg !232
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !232

or.rhs:                                           ; preds = %merge74
  %streq79 = call i64 @str_eq(i64 %call14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !232
  br label %or.merge, !dbg !232

or.merge:                                         ; preds = %or.rhs, %merge74
  %or = phi i64 [ 1, %merge74 ], [ %streq79, %or.rhs ], !dbg !232
  %cond80 = trunc i64 %or to i1, !dbg !232
  br i1 %cond80, label %then81, label %else82, !dbg !232

then81:                                           ; preds = %or.merge
  %call84 = call i64 @print_mod_help(), !dbg !232
  ret i64 0, !dbg !233

else82:                                           ; preds = %or.merge
  br label %merge83, !dbg !233

merge83:                                          ; preds = %else82
  %call85 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !233
  %call86 = call i64 @eprintln(i64 %call14), !dbg !233
  %call87 = call i64 @print_mod_help(), !dbg !233
  %call88 = call i64 @__libc_exit(i64 1), !dbg !233
  ret i64 %call88, !dbg !233
}

define internal i64 @run_mod_init(i64 %0) !dbg !234 {
entry:
  %argc = alloca i64, align 8, !dbg !233
  store i64 %0, ptr %argc, align 8, !dbg !233
  %name = alloca i64, align 8, !dbg !241
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64), ptr %name, align 8, !dbg !241, !tbaa !6
    #dbg_declare(ptr %name, !236, !DIExpression(), !242)
  %argc1 = load i64, ptr %argc, align 8, !dbg !241, !tbaa !6
  %gt = icmp sgt i64 %argc1, 3, !dbg !241
  %gt.i64 = zext i1 %gt to i64, !dbg !241
  %cond = trunc i64 %gt.i64 to i1, !dbg !241
  br i1 %cond, label %then, label %else, !dbg !241

then:                                             ; preds = %entry
  %call = call i64 @mod_make_arg(i64 3), !dbg !243
  store i64 %call, ptr %name, align 8, !dbg !243, !tbaa !6
  br label %merge, !dbg !243

else:                                             ; preds = %entry
  br label %merge, !dbg !243

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call, %then ], [ 0, %else ], !dbg !243
  %path_str = alloca i64, align 8, !dbg !244
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64), ptr %path_str, align 8, !dbg !244
    #dbg_declare(ptr %path_str, !237, !DIExpression(), !245)
  %call2 = call i64 @mod_cstr_path(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !246
  %path_cstr = alloca i64, align 8, !dbg !246
  store i64 %call2, ptr %path_cstr, align 8, !dbg !246
    #dbg_declare(ptr %path_cstr, !238, !DIExpression(), !247)
  %name3 = load i64, ptr %name, align 8, !dbg !248, !tbaa !6
  %call4 = call i64 @mod_init(i64 %name3), !dbg !248
  %content = alloca i64, align 8, !dbg !248
  store i64 %call4, ptr %content, align 8, !dbg !248
    #dbg_declare(ptr %content, !239, !DIExpression(), !249)
  %call5 = call i64 @mod_write_new_file(i64 %call2, i64 %call4), !dbg !250
  %rc = alloca i64, align 8, !dbg !250
  store i64 %call5, ptr %rc, align 8, !dbg !250
    #dbg_declare(ptr %rc, !240, !DIExpression(), !251)
  %eq = icmp eq i64 %call5, -1, !dbg !250
  %eq.i64 = zext i1 %eq to i64, !dbg !250
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !250
  br i1 %cond6, label %then7, label %else8, !dbg !250

then7:                                            ; preds = %merge
  %call10 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [39 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !250
  %call11 = call i64 @__libc_exit(i64 1), !dbg !250
  br label %merge9, !dbg !250

else8:                                            ; preds = %merge
  br label %merge9, !dbg !250

merge9:                                           ; preds = %else8, %then7
  %ifval12 = phi i64 [ %call11, %then7 ], [ 0, %else8 ], !dbg !250
  %eq13 = icmp eq i64 %call5, -2, !dbg !250
  %eq.i6414 = zext i1 %eq13 to i64, !dbg !250
  %cond15 = trunc i64 %eq.i6414 to i1, !dbg !250
  br i1 %cond15, label %then16, label %else17, !dbg !250

then16:                                           ; preds = %merge9
  %call19 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [47 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !250
  %call20 = call i64 @__libc_exit(i64 1), !dbg !250
  br label %merge18, !dbg !250

else17:                                           ; preds = %merge9
  br label %merge18, !dbg !250

merge18:                                          ; preds = %else17, %then16
  %ifval21 = phi i64 [ %call20, %then16 ], [ 0, %else17 ], !dbg !250
  %call22 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !250
  %name23 = load i64, ptr %name, align 8, !dbg !250, !tbaa !6
  %call24 = call i64 @eprintln(i64 %name23), !dbg !250
  ret i64 %call24, !dbg !250
}

define internal i64 @run_mod_add_args(i64 %0, i64 %1) !dbg !252 {
entry:
  %parsed = alloca i64, align 8, !dbg !250
  store i64 %0, ptr %parsed, align 8, !dbg !250
  %cli_url_global = alloca i64, align 8, !dbg !250
  store i64 %1, ptr %cli_url_global, align 8, !dbg !250
  %parsed1 = load i64, ptr %parsed, align 8, !dbg !270, !tbaa !6
  %call = call i64 @mod_global_args_filtered_len(i64 %parsed1), !dbg !270
  %flen = alloca i64, align 8, !dbg !270
  store i64 %call, ptr %flen, align 8, !dbg !270
    #dbg_declare(ptr %flen, !254, !DIExpression(), !271)
  %lt = icmp slt i64 %call, 4, !dbg !270
  %lt.i64 = zext i1 %lt to i64, !dbg !270
  %cond = trunc i64 %lt.i64 to i1, !dbg !270
  br i1 %cond, label %then, label %else, !dbg !270

then:                                             ; preds = %entry
  %call2 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !270
  %call3 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !270
  %call4 = call i64 @__libc_exit(i64 1), !dbg !270
  br label %merge, !dbg !270

else:                                             ; preds = %entry
  br label %merge, !dbg !270

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call4, %then ], [ 0, %else ], !dbg !270
  %parsed5 = load i64, ptr %parsed, align 8, !dbg !272, !tbaa !6
  %call6 = call i64 @mod_global_args_filtered_at(i64 %parsed5, i64 3), !dbg !272
  %dep_arg = alloca i64, align 8, !dbg !272
  store i64 %call6, ptr %dep_arg, align 8, !dbg !272
    #dbg_declare(ptr %dep_arg, !255, !DIExpression(), !273)
  %dep_name = alloca i64, align 8, !dbg !274
  store i64 %call6, ptr %dep_name, align 8, !dbg !274, !tbaa !6
    #dbg_declare(ptr %dep_name, !256, !DIExpression(), !275)
  %dep_version = alloca i64, align 8, !dbg !276
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64), ptr %dep_version, align 8, !dbg !276, !tbaa !6
    #dbg_declare(ptr %dep_version, !257, !DIExpression(), !277)
  %at_pos = alloca i64, align 8, !dbg !278
  store i64 -1, ptr %at_pos, align 8, !dbg !278, !tbaa !6
    #dbg_declare(ptr %at_pos, !258, !DIExpression(), !279)
  %i = alloca i64, align 8, !dbg !280
  store i64 1, ptr %i, align 8, !dbg !280, !tbaa !6
    #dbg_declare(ptr %i, !259, !DIExpression(), !281)
  br label %while.cond, !dbg !282

while.cond:                                       ; preds = %merge16, %merge
  %i7 = load i64, ptr %i, align 8, !dbg !282, !tbaa !6
  %call8 = call i64 @len(i64 %call6), !dbg !282
  %lt9 = icmp slt i64 %i7, %call8, !dbg !282
  %lt.i6410 = zext i1 %lt9 to i64, !dbg !282
  %cond11 = trunc i64 %lt.i6410 to i1, !dbg !282
  br i1 %cond11, label %while.body, label %while.end, !dbg !282

while.body:                                       ; preds = %while.cond
  %i12 = load i64, ptr %i, align 8, !dbg !282, !tbaa !6
  %chr = call i64 @byte_at(i64 %call6, i64 %i12), !dbg !282
  %eq = icmp eq i64 %chr, 64, !dbg !282
  %eq.i64 = zext i1 %eq to i64, !dbg !282
  %cond13 = trunc i64 %eq.i64 to i1, !dbg !282
  br i1 %cond13, label %then14, label %else15, !dbg !282

while.end:                                        ; preds = %while.cond
  %at_pos20 = load i64, ptr %at_pos, align 8, !dbg !283, !tbaa !6
  %gt = icmp sgt i64 %at_pos20, 0, !dbg !283
  %gt.i64 = zext i1 %gt to i64, !dbg !283
  %cond21 = trunc i64 %gt.i64 to i1, !dbg !283
  br i1 %cond21, label %then22, label %else23, !dbg !283

then14:                                           ; preds = %while.body
  %i17 = load i64, ptr %i, align 8, !dbg !284, !tbaa !6
  store i64 %i17, ptr %at_pos, align 8, !dbg !284, !tbaa !6
  br label %merge16, !dbg !284

else15:                                           ; preds = %while.body
  br label %merge16, !dbg !284

merge16:                                          ; preds = %else15, %then14
  %ifval18 = phi i64 [ %i17, %then14 ], [ 0, %else15 ], !dbg !284
  %i19 = load i64, ptr %i, align 8, !dbg !283, !tbaa !6
  %add = add i64 %i19, 1, !dbg !283
  store i64 %add, ptr %i, align 8, !dbg !283, !tbaa !6
  br label %while.cond, !dbg !283

then22:                                           ; preds = %while.end
  %at_pos25 = load i64, ptr %at_pos, align 8, !dbg !285, !tbaa !6
  %call26 = call i64 @slice(i64 %call6, i64 0, i64 %at_pos25), !dbg !285
  store i64 %call26, ptr %dep_name, align 8, !dbg !285, !tbaa !6
  %at_pos27 = load i64, ptr %at_pos, align 8, !dbg !286, !tbaa !6
  %add28 = add i64 %at_pos27, 1, !dbg !286
  %call29 = call i64 @len(i64 %call6), !dbg !286
  %call30 = call i64 @slice(i64 %call6, i64 %add28, i64 %call29), !dbg !286
  store i64 %call30, ptr %dep_version, align 8, !dbg !286, !tbaa !6
  br label %merge24, !dbg !286

else23:                                           ; preds = %while.end
  br label %merge24, !dbg !286

merge24:                                          ; preds = %else23, %then22
  %ifval31 = phi i64 [ %call30, %then22 ], [ 0, %else23 ], !dbg !286
  %dep_name32 = load i64, ptr %dep_name, align 8, !dbg !286, !tbaa !6
  %streq = call i64 @str_eq(i64 %dep_name32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !286
  %cond33 = trunc i64 %streq to i1, !dbg !286
  br i1 %cond33, label %then34, label %else35, !dbg !286

then34:                                           ; preds = %merge24
  %call37 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [38 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !286
  %call38 = call i64 @__libc_exit(i64 1), !dbg !286
  br label %merge36, !dbg !286

else35:                                           ; preds = %merge24
  br label %merge36, !dbg !286

merge36:                                          ; preds = %else35, %then34
  %ifval39 = phi i64 [ %call38, %then34 ], [ 0, %else35 ], !dbg !286
  %dep_version40 = load i64, ptr %dep_version, align 8, !dbg !286, !tbaa !6
  %streq41 = call i64 @str_eq(i64 %dep_version40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !286
  %cond42 = trunc i64 %streq41 to i1, !dbg !286
  br i1 %cond42, label %then43, label %else44, !dbg !286

then43:                                           ; preds = %merge36
  %call46 = call i64 @mod_cli_cwd(), !dbg !287
  %cwd = alloca i64, align 8, !dbg !287
  store i64 %call46, ptr %cwd, align 8, !dbg !287
    #dbg_declare(ptr %cwd, !260, !DIExpression(), !288)
  %call47 = call i64 @mod_cli_getenv_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !289
  %env_url = alloca i64, align 8, !dbg !289
  store i64 %call47, ptr %env_url, align 8, !dbg !289
    #dbg_declare(ptr %env_url, !261, !DIExpression(), !290)
  %call48 = call i64 @mod_cli_manifest_registry_url(i64 %call46), !dbg !291
  %manifest_url = alloca i64, align 8, !dbg !291
  store i64 %call48, ptr %manifest_url, align 8, !dbg !291
    #dbg_declare(ptr %manifest_url, !262, !DIExpression(), !292)
  %cli_url_global49 = load i64, ptr %cli_url_global, align 8, !dbg !293, !tbaa !6
  %call50 = call i64 @resolve_registry_url(i64 %cli_url_global49, i64 %call47, i64 %call48), !dbg !293
  %reg_url = alloca i64, align 8, !dbg !293
  store i64 %call50, ptr %reg_url, align 8, !dbg !293
    #dbg_declare(ptr %reg_url, !263, !DIExpression(), !294)
  %streq51 = call i64 @str_eq(i64 %call50, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !293
  %strne.cmp = icmp eq i64 %streq51, 0, !dbg !293
  %strne = zext i1 %strne.cmp to i64, !dbg !293
  %cond52 = trunc i64 %strne to i1, !dbg !293
  br i1 %cond52, label %then53, label %else54, !dbg !293

else44:                                           ; preds = %merge36
  br label %merge45, !dbg !295

merge45:                                          ; preds = %else44, %merge55
  %ifval90 = phi i64 [ %ifval89, %merge55 ], [ 0, %else44 ], !dbg !295
  %path_str = alloca i64, align 8, !dbg !296
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64), ptr %path_str, align 8, !dbg !296
    #dbg_declare(ptr %path_str, !266, !DIExpression(), !297)
  %call91 = call i64 @mod_cstr_path(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !298
  %path_cstr = alloca i64, align 8, !dbg !298
  store i64 %call91, ptr %path_cstr, align 8, !dbg !298
    #dbg_declare(ptr %path_cstr, !267, !DIExpression(), !299)
  %call92 = call i64 @mod_read_file(i64 %call91), !dbg !300
  %existing = alloca i64, align 8, !dbg !300
  store i64 %call92, ptr %existing, align 8, !dbg !300
    #dbg_declare(ptr %existing, !268, !DIExpression(), !301)
  %streq93 = call i64 @str_eq(i64 %call92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !300
  %cond94 = trunc i64 %streq93 to i1, !dbg !300
  br i1 %cond94, label %then95, label %else96, !dbg !300

then53:                                           ; preds = %then43
  %reg_pkg = alloca i64, align 8, !dbg !302
  %dep_name56 = load i64, ptr %dep_name, align 8, !dbg !302, !tbaa !6
  store i64 %dep_name56, ptr %reg_pkg, align 8, !dbg !302, !tbaa !6
    #dbg_declare(ptr %reg_pkg, !264, !DIExpression(), !303)
  %dep_name57 = load i64, ptr %dep_name, align 8, !dbg !302, !tbaa !6
  %call58 = call i64 @len(i64 %dep_name57), !dbg !302
  %gt59 = icmp sgt i64 %call58, 0, !dbg !302
  %gt.i6460 = zext i1 %gt59 to i64, !dbg !302
  %cond61 = trunc i64 %gt.i6460 to i1, !dbg !302
  br i1 %cond61, label %then62, label %else63, !dbg !302

else54:                                           ; preds = %then43
  br label %merge55, !dbg !295

merge55:                                          ; preds = %else54, %merge87
  %ifval89 = phi i64 [ %ifval88, %merge87 ], [ 0, %else54 ], !dbg !295
  br label %merge45, !dbg !295

then62:                                           ; preds = %then53
  %dep_name65 = load i64, ptr %dep_name, align 8, !dbg !302, !tbaa !6
  %chr66 = call i64 @byte_at(i64 %dep_name65, i64 0), !dbg !302
  %eq67 = icmp eq i64 %chr66, 64, !dbg !302
  %eq.i6468 = zext i1 %eq67 to i64, !dbg !302
  %cond69 = trunc i64 %eq.i6468 to i1, !dbg !302
  br i1 %cond69, label %then70, label %else71, !dbg !302

else63:                                           ; preds = %then53
  br label %merge64, !dbg !304

merge64:                                          ; preds = %else63, %merge72
  %ifval78 = phi i64 [ %ifval77, %merge72 ], [ 0, %else63 ], !dbg !304
  %reg_pkg79 = load i64, ptr %reg_pkg, align 8, !dbg !305, !tbaa !6
  %call80 = call i64 @registry_resolve_latest_version(i64 %call50, i64 %reg_pkg79), !dbg !305
  %latest = alloca i64, align 8, !dbg !305
  store i64 %call80, ptr %latest, align 8, !dbg !305
    #dbg_declare(ptr %latest, !265, !DIExpression(), !306)
  %streq81 = call i64 @str_eq(i64 %call80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !305
  %strne.cmp82 = icmp eq i64 %streq81, 0, !dbg !305
  %strne83 = zext i1 %strne.cmp82 to i64, !dbg !305
  %cond84 = trunc i64 %strne83 to i1, !dbg !305
  br i1 %cond84, label %then85, label %else86, !dbg !305

then70:                                           ; preds = %then62
  %dep_name73 = load i64, ptr %dep_name, align 8, !dbg !304, !tbaa !6
  %dep_name74 = load i64, ptr %dep_name, align 8, !dbg !304, !tbaa !6
  %call75 = call i64 @len(i64 %dep_name74), !dbg !304
  %call76 = call i64 @slice(i64 %dep_name73, i64 1, i64 %call75), !dbg !304
  store i64 %call76, ptr %reg_pkg, align 8, !dbg !304, !tbaa !6
  br label %merge72, !dbg !304

else71:                                           ; preds = %then62
  br label %merge72, !dbg !304

merge72:                                          ; preds = %else71, %then70
  %ifval77 = phi i64 [ %call76, %then70 ], [ 0, %else71 ], !dbg !304
  br label %merge64, !dbg !304

then85:                                           ; preds = %merge64
  store i64 %call80, ptr %dep_version, align 8, !dbg !295, !tbaa !6
  br label %merge87, !dbg !295

else86:                                           ; preds = %merge64
  br label %merge87, !dbg !295

merge87:                                          ; preds = %else86, %then85
  %ifval88 = phi i64 [ %call80, %then85 ], [ 0, %else86 ], !dbg !295
  br label %merge55, !dbg !295

then95:                                           ; preds = %merge45
  %call98 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [60 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !300
  %call99 = call i64 @__libc_exit(i64 1), !dbg !300
  br label %merge97, !dbg !300

else96:                                           ; preds = %merge45
  br label %merge97, !dbg !300

merge97:                                          ; preds = %else96, %then95
  %ifval100 = phi i64 [ %call99, %then95 ], [ 0, %else96 ], !dbg !300
  %dep_name101 = load i64, ptr %dep_name, align 8, !dbg !300, !tbaa !6
  %call102 = call i64 @mod_has_dep(i64 %call92, i64 %dep_name101), !dbg !300
  %cond103 = trunc i64 %call102 to i1, !dbg !300
  br i1 %cond103, label %then104, label %else105, !dbg !300

then104:                                          ; preds = %merge97
  %call107 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [42 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !300
  %dep_name108 = load i64, ptr %dep_name, align 8, !dbg !300, !tbaa !6
  %call109 = call i64 @eprintln(i64 %dep_name108), !dbg !300
  %call110 = call i64 @__libc_exit(i64 1), !dbg !300
  br label %merge106, !dbg !300

else105:                                          ; preds = %merge97
  br label %merge106, !dbg !300

merge106:                                         ; preds = %else105, %then104
  %ifval111 = phi i64 [ %call110, %then104 ], [ 0, %else105 ], !dbg !300
  %dep_name112 = load i64, ptr %dep_name, align 8, !dbg !307, !tbaa !6
  %dep_version113 = load i64, ptr %dep_version, align 8, !dbg !307, !tbaa !6
  %call114 = call i64 @mod_add(i64 %call92, i64 %dep_name112, i64 %dep_version113), !dbg !307
  %updated = alloca i64, align 8, !dbg !307
  store i64 %call114, ptr %updated, align 8, !dbg !307
    #dbg_declare(ptr %updated, !269, !DIExpression(), !308)
  %call115 = call i64 @mod_write_file(i64 %call91, i64 %call114), !dbg !307
  %not.cmp = icmp eq i64 %call115, 0, !dbg !307
  %not = zext i1 %not.cmp to i64, !dbg !307
  %cond116 = trunc i64 %not to i1, !dbg !307
  br i1 %cond116, label %then117, label %else118, !dbg !307

then117:                                          ; preds = %merge106
  %call120 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !307
  %call121 = call i64 @__libc_exit(i64 1), !dbg !307
  br label %merge119, !dbg !307

else118:                                          ; preds = %merge106
  br label %merge119, !dbg !307

merge119:                                         ; preds = %else118, %then117
  %ifval122 = phi i64 [ %call121, %then117 ], [ 0, %else118 ], !dbg !307
  %call123 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !307
  %dep_version124 = load i64, ptr %dep_version, align 8, !dbg !307, !tbaa !6
  %streq125 = call i64 @str_eq(i64 %dep_version124, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !307
  %strne.cmp126 = icmp eq i64 %streq125, 0, !dbg !307
  %strne127 = zext i1 %strne.cmp126 to i64, !dbg !307
  %cond128 = trunc i64 %strne127 to i1, !dbg !307
  br i1 %cond128, label %then129, label %else130, !dbg !307

then129:                                          ; preds = %merge119
  %dep_name132 = load i64, ptr %dep_name, align 8, !dbg !307, !tbaa !6
  %call133 = call i64 @eprint(i64 %dep_name132), !dbg !307
  %call134 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !307
  %dep_version135 = load i64, ptr %dep_version, align 8, !dbg !307, !tbaa !6
  %call136 = call i64 @eprintln(i64 %dep_version135), !dbg !307
  br label %merge131, !dbg !307

else130:                                          ; preds = %merge119
  %dep_name137 = load i64, ptr %dep_name, align 8, !dbg !307, !tbaa !6
  %call138 = call i64 @eprintln(i64 %dep_name137), !dbg !307
  br label %merge131, !dbg !307

merge131:                                         ; preds = %else130, %then129
  %ifval139 = phi i64 [ %call136, %then129 ], [ %call138, %else130 ], !dbg !307
  ret i64 %ifval139, !dbg !307
}

define internal i64 @run_mod_vendor_cmd_args(i64 %0, i64 %1) !dbg !309 {
entry:
  %parsed = alloca i64, align 8, !dbg !324
  store i64 %0, ptr %parsed, align 8, !dbg !324
  %cli_url_global = alloca i64, align 8, !dbg !324
  store i64 %1, ptr %cli_url_global, align 8, !dbg !324
  %fetch = alloca i64, align 8, !dbg !346
  store i64 0, ptr %fetch, align 8, !dbg !346, !tbaa !6
    #dbg_declare(ptr %fetch, !311, !DIExpression(), !347)
  %cli_url_sub = alloca i64, align 8, !dbg !348
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.132, i32 0, i32 1) to i64), ptr %cli_url_sub, align 8, !dbg !348, !tbaa !6
    #dbg_declare(ptr %cli_url_sub, !312, !DIExpression(), !349)
  %parsed1 = load i64, ptr %parsed, align 8, !dbg !350, !tbaa !6
  %call = call i64 @mod_global_args_filtered_len(i64 %parsed1), !dbg !350
  %n = alloca i64, align 8, !dbg !350
  store i64 %call, ptr %n, align 8, !dbg !350
    #dbg_declare(ptr %n, !313, !DIExpression(), !351)
  %i = alloca i64, align 8, !dbg !352
  store i64 3, ptr %i, align 8, !dbg !352, !tbaa !6
    #dbg_declare(ptr %i, !314, !DIExpression(), !353)
  br label %while.cond, !dbg !354

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !354, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !354
  %lt.i64 = zext i1 %lt to i64, !dbg !354
  %cond = trunc i64 %lt.i64 to i1, !dbg !354
  br i1 %cond, label %while.body, label %while.end, !dbg !354

while.body:                                       ; preds = %while.cond
  %parsed3 = load i64, ptr %parsed, align 8, !dbg !355, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !355, !tbaa !6
  %call5 = call i64 @mod_global_args_filtered_at(i64 %parsed3, i64 %i4), !dbg !355
  %a = alloca i64, align 8, !dbg !355
  store i64 %call5, ptr %a, align 8, !dbg !355
    #dbg_declare(ptr %a, !315, !DIExpression(), !356)
  %streq = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.133, i32 0, i32 1) to i64)), !dbg !355
  %cond6 = trunc i64 %streq to i1, !dbg !355
  br i1 %cond6, label %then, label %else, !dbg !355

while.end:                                        ; preds = %while.cond
  %cli_url = alloca i64, align 8, !dbg !357
  %cli_url_sub39 = load i64, ptr %cli_url_sub, align 8, !dbg !357, !tbaa !6
  store i64 %cli_url_sub39, ptr %cli_url, align 8, !dbg !357, !tbaa !6
    #dbg_declare(ptr %cli_url, !316, !DIExpression(), !358)
  %cli_url40 = load i64, ptr %cli_url, align 8, !dbg !357, !tbaa !6
  %streq41 = call i64 @str_eq(i64 %cli_url40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.139, i32 0, i32 1) to i64)), !dbg !357
  %cond42 = trunc i64 %streq41 to i1, !dbg !357
  br i1 %cond42, label %then43, label %else44, !dbg !357

then:                                             ; preds = %while.body
  store i64 1, ptr %fetch, align 8, !dbg !359, !tbaa !6
  %i7 = load i64, ptr %i, align 8, !dbg !360, !tbaa !6
  %add = add i64 %i7, 1, !dbg !360
  store i64 %add, ptr %i, align 8, !dbg !360, !tbaa !6
  br label %merge, !dbg !360

else:                                             ; preds = %while.body
  %streq8 = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.134, i32 0, i32 1) to i64)), !dbg !360
  %cond9 = trunc i64 %streq8 to i1, !dbg !360
  br i1 %cond9, label %then10, label %else11, !dbg !360

merge:                                            ; preds = %merge12, %then
  %ifval38 = phi i64 [ %add, %then ], [ %ifval37, %merge12 ], !dbg !361
  br label %while.cond, !dbg !361

then10:                                           ; preds = %else
  %i13 = load i64, ptr %i, align 8, !dbg !360, !tbaa !6
  %add14 = add i64 %i13, 1, !dbg !360
  %ge = icmp sge i64 %add14, %call, !dbg !360
  %ge.i64 = zext i1 %ge to i64, !dbg !360
  %cond15 = trunc i64 %ge.i64 to i1, !dbg !360
  br i1 %cond15, label %then16, label %else17, !dbg !360

else11:                                           ; preds = %else
  %streq27 = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.136, i32 0, i32 1) to i64)), !dbg !362
  %or.l = trunc i64 %streq27 to i1, !dbg !362
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !362

merge12:                                          ; preds = %merge32, %merge18
  %ifval37 = phi i64 [ %add26, %merge18 ], [ %call36, %merge32 ], !dbg !361
  br label %merge, !dbg !361

then16:                                           ; preds = %then10
  %call19 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.135, i32 0, i32 1) to i64)), !dbg !360
  %call20 = call i64 @__libc_exit(i64 1), !dbg !360
  br label %merge18, !dbg !360

else17:                                           ; preds = %then10
  br label %merge18, !dbg !360

merge18:                                          ; preds = %else17, %then16
  %ifval = phi i64 [ %call20, %then16 ], [ 0, %else17 ], !dbg !360
  %parsed21 = load i64, ptr %parsed, align 8, !dbg !363, !tbaa !6
  %i22 = load i64, ptr %i, align 8, !dbg !363, !tbaa !6
  %add23 = add i64 %i22, 1, !dbg !363
  %call24 = call i64 @mod_global_args_filtered_at(i64 %parsed21, i64 %add23), !dbg !363
  store i64 %call24, ptr %cli_url_sub, align 8, !dbg !363, !tbaa !6
  %i25 = load i64, ptr %i, align 8, !dbg !362, !tbaa !6
  %add26 = add i64 %i25, 2, !dbg !362
  store i64 %add26, ptr %i, align 8, !dbg !362, !tbaa !6
  br label %merge12, !dbg !362

or.rhs:                                           ; preds = %else11
  %streq28 = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.137, i32 0, i32 1) to i64)), !dbg !362
  br label %or.merge, !dbg !362

or.merge:                                         ; preds = %or.rhs, %else11
  %or = phi i64 [ 1, %else11 ], [ %streq28, %or.rhs ], !dbg !362
  %cond29 = trunc i64 %or to i1, !dbg !362
  br i1 %cond29, label %then30, label %else31, !dbg !362

then30:                                           ; preds = %or.merge
  %call33 = call i64 @print_mod_help(), !dbg !362
  ret i64 0, !dbg !361

else31:                                           ; preds = %or.merge
  br label %merge32, !dbg !361

merge32:                                          ; preds = %else31
  %call34 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.138, i32 0, i32 1) to i64)), !dbg !361
  %call35 = call i64 @eprintln(i64 %call5), !dbg !361
  %call36 = call i64 @__libc_exit(i64 1), !dbg !361
  br label %merge12, !dbg !361

then43:                                           ; preds = %while.end
  %cli_url_global46 = load i64, ptr %cli_url_global, align 8, !dbg !364, !tbaa !6
  store i64 %cli_url_global46, ptr %cli_url, align 8, !dbg !364, !tbaa !6
  br label %merge45, !dbg !364

else44:                                           ; preds = %while.end
  br label %merge45, !dbg !364

merge45:                                          ; preds = %else44, %then43
  %ifval47 = phi i64 [ %cli_url_global46, %then43 ], [ 0, %else44 ], !dbg !364
  %call48 = call i64 @mod_cli_cwd(), !dbg !365
  %cwd = alloca i64, align 8, !dbg !365
  store i64 %call48, ptr %cwd, align 8, !dbg !365
    #dbg_declare(ptr %cwd, !317, !DIExpression(), !366)
  %call49 = call i64 @mod_cli_getenv_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.140, i32 0, i32 1) to i64)), !dbg !367
  %env_url = alloca i64, align 8, !dbg !367
  store i64 %call49, ptr %env_url, align 8, !dbg !367
    #dbg_declare(ptr %env_url, !318, !DIExpression(), !368)
  %call50 = call i64 @mod_cli_manifest_registry_url(i64 %call48), !dbg !369
  %manifest_url = alloca i64, align 8, !dbg !369
  store i64 %call50, ptr %manifest_url, align 8, !dbg !369
    #dbg_declare(ptr %manifest_url, !319, !DIExpression(), !370)
  %cli_url51 = load i64, ptr %cli_url, align 8, !dbg !371, !tbaa !6
  %call52 = call i64 @resolve_registry_url(i64 %cli_url51, i64 %call49, i64 %call50), !dbg !371
  %url = alloca i64, align 8, !dbg !371
  store i64 %call52, ptr %url, align 8, !dbg !371
    #dbg_declare(ptr %url, !320, !DIExpression(), !372)
  %fetch53 = load i64, ptr %fetch, align 8, !dbg !373, !tbaa !6
  %call54 = call i64 @make_registry_fetch_opts(i64 %fetch53, i64 %call52), !dbg !373
  %opts = alloca i64, align 8, !dbg !373
  store i64 %call54, ptr %opts, align 8, !dbg !373
    #dbg_declare(ptr %opts, !321, !DIExpression(), !374)
  %call55 = call i64 @run_mod_vendor_with_opts(i64 %call48, i64 %call54), !dbg !375
  %result = alloca i64, align 8, !dbg !375
  store i64 %call55, ptr %result, align 8, !dbg !375
    #dbg_declare(ptr %result, !322, !DIExpression(), !376)
  %call56 = call i64 @mod_vendor_not_supported_count(i64 %call55), !dbg !375
  %gt = icmp sgt i64 %call56, 0, !dbg !375
  %gt.i64 = zext i1 %gt to i64, !dbg !375
  %cond57 = trunc i64 %gt.i64 to i1, !dbg !375
  br i1 %cond57, label %then58, label %else59, !dbg !375

then58:                                           ; preds = %merge45
  %call61 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [69 x i8] }>, ptr @.vstr.141, i32 0, i32 1) to i64)), !dbg !375
  %call62 = call i64 @mod_join_not_supported(i64 %call55), !dbg !375
  %call63 = call i64 @eprintln(i64 %call62), !dbg !375
  br label %merge60, !dbg !375

else59:                                           ; preds = %merge45
  br label %merge60, !dbg !375

merge60:                                          ; preds = %else59, %then58
  %ifval64 = phi i64 [ %call63, %then58 ], [ 0, %else59 ], !dbg !375
  %call65 = call i64 @mod_vendor_result_error_msg(i64 %call55), !dbg !377
  %err = alloca i64, align 8, !dbg !377
  store i64 %call65, ptr %err, align 8, !dbg !377
    #dbg_declare(ptr %err, !323, !DIExpression(), !378)
  %streq66 = call i64 @str_eq(i64 %call65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.142, i32 0, i32 1) to i64)), !dbg !377
  %strne.cmp = icmp eq i64 %streq66, 0, !dbg !377
  %strne = zext i1 %strne.cmp to i64, !dbg !377
  %cond67 = trunc i64 %strne to i1, !dbg !377
  br i1 %cond67, label %then68, label %else69, !dbg !377

then68:                                           ; preds = %merge60
  %call71 = call i64 @eprintln(i64 %call65), !dbg !377
  br label %merge70, !dbg !377

else69:                                           ; preds = %merge60
  br label %merge70, !dbg !377

merge70:                                          ; preds = %else69, %then68
  %ifval72 = phi i64 [ %call71, %then68 ], [ 0, %else69 ], !dbg !377
  %call73 = call i64 @mod_vendor_result_ok(i64 %call55), !dbg !377
  %not.cmp = icmp eq i64 %call73, 0, !dbg !377
  %not = zext i1 %not.cmp to i64, !dbg !377
  %cond74 = trunc i64 %not to i1, !dbg !377
  br i1 %cond74, label %then75, label %else76, !dbg !377

then75:                                           ; preds = %merge70
  %call78 = call i64 @__libc_exit(i64 1), !dbg !377
  br label %merge77, !dbg !377

else76:                                           ; preds = %merge70
  br label %merge77, !dbg !377

merge77:                                          ; preds = %else76, %then75
  %ifval79 = phi i64 [ %call78, %then75 ], [ 0, %else76 ], !dbg !377
  %call80 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.143, i32 0, i32 1) to i64)), !dbg !377
  %call81 = call i64 @mod_vendor_result_copied_count(i64 %call55), !dbg !377
  %call82 = call i64 @__vela_i64_to_string(i64 %call81), !dbg !377
  %call83 = call i64 @eprint(i64 %call82), !dbg !377
  %call84 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.144, i32 0, i32 1) to i64)), !dbg !377
  %call85 = call i64 @mod_vendor_result_files_copied(i64 %call55), !dbg !377
  %call86 = call i64 @__vela_i64_to_string(i64 %call85), !dbg !377
  %call87 = call i64 @eprint(i64 %call86), !dbg !377
  %call88 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.145, i32 0, i32 1) to i64)), !dbg !377
  ret i64 %call88, !dbg !377
}

define internal i64 @run_mod_resolve_cmd(i64 %0, i64 %1) !dbg !325 {
entry:
  %parsed = alloca i64, align 8, !dbg !379
  store i64 %0, ptr %parsed, align 8, !dbg !379
  %cli_url_global = alloca i64, align 8, !dbg !379
  store i64 %1, ptr %cli_url_global, align 8, !dbg !379
  %cli_url_sub = alloca i64, align 8, !dbg !396
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.114, i32 0, i32 1) to i64), ptr %cli_url_sub, align 8, !dbg !396, !tbaa !6
    #dbg_declare(ptr %cli_url_sub, !327, !DIExpression(), !397)
  %parsed1 = load i64, ptr %parsed, align 8, !dbg !398, !tbaa !6
  %call = call i64 @mod_global_args_filtered_len(i64 %parsed1), !dbg !398
  %n = alloca i64, align 8, !dbg !398
  store i64 %call, ptr %n, align 8, !dbg !398
    #dbg_declare(ptr %n, !328, !DIExpression(), !399)
  %i = alloca i64, align 8, !dbg !400
  store i64 3, ptr %i, align 8, !dbg !400, !tbaa !6
    #dbg_declare(ptr %i, !329, !DIExpression(), !401)
  br label %while.cond, !dbg !402

while.cond:                                       ; preds = %merge, %entry
  %i2 = load i64, ptr %i, align 8, !dbg !402, !tbaa !6
  %lt = icmp slt i64 %i2, %call, !dbg !402
  %lt.i64 = zext i1 %lt to i64, !dbg !402
  %cond = trunc i64 %lt.i64 to i1, !dbg !402
  br i1 %cond, label %while.body, label %while.end, !dbg !402

while.body:                                       ; preds = %while.cond
  %parsed3 = load i64, ptr %parsed, align 8, !dbg !403, !tbaa !6
  %i4 = load i64, ptr %i, align 8, !dbg !403, !tbaa !6
  %call5 = call i64 @mod_global_args_filtered_at(i64 %parsed3, i64 %i4), !dbg !403
  %a = alloca i64, align 8, !dbg !403
  store i64 %call5, ptr %a, align 8, !dbg !403
    #dbg_declare(ptr %a, !330, !DIExpression(), !404)
  %streq = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.115, i32 0, i32 1) to i64)), !dbg !403
  %cond6 = trunc i64 %streq to i1, !dbg !403
  br i1 %cond6, label %then, label %else, !dbg !403

while.end:                                        ; preds = %while.cond
  %cli_url = alloca i64, align 8, !dbg !405
  %cli_url_sub31 = load i64, ptr %cli_url_sub, align 8, !dbg !405, !tbaa !6
  store i64 %cli_url_sub31, ptr %cli_url, align 8, !dbg !405, !tbaa !6
    #dbg_declare(ptr %cli_url, !331, !DIExpression(), !406)
  %cli_url32 = load i64, ptr %cli_url, align 8, !dbg !405, !tbaa !6
  %streq33 = call i64 @str_eq(i64 %cli_url32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.120, i32 0, i32 1) to i64)), !dbg !405
  %cond34 = trunc i64 %streq33 to i1, !dbg !405
  br i1 %cond34, label %then35, label %else36, !dbg !405

then:                                             ; preds = %while.body
  %i7 = load i64, ptr %i, align 8, !dbg !403, !tbaa !6
  %add = add i64 %i7, 1, !dbg !403
  %ge = icmp sge i64 %add, %call, !dbg !403
  %ge.i64 = zext i1 %ge to i64, !dbg !403
  %cond8 = trunc i64 %ge.i64 to i1, !dbg !403
  br i1 %cond8, label %then9, label %else10, !dbg !403

else:                                             ; preds = %while.body
  %streq20 = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.117, i32 0, i32 1) to i64)), !dbg !407
  %or.l = trunc i64 %streq20 to i1, !dbg !407
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !407

merge:                                            ; preds = %merge25, %merge11
  %ifval30 = phi i64 [ %add19, %merge11 ], [ %call29, %merge25 ], !dbg !408
  br label %while.cond, !dbg !408

then9:                                            ; preds = %then
  %call12 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.116, i32 0, i32 1) to i64)), !dbg !403
  %call13 = call i64 @__libc_exit(i64 1), !dbg !403
  br label %merge11, !dbg !403

else10:                                           ; preds = %then
  br label %merge11, !dbg !403

merge11:                                          ; preds = %else10, %then9
  %ifval = phi i64 [ %call13, %then9 ], [ 0, %else10 ], !dbg !403
  %parsed14 = load i64, ptr %parsed, align 8, !dbg !409, !tbaa !6
  %i15 = load i64, ptr %i, align 8, !dbg !409, !tbaa !6
  %add16 = add i64 %i15, 1, !dbg !409
  %call17 = call i64 @mod_global_args_filtered_at(i64 %parsed14, i64 %add16), !dbg !409
  store i64 %call17, ptr %cli_url_sub, align 8, !dbg !409, !tbaa !6
  %i18 = load i64, ptr %i, align 8, !dbg !407, !tbaa !6
  %add19 = add i64 %i18, 2, !dbg !407
  store i64 %add19, ptr %i, align 8, !dbg !407, !tbaa !6
  br label %merge, !dbg !407

or.rhs:                                           ; preds = %else
  %streq21 = call i64 @str_eq(i64 %call5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.118, i32 0, i32 1) to i64)), !dbg !407
  br label %or.merge, !dbg !407

or.merge:                                         ; preds = %or.rhs, %else
  %or = phi i64 [ 1, %else ], [ %streq21, %or.rhs ], !dbg !407
  %cond22 = trunc i64 %or to i1, !dbg !407
  br i1 %cond22, label %then23, label %else24, !dbg !407

then23:                                           ; preds = %or.merge
  %call26 = call i64 @print_mod_help(), !dbg !407
  ret i64 0, !dbg !408

else24:                                           ; preds = %or.merge
  br label %merge25, !dbg !408

merge25:                                          ; preds = %else24
  %call27 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [33 x i8] }>, ptr @.vstr.119, i32 0, i32 1) to i64)), !dbg !408
  %call28 = call i64 @eprintln(i64 %call5), !dbg !408
  %call29 = call i64 @__libc_exit(i64 1), !dbg !408
  br label %merge, !dbg !408

then35:                                           ; preds = %while.end
  %cli_url_global38 = load i64, ptr %cli_url_global, align 8, !dbg !410, !tbaa !6
  store i64 %cli_url_global38, ptr %cli_url, align 8, !dbg !410, !tbaa !6
  br label %merge37, !dbg !410

else36:                                           ; preds = %while.end
  br label %merge37, !dbg !410

merge37:                                          ; preds = %else36, %then35
  %ifval39 = phi i64 [ %cli_url_global38, %then35 ], [ 0, %else36 ], !dbg !410
  %call40 = call i64 @mod_cli_cwd(), !dbg !411
  %cwd = alloca i64, align 8, !dbg !411
  store i64 %call40, ptr %cwd, align 8, !dbg !411
    #dbg_declare(ptr %cwd, !332, !DIExpression(), !412)
  %call41 = call i64 @mod_cli_getenv_str(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.121, i32 0, i32 1) to i64)), !dbg !413
  %env_url = alloca i64, align 8, !dbg !413
  store i64 %call41, ptr %env_url, align 8, !dbg !413
    #dbg_declare(ptr %env_url, !333, !DIExpression(), !414)
  %call42 = call i64 @mod_cli_manifest_registry_url(i64 %call40), !dbg !415
  %manifest_url = alloca i64, align 8, !dbg !415
  store i64 %call42, ptr %manifest_url, align 8, !dbg !415
    #dbg_declare(ptr %manifest_url, !334, !DIExpression(), !416)
  %cli_url43 = load i64, ptr %cli_url, align 8, !dbg !417, !tbaa !6
  %call44 = call i64 @resolve_registry_url(i64 %cli_url43, i64 %call41, i64 %call42), !dbg !417
  %url = alloca i64, align 8, !dbg !417
  store i64 %call44, ptr %url, align 8, !dbg !417
    #dbg_declare(ptr %url, !335, !DIExpression(), !418)
  %call45 = call i64 @scat(i64 %call40, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.122, i32 0, i32 1) to i64)), !dbg !419
  %manifest_path = alloca i64, align 8, !dbg !419
  store i64 %call45, ptr %manifest_path, align 8, !dbg !419
    #dbg_declare(ptr %manifest_path, !336, !DIExpression(), !420)
  %call46 = call i64 @mod_cstr_path(i64 %call45), !dbg !421
  %manifest_cstr = alloca i64, align 8, !dbg !421
  store i64 %call46, ptr %manifest_cstr, align 8, !dbg !421
    #dbg_declare(ptr %manifest_cstr, !337, !DIExpression(), !422)
  %call47 = call i64 @mod_read_file(i64 %call46), !dbg !423
  %manifest_text = alloca i64, align 8, !dbg !423
  store i64 %call47, ptr %manifest_text, align 8, !dbg !423
    #dbg_declare(ptr %manifest_text, !338, !DIExpression(), !424)
  %streq48 = call i64 @str_eq(i64 %call47, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.123, i32 0, i32 1) to i64)), !dbg !423
  %cond49 = trunc i64 %streq48 to i1, !dbg !423
  br i1 %cond49, label %then50, label %else51, !dbg !423

then50:                                           ; preds = %merge37
  %call53 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [64 x i8] }>, ptr @.vstr.124, i32 0, i32 1) to i64)), !dbg !423
  %call54 = call i64 @__libc_exit(i64 1), !dbg !423
  br label %merge52, !dbg !423

else51:                                           ; preds = %merge37
  br label %merge52, !dbg !423

merge52:                                          ; preds = %else51, %then50
  %ifval55 = phi i64 [ %call54, %then50 ], [ 0, %else51 ], !dbg !423
  %call56 = call i64 @mod_resolve_from_manifest(i64 %call47, i64 %call44), !dbg !425
  %result = alloca i64, align 8, !dbg !425
  store i64 %call56, ptr %result, align 8, !dbg !425
    #dbg_declare(ptr %result, !339, !DIExpression(), !426)
  %call57 = call i64 @mod_resolve_warning_count(i64 %call56), !dbg !427
  %wc = alloca i64, align 8, !dbg !427
  store i64 %call57, ptr %wc, align 8, !dbg !427
    #dbg_declare(ptr %wc, !340, !DIExpression(), !428)
  %wi = alloca i64, align 8, !dbg !429
  store i64 0, ptr %wi, align 8, !dbg !429, !tbaa !6
    #dbg_declare(ptr %wi, !341, !DIExpression(), !430)
  br label %while.cond58, !dbg !431

while.cond58:                                     ; preds = %while.body59, %merge52
  %wi61 = load i64, ptr %wi, align 8, !dbg !431, !tbaa !6
  %lt62 = icmp slt i64 %wi61, %call57, !dbg !431
  %lt.i6463 = zext i1 %lt62 to i64, !dbg !431
  %cond64 = trunc i64 %lt.i6463 to i1, !dbg !431
  br i1 %cond64, label %while.body59, label %while.end60, !dbg !431

while.body59:                                     ; preds = %while.cond58
  %call65 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.125, i32 0, i32 1) to i64)), !dbg !431
  %wi66 = load i64, ptr %wi, align 8, !dbg !431, !tbaa !6
  %call67 = call i64 @mod_resolve_warning_at(i64 %call56, i64 %wi66), !dbg !431
  %call68 = call i64 @eprintln(i64 %call67), !dbg !431
  %wi69 = load i64, ptr %wi, align 8, !dbg !432, !tbaa !6
  %add70 = add i64 %wi69, 1, !dbg !432
  store i64 %add70, ptr %wi, align 8, !dbg !432, !tbaa !6
  br label %while.cond58, !dbg !432

while.end60:                                      ; preds = %while.cond58
  %call71 = call i64 @mod_resolve_ok(i64 %call56), !dbg !432
  %cond72 = trunc i64 %call71 to i1, !dbg !432
  br i1 %cond72, label %then73, label %else74, !dbg !432

then73:                                           ; preds = %while.end60
  %call76 = call i64 @mod_resolve_count(i64 %call56), !dbg !433
  %rc = alloca i64, align 8, !dbg !433
  store i64 %call76, ptr %rc, align 8, !dbg !433
    #dbg_declare(ptr %rc, !342, !DIExpression(), !434)
  %eq = icmp eq i64 %call76, 0, !dbg !433
  %eq.i64 = zext i1 %eq to i64, !dbg !433
  %cond77 = trunc i64 %eq.i64 to i1, !dbg !433
  br i1 %cond77, label %then78, label %else79, !dbg !433

else74:                                           ; preds = %while.end60
  %call101 = call i64 @mod_resolve_error_count(i64 %call56), !dbg !435
  %ec = alloca i64, align 8, !dbg !435
  store i64 %call101, ptr %ec, align 8, !dbg !435
    #dbg_declare(ptr %ec, !344, !DIExpression(), !436)
  %ei = alloca i64, align 8, !dbg !437
  store i64 0, ptr %ei, align 8, !dbg !437, !tbaa !6
    #dbg_declare(ptr %ei, !345, !DIExpression(), !438)
  br label %while.cond102, !dbg !439

merge75:                                          ; preds = %while.end104, %merge80
  %ifval117 = phi i64 [ %ifval100, %merge80 ], [ %call116, %while.end104 ], !dbg !324
  ret i64 %ifval117, !dbg !324

then78:                                           ; preds = %then73
  %call81 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.126, i32 0, i32 1) to i64)), !dbg !433
  br label %merge80, !dbg !433

else79:                                           ; preds = %then73
  %call82 = call i64 @println(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.127, i32 0, i32 1) to i64)), !dbg !433
  %ri = alloca i64, align 8, !dbg !440
  store i64 0, ptr %ri, align 8, !dbg !440, !tbaa !6
    #dbg_declare(ptr %ri, !343, !DIExpression(), !441)
  br label %while.cond83, !dbg !442

merge80:                                          ; preds = %while.end85, %then78
  %ifval100 = phi i64 [ %call81, %then78 ], [ 0, %while.end85 ], !dbg !443
  br label %merge75, !dbg !443

while.cond83:                                     ; preds = %while.body84, %else79
  %ri86 = load i64, ptr %ri, align 8, !dbg !442, !tbaa !6
  %lt87 = icmp slt i64 %ri86, %call76, !dbg !442
  %lt.i6488 = zext i1 %lt87 to i64, !dbg !442
  %cond89 = trunc i64 %lt.i6488 to i1, !dbg !442
  br i1 %cond89, label %while.body84, label %while.end85, !dbg !442

while.body84:                                     ; preds = %while.cond83
  %call90 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.128, i32 0, i32 1) to i64)), !dbg !442
  %ri91 = load i64, ptr %ri, align 8, !dbg !442, !tbaa !6
  %call92 = call i64 @mod_resolve_name_at(i64 %call56, i64 %ri91), !dbg !442
  %call93 = call i64 @eprint(i64 %call92), !dbg !442
  %call94 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.129, i32 0, i32 1) to i64)), !dbg !442
  %ri95 = load i64, ptr %ri, align 8, !dbg !442, !tbaa !6
  %call96 = call i64 @mod_resolve_version_at(i64 %call56, i64 %ri95), !dbg !442
  %call97 = call i64 @eprintln(i64 %call96), !dbg !442
  %ri98 = load i64, ptr %ri, align 8, !dbg !443, !tbaa !6
  %add99 = add i64 %ri98, 1, !dbg !443
  store i64 %add99, ptr %ri, align 8, !dbg !443, !tbaa !6
  br label %while.cond83, !dbg !443

while.end85:                                      ; preds = %while.cond83
  br label %merge80, !dbg !443

while.cond102:                                    ; preds = %while.body103, %else74
  %ei105 = load i64, ptr %ei, align 8, !dbg !439, !tbaa !6
  %lt106 = icmp slt i64 %ei105, %call101, !dbg !439
  %lt.i64107 = zext i1 %lt106 to i64, !dbg !439
  %cond108 = trunc i64 %lt.i64107 to i1, !dbg !439
  br i1 %cond108, label %while.body103, label %while.end104, !dbg !439

while.body103:                                    ; preds = %while.cond102
  %call109 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.130, i32 0, i32 1) to i64)), !dbg !439
  %ei110 = load i64, ptr %ei, align 8, !dbg !439, !tbaa !6
  %call111 = call i64 @mod_resolve_error_at(i64 %call56, i64 %ei110), !dbg !439
  %call112 = call i64 @eprintln(i64 %call111), !dbg !439
  %ei113 = load i64, ptr %ei, align 8, !dbg !324, !tbaa !6
  %add114 = add i64 %ei113, 1, !dbg !324
  store i64 %add114, ptr %ei, align 8, !dbg !324, !tbaa !6
  br label %while.cond102, !dbg !324

while.end104:                                     ; preds = %while.cond102
  %call115 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.131, i32 0, i32 1) to i64)), !dbg !324
  %call116 = call i64 @__libc_exit(i64 1), !dbg !324
  br label %merge75, !dbg !324
}

define internal i64 @run_mod_build_cmd(i64 %0) !dbg !380 {
entry:
  %argc = alloca i64, align 8, !dbg !444
  store i64 %0, ptr %argc, align 8, !dbg !444
  %dry_run = alloca i64, align 8, !dbg !452
  store i64 0, ptr %dry_run, align 8, !dbg !452, !tbaa !6
    #dbg_declare(ptr %dry_run, !382, !DIExpression(), !453)
  %verbose = alloca i64, align 8, !dbg !454
  store i64 0, ptr %verbose, align 8, !dbg !454, !tbaa !6
    #dbg_declare(ptr %verbose, !383, !DIExpression(), !455)
  %out_dir = alloca i64, align 8, !dbg !456
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64), ptr %out_dir, align 8, !dbg !456, !tbaa !6
    #dbg_declare(ptr %out_dir, !384, !DIExpression(), !457)
  %cache_dir = alloca i64, align 8, !dbg !458
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64), ptr %cache_dir, align 8, !dbg !458, !tbaa !6
    #dbg_declare(ptr %cache_dir, !385, !DIExpression(), !459)
  %velac_path = alloca i64, align 8, !dbg !460
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64), ptr %velac_path, align 8, !dbg !460, !tbaa !6
    #dbg_declare(ptr %velac_path, !386, !DIExpression(), !461)
  %jobs = alloca i64, align 8, !dbg !462
  store i64 1, ptr %jobs, align 8, !dbg !462, !tbaa !6
    #dbg_declare(ptr %jobs, !387, !DIExpression(), !463)
  %rbe_enabled = alloca i64, align 8, !dbg !464
  store i64 0, ptr %rbe_enabled, align 8, !dbg !464, !tbaa !6
    #dbg_declare(ptr %rbe_enabled, !388, !DIExpression(), !465)
  %rbe_config_path = alloca i64, align 8, !dbg !466
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64), ptr %rbe_config_path, align 8, !dbg !466, !tbaa !6
    #dbg_declare(ptr %rbe_config_path, !389, !DIExpression(), !467)
  %rbe_worker_specs = alloca i64, align 8, !dbg !468
  %call = call i64 @List.new(), !dbg !468
  store i64 %call, ptr %rbe_worker_specs, align 8, !dbg !468, !tbaa !6
    #dbg_declare(ptr %rbe_worker_specs, !390, !DIExpression(), !469)
  %i = alloca i64, align 8, !dbg !470
  store i64 3, ptr %i, align 8, !dbg !470, !tbaa !6
    #dbg_declare(ptr %i, !391, !DIExpression(), !471)
  br label %while.cond, !dbg !472

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !472, !tbaa !6
  %argc2 = load i64, ptr %argc, align 8, !dbg !472, !tbaa !6
  %lt = icmp slt i64 %i1, %argc2, !dbg !472
  %lt.i64 = zext i1 %lt to i64, !dbg !472
  %cond = trunc i64 %lt.i64 to i1, !dbg !472
  br i1 %cond, label %while.body, label %while.end, !dbg !472

while.body:                                       ; preds = %while.cond
  %i3 = load i64, ptr %i, align 8, !dbg !473, !tbaa !6
  %call4 = call i64 @mod_make_arg(i64 %i3), !dbg !473
  %a = alloca i64, align 8, !dbg !473
  store i64 %call4, ptr %a, align 8, !dbg !473
    #dbg_declare(ptr %a, !392, !DIExpression(), !474)
  %streq = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !473
  %cond5 = trunc i64 %streq to i1, !dbg !473
  br i1 %cond5, label %then, label %else, !dbg !473

while.end:                                        ; preds = %while.cond
  %velac_path198 = load i64, ptr %velac_path, align 8, !dbg !475, !tbaa !6
  %streq199 = call i64 @str_eq(i64 %velac_path198, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.106, i32 0, i32 1) to i64)), !dbg !475
  %cond200 = trunc i64 %streq199 to i1, !dbg !475
  br i1 %cond200, label %then201, label %else202, !dbg !475

then:                                             ; preds = %while.body
  store i64 1, ptr %dry_run, align 8, !dbg !476, !tbaa !6
  %i6 = load i64, ptr %i, align 8, !dbg !477, !tbaa !6
  %add = add i64 %i6, 1, !dbg !477
  store i64 %add, ptr %i, align 8, !dbg !477, !tbaa !6
  br label %merge, !dbg !477

else:                                             ; preds = %while.body
  %streq7 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !477
  %cond8 = trunc i64 %streq7 to i1, !dbg !477
  br i1 %cond8, label %then9, label %else10, !dbg !477

merge:                                            ; preds = %merge11, %then
  %ifval197 = phi i64 [ %add, %then ], [ %ifval196, %merge11 ], !dbg !475
  br label %while.cond, !dbg !475

then9:                                            ; preds = %else
  store i64 1, ptr %rbe_enabled, align 8, !dbg !478, !tbaa !6
  %i12 = load i64, ptr %i, align 8, !dbg !479, !tbaa !6
  %add13 = add i64 %i12, 1, !dbg !479
  store i64 %add13, ptr %i, align 8, !dbg !479, !tbaa !6
  br label %merge11, !dbg !479

else10:                                           ; preds = %else
  %streq14 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !479
  %cond15 = trunc i64 %streq14 to i1, !dbg !479
  br i1 %cond15, label %then16, label %else17, !dbg !479

merge11:                                          ; preds = %merge18, %then9
  %ifval196 = phi i64 [ %add13, %then9 ], [ %ifval195, %merge18 ], !dbg !475
  br label %merge, !dbg !475

then16:                                           ; preds = %else10
  %i19 = load i64, ptr %i, align 8, !dbg !479, !tbaa !6
  %add20 = add i64 %i19, 1, !dbg !479
  %argc21 = load i64, ptr %argc, align 8, !dbg !479, !tbaa !6
  %ge = icmp sge i64 %add20, %argc21, !dbg !479
  %ge.i64 = zext i1 %ge to i64, !dbg !479
  %cond22 = trunc i64 %ge.i64 to i1, !dbg !479
  br i1 %cond22, label %then23, label %else24, !dbg !479

else17:                                           ; preds = %else10
  %streq33 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !480
  %cond34 = trunc i64 %streq33 to i1, !dbg !480
  br i1 %cond34, label %then35, label %else36, !dbg !480

merge18:                                          ; preds = %merge37, %merge25
  %ifval195 = phi i64 [ %add32, %merge25 ], [ %ifval194, %merge37 ], !dbg !475
  br label %merge11, !dbg !475

then23:                                           ; preds = %then16
  %call26 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [46 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !479
  %call27 = call i64 @__libc_exit(i64 1), !dbg !479
  br label %merge25, !dbg !479

else24:                                           ; preds = %then16
  br label %merge25, !dbg !479

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %call27, %then23 ], [ 0, %else24 ], !dbg !479
  %i28 = load i64, ptr %i, align 8, !dbg !481, !tbaa !6
  %add29 = add i64 %i28, 1, !dbg !481
  %call30 = call i64 @mod_make_arg(i64 %add29), !dbg !481
  store i64 %call30, ptr %rbe_config_path, align 8, !dbg !481, !tbaa !6
  store i64 1, ptr %rbe_enabled, align 8, !dbg !482, !tbaa !6
  %i31 = load i64, ptr %i, align 8, !dbg !480, !tbaa !6
  %add32 = add i64 %i31, 2, !dbg !480
  store i64 %add32, ptr %i, align 8, !dbg !480, !tbaa !6
  br label %merge18, !dbg !480

then35:                                           ; preds = %else17
  %i38 = load i64, ptr %i, align 8, !dbg !480, !tbaa !6
  %add39 = add i64 %i38, 1, !dbg !480
  %argc40 = load i64, ptr %argc, align 8, !dbg !480, !tbaa !6
  %ge41 = icmp sge i64 %add39, %argc40, !dbg !480
  %ge.i6442 = zext i1 %ge41 to i64, !dbg !480
  %cond43 = trunc i64 %ge.i6442 to i1, !dbg !480
  br i1 %cond43, label %then44, label %else45, !dbg !480

else36:                                           ; preds = %else17
  %streq57 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !483
  %or.l = trunc i64 %streq57 to i1, !dbg !483
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !483

merge37:                                          ; preds = %merge62, %merge46
  %ifval194 = phi i64 [ %add56, %merge46 ], [ %ifval193, %merge62 ], !dbg !475
  br label %merge18, !dbg !475

then44:                                           ; preds = %then35
  %call47 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [50 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !480
  %call48 = call i64 @__libc_exit(i64 1), !dbg !480
  br label %merge46, !dbg !480

else45:                                           ; preds = %then35
  br label %merge46, !dbg !480

merge46:                                          ; preds = %else45, %then44
  %ifval49 = phi i64 [ %call48, %then44 ], [ 0, %else45 ], !dbg !480
  %rbe_worker_specs50 = load i64, ptr %rbe_worker_specs, align 8, !dbg !480, !tbaa !6
  %i51 = load i64, ptr %i, align 8, !dbg !480, !tbaa !6
  %add52 = add i64 %i51, 1, !dbg !480
  %call53 = call i64 @mod_make_arg(i64 %add52), !dbg !480
  %call54 = call i64 @List.push(i64 %rbe_worker_specs50, i64 %call53), !dbg !480
  store i64 1, ptr %rbe_enabled, align 8, !dbg !484, !tbaa !6
  %i55 = load i64, ptr %i, align 8, !dbg !483, !tbaa !6
  %add56 = add i64 %i55, 2, !dbg !483
  store i64 %add56, ptr %i, align 8, !dbg !483, !tbaa !6
  br label %merge37, !dbg !483

or.rhs:                                           ; preds = %else36
  %streq58 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !483
  br label %or.merge, !dbg !483

or.merge:                                         ; preds = %or.rhs, %else36
  %or = phi i64 [ 1, %else36 ], [ %streq58, %or.rhs ], !dbg !483
  %cond59 = trunc i64 %or to i1, !dbg !483
  br i1 %cond59, label %then60, label %else61, !dbg !483

then60:                                           ; preds = %or.merge
  store i64 1, ptr %verbose, align 8, !dbg !485, !tbaa !6
  %i63 = load i64, ptr %i, align 8, !dbg !486, !tbaa !6
  %add64 = add i64 %i63, 1, !dbg !486
  store i64 %add64, ptr %i, align 8, !dbg !486, !tbaa !6
  br label %merge62, !dbg !486

else61:                                           ; preds = %or.merge
  %streq65 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !486
  %or.l66 = trunc i64 %streq65 to i1, !dbg !486
  br i1 %or.l66, label %or.merge68, label %or.rhs67, !dbg !486

merge62:                                          ; preds = %merge74, %then60
  %ifval193 = phi i64 [ %add64, %then60 ], [ %ifval192, %merge74 ], !dbg !475
  br label %merge37, !dbg !475

or.rhs67:                                         ; preds = %else61
  %streq69 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !486
  br label %or.merge68, !dbg !486

or.merge68:                                       ; preds = %or.rhs67, %else61
  %or70 = phi i64 [ 1, %else61 ], [ %streq69, %or.rhs67 ], !dbg !486
  %cond71 = trunc i64 %or70 to i1, !dbg !486
  br i1 %cond71, label %then72, label %else73, !dbg !486

then72:                                           ; preds = %or.merge68
  %i75 = load i64, ptr %i, align 8, !dbg !486, !tbaa !6
  %add76 = add i64 %i75, 1, !dbg !486
  %argc77 = load i64, ptr %argc, align 8, !dbg !486, !tbaa !6
  %ge78 = icmp sge i64 %add76, %argc77, !dbg !486
  %ge.i6479 = zext i1 %ge78 to i64, !dbg !486
  %cond80 = trunc i64 %ge.i6479 to i1, !dbg !486
  br i1 %cond80, label %then81, label %else82, !dbg !486

else73:                                           ; preds = %or.merge68
  %streq92 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64)), !dbg !487
  %or.l93 = trunc i64 %streq92 to i1, !dbg !487
  br i1 %or.l93, label %or.merge95, label %or.rhs94, !dbg !487

merge74:                                          ; preds = %merge101, %merge83
  %ifval192 = phi i64 [ %add91, %merge83 ], [ %ifval191, %merge101 ], !dbg !475
  br label %merge62, !dbg !475

then81:                                           ; preds = %then72
  %call84 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [43 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !486
  %call85 = call i64 @__libc_exit(i64 1), !dbg !486
  br label %merge83, !dbg !486

else82:                                           ; preds = %then72
  br label %merge83, !dbg !486

merge83:                                          ; preds = %else82, %then81
  %ifval86 = phi i64 [ %call85, %then81 ], [ 0, %else82 ], !dbg !486
  %i87 = load i64, ptr %i, align 8, !dbg !488, !tbaa !6
  %add88 = add i64 %i87, 1, !dbg !488
  %call89 = call i64 @mod_make_arg(i64 %add88), !dbg !488
  store i64 %call89, ptr %out_dir, align 8, !dbg !488, !tbaa !6
  %i90 = load i64, ptr %i, align 8, !dbg !487, !tbaa !6
  %add91 = add i64 %i90, 2, !dbg !487
  store i64 %add91, ptr %i, align 8, !dbg !487, !tbaa !6
  br label %merge74, !dbg !487

or.rhs94:                                         ; preds = %else73
  %streq96 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64)), !dbg !487
  br label %or.merge95, !dbg !487

or.merge95:                                       ; preds = %or.rhs94, %else73
  %or97 = phi i64 [ 1, %else73 ], [ %streq96, %or.rhs94 ], !dbg !487
  %cond98 = trunc i64 %or97 to i1, !dbg !487
  br i1 %cond98, label %then99, label %else100, !dbg !487

then99:                                           ; preds = %or.merge95
  %i102 = load i64, ptr %i, align 8, !dbg !487, !tbaa !6
  %add103 = add i64 %i102, 1, !dbg !487
  %argc104 = load i64, ptr %argc, align 8, !dbg !487, !tbaa !6
  %ge105 = icmp sge i64 %add103, %argc104, !dbg !487
  %ge.i64106 = zext i1 %ge105 to i64, !dbg !487
  %cond107 = trunc i64 %ge.i64106 to i1, !dbg !487
  br i1 %cond107, label %then108, label %else109, !dbg !487

else100:                                          ; preds = %or.merge95
  %streq119 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.98, i32 0, i32 1) to i64)), !dbg !489
  %cond120 = trunc i64 %streq119 to i1, !dbg !489
  br i1 %cond120, label %then121, label %else122, !dbg !489

merge101:                                         ; preds = %merge123, %merge110
  %ifval191 = phi i64 [ %add118, %merge110 ], [ %ifval190, %merge123 ], !dbg !475
  br label %merge74, !dbg !475

then108:                                          ; preds = %then99
  %call111 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [45 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64)), !dbg !487
  %call112 = call i64 @__libc_exit(i64 1), !dbg !487
  br label %merge110, !dbg !487

else109:                                          ; preds = %then99
  br label %merge110, !dbg !487

merge110:                                         ; preds = %else109, %then108
  %ifval113 = phi i64 [ %call112, %then108 ], [ 0, %else109 ], !dbg !487
  %i114 = load i64, ptr %i, align 8, !dbg !490, !tbaa !6
  %add115 = add i64 %i114, 1, !dbg !490
  %call116 = call i64 @mod_make_arg(i64 %add115), !dbg !490
  store i64 %call116, ptr %cache_dir, align 8, !dbg !490, !tbaa !6
  %i117 = load i64, ptr %i, align 8, !dbg !489, !tbaa !6
  %add118 = add i64 %i117, 2, !dbg !489
  store i64 %add118, ptr %i, align 8, !dbg !489, !tbaa !6
  br label %merge101, !dbg !489

then121:                                          ; preds = %else100
  %i124 = load i64, ptr %i, align 8, !dbg !489, !tbaa !6
  %add125 = add i64 %i124, 1, !dbg !489
  %argc126 = load i64, ptr %argc, align 8, !dbg !489, !tbaa !6
  %ge127 = icmp sge i64 %add125, %argc126, !dbg !489
  %ge.i64128 = zext i1 %ge127 to i64, !dbg !489
  %cond129 = trunc i64 %ge.i64128 to i1, !dbg !489
  br i1 %cond129, label %then130, label %else131, !dbg !489

else122:                                          ; preds = %else100
  %streq141 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.100, i32 0, i32 1) to i64)), !dbg !491
  %or.l142 = trunc i64 %streq141 to i1, !dbg !491
  br i1 %or.l142, label %or.merge144, label %or.rhs143, !dbg !491

merge123:                                         ; preds = %merge150, %merge132
  %ifval190 = phi i64 [ %add140, %merge132 ], [ %ifval189, %merge150 ], !dbg !475
  br label %merge101, !dbg !475

then130:                                          ; preds = %then121
  %call133 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.99, i32 0, i32 1) to i64)), !dbg !489
  %call134 = call i64 @__libc_exit(i64 1), !dbg !489
  br label %merge132, !dbg !489

else131:                                          ; preds = %then121
  br label %merge132, !dbg !489

merge132:                                         ; preds = %else131, %then130
  %ifval135 = phi i64 [ %call134, %then130 ], [ 0, %else131 ], !dbg !489
  %i136 = load i64, ptr %i, align 8, !dbg !492, !tbaa !6
  %add137 = add i64 %i136, 1, !dbg !492
  %call138 = call i64 @mod_make_arg(i64 %add137), !dbg !492
  store i64 %call138, ptr %velac_path, align 8, !dbg !492, !tbaa !6
  %i139 = load i64, ptr %i, align 8, !dbg !491, !tbaa !6
  %add140 = add i64 %i139, 2, !dbg !491
  store i64 %add140, ptr %i, align 8, !dbg !491, !tbaa !6
  br label %merge123, !dbg !491

or.rhs143:                                        ; preds = %else122
  %streq145 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.101, i32 0, i32 1) to i64)), !dbg !491
  br label %or.merge144, !dbg !491

or.merge144:                                      ; preds = %or.rhs143, %else122
  %or146 = phi i64 [ 1, %else122 ], [ %streq145, %or.rhs143 ], !dbg !491
  %cond147 = trunc i64 %or146 to i1, !dbg !491
  br i1 %cond147, label %then148, label %else149, !dbg !491

then148:                                          ; preds = %or.merge144
  %i151 = load i64, ptr %i, align 8, !dbg !491, !tbaa !6
  %add152 = add i64 %i151, 1, !dbg !491
  %argc153 = load i64, ptr %argc, align 8, !dbg !491, !tbaa !6
  %ge154 = icmp sge i64 %add152, %argc153, !dbg !491
  %ge.i64155 = zext i1 %ge154 to i64, !dbg !491
  %cond156 = trunc i64 %ge.i64155 to i1, !dbg !491
  br i1 %cond156, label %then157, label %else158, !dbg !491

else149:                                          ; preds = %or.merge144
  %streq175 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.103, i32 0, i32 1) to i64)), !dbg !493
  %or.l176 = trunc i64 %streq175 to i1, !dbg !493
  br i1 %or.l176, label %or.merge178, label %or.rhs177, !dbg !493

merge150:                                         ; preds = %merge184, %merge171
  %ifval189 = phi i64 [ %add174, %merge171 ], [ %call188, %merge184 ], !dbg !475
  br label %merge123, !dbg !475

then157:                                          ; preds = %then148
  %call160 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [40 x i8] }>, ptr @.vstr.102, i32 0, i32 1) to i64)), !dbg !491
  %call161 = call i64 @__libc_exit(i64 1), !dbg !491
  br label %merge159, !dbg !491

else158:                                          ; preds = %then148
  br label %merge159, !dbg !491

merge159:                                         ; preds = %else158, %then157
  %ifval162 = phi i64 [ %call161, %then157 ], [ 0, %else158 ], !dbg !491
  %i163 = load i64, ptr %i, align 8, !dbg !494, !tbaa !6
  %add164 = add i64 %i163, 1, !dbg !494
  %call165 = call i64 @mod_make_arg(i64 %add164), !dbg !494
  %call166 = call i64 @mb_parse_jobs(i64 %call165), !dbg !494
  store i64 %call166, ptr %jobs, align 8, !dbg !494, !tbaa !6
  %jobs167 = load i64, ptr %jobs, align 8, !dbg !494, !tbaa !6
  %gt = icmp sgt i64 %jobs167, 256, !dbg !494
  %gt.i64 = zext i1 %gt to i64, !dbg !494
  %cond168 = trunc i64 %gt.i64 to i1, !dbg !494
  br i1 %cond168, label %then169, label %else170, !dbg !494

then169:                                          ; preds = %merge159
  store i64 256, ptr %jobs, align 8, !dbg !495, !tbaa !6
  br label %merge171, !dbg !495

else170:                                          ; preds = %merge159
  br label %merge171, !dbg !495

merge171:                                         ; preds = %else170, %then169
  %ifval172 = phi i64 [ 256, %then169 ], [ 0, %else170 ], !dbg !495
  %i173 = load i64, ptr %i, align 8, !dbg !493, !tbaa !6
  %add174 = add i64 %i173, 2, !dbg !493
  store i64 %add174, ptr %i, align 8, !dbg !493, !tbaa !6
  br label %merge150, !dbg !493

or.rhs177:                                        ; preds = %else149
  %streq179 = call i64 @str_eq(i64 %call4, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.104, i32 0, i32 1) to i64)), !dbg !493
  br label %or.merge178, !dbg !493

or.merge178:                                      ; preds = %or.rhs177, %else149
  %or180 = phi i64 [ 1, %else149 ], [ %streq179, %or.rhs177 ], !dbg !493
  %cond181 = trunc i64 %or180 to i1, !dbg !493
  br i1 %cond181, label %then182, label %else183, !dbg !493

then182:                                          ; preds = %or.merge178
  %call185 = call i64 @print_mod_help(), !dbg !493
  ret i64 0, !dbg !475

else183:                                          ; preds = %or.merge178
  br label %merge184, !dbg !475

merge184:                                         ; preds = %else183
  %call186 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [31 x i8] }>, ptr @.vstr.105, i32 0, i32 1) to i64)), !dbg !475
  %call187 = call i64 @eprintln(i64 %call4), !dbg !475
  %call188 = call i64 @__libc_exit(i64 1), !dbg !475
  br label %merge150, !dbg !475

then201:                                          ; preds = %while.end
  %call204 = call i64 @default_velac_path(), !dbg !496
  store i64 %call204, ptr %velac_path, align 8, !dbg !496, !tbaa !6
  br label %merge203, !dbg !496

else202:                                          ; preds = %while.end
  br label %merge203, !dbg !496

merge203:                                         ; preds = %else202, %then201
  %ifval205 = phi i64 [ %call204, %then201 ], [ 0, %else202 ], !dbg !496
  %call206 = call i64 @mod_cli_cwd(), !dbg !497
  %out_dir207 = load i64, ptr %out_dir, align 8, !dbg !497, !tbaa !6
  %cache_dir208 = load i64, ptr %cache_dir, align 8, !dbg !497, !tbaa !6
  %velac_path209 = load i64, ptr %velac_path, align 8, !dbg !497, !tbaa !6
  %dry_run210 = load i64, ptr %dry_run, align 8, !dbg !497, !tbaa !6
  %verbose211 = load i64, ptr %verbose, align 8, !dbg !497, !tbaa !6
  %jobs212 = load i64, ptr %jobs, align 8, !dbg !497, !tbaa !6
  %rbe_enabled213 = load i64, ptr %rbe_enabled, align 8, !dbg !497, !tbaa !6
  %rbe_config_path214 = load i64, ptr %rbe_config_path, align 8, !dbg !497, !tbaa !6
  %rbe_worker_specs215 = load i64, ptr %rbe_worker_specs, align 8, !dbg !497, !tbaa !6
  %ref = load ptr, ptr %rbe_worker_specs, align 8, !dbg !497, !tbaa !498
  %call216 = call i64 @run_mod_build(i64 %call206, i64 %out_dir207, i64 %cache_dir208, i64 %velac_path209, i64 %dry_run210, i64 %verbose211, i64 %jobs212, i64 %rbe_enabled213, i64 %rbe_config_path214, ptr %ref), !dbg !497
  %r = alloca i64, align 8, !dbg !497
  store i64 %call216, ptr %r, align 8, !dbg !497
    #dbg_declare(ptr %r, !393, !DIExpression(), !500)
  %dry_run217 = load i64, ptr %dry_run, align 8, !dbg !497, !tbaa !6
  %cond218 = trunc i64 %dry_run217 to i1, !dbg !497
  br i1 %cond218, label %then219, label %else220, !dbg !497

then219:                                          ; preds = %merge203
  %call222 = call i64 @mod_build_plan_text(i64 %call216), !dbg !501
  %txt = alloca i64, align 8, !dbg !501
  store i64 %call222, ptr %txt, align 8, !dbg !501
    #dbg_declare(ptr %txt, !394, !DIExpression(), !502)
  %call223 = call i64 @print(i64 %call222), !dbg !501
  br label %merge221, !dbg !501

else220:                                          ; preds = %merge203
  br label %merge221, !dbg !501

merge221:                                         ; preds = %else220, %then219
  %ifval224 = phi i64 [ %call223, %then219 ], [ 0, %else220 ], !dbg !501
  %call225 = call i64 @mod_build_ok(i64 %call216), !dbg !501
  %not.cmp = icmp eq i64 %call225, 0, !dbg !501
  %not = zext i1 %not.cmp to i64, !dbg !501
  %cond226 = trunc i64 %not to i1, !dbg !501
  br i1 %cond226, label %then227, label %else228, !dbg !501

then227:                                          ; preds = %merge221
  %call230 = call i64 @mod_build_error_msg(i64 %call216), !dbg !379
  %msg = alloca i64, align 8, !dbg !379
  store i64 %call230, ptr %msg, align 8, !dbg !379
    #dbg_declare(ptr %msg, !395, !DIExpression(), !503)
  %streq231 = call i64 @str_eq(i64 %call230, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.107, i32 0, i32 1) to i64)), !dbg !379
  %strne.cmp = icmp eq i64 %streq231, 0, !dbg !379
  %strne = zext i1 %strne.cmp to i64, !dbg !379
  %cond232 = trunc i64 %strne to i1, !dbg !379
  br i1 %cond232, label %then233, label %else234, !dbg !379

else228:                                          ; preds = %merge221
  br label %merge229, !dbg !379

merge229:                                         ; preds = %else228, %merge235
  %ifval251 = phi i64 [ %call250, %merge235 ], [ 0, %else228 ], !dbg !379
  %dry_run252 = load i64, ptr %dry_run, align 8, !dbg !379, !tbaa !6
  %not.cmp253 = icmp eq i64 %dry_run252, 0, !dbg !379
  %not254 = zext i1 %not.cmp253 to i64, !dbg !379
  %cond255 = trunc i64 %not254 to i1, !dbg !379
  br i1 %cond255, label %then256, label %else257, !dbg !379

then233:                                          ; preds = %then227
  %call236 = call i64 @len(i64 %call230), !dbg !379
  %ge237 = icmp sge i64 %call236, 16, !dbg !379
  %ge.i64238 = zext i1 %ge237 to i64, !dbg !379
  %and.l = trunc i64 %ge.i64238 to i1, !dbg !379
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !379

else234:                                          ; preds = %then227
  br label %merge235, !dbg !379

merge235:                                         ; preds = %else234, %merge244
  %ifval249 = phi i64 [ %ifval248, %merge244 ], [ 0, %else234 ], !dbg !379
  %call250 = call i64 @__libc_exit(i64 1), !dbg !379
  br label %merge229, !dbg !379

and.rhs:                                          ; preds = %then233
  %call239 = call i64 @slice(i64 %call230, i64 0, i64 16), !dbg !379
  %streq240 = call i64 @str_eq(i64 %call239, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.108, i32 0, i32 1) to i64)), !dbg !379
  %and.r = trunc i64 %streq240 to i1, !dbg !379
  br label %and.merge, !dbg !379

and.merge:                                        ; preds = %and.rhs, %then233
  %and = phi i64 [ 0, %then233 ], [ %streq240, %and.rhs ], !dbg !379
  %cond241 = trunc i64 %and to i1, !dbg !379
  br i1 %cond241, label %then242, label %else243, !dbg !379

then242:                                          ; preds = %and.merge
  %call245 = call i64 @eprintln(i64 %call230), !dbg !379
  br label %merge244, !dbg !379

else243:                                          ; preds = %and.merge
  %call246 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.109, i32 0, i32 1) to i64)), !dbg !379
  %call247 = call i64 @eprintln(i64 %call230), !dbg !379
  br label %merge244, !dbg !379

merge244:                                         ; preds = %else243, %then242
  %ifval248 = phi i64 [ %call245, %then242 ], [ %call247, %else243 ], !dbg !379
  br label %merge235, !dbg !379

then256:                                          ; preds = %merge229
  %call259 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.110, i32 0, i32 1) to i64)), !dbg !379
  %call260 = call i64 @mod_build_units_built(i64 %call216), !dbg !379
  %call261 = call i64 @__vela_i64_to_string(i64 %call260), !dbg !379
  %call262 = call i64 @eprint(i64 %call261), !dbg !379
  %call263 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.111, i32 0, i32 1) to i64)), !dbg !379
  %call264 = call i64 @mod_build_units_skipped(i64 %call216), !dbg !379
  %call265 = call i64 @__vela_i64_to_string(i64 %call264), !dbg !379
  %call266 = call i64 @eprint(i64 %call265), !dbg !379
  %call267 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.112, i32 0, i32 1) to i64)), !dbg !379
  %call268 = call i64 @mod_build_units_failed(i64 %call216), !dbg !379
  %call269 = call i64 @__vela_i64_to_string(i64 %call268), !dbg !379
  %call270 = call i64 @eprint(i64 %call269), !dbg !379
  %call271 = call i64 @eprintln(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.113, i32 0, i32 1) to i64)), !dbg !379
  br label %merge258, !dbg !379

else257:                                          ; preds = %merge229
  br label %merge258, !dbg !379

merge258:                                         ; preds = %else257, %then256
  %ifval272 = phi i64 [ %call271, %then256 ], [ 0, %else257 ], !dbg !379
  ret i64 %ifval272, !dbg !379
}

declare i64 @len(i64)

declare i64 @byte_at(i64, i64)

declare i64 @slice(i64, i64, i64)

declare i64 @resolve_registry_url(i64, i64, i64)

define internal i64 @mb_parse_jobs(i64 %0) !dbg !445 {
entry:
  %s = alloca i64, align 8, !dbg !307
  store i64 %0, ptr %s, align 8, !dbg !307
  %s1 = load i64, ptr %s, align 8, !dbg !307, !tbaa !6
  %call = call i64 @len(i64 %s1), !dbg !307
  %eq = icmp eq i64 %call, 0, !dbg !307
  %eq.i64 = zext i1 %eq to i64, !dbg !307
  %cond = trunc i64 %eq.i64 to i1, !dbg !307
  br i1 %cond, label %then, label %else, !dbg !307

then:                                             ; preds = %entry
  ret i64 1, !dbg !504

else:                                             ; preds = %entry
  br label %merge, !dbg !504

merge:                                            ; preds = %else
  %s2 = load i64, ptr %s, align 8, !dbg !504, !tbaa !6
  %chr = call i64 @byte_at(i64 %s2, i64 0), !dbg !504
  %eq3 = icmp eq i64 %chr, 45, !dbg !504
  %eq.i644 = zext i1 %eq3 to i64, !dbg !504
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !504
  br i1 %cond5, label %then6, label %else7, !dbg !504

then6:                                            ; preds = %merge
  %s9 = load i64, ptr %s, align 8, !dbg !504, !tbaa !6
  %call10 = call i64 @len(i64 %s9), !dbg !504
  %eq11 = icmp eq i64 %call10, 1, !dbg !504
  %eq.i6412 = zext i1 %eq11 to i64, !dbg !504
  %cond13 = trunc i64 %eq.i6412 to i1, !dbg !504
  br i1 %cond13, label %then14, label %else15, !dbg !504

else7:                                            ; preds = %merge
  br label %merge8, !dbg !505

merge8:                                           ; preds = %else7
  %s35 = load i64, ptr %s, align 8, !dbg !505, !tbaa !6
  %chr36 = call i64 @byte_at(i64 %s35, i64 0), !dbg !505
  %lt37 = icmp slt i64 %chr36, 48, !dbg !505
  %lt.i6438 = zext i1 %lt37 to i64, !dbg !505
  %or.l39 = trunc i64 %lt.i6438 to i1, !dbg !505
  br i1 %or.l39, label %or.merge41, label %or.rhs40, !dbg !505

then14:                                           ; preds = %then6
  ret i64 1, !dbg !506

else15:                                           ; preds = %then6
  br label %merge16, !dbg !506

merge16:                                          ; preds = %else15
  %neg_i = alloca i64, align 8, !dbg !507
  store i64 1, ptr %neg_i, align 8, !dbg !507, !tbaa !6
    #dbg_declare(ptr %neg_i, !447, !DIExpression(), !508)
  br label %while.cond, !dbg !509

while.cond:                                       ; preds = %merge29, %merge16
  %neg_i17 = load i64, ptr %neg_i, align 8, !dbg !509, !tbaa !6
  %s18 = load i64, ptr %s, align 8, !dbg !509, !tbaa !6
  %call19 = call i64 @len(i64 %s18), !dbg !509
  %lt = icmp slt i64 %neg_i17, %call19, !dbg !509
  %lt.i64 = zext i1 %lt to i64, !dbg !509
  %cond20 = trunc i64 %lt.i64 to i1, !dbg !509
  br i1 %cond20, label %while.body, label %while.end, !dbg !509

while.body:                                       ; preds = %while.cond
  %s21 = load i64, ptr %s, align 8, !dbg !510, !tbaa !6
  %neg_i22 = load i64, ptr %neg_i, align 8, !dbg !510, !tbaa !6
  %chr23 = call i64 @byte_at(i64 %s21, i64 %neg_i22), !dbg !510
  %neg_c = alloca i64, align 8, !dbg !510
  store i64 %chr23, ptr %neg_c, align 8, !dbg !510
    #dbg_declare(ptr %neg_c, !448, !DIExpression(), !511)
  %lt24 = icmp slt i64 %chr23, 48, !dbg !510
  %lt.i6425 = zext i1 %lt24 to i64, !dbg !510
  %or.l = trunc i64 %lt.i6425 to i1, !dbg !510
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !510

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !505

or.rhs:                                           ; preds = %while.body
  %gt = icmp sgt i64 %chr23, 57, !dbg !510
  %gt.i64 = zext i1 %gt to i64, !dbg !510
  br label %or.merge, !dbg !510

or.merge:                                         ; preds = %or.rhs, %while.body
  %or = phi i64 [ 1, %while.body ], [ %gt.i64, %or.rhs ], !dbg !510
  %cond26 = trunc i64 %or to i1, !dbg !510
  br i1 %cond26, label %then27, label %else28, !dbg !510

then27:                                           ; preds = %or.merge
  %call30 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !510
  %s31 = load i64, ptr %s, align 8, !dbg !510, !tbaa !6
  %call32 = call i64 @eprintln(i64 %s31), !dbg !510
  %call33 = call i64 @__libc_exit(i64 1), !dbg !510
  br label %merge29, !dbg !510

else28:                                           ; preds = %or.merge
  br label %merge29, !dbg !510

merge29:                                          ; preds = %else28, %then27
  %ifval = phi i64 [ %call33, %then27 ], [ 0, %else28 ], !dbg !510
  %neg_i34 = load i64, ptr %neg_i, align 8, !dbg !512, !tbaa !6
  %add = add i64 %neg_i34, 1, !dbg !512
  store i64 %add, ptr %neg_i, align 8, !dbg !512, !tbaa !6
  br label %while.cond, !dbg !512

or.rhs40:                                         ; preds = %merge8
  %s42 = load i64, ptr %s, align 8, !dbg !505, !tbaa !6
  %chr43 = call i64 @byte_at(i64 %s42, i64 0), !dbg !505
  %gt44 = icmp sgt i64 %chr43, 57, !dbg !505
  %gt.i6445 = zext i1 %gt44 to i64, !dbg !505
  br label %or.merge41, !dbg !505

or.merge41:                                       ; preds = %or.rhs40, %merge8
  %or46 = phi i64 [ 1, %merge8 ], [ %gt.i6445, %or.rhs40 ], !dbg !505
  %cond47 = trunc i64 %or46 to i1, !dbg !505
  br i1 %cond47, label %then48, label %else49, !dbg !505

then48:                                           ; preds = %or.merge41
  %call51 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !505
  %s52 = load i64, ptr %s, align 8, !dbg !505, !tbaa !6
  %call53 = call i64 @eprintln(i64 %s52), !dbg !505
  %call54 = call i64 @__libc_exit(i64 1), !dbg !505
  br label %merge50, !dbg !505

else49:                                           ; preds = %or.merge41
  br label %merge50, !dbg !505

merge50:                                          ; preds = %else49, %then48
  %ifval55 = phi i64 [ %call54, %then48 ], [ 0, %else49 ], !dbg !505
  %v = alloca i64, align 8, !dbg !513
  store i64 0, ptr %v, align 8, !dbg !513, !tbaa !6
    #dbg_declare(ptr %v, !449, !DIExpression(), !514)
  %i = alloca i64, align 8, !dbg !515
  store i64 0, ptr %i, align 8, !dbg !515, !tbaa !6
    #dbg_declare(ptr %i, !450, !DIExpression(), !516)
  br label %while.cond56, !dbg !517

while.cond56:                                     ; preds = %merge79, %merge50
  %i59 = load i64, ptr %i, align 8, !dbg !517, !tbaa !6
  %s60 = load i64, ptr %s, align 8, !dbg !517, !tbaa !6
  %call61 = call i64 @len(i64 %s60), !dbg !517
  %lt62 = icmp slt i64 %i59, %call61, !dbg !517
  %lt.i6463 = zext i1 %lt62 to i64, !dbg !517
  %cond64 = trunc i64 %lt.i6463 to i1, !dbg !517
  br i1 %cond64, label %while.body57, label %while.end58, !dbg !517

while.body57:                                     ; preds = %while.cond56
  %s65 = load i64, ptr %s, align 8, !dbg !518, !tbaa !6
  %i66 = load i64, ptr %i, align 8, !dbg !518, !tbaa !6
  %chr67 = call i64 @byte_at(i64 %s65, i64 %i66), !dbg !518
  %c = alloca i64, align 8, !dbg !518
  store i64 %chr67, ptr %c, align 8, !dbg !518
    #dbg_declare(ptr %c, !451, !DIExpression(), !519)
  %lt68 = icmp slt i64 %chr67, 48, !dbg !518
  %lt.i6469 = zext i1 %lt68 to i64, !dbg !518
  %or.l70 = trunc i64 %lt.i6469 to i1, !dbg !518
  br i1 %or.l70, label %or.merge72, label %or.rhs71, !dbg !518

while.end58:                                      ; preds = %while.cond56
  %v89 = load i64, ptr %v, align 8, !dbg !520, !tbaa !6
  %lt90 = icmp slt i64 %v89, 1, !dbg !520
  %lt.i6491 = zext i1 %lt90 to i64, !dbg !520
  %cond92 = trunc i64 %lt.i6491 to i1, !dbg !520
  br i1 %cond92, label %then93, label %else94, !dbg !520

or.rhs71:                                         ; preds = %while.body57
  %gt73 = icmp sgt i64 %chr67, 57, !dbg !518
  %gt.i6474 = zext i1 %gt73 to i64, !dbg !518
  br label %or.merge72, !dbg !518

or.merge72:                                       ; preds = %or.rhs71, %while.body57
  %or75 = phi i64 [ 1, %while.body57 ], [ %gt.i6474, %or.rhs71 ], !dbg !518
  %cond76 = trunc i64 %or75 to i1, !dbg !518
  br i1 %cond76, label %then77, label %else78, !dbg !518

then77:                                           ; preds = %or.merge72
  %call80 = call i64 @eprint(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [67 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !518
  %s81 = load i64, ptr %s, align 8, !dbg !518, !tbaa !6
  %call82 = call i64 @eprintln(i64 %s81), !dbg !518
  %call83 = call i64 @__libc_exit(i64 1), !dbg !518
  br label %merge79, !dbg !518

else78:                                           ; preds = %or.merge72
  br label %merge79, !dbg !518

merge79:                                          ; preds = %else78, %then77
  %ifval84 = phi i64 [ %call83, %then77 ], [ 0, %else78 ], !dbg !518
  %v85 = load i64, ptr %v, align 8, !dbg !521, !tbaa !6
  %mul = mul i64 %v85, 10, !dbg !521
  %sub = sub i64 %chr67, 48, !dbg !521
  %add86 = add i64 %mul, %sub, !dbg !521
  store i64 %add86, ptr %v, align 8, !dbg !521, !tbaa !6
  %i87 = load i64, ptr %i, align 8, !dbg !520, !tbaa !6
  %add88 = add i64 %i87, 1, !dbg !520
  store i64 %add88, ptr %i, align 8, !dbg !520, !tbaa !6
  br label %while.cond56, !dbg !520

then93:                                           ; preds = %while.end58
  ret i64 1, !dbg !522

else94:                                           ; preds = %while.end58
  br label %merge95, !dbg !522

merge95:                                          ; preds = %else94
  %v96 = load i64, ptr %v, align 8, !dbg !444, !tbaa !6
  ret i64 %v96, !dbg !444
}

declare i64 @make_registry_fetch_opts(i64, i64)

declare i64 @run_mod_vendor_with_opts(i64, i64)

declare i64 @mod_vendor_result_error_msg(i64)

declare i64 @mod_vendor_result_ok(i64)

declare i64 @mod_vendor_result_copied_count(i64)

declare i64 @mod_vendor_result_files_copied(i64)

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/mod/mod_cli.vl", directory: ".")
!2 = distinct !DISubprogram(name: "scat", linkageName: "scat", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 78, column: 5, scope: !2)
!6 = !{!7, !7, i64 0}
!7 = !{!"vela_i64", !8, i64 0}
!8 = !{!"omnipotent_char", !9, i64 0}
!9 = !{!"Vela TBAA"}
!10 = distinct !DISubprogram(name: "mod_make_arg", linkageName: "mod_make_arg", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !11)
!11 = !{!12, !14}
!12 = !DILocalVariable(name: "cstr", scope: !10, file: !1, line: 82, type: !13)
!13 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!14 = !DILocalVariable(name: "slen", scope: !10, file: !1, line: 83, type: !13)
!15 = !DILocation(line: 82, column: 5, scope: !10)
!16 = !DILocation(line: 82, scope: !10)
!17 = !DILocation(line: 83, column: 5, scope: !10)
!18 = !DILocation(line: 83, scope: !10)
!19 = !DILocation(line: 84, column: 5, scope: !10)
!20 = distinct !DISubprogram(name: "mod_read_file", linkageName: "mod_read_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!21 = !{!22, !23, !24, !25}
!22 = !DILocalVariable(name: "fd", scope: !20, file: !1, line: 88, type: !13)
!23 = !DILocalVariable(name: "size", scope: !20, file: !1, line: 90, type: !13)
!24 = !DILocalVariable(name: "buf", scope: !20, file: !1, line: 96, type: !13)
!25 = !DILocalVariable(name: "bytes_read", scope: !20, file: !1, line: 101, type: !13)
!26 = !DILocation(line: 88, column: 5, scope: !20)
!27 = !DILocation(line: 88, scope: !20)
!28 = !DILocation(line: 89, column: 17, scope: !20)
!29 = !DILocation(line: 90, column: 5, scope: !20)
!30 = !DILocation(line: 90, scope: !20)
!31 = !DILocation(line: 94, column: 9, scope: !20)
!32 = !DILocation(line: 96, column: 5, scope: !20)
!33 = !DILocation(line: 96, scope: !20)
!34 = !DILocation(line: 99, column: 9, scope: !20)
!35 = !DILocation(line: 101, column: 5, scope: !20)
!36 = !DILocation(line: 101, scope: !20)
!37 = !DILocation(line: 104, column: 25, scope: !20)
!38 = !DILocation(line: 103, column: 25, scope: !20)
!39 = !DILocation(line: 105, column: 5, scope: !20)
!40 = distinct !DISubprogram(name: "mod_write_file", linkageName: "mod_write_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42, !43, !44, !45}
!42 = !DILocalVariable(name: "fd", scope: !40, file: !1, line: 110, type: !13)
!43 = !DILocalVariable(name: "clen", scope: !40, file: !1, line: 112, type: !13)
!44 = !DILocalVariable(name: "total_written", scope: !40, file: !1, line: 113, type: !13)
!45 = !DILocalVariable(name: "written", scope: !40, file: !1, line: 115, type: !13)
!46 = !DILocation(line: 110, column: 5, scope: !40)
!47 = !DILocation(line: 110, scope: !40)
!48 = !DILocation(line: 111, column: 17, scope: !40)
!49 = !DILocation(line: 112, column: 5, scope: !40)
!50 = !DILocation(line: 112, scope: !40)
!51 = !DILocation(line: 113, column: 5, scope: !40)
!52 = !DILocation(line: 113, scope: !40)
!53 = !DILocation(line: 114, column: 5, scope: !40)
!54 = !DILocation(line: 115, column: 9, scope: !40)
!55 = !DILocation(line: 115, scope: !40)
!56 = !DILocation(line: 120, column: 23, scope: !40)
!57 = !DILocation(line: 123, column: 5, scope: !40)
!58 = !DILocation(line: 118, column: 13, scope: !40)
!59 = distinct !DISubprogram(name: "mod_write_new_file", linkageName: "mod_write_new_file", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !60)
!60 = !{!61, !62, !63, !64}
!61 = !DILocalVariable(name: "fd", scope: !59, file: !1, line: 129, type: !13)
!62 = !DILocalVariable(name: "clen", scope: !59, file: !1, line: 131, type: !13)
!63 = !DILocalVariable(name: "total_written", scope: !59, file: !1, line: 132, type: !13)
!64 = !DILocalVariable(name: "written", scope: !59, file: !1, line: 134, type: !13)
!65 = !DILocation(line: 129, column: 5, scope: !59)
!66 = !DILocation(line: 129, scope: !59)
!67 = !DILocation(line: 130, column: 17, scope: !59)
!68 = !DILocation(line: 131, column: 5, scope: !59)
!69 = !DILocation(line: 131, scope: !59)
!70 = !DILocation(line: 132, column: 5, scope: !59)
!71 = !DILocation(line: 132, scope: !59)
!72 = !DILocation(line: 133, column: 5, scope: !59)
!73 = !DILocation(line: 134, column: 9, scope: !59)
!74 = !DILocation(line: 134, scope: !59)
!75 = !DILocation(line: 139, column: 23, scope: !59)
!76 = !DILocation(line: 142, column: 5, scope: !59)
!77 = !DILocation(line: 137, column: 13, scope: !59)
!78 = distinct !DISubprogram(name: "mod_file_exists", linkageName: "mod_file_exists", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !79)
!79 = !{!80}
!80 = !DILocalVariable(name: "fd", scope: !78, file: !1, line: 146, type: !13)
!81 = !DILocation(line: 146, column: 5, scope: !78)
!82 = !DILocation(line: 146, scope: !78)
!83 = !DILocation(line: 147, column: 17, scope: !78)
!84 = !DILocation(line: 149, column: 5, scope: !78)
!85 = distinct !DISubprogram(name: "mod_cstr_path", linkageName: "mod_cstr_path", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!86 = !DILocation(line: 154, column: 5, scope: !85)
!87 = distinct !DISubprogram(name: "mod_cli_cwd", linkageName: "mod_cli_cwd", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !88)
!88 = !{!89}
!89 = !DILocalVariable(name: "path", scope: !87, file: !1, line: 158, type: !13)
!90 = !DILocation(line: 158, column: 5, scope: !87)
!91 = !DILocation(line: 158, scope: !87)
!92 = !DILocation(line: 159, column: 27, scope: !87)
!93 = !DILocation(line: 160, column: 5, scope: !87)
!94 = distinct !DISubprogram(name: "mod_join_not_supported", linkageName: "mod_join_not_supported", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !95)
!95 = !{!96, !97, !98}
!96 = !DILocalVariable(name: "out", scope: !94, file: !1, line: 164, type: !13)
!97 = !DILocalVariable(name: "i", scope: !94, file: !1, line: 165, type: !13)
!98 = !DILocalVariable(name: "item", scope: !94, file: !1, line: 167, type: !13)
!99 = !DILocation(line: 164, column: 5, scope: !94)
!100 = !DILocation(line: 164, scope: !94)
!101 = !DILocation(line: 165, column: 5, scope: !94)
!102 = !DILocation(line: 165, scope: !94)
!103 = !DILocation(line: 166, column: 5, scope: !94)
!104 = !DILocation(line: 167, column: 9, scope: !94)
!105 = !DILocation(line: 167, scope: !94)
!106 = !DILocation(line: 175, column: 5, scope: !94)
!107 = !DILocation(line: 169, column: 17, scope: !94)
!108 = !DILocation(line: 171, column: 17, scope: !94)
!109 = !DILocation(line: 173, column: 11, scope: !94)
!110 = distinct !DISubprogram(name: "mod_cli_getenv_str", linkageName: "mod_cli_getenv_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !111)
!111 = !{!112, !113}
!112 = !DILocalVariable(name: "raw", scope: !110, file: !1, line: 180, type: !13)
!113 = !DILocalVariable(name: "slen", scope: !110, file: !1, line: 182, type: !13)
!114 = !DILocation(line: 180, column: 5, scope: !110)
!115 = !DILocation(line: 180, scope: !110)
!116 = !DILocation(line: 181, column: 19, scope: !110)
!117 = !DILocation(line: 182, column: 5, scope: !110)
!118 = !DILocation(line: 182, scope: !110)
!119 = !DILocation(line: 183, column: 5, scope: !110)
!120 = distinct !DISubprogram(name: "mod_cli_manifest_registry_url", linkageName: "mod_cli_manifest_registry_url", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !121)
!121 = !{!122, !123, !124, !125}
!122 = !DILocalVariable(name: "manifest_path", scope: !120, file: !1, line: 188, type: !13)
!123 = !DILocalVariable(name: "rd", scope: !120, file: !1, line: 189, type: !13)
!124 = !DILocalVariable(name: "parsed", scope: !120, file: !1, line: 191, type: !13)
!125 = !DILocalVariable(name: "u", scope: !120, file: !1, line: 193, type: !13)
!126 = !DILocation(line: 188, column: 5, scope: !120)
!127 = !DILocation(line: 188, scope: !120)
!128 = !DILocation(line: 189, column: 5, scope: !120)
!129 = !DILocation(line: 189, scope: !120)
!130 = !DILocation(line: 190, column: 29, scope: !120)
!131 = !DILocation(line: 191, column: 5, scope: !120)
!132 = !DILocation(line: 191, scope: !120)
!133 = !DILocation(line: 192, column: 41, scope: !120)
!134 = !DILocation(line: 193, column: 5, scope: !120)
!135 = !DILocation(line: 193, scope: !120)
!136 = !DILocation(line: 194, column: 5, scope: !120)
!137 = distinct !DISubprogram(name: "print_mod_help", linkageName: "print_mod_help", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139}
!139 = !DILocalVariable(name: "nl", scope: !137, file: !1, line: 199, type: !13)
!140 = !DILocation(line: 199, column: 5, scope: !137)
!141 = !DILocation(line: 199, scope: !137)
!142 = distinct !DISubprogram(name: "mod_global_args_url", linkageName: "mod_global_args_url", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!143 = !DILocation(line: 230, column: 56, scope: !142)
!144 = distinct !DISubprogram(name: "mod_global_args_filtered_len", linkageName: "mod_global_args_filtered_len", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!145 = !DILocation(line: 231, column: 62, scope: !144)
!146 = distinct !DISubprogram(name: "mod_global_args_filtered_at", linkageName: "mod_global_args_filtered_at", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !147)
!147 = !{!148, !149}
!148 = !DILocalVariable(name: "items", scope: !146, file: !1, line: 233, type: !13)
!149 = !DILocalVariable(name: "item", scope: !146, file: !1, line: 234, type: !13)
!150 = !DILocation(line: 233, column: 5, scope: !146)
!151 = !DILocation(line: 233, scope: !146)
!152 = !DILocation(line: 234, column: 5, scope: !146)
!153 = !DILocation(line: 234, scope: !146)
!154 = !DILocation(line: 235, column: 5, scope: !146)
!155 = distinct !DISubprogram(name: "extract_global_registry", linkageName: "extract_global_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !156)
!156 = !{!157, !158, !159, !160, !161, !162, !163, !164}
!157 = !DILocalVariable(name: "url", scope: !155, file: !1, line: 244, type: !13)
!158 = !DILocalVariable(name: "out", scope: !155, file: !1, line: 245, type: !13)
!159 = !DILocalVariable(name: "n", scope: !155, file: !1, line: 246, type: !13)
!160 = !DILocalVariable(name: "k", scope: !155, file: !1, line: 247, type: !13)
!161 = !DILocalVariable(name: "i", scope: !155, file: !1, line: 260, type: !13)
!162 = !DILocalVariable(name: "stopped", scope: !155, file: !1, line: 261, type: !13)
!163 = !DILocalVariable(name: "a", scope: !155, file: !1, line: 263, type: !13)
!164 = !DILocalVariable(name: "out2", scope: !155, file: !1, line: 266, type: !13)
!165 = !DILocation(line: 244, column: 5, scope: !155)
!166 = !DILocation(line: 244, scope: !155)
!167 = !DILocation(line: 245, column: 5, scope: !155)
!168 = !DILocation(line: 245, scope: !155)
!169 = !DILocation(line: 246, column: 5, scope: !155)
!170 = !DILocation(line: 246, scope: !155)
!171 = !DILocation(line: 247, column: 5, scope: !155)
!172 = !DILocation(line: 247, scope: !155)
!173 = !DILocation(line: 250, column: 9, scope: !155)
!174 = !DILocation(line: 254, column: 9, scope: !155)
!175 = !DILocation(line: 260, column: 5, scope: !155)
!176 = !DILocation(line: 260, scope: !155)
!177 = !DILocation(line: 261, column: 5, scope: !155)
!178 = !DILocation(line: 261, scope: !155)
!179 = !DILocation(line: 262, column: 5, scope: !155)
!180 = !DILocation(line: 252, column: 15, scope: !155)
!181 = !DILocation(line: 263, column: 9, scope: !155)
!182 = !DILocation(line: 263, scope: !155)
!183 = !DILocation(line: 281, column: 5, scope: !155)
!184 = !DILocation(line: 276, column: 21, scope: !155)
!185 = !DILocation(line: 278, column: 15, scope: !155)
!186 = !DILocation(line: 266, column: 17, scope: !155)
!187 = !DILocation(line: 266, scope: !155)
!188 = !DILocation(line: 267, column: 17, scope: !155)
!189 = !DILocation(line: 271, column: 17, scope: !155)
!190 = !DILocation(line: 273, column: 17, scope: !155)
!191 = !DILocation(line: 274, column: 15, scope: !155)
!192 = !DILocation(line: 269, column: 23, scope: !155)
!193 = distinct !DISubprogram(name: "mod_collect_argv", linkageName: "mod_collect_argv", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !194)
!194 = !{!195, !196}
!195 = !DILocalVariable(name: "out", scope: !193, file: !1, line: 285, type: !13)
!196 = !DILocalVariable(name: "i", scope: !193, file: !1, line: 286, type: !13)
!197 = !DILocation(line: 285, column: 5, scope: !193)
!198 = !DILocation(line: 285, scope: !193)
!199 = !DILocation(line: 286, column: 5, scope: !193)
!200 = !DILocation(line: 286, scope: !193)
!201 = !DILocation(line: 287, column: 5, scope: !193)
!202 = !DILocation(line: 289, column: 11, scope: !193)
!203 = !DILocation(line: 291, column: 5, scope: !193)
!204 = distinct !DISubprogram(name: "mod_reject_global_registry", linkageName: "mod_reject_global_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!205 = distinct !DISubprogram(name: "run_mod", linkageName: "run_mod", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !206)
!206 = !{!207, !208, !209, !210, !211, !212}
!207 = !DILocalVariable(name: "argv", scope: !205, file: !1, line: 307, type: !13)
!208 = !DILocalVariable(name: "parsed", scope: !205, file: !1, line: 308, type: !13)
!209 = !DILocalVariable(name: "cli_url_global", scope: !205, file: !1, line: 309, type: !13)
!210 = !DILocalVariable(name: "flen", scope: !205, file: !1, line: 310, type: !13)
!211 = !DILocalVariable(name: "subcmd", scope: !205, file: !1, line: 317, type: !13)
!212 = !DILocalVariable(name: "tr", scope: !205, file: !1, line: 330, type: !13)
!213 = !DILocation(line: 304, column: 9, scope: !205)
!214 = !DILocation(line: 307, column: 5, scope: !205)
!215 = !DILocation(line: 307, scope: !205)
!216 = !DILocation(line: 308, column: 5, scope: !205)
!217 = !DILocation(line: 308, scope: !205)
!218 = !DILocation(line: 309, column: 5, scope: !205)
!219 = !DILocation(line: 309, scope: !205)
!220 = !DILocation(line: 310, column: 5, scope: !205)
!221 = !DILocation(line: 310, scope: !205)
!222 = !DILocation(line: 314, column: 9, scope: !205)
!223 = !DILocation(line: 317, column: 5, scope: !205)
!224 = !DILocation(line: 317, scope: !205)
!225 = !DILocation(line: 322, column: 9, scope: !205)
!226 = !DILocation(line: 326, column: 9, scope: !205)
!227 = !DILocation(line: 330, column: 9, scope: !205)
!228 = !DILocation(line: 330, scope: !205)
!229 = !DILocation(line: 343, column: 9, scope: !205)
!230 = !DILocation(line: 347, column: 9, scope: !205)
!231 = !DILocation(line: 351, column: 9, scope: !205)
!232 = !DILocation(line: 356, column: 9, scope: !205)
!233 = !DILocation(line: 360, column: 9, scope: !205)
!234 = distinct !DISubprogram(name: "run_mod_init", linkageName: "run_mod_init", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !235)
!235 = !{!236, !237, !238, !239, !240}
!236 = !DILocalVariable(name: "name", scope: !234, file: !1, line: 370, type: !13)
!237 = !DILocalVariable(name: "path_str", scope: !234, file: !1, line: 375, type: !13)
!238 = !DILocalVariable(name: "path_cstr", scope: !234, file: !1, line: 376, type: !13)
!239 = !DILocalVariable(name: "content", scope: !234, file: !1, line: 377, type: !13)
!240 = !DILocalVariable(name: "rc", scope: !234, file: !1, line: 380, type: !13)
!241 = !DILocation(line: 370, column: 5, scope: !234)
!242 = !DILocation(line: 370, scope: !234)
!243 = !DILocation(line: 372, column: 14, scope: !234)
!244 = !DILocation(line: 375, column: 5, scope: !234)
!245 = !DILocation(line: 375, scope: !234)
!246 = !DILocation(line: 376, column: 5, scope: !234)
!247 = !DILocation(line: 376, scope: !234)
!248 = !DILocation(line: 377, column: 5, scope: !234)
!249 = !DILocation(line: 377, scope: !234)
!250 = !DILocation(line: 380, column: 5, scope: !234)
!251 = !DILocation(line: 380, scope: !234)
!252 = distinct !DISubprogram(name: "run_mod_add_args", linkageName: "run_mod_add_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !253)
!253 = !{!254, !255, !256, !257, !258, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269}
!254 = !DILocalVariable(name: "flen", scope: !252, file: !1, line: 394, type: !13)
!255 = !DILocalVariable(name: "dep_arg", scope: !252, file: !1, line: 401, type: !13)
!256 = !DILocalVariable(name: "dep_name", scope: !252, file: !1, line: 403, type: !13)
!257 = !DILocalVariable(name: "dep_version", scope: !252, file: !1, line: 404, type: !13)
!258 = !DILocalVariable(name: "at_pos", scope: !252, file: !1, line: 405, type: !13)
!259 = !DILocalVariable(name: "i", scope: !252, file: !1, line: 406, type: !13)
!260 = !DILocalVariable(name: "cwd", scope: !252, file: !1, line: 422, type: !13)
!261 = !DILocalVariable(name: "env_url", scope: !252, file: !1, line: 423, type: !13)
!262 = !DILocalVariable(name: "manifest_url", scope: !252, file: !1, line: 424, type: !13)
!263 = !DILocalVariable(name: "reg_url", scope: !252, file: !1, line: 425, type: !13)
!264 = !DILocalVariable(name: "reg_pkg", scope: !252, file: !1, line: 428, type: !13)
!265 = !DILocalVariable(name: "latest", scope: !252, file: !1, line: 432, type: !13)
!266 = !DILocalVariable(name: "path_str", scope: !252, file: !1, line: 437, type: !13)
!267 = !DILocalVariable(name: "path_cstr", scope: !252, file: !1, line: 438, type: !13)
!268 = !DILocalVariable(name: "existing", scope: !252, file: !1, line: 439, type: !13)
!269 = !DILocalVariable(name: "updated", scope: !252, file: !1, line: 451, type: !13)
!270 = !DILocation(line: 394, column: 5, scope: !252)
!271 = !DILocation(line: 394, scope: !252)
!272 = !DILocation(line: 401, column: 5, scope: !252)
!273 = !DILocation(line: 401, scope: !252)
!274 = !DILocation(line: 403, column: 5, scope: !252)
!275 = !DILocation(line: 403, scope: !252)
!276 = !DILocation(line: 404, column: 5, scope: !252)
!277 = !DILocation(line: 404, scope: !252)
!278 = !DILocation(line: 405, column: 5, scope: !252)
!279 = !DILocation(line: 405, scope: !252)
!280 = !DILocation(line: 406, column: 5, scope: !252)
!281 = !DILocation(line: 406, scope: !252)
!282 = !DILocation(line: 407, column: 5, scope: !252)
!283 = !DILocation(line: 409, column: 11, scope: !252)
!284 = !DILocation(line: 408, column: 38, scope: !252)
!285 = !DILocation(line: 412, column: 18, scope: !252)
!286 = !DILocation(line: 413, column: 21, scope: !252)
!287 = !DILocation(line: 422, column: 9, scope: !252)
!288 = !DILocation(line: 422, scope: !252)
!289 = !DILocation(line: 423, column: 9, scope: !252)
!290 = !DILocation(line: 423, scope: !252)
!291 = !DILocation(line: 424, column: 9, scope: !252)
!292 = !DILocation(line: 424, scope: !252)
!293 = !DILocation(line: 425, column: 9, scope: !252)
!294 = !DILocation(line: 425, scope: !252)
!295 = !DILocation(line: 433, column: 43, scope: !252)
!296 = !DILocation(line: 437, column: 5, scope: !252)
!297 = !DILocation(line: 437, scope: !252)
!298 = !DILocation(line: 438, column: 5, scope: !252)
!299 = !DILocation(line: 438, scope: !252)
!300 = !DILocation(line: 439, column: 5, scope: !252)
!301 = !DILocation(line: 439, scope: !252)
!302 = !DILocation(line: 428, column: 13, scope: !252)
!303 = !DILocation(line: 428, scope: !252)
!304 = !DILocation(line: 430, column: 48, scope: !252)
!305 = !DILocation(line: 432, column: 13, scope: !252)
!306 = !DILocation(line: 432, scope: !252)
!307 = !DILocation(line: 451, column: 5, scope: !252)
!308 = !DILocation(line: 451, scope: !252)
!309 = distinct !DISubprogram(name: "run_mod_vendor_cmd_args", linkageName: "run_mod_vendor_cmd_args", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !310)
!310 = !{!311, !312, !313, !314, !315, !316, !317, !318, !319, !320, !321, !322, !323}
!311 = !DILocalVariable(name: "fetch", scope: !309, file: !1, line: 722, type: !13)
!312 = !DILocalVariable(name: "cli_url_sub", scope: !309, file: !1, line: 723, type: !13)
!313 = !DILocalVariable(name: "n", scope: !309, file: !1, line: 724, type: !13)
!314 = !DILocalVariable(name: "i", scope: !309, file: !1, line: 725, type: !13)
!315 = !DILocalVariable(name: "a", scope: !309, file: !1, line: 727, type: !13)
!316 = !DILocalVariable(name: "cli_url", scope: !309, file: !1, line: 751, type: !13)
!317 = !DILocalVariable(name: "cwd", scope: !309, file: !1, line: 754, type: !13)
!318 = !DILocalVariable(name: "env_url", scope: !309, file: !1, line: 755, type: !13)
!319 = !DILocalVariable(name: "manifest_url", scope: !309, file: !1, line: 756, type: !13)
!320 = !DILocalVariable(name: "url", scope: !309, file: !1, line: 757, type: !13)
!321 = !DILocalVariable(name: "opts", scope: !309, file: !1, line: 758, type: !13)
!322 = !DILocalVariable(name: "result", scope: !309, file: !1, line: 760, type: !13)
!323 = !DILocalVariable(name: "err", scope: !309, file: !1, line: 765, type: !13)
!324 = !DILocation(line: 711, column: 16, scope: !325)
!325 = distinct !DISubprogram(name: "run_mod_resolve_cmd", linkageName: "run_mod_resolve_cmd", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !326)
!326 = !{!327, !328, !329, !330, !331, !332, !333, !334, !335, !336, !337, !338, !339, !340, !341, !342, !343, !344, !345}
!327 = !DILocalVariable(name: "cli_url_sub", scope: !325, file: !1, line: 639, type: !13)
!328 = !DILocalVariable(name: "n", scope: !325, file: !1, line: 640, type: !13)
!329 = !DILocalVariable(name: "i", scope: !325, file: !1, line: 641, type: !13)
!330 = !DILocalVariable(name: "a", scope: !325, file: !1, line: 643, type: !13)
!331 = !DILocalVariable(name: "cli_url", scope: !325, file: !1, line: 662, type: !13)
!332 = !DILocalVariable(name: "cwd", scope: !325, file: !1, line: 665, type: !13)
!333 = !DILocalVariable(name: "env_url", scope: !325, file: !1, line: 666, type: !13)
!334 = !DILocalVariable(name: "manifest_url", scope: !325, file: !1, line: 667, type: !13)
!335 = !DILocalVariable(name: "url", scope: !325, file: !1, line: 668, type: !13)
!336 = !DILocalVariable(name: "manifest_path", scope: !325, file: !1, line: 671, type: !13)
!337 = !DILocalVariable(name: "manifest_cstr", scope: !325, file: !1, line: 672, type: !13)
!338 = !DILocalVariable(name: "manifest_text", scope: !325, file: !1, line: 673, type: !13)
!339 = !DILocalVariable(name: "result", scope: !325, file: !1, line: 679, type: !13)
!340 = !DILocalVariable(name: "wc", scope: !325, file: !1, line: 682, type: !13)
!341 = !DILocalVariable(name: "wi", scope: !325, file: !1, line: 683, type: !13)
!342 = !DILocalVariable(name: "rc", scope: !325, file: !1, line: 691, type: !13)
!343 = !DILocalVariable(name: "ri", scope: !325, file: !1, line: 696, type: !13)
!344 = !DILocalVariable(name: "ec", scope: !325, file: !1, line: 706, type: !13)
!345 = !DILocalVariable(name: "ei", scope: !325, file: !1, line: 707, type: !13)
!346 = !DILocation(line: 722, column: 5, scope: !309)
!347 = !DILocation(line: 722, scope: !309)
!348 = !DILocation(line: 723, column: 5, scope: !309)
!349 = !DILocation(line: 723, scope: !309)
!350 = !DILocation(line: 724, column: 5, scope: !309)
!351 = !DILocation(line: 724, scope: !309)
!352 = !DILocation(line: 725, column: 5, scope: !309)
!353 = !DILocation(line: 725, scope: !309)
!354 = !DILocation(line: 726, column: 5, scope: !309)
!355 = !DILocation(line: 727, column: 9, scope: !309)
!356 = !DILocation(line: 727, scope: !309)
!357 = !DILocation(line: 751, column: 5, scope: !309)
!358 = !DILocation(line: 751, scope: !309)
!359 = !DILocation(line: 729, column: 19, scope: !309)
!360 = !DILocation(line: 730, column: 15, scope: !309)
!361 = !DILocation(line: 742, column: 21, scope: !309)
!362 = !DILocation(line: 738, column: 19, scope: !309)
!363 = !DILocation(line: 737, column: 29, scope: !309)
!364 = !DILocation(line: 752, column: 32, scope: !309)
!365 = !DILocation(line: 754, column: 5, scope: !309)
!366 = !DILocation(line: 754, scope: !309)
!367 = !DILocation(line: 755, column: 5, scope: !309)
!368 = !DILocation(line: 755, scope: !309)
!369 = !DILocation(line: 756, column: 5, scope: !309)
!370 = !DILocation(line: 756, scope: !309)
!371 = !DILocation(line: 757, column: 5, scope: !309)
!372 = !DILocation(line: 757, scope: !309)
!373 = !DILocation(line: 758, column: 5, scope: !309)
!374 = !DILocation(line: 758, scope: !309)
!375 = !DILocation(line: 760, column: 5, scope: !309)
!376 = !DILocation(line: 760, scope: !309)
!377 = !DILocation(line: 765, column: 5, scope: !309)
!378 = !DILocation(line: 765, scope: !309)
!379 = !DILocation(line: 613, column: 9, scope: !380)
!380 = distinct !DISubprogram(name: "run_mod_build_cmd", linkageName: "run_mod_build_cmd", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !381)
!381 = !{!382, !383, !384, !385, !386, !387, !388, !389, !390, !391, !392, !393, !394, !395}
!382 = !DILocalVariable(name: "dry_run", scope: !380, file: !1, line: 509, type: !13)
!383 = !DILocalVariable(name: "verbose", scope: !380, file: !1, line: 510, type: !13)
!384 = !DILocalVariable(name: "out_dir", scope: !380, file: !1, line: 511, type: !13)
!385 = !DILocalVariable(name: "cache_dir", scope: !380, file: !1, line: 512, type: !13)
!386 = !DILocalVariable(name: "velac_path", scope: !380, file: !1, line: 513, type: !13)
!387 = !DILocalVariable(name: "jobs", scope: !380, file: !1, line: 514, type: !13)
!388 = !DILocalVariable(name: "rbe_enabled", scope: !380, file: !1, line: 515, type: !13)
!389 = !DILocalVariable(name: "rbe_config_path", scope: !380, file: !1, line: 516, type: !13)
!390 = !DILocalVariable(name: "rbe_worker_specs", scope: !380, file: !1, line: 517, type: !13)
!391 = !DILocalVariable(name: "i", scope: !380, file: !1, line: 519, type: !13)
!392 = !DILocalVariable(name: "a", scope: !380, file: !1, line: 521, type: !13)
!393 = !DILocalVariable(name: "r", scope: !380, file: !1, line: 605, type: !13)
!394 = !DILocalVariable(name: "txt", scope: !380, file: !1, line: 608, type: !13)
!395 = !DILocalVariable(name: "msg", scope: !380, file: !1, line: 613, type: !13)
!396 = !DILocation(line: 639, column: 5, scope: !325)
!397 = !DILocation(line: 639, scope: !325)
!398 = !DILocation(line: 640, column: 5, scope: !325)
!399 = !DILocation(line: 640, scope: !325)
!400 = !DILocation(line: 641, column: 5, scope: !325)
!401 = !DILocation(line: 641, scope: !325)
!402 = !DILocation(line: 642, column: 5, scope: !325)
!403 = !DILocation(line: 643, column: 9, scope: !325)
!404 = !DILocation(line: 643, scope: !325)
!405 = !DILocation(line: 662, column: 5, scope: !325)
!406 = !DILocation(line: 662, scope: !325)
!407 = !DILocation(line: 650, column: 15, scope: !325)
!408 = !DILocation(line: 654, column: 17, scope: !325)
!409 = !DILocation(line: 649, column: 25, scope: !325)
!410 = !DILocation(line: 663, column: 32, scope: !325)
!411 = !DILocation(line: 665, column: 5, scope: !325)
!412 = !DILocation(line: 665, scope: !325)
!413 = !DILocation(line: 666, column: 5, scope: !325)
!414 = !DILocation(line: 666, scope: !325)
!415 = !DILocation(line: 667, column: 5, scope: !325)
!416 = !DILocation(line: 667, scope: !325)
!417 = !DILocation(line: 668, column: 5, scope: !325)
!418 = !DILocation(line: 668, scope: !325)
!419 = !DILocation(line: 671, column: 5, scope: !325)
!420 = !DILocation(line: 671, scope: !325)
!421 = !DILocation(line: 672, column: 5, scope: !325)
!422 = !DILocation(line: 672, scope: !325)
!423 = !DILocation(line: 673, column: 5, scope: !325)
!424 = !DILocation(line: 673, scope: !325)
!425 = !DILocation(line: 679, column: 5, scope: !325)
!426 = !DILocation(line: 679, scope: !325)
!427 = !DILocation(line: 682, column: 5, scope: !325)
!428 = !DILocation(line: 682, scope: !325)
!429 = !DILocation(line: 683, column: 5, scope: !325)
!430 = !DILocation(line: 683, scope: !325)
!431 = !DILocation(line: 684, column: 5, scope: !325)
!432 = !DILocation(line: 687, column: 12, scope: !325)
!433 = !DILocation(line: 691, column: 9, scope: !325)
!434 = !DILocation(line: 691, scope: !325)
!435 = !DILocation(line: 706, column: 9, scope: !325)
!436 = !DILocation(line: 706, scope: !325)
!437 = !DILocation(line: 707, column: 9, scope: !325)
!438 = !DILocation(line: 707, scope: !325)
!439 = !DILocation(line: 708, column: 9, scope: !325)
!440 = !DILocation(line: 696, column: 13, scope: !325)
!441 = !DILocation(line: 696, scope: !325)
!442 = !DILocation(line: 697, column: 13, scope: !325)
!443 = !DILocation(line: 702, column: 20, scope: !325)
!444 = !DILocation(line: 504, column: 5, scope: !445)
!445 = distinct !DISubprogram(name: "mb_parse_jobs", linkageName: "mb_parse_jobs", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !446)
!446 = !{!447, !448, !449, !450, !451}
!447 = !DILocalVariable(name: "neg_i", scope: !445, file: !1, line: 474, type: !13)
!448 = !DILocalVariable(name: "neg_c", scope: !445, file: !1, line: 476, type: !13)
!449 = !DILocalVariable(name: "v", scope: !445, file: !1, line: 491, type: !13)
!450 = !DILocalVariable(name: "i", scope: !445, file: !1, line: 492, type: !13)
!451 = !DILocalVariable(name: "c", scope: !445, file: !1, line: 494, type: !13)
!452 = !DILocation(line: 509, column: 5, scope: !380)
!453 = !DILocation(line: 509, scope: !380)
!454 = !DILocation(line: 510, column: 5, scope: !380)
!455 = !DILocation(line: 510, scope: !380)
!456 = !DILocation(line: 511, column: 5, scope: !380)
!457 = !DILocation(line: 511, scope: !380)
!458 = !DILocation(line: 512, column: 5, scope: !380)
!459 = !DILocation(line: 512, scope: !380)
!460 = !DILocation(line: 513, column: 5, scope: !380)
!461 = !DILocation(line: 513, scope: !380)
!462 = !DILocation(line: 514, column: 5, scope: !380)
!463 = !DILocation(line: 514, scope: !380)
!464 = !DILocation(line: 515, column: 5, scope: !380)
!465 = !DILocation(line: 515, scope: !380)
!466 = !DILocation(line: 516, column: 5, scope: !380)
!467 = !DILocation(line: 516, scope: !380)
!468 = !DILocation(line: 517, column: 5, scope: !380)
!469 = !DILocation(line: 517, scope: !380)
!470 = !DILocation(line: 519, column: 5, scope: !380)
!471 = !DILocation(line: 519, scope: !380)
!472 = !DILocation(line: 520, column: 5, scope: !380)
!473 = !DILocation(line: 521, column: 9, scope: !380)
!474 = !DILocation(line: 521, scope: !380)
!475 = !DILocation(line: 587, column: 45, scope: !380)
!476 = !DILocation(line: 523, column: 21, scope: !380)
!477 = !DILocation(line: 524, column: 15, scope: !380)
!478 = !DILocation(line: 527, column: 29, scope: !380)
!479 = !DILocation(line: 528, column: 19, scope: !380)
!480 = !DILocation(line: 537, column: 23, scope: !380)
!481 = !DILocation(line: 535, column: 37, scope: !380)
!482 = !DILocation(line: 536, column: 33, scope: !380)
!483 = !DILocation(line: 546, column: 23, scope: !380)
!484 = !DILocation(line: 545, column: 33, scope: !380)
!485 = !DILocation(line: 549, column: 33, scope: !380)
!486 = !DILocation(line: 550, column: 27, scope: !380)
!487 = !DILocation(line: 558, column: 31, scope: !380)
!488 = !DILocation(line: 557, column: 37, scope: !380)
!489 = !DILocation(line: 566, column: 35, scope: !380)
!490 = !DILocation(line: 565, column: 43, scope: !380)
!491 = !DILocation(line: 574, column: 39, scope: !380)
!492 = !DILocation(line: 573, column: 48, scope: !380)
!493 = !DILocation(line: 583, column: 43, scope: !380)
!494 = !DILocation(line: 581, column: 46, scope: !380)
!495 = !DILocation(line: 582, column: 62, scope: !380)
!496 = !DILocation(line: 603, column: 38, scope: !380)
!497 = !DILocation(line: 605, column: 5, scope: !380)
!498 = !{!499, !499, i64 0}
!499 = !{!"vela_ptr", !8, i64 0}
!500 = !DILocation(line: 605, scope: !380)
!501 = !DILocation(line: 608, column: 9, scope: !380)
!502 = !DILocation(line: 608, scope: !380)
!503 = !DILocation(line: 613, scope: !380)
!504 = !DILocation(line: 471, column: 23, scope: !445)
!505 = !DILocation(line: 484, column: 9, scope: !445)
!506 = !DILocation(line: 473, column: 27, scope: !445)
!507 = !DILocation(line: 474, column: 9, scope: !445)
!508 = !DILocation(line: 474, scope: !445)
!509 = !DILocation(line: 475, column: 9, scope: !445)
!510 = !DILocation(line: 476, column: 13, scope: !445)
!511 = !DILocation(line: 476, scope: !445)
!512 = !DILocation(line: 482, column: 19, scope: !445)
!513 = !DILocation(line: 491, column: 5, scope: !445)
!514 = !DILocation(line: 491, scope: !445)
!515 = !DILocation(line: 492, column: 5, scope: !445)
!516 = !DILocation(line: 492, scope: !445)
!517 = !DILocation(line: 493, column: 5, scope: !445)
!518 = !DILocation(line: 494, column: 9, scope: !445)
!519 = !DILocation(line: 494, scope: !445)
!520 = !DILocation(line: 501, column: 11, scope: !445)
!521 = !DILocation(line: 500, column: 11, scope: !445)
!522 = !DILocation(line: 503, column: 16, scope: !445)

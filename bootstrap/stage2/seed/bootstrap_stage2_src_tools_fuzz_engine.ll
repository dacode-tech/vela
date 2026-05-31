; ModuleID = 'bootstrap/stage2/src/tools/fuzz/engine.vl'
source_filename = "bootstrap/stage2/src/tools/fuzz/engine.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [32 x i8] }> <{ i64 31, [32 x i8] c"max_iterations must be positive\00" }>
@.vstr.2 = internal constant <{ i64, [29 x i8] }> <{ i64 28, [29 x i8] c"max_time_ms must be positive\00" }>
@.vstr.3 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"workers must be positive\00" }>
@.vstr.4 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"workers must not exceed 64\00" }>
@.vstr.5 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"seed must be non-negative\00" }>
@.vstr.6 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.7 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"min\00" }>
@.vstr.8 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"max\00" }>
@.vstr.9 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"min_len\00" }>
@.vstr.10 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"max_len\00" }>
@.vstr.11 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"pattern\00" }>
@.vstr.12 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"one_of\00" }>
@.vstr.13 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.14 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"pass\00" }>
@.vstr.15 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"fail\00" }>
@.vstr.16 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"crash\00" }>
@.vstr.17 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"timeout\00" }>
@.vstr.18 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.19 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"runs: \00" }>
@.vstr.20 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c", crashes: \00" }>
@.vstr.21 = internal constant <{ i64, [13 x i8] }> <{ i64 12, [13 x i8] c", timeouts: \00" }>
@.vstr.22 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", unique: \00" }>
@.vstr.23 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c", corpus: \00" }>
@.vstr.24 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c", cov: \00" }>
@.vstr.25 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"%\00" }>
@.vstr.26 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"=== Fuzz Crash Report ===\00" }>
@.vstr.27 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"\0ATarget: \00" }>
@.vstr.28 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"\0AInput type: \00" }>
@.vstr.29 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c"\0AStatus: \00" }>
@.vstr.30 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"\0AMessage: \00" }>
@.vstr.31 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"\0AInput size: \00" }>
@.vstr.32 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" bytes\00" }>
@.vstr.33 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"\0AGeneration: \00" }>
@.vstr.34 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"\0AShrunk size: \00" }>
@.vstr.35 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" bytes\00" }>
@.vstr.36 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"\0AConstraints: \00" }>
@.vstr.37 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"\0A=== End Report ===\00" }>

declare i64 @println(i64)

define i64 @FuzzConfig.__field_get_max_iterations(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %max_iterations = load i64, ptr %f.ptr, align 8
  ret i64 %max_iterations
}

define i64 @FuzzConfig.__field_set_max_iterations(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConfig.__field_get_max_time_ms(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %max_time_ms = load i64, ptr %f.ptr, align 8
  ret i64 %max_time_ms
}

define i64 @FuzzConfig.__field_set_max_time_ms(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConfig.__field_get_seed(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %seed = load i64, ptr %f.ptr, align 8
  ret i64 %seed
}

define i64 @FuzzConfig.__field_set_seed(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConfig.__field_get_corpus_dir(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %corpus_dir = load i64, ptr %f.ptr, align 8
  ret i64 %corpus_dir
}

define i64 @FuzzConfig.__field_set_corpus_dir(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConfig.__field_get_workers(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %workers = load i64, ptr %f.ptr, align 8
  ret i64 %workers
}

define i64 @FuzzConfig.__field_set_workers(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConfig.__field_get_shrink_enabled(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %shrink_enabled = load i64, ptr %f.ptr, align 8
  ret i64 %shrink_enabled
}

define i64 @FuzzConfig.__field_set_shrink_enabled(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConfig.__field_get_adversarial(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %adversarial = load i64, ptr %f.ptr, align 8
  ret i64 %adversarial
}

define i64 @FuzzConfig.__field_set_adversarial(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConstraint.__field_get_field_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %field_name = load i64, ptr %f.ptr, align 8
  ret i64 %field_name
}

define i64 @FuzzConstraint.__field_set_field_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConstraint.__field_get_kind(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @FuzzConstraint.__field_set_kind(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConstraint.__field_get_value_str(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %value_str = load i64, ptr %f.ptr, align 8
  ret i64 %value_str
}

define i64 @FuzzConstraint.__field_set_value_str(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConstraint.__field_get_value_int(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %value_int = load i64, ptr %f.ptr, align 8
  ret i64 %value_int
}

define i64 @FuzzConstraint.__field_set_value_int(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzTarget.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FuzzTarget.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzTarget.__field_get_input_type(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %input_type = load i64, ptr %f.ptr, align 8
  ret i64 %input_type
}

define i64 @FuzzTarget.__field_set_input_type(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzTarget.__field_get_constraints(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %constraints = load i64, ptr %f.ptr, align 8
  ret i64 %constraints
}

define i64 @FuzzTarget.__field_set_constraints(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzInput.__field_get_data(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %data = load i64, ptr %f.ptr, align 8
  ret i64 %data
}

define i64 @FuzzInput.__field_set_data(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzInput.__field_get_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @FuzzInput.__field_set_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzInput.__field_get_generation(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %generation = load i64, ptr %f.ptr, align 8
  ret i64 %generation
}

define i64 @FuzzInput.__field_set_generation(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzResult.__field_get_status(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %status = load i64, ptr %f.ptr, align 8
  ret i64 %status
}

define i64 @FuzzResult.__field_set_status(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzResult.__field_get_input(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %input = load i64, ptr %f.ptr, align 8
  ret i64 %input
}

define i64 @FuzzResult.__field_set_input(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzResult.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @FuzzResult.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzResult.__field_get_shrunk_input(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %shrunk_input = load i64, ptr %f.ptr, align 8
  ret i64 %shrunk_input
}

define i64 @FuzzResult.__field_set_shrunk_input(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzCorpus.__field_get_entries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %entries = load i64, ptr %f.ptr, align 8
  ret i64 %entries
}

define i64 @FuzzCorpus.__field_set_entries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzCorpus.__field_get_crash_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %crash_count = load i64, ptr %f.ptr, align 8
  ret i64 %crash_count
}

define i64 @FuzzCorpus.__field_set_crash_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzCorpus.__field_get_pass_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %pass_count = load i64, ptr %f.ptr, align 8
  ret i64 %pass_count
}

define i64 @FuzzCorpus.__field_set_pass_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzCorpus.__field_get_coverage_map_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %coverage_map_size = load i64, ptr %f.ptr, align 8
  ret i64 %coverage_map_size
}

define i64 @FuzzCorpus.__field_set_coverage_map_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzStats.__field_get_total_runs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %total_runs = load i64, ptr %f.ptr, align 8
  ret i64 %total_runs
}

define i64 @FuzzStats.__field_set_total_runs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzStats.__field_get_crashes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %crashes = load i64, ptr %f.ptr, align 8
  ret i64 %crashes
}

define i64 @FuzzStats.__field_set_crashes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzStats.__field_get_timeouts(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %timeouts = load i64, ptr %f.ptr, align 8
  ret i64 %timeouts
}

define i64 @FuzzStats.__field_set_timeouts(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzStats.__field_get_unique_crashes(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %unique_crashes = load i64, ptr %f.ptr, align 8
  ret i64 %unique_crashes
}

define i64 @FuzzStats.__field_set_unique_crashes(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzStats.__field_get_corpus_size(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %corpus_size = load i64, ptr %f.ptr, align 8
  ret i64 %corpus_size
}

define i64 @FuzzStats.__field_set_corpus_size(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzStats.__field_get_coverage_pct(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %coverage_pct = load i64, ptr %f.ptr, align 8
  ret i64 %coverage_pct
}

define i64 @FuzzStats.__field_set_coverage_pct(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @create_fuzz_config() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 10000, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 60000, ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 42, ptr %field2, align 8, !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field3, align 8, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 1, ptr %field4, align 8, !dbg !5
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !5
  store i64 1, ptr %field5, align 8, !dbg !5
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !5
  store i64 0, ptr %field6, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

define i64 @validate_fuzz_config(i64 %0) !dbg !6 {
entry:
  %config = alloca i64, align 8, !dbg !5
  store i64 %0, ptr %config, align 8, !dbg !5
  %config1 = load i64, ptr %config, align 8, !dbg !5, !tbaa !7
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %max_iterations = load i64, ptr %field, align 8, !dbg !5
  %le = icmp sle i64 %max_iterations, 0, !dbg !5
  %le.i64 = zext i1 %le to i64, !dbg !5
  %cond = trunc i64 %le.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), !dbg !11

else:                                             ; preds = %entry
  br label %merge, !dbg !11

merge:                                            ; preds = %else
  %config2 = load i64, ptr %config, align 8, !dbg !11, !tbaa !7
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !11
  %max_time_ms = load i64, ptr %field4, align 8, !dbg !11
  %le5 = icmp sle i64 %max_time_ms, 0, !dbg !11
  %le.i646 = zext i1 %le5 to i64, !dbg !11
  %cond7 = trunc i64 %le.i646 to i1, !dbg !11
  br i1 %cond7, label %then8, label %else9, !dbg !11

then8:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !12

else9:                                            ; preds = %merge
  br label %merge10, !dbg !12

merge10:                                          ; preds = %else9
  %config11 = load i64, ptr %config, align 8, !dbg !12, !tbaa !7
  %s.ptr12 = inttoptr i64 %config11 to ptr, !dbg !12
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 4, !dbg !12
  %workers = load i64, ptr %field13, align 8, !dbg !12
  %le14 = icmp sle i64 %workers, 0, !dbg !12
  %le.i6415 = zext i1 %le14 to i64, !dbg !12
  %cond16 = trunc i64 %le.i6415 to i1, !dbg !12
  br i1 %cond16, label %then17, label %else18, !dbg !12

then17:                                           ; preds = %merge10
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !13

else18:                                           ; preds = %merge10
  br label %merge19, !dbg !13

merge19:                                          ; preds = %else18
  %config20 = load i64, ptr %config, align 8, !dbg !13, !tbaa !7
  %s.ptr21 = inttoptr i64 %config20 to ptr, !dbg !13
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 4, !dbg !13
  %workers23 = load i64, ptr %field22, align 8, !dbg !13
  %gt = icmp sgt i64 %workers23, 64, !dbg !13
  %gt.i64 = zext i1 %gt to i64, !dbg !13
  %cond24 = trunc i64 %gt.i64 to i1, !dbg !13
  br i1 %cond24, label %then25, label %else26, !dbg !13

then25:                                           ; preds = %merge19
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !14

else26:                                           ; preds = %merge19
  br label %merge27, !dbg !14

merge27:                                          ; preds = %else26
  %config28 = load i64, ptr %config, align 8, !dbg !14, !tbaa !7
  %s.ptr29 = inttoptr i64 %config28 to ptr, !dbg !14
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 2, !dbg !14
  %seed = load i64, ptr %field30, align 8, !dbg !14
  %lt = icmp slt i64 %seed, 0, !dbg !14
  %lt.i64 = zext i1 %lt to i64, !dbg !14
  %cond31 = trunc i64 %lt.i64 to i1, !dbg !14
  br i1 %cond31, label %then32, label %else33, !dbg !14

then32:                                           ; preds = %merge27
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !15

else33:                                           ; preds = %merge27
  br label %merge34, !dbg !15

merge34:                                          ; preds = %else33
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !16
}

define i64 @constraint_kind_name(i64 %0) !dbg !17 {
entry:
  %kind = alloca i64, align 8, !dbg !16
  store i64 %0, ptr %kind, align 8, !dbg !16
  %kind1 = load i64, ptr %kind, align 8, !dbg !16, !tbaa !7
  %eq = icmp eq i64 %kind1, 0, !dbg !16
  %eq.i64 = zext i1 %eq to i64, !dbg !16
  %cond = trunc i64 %eq.i64 to i1, !dbg !16
  br i1 %cond, label %then, label %else, !dbg !16

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !18

else:                                             ; preds = %entry
  br label %merge, !dbg !18

merge:                                            ; preds = %else
  %kind2 = load i64, ptr %kind, align 8, !dbg !18, !tbaa !7
  %eq3 = icmp eq i64 %kind2, 1, !dbg !18
  %eq.i644 = zext i1 %eq3 to i64, !dbg !18
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !18
  br i1 %cond5, label %then6, label %else7, !dbg !18

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !19

else7:                                            ; preds = %merge
  br label %merge8, !dbg !19

merge8:                                           ; preds = %else7
  %kind9 = load i64, ptr %kind, align 8, !dbg !19, !tbaa !7
  %eq10 = icmp eq i64 %kind9, 2, !dbg !19
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !19
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !19
  br i1 %cond12, label %then13, label %else14, !dbg !19

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), !dbg !20

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !20

merge15:                                          ; preds = %else14
  %kind16 = load i64, ptr %kind, align 8, !dbg !20, !tbaa !7
  %eq17 = icmp eq i64 %kind16, 3, !dbg !20
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !20
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !20
  br i1 %cond19, label %then20, label %else21, !dbg !20

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), !dbg !21

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !21

merge22:                                          ; preds = %else21
  %kind23 = load i64, ptr %kind, align 8, !dbg !21, !tbaa !7
  %eq24 = icmp eq i64 %kind23, 4, !dbg !21
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !21
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !21
  br i1 %cond26, label %then27, label %else28, !dbg !21

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64), !dbg !22

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !22

merge29:                                          ; preds = %else28
  %kind30 = load i64, ptr %kind, align 8, !dbg !22, !tbaa !7
  %eq31 = icmp eq i64 %kind30, 5, !dbg !22
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !22
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !22
  br i1 %cond33, label %then34, label %else35, !dbg !22

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), !dbg !23

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !23

merge36:                                          ; preds = %else35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), !dbg !24
}

define i64 @create_fuzz_target(i64 %0, i64 %1) !dbg !25 {
entry:
  %name = alloca i64, align 8, !dbg !24
  store i64 %0, ptr %name, align 8, !dbg !24
  %input_type = alloca i64, align 8, !dbg !24
  store i64 %1, ptr %input_type, align 8, !dbg !24
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %name1 = load i64, ptr %name, align 8, !dbg !26, !tbaa !7
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !26
  store i64 %name1, ptr %field, align 8, !dbg !26
  %input_type2 = load i64, ptr %input_type, align 8, !dbg !26, !tbaa !7
  %field3 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !26
  store i64 %input_type2, ptr %field3, align 8, !dbg !26
  %call = call i64 @List.new(), !dbg !26
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !26
  store i64 %call, ptr %field4, align 8, !dbg !26
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !26
  ret i64 %struct.i64, !dbg !26
}

declare i64 @List.new()

define i64 @add_constraint(i64 %0, i64 %1) !dbg !27 {
entry:
  %target = alloca i64, align 8, !dbg !26
  store i64 %0, ptr %target, align 8, !dbg !26
  %constraint = alloca i64, align 8, !dbg !26
  store i64 %1, ptr %constraint, align 8, !dbg !26
  %target1 = load i64, ptr %target, align 8, !dbg !26, !tbaa !7
  %s.ptr = inttoptr i64 %target1 to ptr, !dbg !26
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !26
  %constraints = load i64, ptr %field, align 8, !dbg !26
  %constraint2 = load i64, ptr %constraint, align 8, !dbg !26, !tbaa !7
  %call = call i64 @List.push(i64 %constraints, i64 %constraint2), !dbg !26
  ret i64 %call, !dbg !26
}

declare i64 @List.push(i64, i64)

define internal i64 @make_empty_input() !dbg !28 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %call = call i64 @List.new(), !dbg !29
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !29
  store i64 %call, ptr %field, align 8, !dbg !29
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !29
  store i64 0, ptr %field1, align 8, !dbg !29
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !29
  store i64 0, ptr %field2, align 8, !dbg !29
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !29
  ret i64 %struct.i64, !dbg !29
}

define internal i64 @next_seed(i64 %0) !dbg !30 {
entry:
  %s = alloca i64, align 8, !dbg !29
  store i64 %0, ptr %s, align 8, !dbg !29
  %x = alloca i64, align 8, !dbg !34
  %s1 = load i64, ptr %s, align 8, !dbg !34, !tbaa !7
  store i64 %s1, ptr %x, align 8, !dbg !34, !tbaa !7
    #dbg_declare(ptr %x, !32, !DIExpression(), !35)
  %x2 = load i64, ptr %x, align 8, !dbg !34, !tbaa !7
  %eq = icmp eq i64 %x2, 0, !dbg !34
  %eq.i64 = zext i1 %eq to i64, !dbg !34
  %cond = trunc i64 %eq.i64 to i1, !dbg !34
  br i1 %cond, label %then, label %else, !dbg !34

then:                                             ; preds = %entry
  store i64 1, ptr %x, align 8, !dbg !36, !tbaa !7
  br label %merge, !dbg !36

else:                                             ; preds = %entry
  br label %merge, !dbg !36

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !36
  %x3 = load i64, ptr %x, align 8, !dbg !37, !tbaa !7
  %mul = mul i64 %x3, 6364136223846793005, !dbg !37
  %add = add i64 %mul, 1442695040888963407, !dbg !37
  store i64 %add, ptr %x, align 8, !dbg !37, !tbaa !7
  %x4 = load i64, ptr %x, align 8, !dbg !37, !tbaa !7
  %lt = icmp slt i64 %x4, 0, !dbg !37
  %lt.i64 = zext i1 %lt to i64, !dbg !37
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !37
  br i1 %cond5, label %then6, label %else7, !dbg !37

then6:                                            ; preds = %merge
  %x9 = load i64, ptr %x, align 8, !dbg !38, !tbaa !7
  %sub = sub i64 0, %x9, !dbg !38
  store i64 %sub, ptr %x, align 8, !dbg !38, !tbaa !7
  br label %merge8, !dbg !38

else7:                                            ; preds = %merge
  br label %merge8, !dbg !38

merge8:                                           ; preds = %else7, %then6
  %ifval10 = phi i64 [ %sub, %then6 ], [ 0, %else7 ], !dbg !38
  %x11 = load i64, ptr %x, align 8, !dbg !39, !tbaa !7
  ret i64 %x11, !dbg !39
}

define internal i64 @copy_data(i64 %0) !dbg !40 {
entry:
  %src = alloca i64, align 8, !dbg !39
  store i64 %0, ptr %src, align 8, !dbg !39
  %out = alloca i64, align 8, !dbg !44
  %call = call i64 @List.new(), !dbg !44
  store i64 %call, ptr %out, align 8, !dbg !44, !tbaa !7
    #dbg_declare(ptr %out, !42, !DIExpression(), !45)
  %i = alloca i64, align 8, !dbg !46
  store i64 0, ptr %i, align 8, !dbg !46, !tbaa !7
    #dbg_declare(ptr %i, !43, !DIExpression(), !47)
  br label %while.cond, !dbg !48

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !48, !tbaa !7
  %src2 = load i64, ptr %src, align 8, !dbg !48, !tbaa !7
  %tlen = call i64 @__typed_list_len(i64 %src2), !dbg !48
  %lt = icmp slt i64 %i1, %tlen, !dbg !48
  %lt.i64 = zext i1 %lt to i64, !dbg !48
  %cond = trunc i64 %lt.i64 to i1, !dbg !48
  br i1 %cond, label %while.body, label %while.end, !dbg !48

while.body:                                       ; preds = %while.cond
  %out3 = load i64, ptr %out, align 8, !dbg !48, !tbaa !7
  %src4 = load i64, ptr %src, align 8, !dbg !48, !tbaa !7
  %i5 = load i64, ptr %i, align 8, !dbg !48, !tbaa !7
  %call6 = call i64 @List.get(i64 %src4, i64 %i5), !dbg !48
  %call7 = call i64 @List.push(i64 %out3, i64 %call6), !dbg !48
  %i8 = load i64, ptr %i, align 8, !dbg !49, !tbaa !7
  %add = add i64 %i8, 1, !dbg !49
  store i64 %add, ptr %i, align 8, !dbg !49, !tbaa !7
  br label %while.cond, !dbg !49

while.end:                                        ; preds = %while.cond
  %out9 = load i64, ptr %out, align 8, !dbg !50, !tbaa !7
  ret i64 %out9, !dbg !50
}

declare i64 @__typed_list_len(i64)

declare i64 @List.get(i64, i64)

define i64 @generate_input(i64 %0, i64 %1, i64 %2) !dbg !51 {
entry:
  %config = alloca i64, align 8, !dbg !50
  store i64 %0, ptr %config, align 8, !dbg !50
  %target = alloca i64, align 8, !dbg !50
  store i64 %1, ptr %target, align 8, !dbg !50
  %seed = alloca i64, align 8, !dbg !50
  store i64 %2, ptr %seed, align 8, !dbg !50
  %rng = alloca i64, align 8, !dbg !61
  %seed1 = load i64, ptr %seed, align 8, !dbg !61, !tbaa !7
  store i64 %seed1, ptr %rng, align 8, !dbg !61, !tbaa !7
    #dbg_declare(ptr %rng, !53, !DIExpression(), !62)
  %rng2 = load i64, ptr %rng, align 8, !dbg !61, !tbaa !7
  %eq = icmp eq i64 %rng2, 0, !dbg !61
  %eq.i64 = zext i1 %eq to i64, !dbg !61
  %cond = trunc i64 %eq.i64 to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  %config3 = load i64, ptr %config, align 8, !dbg !63, !tbaa !7
  %s.ptr = inttoptr i64 %config3 to ptr, !dbg !63
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !63
  %seed4 = load i64, ptr %field, align 8, !dbg !63
  store i64 %seed4, ptr %rng, align 8, !dbg !63, !tbaa !7
  br label %merge, !dbg !63

else:                                             ; preds = %entry
  br label %merge, !dbg !63

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %seed4, %then ], [ 0, %else ], !dbg !63
  %rng5 = load i64, ptr %rng, align 8, !dbg !63, !tbaa !7
  %eq6 = icmp eq i64 %rng5, 0, !dbg !63
  %eq.i647 = zext i1 %eq6 to i64, !dbg !63
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !63
  br i1 %cond8, label %then9, label %else10, !dbg !63

then9:                                            ; preds = %merge
  store i64 1, ptr %rng, align 8, !dbg !64, !tbaa !7
  br label %merge11, !dbg !64

else10:                                           ; preds = %merge
  br label %merge11, !dbg !64

merge11:                                          ; preds = %else10, %then9
  %ifval12 = phi i64 [ 1, %then9 ], [ 0, %else10 ], !dbg !64
  %rng13 = load i64, ptr %rng, align 8, !dbg !65, !tbaa !7
  %call = call i64 @next_seed(i64 %rng13), !dbg !65
  store i64 %call, ptr %rng, align 8, !dbg !65, !tbaa !7
  %sz = alloca i64, align 8, !dbg !66
  %rng14 = load i64, ptr %rng, align 8, !dbg !66, !tbaa !7
  %rem = srem i64 %rng14, 121, !dbg !66
  %add = add i64 %rem, 8, !dbg !66
  store i64 %add, ptr %sz, align 8, !dbg !66, !tbaa !7
    #dbg_declare(ptr %sz, !54, !DIExpression(), !67)
  %sz15 = load i64, ptr %sz, align 8, !dbg !66, !tbaa !7
  %lt = icmp slt i64 %sz15, 0, !dbg !66
  %lt.i64 = zext i1 %lt to i64, !dbg !66
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !66
  br i1 %cond16, label %then17, label %else18, !dbg !66

then17:                                           ; preds = %merge11
  %sz20 = load i64, ptr %sz, align 8, !dbg !68, !tbaa !7
  %sub = sub i64 0, %sz20, !dbg !68
  store i64 %sub, ptr %sz, align 8, !dbg !68, !tbaa !7
  br label %merge19, !dbg !68

else18:                                           ; preds = %merge11
  br label %merge19, !dbg !68

merge19:                                          ; preds = %else18, %then17
  %ifval21 = phi i64 [ %sub, %then17 ], [ 0, %else18 ], !dbg !68
  %i = alloca i64, align 8, !dbg !69
  store i64 0, ptr %i, align 8, !dbg !69, !tbaa !7
    #dbg_declare(ptr %i, !55, !DIExpression(), !70)
  br label %while.cond, !dbg !71

while.cond:                                       ; preds = %merge70, %merge19
  %i22 = load i64, ptr %i, align 8, !dbg !71, !tbaa !7
  %target23 = load i64, ptr %target, align 8, !dbg !71, !tbaa !7
  %s.ptr24 = inttoptr i64 %target23 to ptr, !dbg !71
  %field25 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !71
  %constraints = load i64, ptr %field25, align 8, !dbg !71
  %call26 = call i64 @List.len(i64 %constraints), !dbg !71
  %lt27 = icmp slt i64 %i22, %call26, !dbg !71
  %lt.i6428 = zext i1 %lt27 to i64, !dbg !71
  %cond29 = trunc i64 %lt.i6428 to i1, !dbg !71
  br i1 %cond29, label %while.body, label %while.end, !dbg !71

while.body:                                       ; preds = %while.cond
  %target30 = load i64, ptr %target, align 8, !dbg !72, !tbaa !7
  %s.ptr31 = inttoptr i64 %target30 to ptr, !dbg !72
  %field32 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 2, !dbg !72
  %constraints33 = load i64, ptr %field32, align 8, !dbg !72
  %i34 = load i64, ptr %i, align 8, !dbg !72, !tbaa !7
  %call35 = call i64 @List.get(i64 %constraints33, i64 %i34), !dbg !72
  %c = alloca i64, align 8, !dbg !72
  store i64 %call35, ptr %c, align 8, !dbg !72
    #dbg_declare(ptr %c, !56, !DIExpression(), !73)
  %fget = call i64 @FuzzConstraint.__field_get_kind(i64 %call35), !dbg !72
  %eq36 = icmp eq i64 %fget, 3, !dbg !72
  %eq.i6437 = zext i1 %eq36 to i64, !dbg !72
  %cond38 = trunc i64 %eq.i6437 to i1, !dbg !72
  br i1 %cond38, label %then39, label %else40, !dbg !72

while.end:                                        ; preds = %while.cond
  %sz75 = load i64, ptr %sz, align 8, !dbg !74, !tbaa !7
  %lt76 = icmp slt i64 %sz75, 0, !dbg !74
  %lt.i6477 = zext i1 %lt76 to i64, !dbg !74
  %cond78 = trunc i64 %lt.i6477 to i1, !dbg !74
  br i1 %cond78, label %then79, label %else80, !dbg !74

then39:                                           ; preds = %while.body
  %max_v = alloca i64, align 8, !dbg !75
  %fget42 = call i64 @FuzzConstraint.__field_get_value_int(i64 %call35), !dbg !75
  store i64 %fget42, ptr %max_v, align 8, !dbg !75, !tbaa !7
    #dbg_declare(ptr %max_v, !57, !DIExpression(), !76)
  %max_v43 = load i64, ptr %max_v, align 8, !dbg !75, !tbaa !7
  %lt44 = icmp slt i64 %max_v43, 0, !dbg !75
  %lt.i6445 = zext i1 %lt44 to i64, !dbg !75
  %cond46 = trunc i64 %lt.i6445 to i1, !dbg !75
  br i1 %cond46, label %then47, label %else48, !dbg !75

else40:                                           ; preds = %while.body
  br label %merge41, !dbg !77

merge41:                                          ; preds = %else40, %merge56
  %ifval59 = phi i64 [ %ifval58, %merge56 ], [ 0, %else40 ], !dbg !77
  %fget60 = call i64 @FuzzConstraint.__field_get_kind(i64 %call35), !dbg !77
  %eq61 = icmp eq i64 %fget60, 2, !dbg !77
  %eq.i6462 = zext i1 %eq61 to i64, !dbg !77
  %and.l = trunc i64 %eq.i6462 to i1, !dbg !77
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !77

then47:                                           ; preds = %then39
  store i64 0, ptr %max_v, align 8, !dbg !78, !tbaa !7
  br label %merge49, !dbg !78

else48:                                           ; preds = %then39
  br label %merge49, !dbg !78

merge49:                                          ; preds = %else48, %then47
  %ifval50 = phi i64 [ 0, %then47 ], [ 0, %else48 ], !dbg !78
  %sz51 = load i64, ptr %sz, align 8, !dbg !78, !tbaa !7
  %max_v52 = load i64, ptr %max_v, align 8, !dbg !78, !tbaa !7
  %gt = icmp sgt i64 %sz51, %max_v52, !dbg !78
  %gt.i64 = zext i1 %gt to i64, !dbg !78
  %cond53 = trunc i64 %gt.i64 to i1, !dbg !78
  br i1 %cond53, label %then54, label %else55, !dbg !78

then54:                                           ; preds = %merge49
  %max_v57 = load i64, ptr %max_v, align 8, !dbg !77, !tbaa !7
  store i64 %max_v57, ptr %sz, align 8, !dbg !77, !tbaa !7
  br label %merge56, !dbg !77

else55:                                           ; preds = %merge49
  br label %merge56, !dbg !77

merge56:                                          ; preds = %else55, %then54
  %ifval58 = phi i64 [ %max_v57, %then54 ], [ 0, %else55 ], !dbg !77
  br label %merge41, !dbg !77

and.rhs:                                          ; preds = %merge41
  %sz63 = load i64, ptr %sz, align 8, !dbg !77, !tbaa !7
  %fget64 = call i64 @FuzzConstraint.__field_get_value_int(i64 %call35), !dbg !77
  %lt65 = icmp slt i64 %sz63, %fget64, !dbg !77
  %lt.i6466 = zext i1 %lt65 to i64, !dbg !77
  %and.r = trunc i64 %lt.i6466 to i1, !dbg !77
  br label %and.merge, !dbg !77

and.merge:                                        ; preds = %and.rhs, %merge41
  %and = phi i64 [ 0, %merge41 ], [ %lt.i6466, %and.rhs ], !dbg !77
  %cond67 = trunc i64 %and to i1, !dbg !77
  br i1 %cond67, label %then68, label %else69, !dbg !77

then68:                                           ; preds = %and.merge
  %fget71 = call i64 @FuzzConstraint.__field_get_value_int(i64 %call35), !dbg !79
  store i64 %fget71, ptr %sz, align 8, !dbg !79, !tbaa !7
  br label %merge70, !dbg !79

else69:                                           ; preds = %and.merge
  br label %merge70, !dbg !79

merge70:                                          ; preds = %else69, %then68
  %ifval72 = phi i64 [ %fget71, %then68 ], [ 0, %else69 ], !dbg !79
  %i73 = load i64, ptr %i, align 8, !dbg !74, !tbaa !7
  %add74 = add i64 %i73, 1, !dbg !74
  store i64 %add74, ptr %i, align 8, !dbg !74, !tbaa !7
  br label %while.cond, !dbg !74

then79:                                           ; preds = %while.end
  store i64 0, ptr %sz, align 8, !dbg !80, !tbaa !7
  br label %merge81, !dbg !80

else80:                                           ; preds = %while.end
  br label %merge81, !dbg !80

merge81:                                          ; preds = %else80, %then79
  %ifval82 = phi i64 [ 0, %then79 ], [ 0, %else80 ], !dbg !80
  %data = alloca i64, align 8, !dbg !81
  %call83 = call i64 @List.new(), !dbg !81
  store i64 %call83, ptr %data, align 8, !dbg !81, !tbaa !7
    #dbg_declare(ptr %data, !58, !DIExpression(), !82)
  %j = alloca i64, align 8, !dbg !83
  store i64 0, ptr %j, align 8, !dbg !83, !tbaa !7
    #dbg_declare(ptr %j, !59, !DIExpression(), !84)
  br label %while.cond84, !dbg !85

while.cond84:                                     ; preds = %merge102, %merge81
  %j87 = load i64, ptr %j, align 8, !dbg !85, !tbaa !7
  %sz88 = load i64, ptr %sz, align 8, !dbg !85, !tbaa !7
  %lt89 = icmp slt i64 %j87, %sz88, !dbg !85
  %lt.i6490 = zext i1 %lt89 to i64, !dbg !85
  %cond91 = trunc i64 %lt.i6490 to i1, !dbg !85
  br i1 %cond91, label %while.body85, label %while.end86, !dbg !85

while.body85:                                     ; preds = %while.cond84
  %rng92 = load i64, ptr %rng, align 8, !dbg !86, !tbaa !7
  %call93 = call i64 @next_seed(i64 %rng92), !dbg !86
  store i64 %call93, ptr %rng, align 8, !dbg !86, !tbaa !7
  %bv = alloca i64, align 8, !dbg !87
  %rng94 = load i64, ptr %rng, align 8, !dbg !87, !tbaa !7
  %rem95 = srem i64 %rng94, 256, !dbg !87
  store i64 %rem95, ptr %bv, align 8, !dbg !87, !tbaa !7
    #dbg_declare(ptr %bv, !60, !DIExpression(), !88)
  %bv96 = load i64, ptr %bv, align 8, !dbg !87, !tbaa !7
  %lt97 = icmp slt i64 %bv96, 0, !dbg !87
  %lt.i6498 = zext i1 %lt97 to i64, !dbg !87
  %cond99 = trunc i64 %lt.i6498 to i1, !dbg !87
  br i1 %cond99, label %then100, label %else101, !dbg !87

while.end86:                                      ; preds = %while.cond84
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !89
  %data111 = load i64, ptr %data, align 8, !dbg !89, !tbaa !7
  %field112 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !89
  store i64 %data111, ptr %field112, align 8, !dbg !89
  %sz113 = load i64, ptr %sz, align 8, !dbg !89, !tbaa !7
  %field114 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !89
  store i64 %sz113, ptr %field114, align 8, !dbg !89
  %field115 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !89
  store i64 0, ptr %field115, align 8, !dbg !89
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !89
  ret i64 %struct.i64, !dbg !89

then100:                                          ; preds = %while.body85
  %bv103 = load i64, ptr %bv, align 8, !dbg !90, !tbaa !7
  %sub104 = sub i64 0, %bv103, !dbg !90
  store i64 %sub104, ptr %bv, align 8, !dbg !90, !tbaa !7
  br label %merge102, !dbg !90

else101:                                          ; preds = %while.body85
  br label %merge102, !dbg !90

merge102:                                         ; preds = %else101, %then100
  %ifval105 = phi i64 [ %sub104, %then100 ], [ 0, %else101 ], !dbg !90
  %data106 = load i64, ptr %data, align 8, !dbg !90, !tbaa !7
  %bv107 = load i64, ptr %bv, align 8, !dbg !90, !tbaa !7
  %call108 = call i64 @List.push(i64 %data106, i64 %bv107), !dbg !90
  %j109 = load i64, ptr %j, align 8, !dbg !91, !tbaa !7
  %add110 = add i64 %j109, 1, !dbg !91
  store i64 %add110, ptr %j, align 8, !dbg !91, !tbaa !7
  br label %while.cond84, !dbg !91
}

declare i64 @List.len(i64)

define i64 @mutate_input(i64 %0, i64 %1) !dbg !92 {
entry:
  %input = alloca i64, align 8, !dbg !89
  store i64 %0, ptr %input, align 8, !dbg !89
  %seed = alloca i64, align 8, !dbg !89
  store i64 %1, ptr %seed, align 8, !dbg !89
  %rng = alloca i64, align 8, !dbg !112
  %seed1 = load i64, ptr %seed, align 8, !dbg !112, !tbaa !7
  store i64 %seed1, ptr %rng, align 8, !dbg !112, !tbaa !7
    #dbg_declare(ptr %rng, !94, !DIExpression(), !113)
  %rng2 = load i64, ptr %rng, align 8, !dbg !112, !tbaa !7
  %eq = icmp eq i64 %rng2, 0, !dbg !112
  %eq.i64 = zext i1 %eq to i64, !dbg !112
  %cond = trunc i64 %eq.i64 to i1, !dbg !112
  br i1 %cond, label %then, label %else, !dbg !112

then:                                             ; preds = %entry
  store i64 1, ptr %rng, align 8, !dbg !114, !tbaa !7
  br label %merge, !dbg !114

else:                                             ; preds = %entry
  br label %merge, !dbg !114

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !114
  %rng3 = load i64, ptr %rng, align 8, !dbg !115, !tbaa !7
  %call = call i64 @next_seed(i64 %rng3), !dbg !115
  store i64 %call, ptr %rng, align 8, !dbg !115, !tbaa !7
  %strategy = alloca i64, align 8, !dbg !116
  %rng4 = load i64, ptr %rng, align 8, !dbg !116, !tbaa !7
  %rem = srem i64 %rng4, 4, !dbg !116
  store i64 %rem, ptr %strategy, align 8, !dbg !116, !tbaa !7
    #dbg_declare(ptr %strategy, !95, !DIExpression(), !117)
  %strategy5 = load i64, ptr %strategy, align 8, !dbg !116, !tbaa !7
  %lt = icmp slt i64 %strategy5, 0, !dbg !116
  %lt.i64 = zext i1 %lt to i64, !dbg !116
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !116
  br i1 %cond6, label %then7, label %else8, !dbg !116

then7:                                            ; preds = %merge
  %strategy10 = load i64, ptr %strategy, align 8, !dbg !118, !tbaa !7
  %sub = sub i64 0, %strategy10, !dbg !118
  store i64 %sub, ptr %strategy, align 8, !dbg !118, !tbaa !7
  br label %merge9, !dbg !118

else8:                                            ; preds = %merge
  br label %merge9, !dbg !118

merge9:                                           ; preds = %else8, %then7
  %ifval11 = phi i64 [ %sub, %then7 ], [ 0, %else8 ], !dbg !118
  %orig = alloca i64, align 8, !dbg !119
  %input12 = load i64, ptr %input, align 8, !dbg !119, !tbaa !7
  %s.ptr = inttoptr i64 %input12 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !119
  %data = load i64, ptr %field, align 8, !dbg !119
  %call13 = call i64 @copy_data(i64 %data), !dbg !119
  store i64 %call13, ptr %orig, align 8, !dbg !119, !tbaa !7
    #dbg_declare(ptr %orig, !96, !DIExpression(), !120)
  %gen = alloca i64, align 8, !dbg !121
  %input14 = load i64, ptr %input, align 8, !dbg !121, !tbaa !7
  %s.ptr15 = inttoptr i64 %input14 to ptr, !dbg !121
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !121
  %generation = load i64, ptr %field16, align 8, !dbg !121
  %add = add i64 %generation, 1, !dbg !121
  store i64 %add, ptr %gen, align 8, !dbg !121, !tbaa !7
    #dbg_declare(ptr %gen, !97, !DIExpression(), !122)
  %strategy17 = load i64, ptr %strategy, align 8, !dbg !121, !tbaa !7
  %eq18 = icmp eq i64 %strategy17, 0, !dbg !121
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !121
  %and.l = trunc i64 %eq.i6419 to i1, !dbg !121
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !121

and.rhs:                                          ; preds = %merge9
  %orig20 = load i64, ptr %orig, align 8, !dbg !121, !tbaa !7
  %call21 = call i64 @List.len(i64 %orig20), !dbg !121
  %gt = icmp sgt i64 %call21, 0, !dbg !121
  %gt.i64 = zext i1 %gt to i64, !dbg !121
  %and.r = trunc i64 %gt.i64 to i1, !dbg !121
  br label %and.merge, !dbg !121

and.merge:                                        ; preds = %and.rhs, %merge9
  %and = phi i64 [ 0, %merge9 ], [ %gt.i64, %and.rhs ], !dbg !121
  %cond22 = trunc i64 %and to i1, !dbg !121
  br i1 %cond22, label %then23, label %else24, !dbg !121

then23:                                           ; preds = %and.merge
  %rng26 = load i64, ptr %rng, align 8, !dbg !123, !tbaa !7
  %call27 = call i64 @next_seed(i64 %rng26), !dbg !123
  store i64 %call27, ptr %rng, align 8, !dbg !123, !tbaa !7
  %pos = alloca i64, align 8, !dbg !124
  %rng28 = load i64, ptr %rng, align 8, !dbg !124, !tbaa !7
  %orig29 = load i64, ptr %orig, align 8, !dbg !124, !tbaa !7
  %call30 = call i64 @List.len(i64 %orig29), !dbg !124
  %rem31 = srem i64 %rng28, %call30, !dbg !124
  store i64 %rem31, ptr %pos, align 8, !dbg !124, !tbaa !7
    #dbg_declare(ptr %pos, !98, !DIExpression(), !125)
  %pos32 = load i64, ptr %pos, align 8, !dbg !124, !tbaa !7
  %lt33 = icmp slt i64 %pos32, 0, !dbg !124
  %lt.i6434 = zext i1 %lt33 to i64, !dbg !124
  %cond35 = trunc i64 %lt.i6434 to i1, !dbg !124
  br i1 %cond35, label %then36, label %else37, !dbg !124

else24:                                           ; preds = %and.merge
  %strategy80 = load i64, ptr %strategy, align 8, !dbg !126, !tbaa !7
  %eq81 = icmp eq i64 %strategy80, 1, !dbg !126
  %eq.i6482 = zext i1 %eq81 to i64, !dbg !126
  %cond83 = trunc i64 %eq.i6482 to i1, !dbg !126
  br i1 %cond83, label %then84, label %else85, !dbg !126

merge25:                                          ; preds = %merge86
  %struct292 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !127
  %orig293 = load i64, ptr %orig, align 8, !dbg !127, !tbaa !7
  %field294 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct292, i32 0, i32 0, !dbg !127
  store i64 %orig293, ptr %field294, align 8, !dbg !127
  %orig295 = load i64, ptr %orig, align 8, !dbg !127, !tbaa !7
  %call296 = call i64 @List.len(i64 %orig295), !dbg !127
  %field297 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct292, i32 0, i32 1, !dbg !127
  store i64 %call296, ptr %field297, align 8, !dbg !127
  %gen298 = load i64, ptr %gen, align 8, !dbg !127, !tbaa !7
  %field299 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct292, i32 0, i32 2, !dbg !127
  store i64 %gen298, ptr %field299, align 8, !dbg !127
  %struct.i64300 = ptrtoint ptr %struct292 to i64, !dbg !127
  ret i64 %struct.i64300, !dbg !127

then36:                                           ; preds = %then23
  %pos39 = load i64, ptr %pos, align 8, !dbg !128, !tbaa !7
  %sub40 = sub i64 0, %pos39, !dbg !128
  store i64 %sub40, ptr %pos, align 8, !dbg !128, !tbaa !7
  br label %merge38, !dbg !128

else37:                                           ; preds = %then23
  br label %merge38, !dbg !128

merge38:                                          ; preds = %else37, %then36
  %ifval41 = phi i64 [ %sub40, %then36 ], [ 0, %else37 ], !dbg !128
  %result = alloca i64, align 8, !dbg !129
  %call42 = call i64 @List.new(), !dbg !129
  store i64 %call42, ptr %result, align 8, !dbg !129, !tbaa !7
    #dbg_declare(ptr %result, !99, !DIExpression(), !130)
  %k = alloca i64, align 8, !dbg !131
  store i64 0, ptr %k, align 8, !dbg !131, !tbaa !7
    #dbg_declare(ptr %k, !100, !DIExpression(), !132)
  br label %while.cond, !dbg !133

while.cond:                                       ; preds = %merge56, %merge38
  %k43 = load i64, ptr %k, align 8, !dbg !133, !tbaa !7
  %orig44 = load i64, ptr %orig, align 8, !dbg !133, !tbaa !7
  %call45 = call i64 @List.len(i64 %orig44), !dbg !133
  %lt46 = icmp slt i64 %k43, %call45, !dbg !133
  %lt.i6447 = zext i1 %lt46 to i64, !dbg !133
  %cond48 = trunc i64 %lt.i6447 to i1, !dbg !133
  br i1 %cond48, label %while.body, label %while.end, !dbg !133

while.body:                                       ; preds = %while.cond
  %k49 = load i64, ptr %k, align 8, !dbg !133, !tbaa !7
  %pos50 = load i64, ptr %pos, align 8, !dbg !133, !tbaa !7
  %eq51 = icmp eq i64 %k49, %pos50, !dbg !133
  %eq.i6452 = zext i1 %eq51 to i64, !dbg !133
  %cond53 = trunc i64 %eq.i6452 to i1, !dbg !133
  br i1 %cond53, label %then54, label %else55, !dbg !133

while.end:                                        ; preds = %while.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !126
  %result73 = load i64, ptr %result, align 8, !dbg !126, !tbaa !7
  %field74 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !126
  store i64 %result73, ptr %field74, align 8, !dbg !126
  %result75 = load i64, ptr %result, align 8, !dbg !126, !tbaa !7
  %call76 = call i64 @List.len(i64 %result75), !dbg !126
  %field77 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !126
  store i64 %call76, ptr %field77, align 8, !dbg !126
  %gen78 = load i64, ptr %gen, align 8, !dbg !126, !tbaa !7
  %field79 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !126
  store i64 %gen78, ptr %field79, align 8, !dbg !126
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !126
  ret i64 %struct.i64, !dbg !126

then54:                                           ; preds = %while.body
  %flipped = alloca i64, align 8, !dbg !134
  %orig57 = load i64, ptr %orig, align 8, !dbg !134, !tbaa !7
  %pos58 = load i64, ptr %pos, align 8, !dbg !134, !tbaa !7
  %call59 = call i64 @List.get(i64 %orig57, i64 %pos58), !dbg !134
  %add60 = add i64 %call59, 1, !dbg !134
  %rem61 = srem i64 %add60, 256, !dbg !134
  store i64 %rem61, ptr %flipped, align 8, !dbg !134, !tbaa !7
    #dbg_declare(ptr %flipped, !101, !DIExpression(), !135)
  %result62 = load i64, ptr %result, align 8, !dbg !134, !tbaa !7
  %flipped63 = load i64, ptr %flipped, align 8, !dbg !134, !tbaa !7
  %call64 = call i64 @List.push(i64 %result62, i64 %flipped63), !dbg !134
  br label %merge56, !dbg !134

else55:                                           ; preds = %while.body
  %result65 = load i64, ptr %result, align 8, !dbg !134, !tbaa !7
  %orig66 = load i64, ptr %orig, align 8, !dbg !134, !tbaa !7
  %k67 = load i64, ptr %k, align 8, !dbg !134, !tbaa !7
  %call68 = call i64 @List.get(i64 %orig66, i64 %k67), !dbg !134
  %call69 = call i64 @List.push(i64 %result65, i64 %call68), !dbg !134
  br label %merge56, !dbg !134

merge56:                                          ; preds = %else55, %then54
  %ifval70 = phi i64 [ %call64, %then54 ], [ %call69, %else55 ], !dbg !134
  %k71 = load i64, ptr %k, align 8, !dbg !136, !tbaa !7
  %add72 = add i64 %k71, 1, !dbg !136
  store i64 %add72, ptr %k, align 8, !dbg !136, !tbaa !7
  br label %while.cond, !dbg !136

then84:                                           ; preds = %else24
  %rng87 = load i64, ptr %rng, align 8, !dbg !137, !tbaa !7
  %call88 = call i64 @next_seed(i64 %rng87), !dbg !137
  store i64 %call88, ptr %rng, align 8, !dbg !137, !tbaa !7
  %pos89 = alloca i64, align 8, !dbg !138
  %rng90 = load i64, ptr %rng, align 8, !dbg !138, !tbaa !7
  %orig91 = load i64, ptr %orig, align 8, !dbg !138, !tbaa !7
  %call92 = call i64 @List.len(i64 %orig91), !dbg !138
  %add93 = add i64 %call92, 1, !dbg !138
  %rem94 = srem i64 %rng90, %add93, !dbg !138
  store i64 %rem94, ptr %pos89, align 8, !dbg !138, !tbaa !7
    #dbg_declare(ptr %pos89, !102, !DIExpression(), !139)
  %pos95 = load i64, ptr %pos89, align 8, !dbg !138, !tbaa !7
  %lt96 = icmp slt i64 %pos95, 0, !dbg !138
  %lt.i6497 = zext i1 %lt96 to i64, !dbg !138
  %cond98 = trunc i64 %lt.i6497 to i1, !dbg !138
  br i1 %cond98, label %then99, label %else100, !dbg !138

else85:                                           ; preds = %else24
  %strategy172 = load i64, ptr %strategy, align 8, !dbg !140, !tbaa !7
  %eq173 = icmp eq i64 %strategy172, 2, !dbg !140
  %eq.i64174 = zext i1 %eq173 to i64, !dbg !140
  %and.l175 = trunc i64 %eq.i64174 to i1, !dbg !140
  br i1 %and.l175, label %and.rhs176, label %and.merge177, !dbg !140

merge86:                                          ; preds = %merge187
  br label %merge25, !dbg !141

then99:                                           ; preds = %then84
  %pos102 = load i64, ptr %pos89, align 8, !dbg !142, !tbaa !7
  %sub103 = sub i64 0, %pos102, !dbg !142
  store i64 %sub103, ptr %pos89, align 8, !dbg !142, !tbaa !7
  br label %merge101, !dbg !142

else100:                                          ; preds = %then84
  br label %merge101, !dbg !142

merge101:                                         ; preds = %else100, %then99
  %ifval104 = phi i64 [ %sub103, %then99 ], [ 0, %else100 ], !dbg !142
  %rng105 = load i64, ptr %rng, align 8, !dbg !143, !tbaa !7
  %call106 = call i64 @next_seed(i64 %rng105), !dbg !143
  store i64 %call106, ptr %rng, align 8, !dbg !143, !tbaa !7
  %nb = alloca i64, align 8, !dbg !144
  %rng107 = load i64, ptr %rng, align 8, !dbg !144, !tbaa !7
  %rem108 = srem i64 %rng107, 256, !dbg !144
  store i64 %rem108, ptr %nb, align 8, !dbg !144, !tbaa !7
    #dbg_declare(ptr %nb, !103, !DIExpression(), !145)
  %nb109 = load i64, ptr %nb, align 8, !dbg !144, !tbaa !7
  %lt110 = icmp slt i64 %nb109, 0, !dbg !144
  %lt.i64111 = zext i1 %lt110 to i64, !dbg !144
  %cond112 = trunc i64 %lt.i64111 to i1, !dbg !144
  br i1 %cond112, label %then113, label %else114, !dbg !144

then113:                                          ; preds = %merge101
  %nb116 = load i64, ptr %nb, align 8, !dbg !146, !tbaa !7
  %sub117 = sub i64 0, %nb116, !dbg !146
  store i64 %sub117, ptr %nb, align 8, !dbg !146, !tbaa !7
  br label %merge115, !dbg !146

else114:                                          ; preds = %merge101
  br label %merge115, !dbg !146

merge115:                                         ; preds = %else114, %then113
  %ifval118 = phi i64 [ %sub117, %then113 ], [ 0, %else114 ], !dbg !146
  %result119 = alloca i64, align 8, !dbg !147
  %call120 = call i64 @List.new(), !dbg !147
  store i64 %call120, ptr %result119, align 8, !dbg !147, !tbaa !7
    #dbg_declare(ptr %result119, !104, !DIExpression(), !148)
  %k121 = alloca i64, align 8, !dbg !149
  store i64 0, ptr %k121, align 8, !dbg !149, !tbaa !7
    #dbg_declare(ptr %k121, !105, !DIExpression(), !150)
  br label %while.cond122, !dbg !151

while.cond122:                                    ; preds = %merge138, %merge115
  %k125 = load i64, ptr %k121, align 8, !dbg !151, !tbaa !7
  %orig126 = load i64, ptr %orig, align 8, !dbg !151, !tbaa !7
  %call127 = call i64 @List.len(i64 %orig126), !dbg !151
  %lt128 = icmp slt i64 %k125, %call127, !dbg !151
  %lt.i64129 = zext i1 %lt128 to i64, !dbg !151
  %cond130 = trunc i64 %lt.i64129 to i1, !dbg !151
  br i1 %cond130, label %while.body123, label %while.end124, !dbg !151

while.body123:                                    ; preds = %while.cond122
  %k131 = load i64, ptr %k121, align 8, !dbg !151, !tbaa !7
  %pos132 = load i64, ptr %pos89, align 8, !dbg !151, !tbaa !7
  %eq133 = icmp eq i64 %k131, %pos132, !dbg !151
  %eq.i64134 = zext i1 %eq133 to i64, !dbg !151
  %cond135 = trunc i64 %eq.i64134 to i1, !dbg !151
  br i1 %cond135, label %then136, label %else137, !dbg !151

while.end124:                                     ; preds = %while.cond122
  %pos150 = load i64, ptr %pos89, align 8, !dbg !152, !tbaa !7
  %orig151 = load i64, ptr %orig, align 8, !dbg !152, !tbaa !7
  %call152 = call i64 @List.len(i64 %orig151), !dbg !152
  %eq153 = icmp eq i64 %pos150, %call152, !dbg !152
  %eq.i64154 = zext i1 %eq153 to i64, !dbg !152
  %cond155 = trunc i64 %eq.i64154 to i1, !dbg !152
  br i1 %cond155, label %then156, label %else157, !dbg !152

then136:                                          ; preds = %while.body123
  %result139 = load i64, ptr %result119, align 8, !dbg !151, !tbaa !7
  %nb140 = load i64, ptr %nb, align 8, !dbg !151, !tbaa !7
  %call141 = call i64 @List.push(i64 %result139, i64 %nb140), !dbg !151
  br label %merge138, !dbg !151

else137:                                          ; preds = %while.body123
  br label %merge138, !dbg !151

merge138:                                         ; preds = %else137, %then136
  %ifval142 = phi i64 [ %call141, %then136 ], [ 0, %else137 ], !dbg !151
  %result143 = load i64, ptr %result119, align 8, !dbg !151, !tbaa !7
  %orig144 = load i64, ptr %orig, align 8, !dbg !151, !tbaa !7
  %k145 = load i64, ptr %k121, align 8, !dbg !151, !tbaa !7
  %call146 = call i64 @List.get(i64 %orig144, i64 %k145), !dbg !151
  %call147 = call i64 @List.push(i64 %result143, i64 %call146), !dbg !151
  %k148 = load i64, ptr %k121, align 8, !dbg !152, !tbaa !7
  %add149 = add i64 %k148, 1, !dbg !152
  store i64 %add149, ptr %k121, align 8, !dbg !152, !tbaa !7
  br label %while.cond122, !dbg !152

then156:                                          ; preds = %while.end124
  %result159 = load i64, ptr %result119, align 8, !dbg !152, !tbaa !7
  %nb160 = load i64, ptr %nb, align 8, !dbg !152, !tbaa !7
  %call161 = call i64 @List.push(i64 %result159, i64 %nb160), !dbg !152
  br label %merge158, !dbg !152

else157:                                          ; preds = %while.end124
  br label %merge158, !dbg !152

merge158:                                         ; preds = %else157, %then156
  %ifval162 = phi i64 [ %call161, %then156 ], [ 0, %else157 ], !dbg !152
  %struct163 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !140
  %result164 = load i64, ptr %result119, align 8, !dbg !140, !tbaa !7
  %field165 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct163, i32 0, i32 0, !dbg !140
  store i64 %result164, ptr %field165, align 8, !dbg !140
  %result166 = load i64, ptr %result119, align 8, !dbg !140, !tbaa !7
  %call167 = call i64 @List.len(i64 %result166), !dbg !140
  %field168 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct163, i32 0, i32 1, !dbg !140
  store i64 %call167, ptr %field168, align 8, !dbg !140
  %gen169 = load i64, ptr %gen, align 8, !dbg !140, !tbaa !7
  %field170 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct163, i32 0, i32 2, !dbg !140
  store i64 %gen169, ptr %field170, align 8, !dbg !140
  %struct.i64171 = ptrtoint ptr %struct163 to i64, !dbg !140
  ret i64 %struct.i64171, !dbg !140

and.rhs176:                                       ; preds = %else85
  %orig178 = load i64, ptr %orig, align 8, !dbg !140, !tbaa !7
  %call179 = call i64 @List.len(i64 %orig178), !dbg !140
  %gt180 = icmp sgt i64 %call179, 1, !dbg !140
  %gt.i64181 = zext i1 %gt180 to i64, !dbg !140
  %and.r182 = trunc i64 %gt.i64181 to i1, !dbg !140
  br label %and.merge177, !dbg !140

and.merge177:                                     ; preds = %and.rhs176, %else85
  %and183 = phi i64 [ 0, %else85 ], [ %gt.i64181, %and.rhs176 ], !dbg !140
  %cond184 = trunc i64 %and183 to i1, !dbg !140
  br i1 %cond184, label %then185, label %else186, !dbg !140

then185:                                          ; preds = %and.merge177
  %rng188 = load i64, ptr %rng, align 8, !dbg !153, !tbaa !7
  %call189 = call i64 @next_seed(i64 %rng188), !dbg !153
  store i64 %call189, ptr %rng, align 8, !dbg !153, !tbaa !7
  %pos190 = alloca i64, align 8, !dbg !154
  %rng191 = load i64, ptr %rng, align 8, !dbg !154, !tbaa !7
  %orig192 = load i64, ptr %orig, align 8, !dbg !154, !tbaa !7
  %call193 = call i64 @List.len(i64 %orig192), !dbg !154
  %rem194 = srem i64 %rng191, %call193, !dbg !154
  store i64 %rem194, ptr %pos190, align 8, !dbg !154, !tbaa !7
    #dbg_declare(ptr %pos190, !106, !DIExpression(), !155)
  %pos195 = load i64, ptr %pos190, align 8, !dbg !154, !tbaa !7
  %lt196 = icmp slt i64 %pos195, 0, !dbg !154
  %lt.i64197 = zext i1 %lt196 to i64, !dbg !154
  %cond198 = trunc i64 %lt.i64197 to i1, !dbg !154
  br i1 %cond198, label %then199, label %else200, !dbg !154

else186:                                          ; preds = %and.merge177
  %orig240 = load i64, ptr %orig, align 8, !dbg !156, !tbaa !7
  %call241 = call i64 @List.len(i64 %orig240), !dbg !156
  %ge = icmp sge i64 %call241, 2, !dbg !156
  %ge.i64 = zext i1 %ge to i64, !dbg !156
  %cond242 = trunc i64 %ge.i64 to i1, !dbg !156
  br i1 %cond242, label %then243, label %else244, !dbg !156

merge187:                                         ; preds = %merge245
  br label %merge86, !dbg !141

then199:                                          ; preds = %then185
  %pos202 = load i64, ptr %pos190, align 8, !dbg !157, !tbaa !7
  %sub203 = sub i64 0, %pos202, !dbg !157
  store i64 %sub203, ptr %pos190, align 8, !dbg !157, !tbaa !7
  br label %merge201, !dbg !157

else200:                                          ; preds = %then185
  br label %merge201, !dbg !157

merge201:                                         ; preds = %else200, %then199
  %ifval204 = phi i64 [ %sub203, %then199 ], [ 0, %else200 ], !dbg !157
  %result205 = alloca i64, align 8, !dbg !158
  %call206 = call i64 @List.new(), !dbg !158
  store i64 %call206, ptr %result205, align 8, !dbg !158, !tbaa !7
    #dbg_declare(ptr %result205, !107, !DIExpression(), !159)
  %k207 = alloca i64, align 8, !dbg !160
  store i64 0, ptr %k207, align 8, !dbg !160, !tbaa !7
    #dbg_declare(ptr %k207, !108, !DIExpression(), !161)
  br label %while.cond208, !dbg !162

while.cond208:                                    ; preds = %merge222, %merge201
  %k211 = load i64, ptr %k207, align 8, !dbg !162, !tbaa !7
  %orig212 = load i64, ptr %orig, align 8, !dbg !162, !tbaa !7
  %call213 = call i64 @List.len(i64 %orig212), !dbg !162
  %lt214 = icmp slt i64 %k211, %call213, !dbg !162
  %lt.i64215 = zext i1 %lt214 to i64, !dbg !162
  %cond216 = trunc i64 %lt.i64215 to i1, !dbg !162
  br i1 %cond216, label %while.body209, label %while.end210, !dbg !162

while.body209:                                    ; preds = %while.cond208
  %k217 = load i64, ptr %k207, align 8, !dbg !162, !tbaa !7
  %pos218 = load i64, ptr %pos190, align 8, !dbg !162, !tbaa !7
  %ne = icmp ne i64 %k217, %pos218, !dbg !162
  %ne.i64 = zext i1 %ne to i64, !dbg !162
  %cond219 = trunc i64 %ne.i64 to i1, !dbg !162
  br i1 %cond219, label %then220, label %else221, !dbg !162

while.end210:                                     ; preds = %while.cond208
  %struct231 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !156
  %result232 = load i64, ptr %result205, align 8, !dbg !156, !tbaa !7
  %field233 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct231, i32 0, i32 0, !dbg !156
  store i64 %result232, ptr %field233, align 8, !dbg !156
  %result234 = load i64, ptr %result205, align 8, !dbg !156, !tbaa !7
  %call235 = call i64 @List.len(i64 %result234), !dbg !156
  %field236 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct231, i32 0, i32 1, !dbg !156
  store i64 %call235, ptr %field236, align 8, !dbg !156
  %gen237 = load i64, ptr %gen, align 8, !dbg !156, !tbaa !7
  %field238 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct231, i32 0, i32 2, !dbg !156
  store i64 %gen237, ptr %field238, align 8, !dbg !156
  %struct.i64239 = ptrtoint ptr %struct231 to i64, !dbg !156
  ret i64 %struct.i64239, !dbg !156

then220:                                          ; preds = %while.body209
  %result223 = load i64, ptr %result205, align 8, !dbg !162, !tbaa !7
  %orig224 = load i64, ptr %orig, align 8, !dbg !162, !tbaa !7
  %k225 = load i64, ptr %k207, align 8, !dbg !162, !tbaa !7
  %call226 = call i64 @List.get(i64 %orig224, i64 %k225), !dbg !162
  %call227 = call i64 @List.push(i64 %result223, i64 %call226), !dbg !162
  br label %merge222, !dbg !162

else221:                                          ; preds = %while.body209
  br label %merge222, !dbg !162

merge222:                                         ; preds = %else221, %then220
  %ifval228 = phi i64 [ %call227, %then220 ], [ 0, %else221 ], !dbg !162
  %k229 = load i64, ptr %k207, align 8, !dbg !163, !tbaa !7
  %add230 = add i64 %k229, 1, !dbg !163
  store i64 %add230, ptr %k207, align 8, !dbg !163, !tbaa !7
  br label %while.cond208, !dbg !163

then243:                                          ; preds = %else186
  %half = alloca i64, align 8, !dbg !164
  %orig246 = load i64, ptr %orig, align 8, !dbg !164, !tbaa !7
  %call247 = call i64 @List.len(i64 %orig246), !dbg !164
  %div = sdiv i64 %call247, 2, !dbg !164
  store i64 %div, ptr %half, align 8, !dbg !164, !tbaa !7
    #dbg_declare(ptr %half, !109, !DIExpression(), !165)
  %result248 = alloca i64, align 8, !dbg !166
  %call249 = call i64 @List.new(), !dbg !166
  store i64 %call249, ptr %result248, align 8, !dbg !166, !tbaa !7
    #dbg_declare(ptr %result248, !110, !DIExpression(), !167)
  %k250 = alloca i64, align 8, !dbg !168
  %half251 = load i64, ptr %half, align 8, !dbg !168, !tbaa !7
  store i64 %half251, ptr %k250, align 8, !dbg !168, !tbaa !7
    #dbg_declare(ptr %k250, !111, !DIExpression(), !169)
  br label %while.cond252, !dbg !170

else244:                                          ; preds = %else186
  br label %merge245, !dbg !141

merge245:                                         ; preds = %else244
  br label %merge187, !dbg !141

while.cond252:                                    ; preds = %while.body253, %then243
  %k255 = load i64, ptr %k250, align 8, !dbg !170, !tbaa !7
  %orig256 = load i64, ptr %orig, align 8, !dbg !170, !tbaa !7
  %call257 = call i64 @List.len(i64 %orig256), !dbg !170
  %lt258 = icmp slt i64 %k255, %call257, !dbg !170
  %lt.i64259 = zext i1 %lt258 to i64, !dbg !170
  %cond260 = trunc i64 %lt.i64259 to i1, !dbg !170
  br i1 %cond260, label %while.body253, label %while.end254, !dbg !170

while.body253:                                    ; preds = %while.cond252
  %result261 = load i64, ptr %result248, align 8, !dbg !170, !tbaa !7
  %orig262 = load i64, ptr %orig, align 8, !dbg !170, !tbaa !7
  %k263 = load i64, ptr %k250, align 8, !dbg !170, !tbaa !7
  %call264 = call i64 @List.get(i64 %orig262, i64 %k263), !dbg !170
  %call265 = call i64 @List.push(i64 %result261, i64 %call264), !dbg !170
  %k266 = load i64, ptr %k250, align 8, !dbg !171, !tbaa !7
  %add267 = add i64 %k266, 1, !dbg !171
  store i64 %add267, ptr %k250, align 8, !dbg !171, !tbaa !7
  br label %while.cond252, !dbg !171

while.end254:                                     ; preds = %while.cond252
  store i64 0, ptr %k250, align 8, !dbg !172, !tbaa !7
  br label %while.cond268, !dbg !173

while.cond268:                                    ; preds = %while.body269, %while.end254
  %k271 = load i64, ptr %k250, align 8, !dbg !173, !tbaa !7
  %half272 = load i64, ptr %half, align 8, !dbg !173, !tbaa !7
  %lt273 = icmp slt i64 %k271, %half272, !dbg !173
  %lt.i64274 = zext i1 %lt273 to i64, !dbg !173
  %cond275 = trunc i64 %lt.i64274 to i1, !dbg !173
  br i1 %cond275, label %while.body269, label %while.end270, !dbg !173

while.body269:                                    ; preds = %while.cond268
  %result276 = load i64, ptr %result248, align 8, !dbg !173, !tbaa !7
  %orig277 = load i64, ptr %orig, align 8, !dbg !173, !tbaa !7
  %k278 = load i64, ptr %k250, align 8, !dbg !173, !tbaa !7
  %call279 = call i64 @List.get(i64 %orig277, i64 %k278), !dbg !173
  %call280 = call i64 @List.push(i64 %result276, i64 %call279), !dbg !173
  %k281 = load i64, ptr %k250, align 8, !dbg !174, !tbaa !7
  %add282 = add i64 %k281, 1, !dbg !174
  store i64 %add282, ptr %k250, align 8, !dbg !174, !tbaa !7
  br label %while.cond268, !dbg !174

while.end270:                                     ; preds = %while.cond268
  %struct283 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !141
  %result284 = load i64, ptr %result248, align 8, !dbg !141, !tbaa !7
  %field285 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct283, i32 0, i32 0, !dbg !141
  store i64 %result284, ptr %field285, align 8, !dbg !141
  %result286 = load i64, ptr %result248, align 8, !dbg !141, !tbaa !7
  %call287 = call i64 @List.len(i64 %result286), !dbg !141
  %field288 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct283, i32 0, i32 1, !dbg !141
  store i64 %call287, ptr %field288, align 8, !dbg !141
  %gen289 = load i64, ptr %gen, align 8, !dbg !141, !tbaa !7
  %field290 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct283, i32 0, i32 2, !dbg !141
  store i64 %gen289, ptr %field290, align 8, !dbg !141
  %struct.i64291 = ptrtoint ptr %struct283 to i64, !dbg !141
  ret i64 %struct.i64291, !dbg !141
}

define i64 @shrink_input(i64 %0, i64 %1) !dbg !175 {
entry:
  %input = alloca i64, align 8, !dbg !127
  store i64 %0, ptr %input, align 8, !dbg !127
  %step = alloca i64, align 8, !dbg !127
  store i64 %1, ptr %step, align 8, !dbg !127
  %input1 = load i64, ptr %input, align 8, !dbg !127, !tbaa !7
  %s.ptr = inttoptr i64 %input1 to ptr, !dbg !127
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !127
  %data = load i64, ptr %field, align 8, !dbg !127
  %call = call i64 @List.len(i64 %data), !dbg !127
  %le = icmp sle i64 %call, 1, !dbg !127
  %le.i64 = zext i1 %le to i64, !dbg !127
  %cond = trunc i64 %le.i64 to i1, !dbg !127
  br i1 %cond, label %then, label %else, !dbg !127

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !181
  %input2 = load i64, ptr %input, align 8, !dbg !181, !tbaa !7
  %s.ptr3 = inttoptr i64 %input2 to ptr, !dbg !181
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !181
  %data5 = load i64, ptr %field4, align 8, !dbg !181
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !181
  store i64 %data5, ptr %field6, align 8, !dbg !181
  %input7 = load i64, ptr %input, align 8, !dbg !181, !tbaa !7
  %s.ptr8 = inttoptr i64 %input7 to ptr, !dbg !181
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !181
  %size = load i64, ptr %field9, align 8, !dbg !181
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !181
  store i64 %size, ptr %field10, align 8, !dbg !181
  %input11 = load i64, ptr %input, align 8, !dbg !181, !tbaa !7
  %s.ptr12 = inttoptr i64 %input11 to ptr, !dbg !181
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 2, !dbg !181
  %generation = load i64, ptr %field13, align 8, !dbg !181
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !181
  store i64 %generation, ptr %field14, align 8, !dbg !181
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !181
  ret i64 %struct.i64, !dbg !181

else:                                             ; preds = %entry
  br label %merge, !dbg !181

merge:                                            ; preds = %else
  %remove = alloca i64, align 8, !dbg !182
  %step15 = load i64, ptr %step, align 8, !dbg !182, !tbaa !7
  store i64 %step15, ptr %remove, align 8, !dbg !182, !tbaa !7
    #dbg_declare(ptr %remove, !177, !DIExpression(), !183)
  %remove16 = load i64, ptr %remove, align 8, !dbg !182, !tbaa !7
  %le17 = icmp sle i64 %remove16, 0, !dbg !182
  %le.i6418 = zext i1 %le17 to i64, !dbg !182
  %cond19 = trunc i64 %le.i6418 to i1, !dbg !182
  br i1 %cond19, label %then20, label %else21, !dbg !182

then20:                                           ; preds = %merge
  %input23 = load i64, ptr %input, align 8, !dbg !184, !tbaa !7
  %s.ptr24 = inttoptr i64 %input23 to ptr, !dbg !184
  %field25 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !184
  %data26 = load i64, ptr %field25, align 8, !dbg !184
  %call27 = call i64 @List.len(i64 %data26), !dbg !184
  %div = sdiv i64 %call27, 2, !dbg !184
  store i64 %div, ptr %remove, align 8, !dbg !184, !tbaa !7
  br label %merge22, !dbg !184

else21:                                           ; preds = %merge
  br label %merge22, !dbg !184

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %div, %then20 ], [ 0, %else21 ], !dbg !184
  %remove28 = load i64, ptr %remove, align 8, !dbg !184, !tbaa !7
  %input29 = load i64, ptr %input, align 8, !dbg !184, !tbaa !7
  %s.ptr30 = inttoptr i64 %input29 to ptr, !dbg !184
  %field31 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !184
  %data32 = load i64, ptr %field31, align 8, !dbg !184
  %call33 = call i64 @List.len(i64 %data32), !dbg !184
  %ge = icmp sge i64 %remove28, %call33, !dbg !184
  %ge.i64 = zext i1 %ge to i64, !dbg !184
  %cond34 = trunc i64 %ge.i64 to i1, !dbg !184
  br i1 %cond34, label %then35, label %else36, !dbg !184

then35:                                           ; preds = %merge22
  %input38 = load i64, ptr %input, align 8, !dbg !185, !tbaa !7
  %s.ptr39 = inttoptr i64 %input38 to ptr, !dbg !185
  %field40 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 0, !dbg !185
  %data41 = load i64, ptr %field40, align 8, !dbg !185
  %call42 = call i64 @List.len(i64 %data41), !dbg !185
  %sub = sub i64 %call42, 1, !dbg !185
  store i64 %sub, ptr %remove, align 8, !dbg !185, !tbaa !7
  br label %merge37, !dbg !185

else36:                                           ; preds = %merge22
  br label %merge37, !dbg !185

merge37:                                          ; preds = %else36, %then35
  %ifval43 = phi i64 [ %sub, %then35 ], [ 0, %else36 ], !dbg !185
  %new_size = alloca i64, align 8, !dbg !186
  %input44 = load i64, ptr %input, align 8, !dbg !186, !tbaa !7
  %s.ptr45 = inttoptr i64 %input44 to ptr, !dbg !186
  %field46 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !186
  %data47 = load i64, ptr %field46, align 8, !dbg !186
  %call48 = call i64 @List.len(i64 %data47), !dbg !186
  %remove49 = load i64, ptr %remove, align 8, !dbg !186, !tbaa !7
  %sub50 = sub i64 %call48, %remove49, !dbg !186
  store i64 %sub50, ptr %new_size, align 8, !dbg !186, !tbaa !7
    #dbg_declare(ptr %new_size, !178, !DIExpression(), !187)
  %new_size51 = load i64, ptr %new_size, align 8, !dbg !186, !tbaa !7
  %lt = icmp slt i64 %new_size51, 1, !dbg !186
  %lt.i64 = zext i1 %lt to i64, !dbg !186
  %cond52 = trunc i64 %lt.i64 to i1, !dbg !186
  br i1 %cond52, label %then53, label %else54, !dbg !186

then53:                                           ; preds = %merge37
  store i64 1, ptr %new_size, align 8, !dbg !188, !tbaa !7
  br label %merge55, !dbg !188

else54:                                           ; preds = %merge37
  br label %merge55, !dbg !188

merge55:                                          ; preds = %else54, %then53
  %ifval56 = phi i64 [ 1, %then53 ], [ 0, %else54 ], !dbg !188
  %result = alloca i64, align 8, !dbg !189
  %call57 = call i64 @List.new(), !dbg !189
  store i64 %call57, ptr %result, align 8, !dbg !189, !tbaa !7
    #dbg_declare(ptr %result, !179, !DIExpression(), !190)
  %i = alloca i64, align 8, !dbg !191
  store i64 0, ptr %i, align 8, !dbg !191, !tbaa !7
    #dbg_declare(ptr %i, !180, !DIExpression(), !192)
  br label %while.cond, !dbg !193

while.cond:                                       ; preds = %while.body, %merge55
  %i58 = load i64, ptr %i, align 8, !dbg !193, !tbaa !7
  %new_size59 = load i64, ptr %new_size, align 8, !dbg !193, !tbaa !7
  %lt60 = icmp slt i64 %i58, %new_size59, !dbg !193
  %lt.i6461 = zext i1 %lt60 to i64, !dbg !193
  %cond62 = trunc i64 %lt.i6461 to i1, !dbg !193
  br i1 %cond62, label %while.body, label %while.end, !dbg !193

while.body:                                       ; preds = %while.cond
  %result63 = load i64, ptr %result, align 8, !dbg !193, !tbaa !7
  %input64 = load i64, ptr %input, align 8, !dbg !193, !tbaa !7
  %s.ptr65 = inttoptr i64 %input64 to ptr, !dbg !193
  %field66 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 0, !dbg !193
  %data67 = load i64, ptr %field66, align 8, !dbg !193
  %i68 = load i64, ptr %i, align 8, !dbg !193, !tbaa !7
  %call69 = call i64 @List.get(i64 %data67, i64 %i68), !dbg !193
  %call70 = call i64 @List.push(i64 %result63, i64 %call69), !dbg !193
  %i71 = load i64, ptr %i, align 8, !dbg !194, !tbaa !7
  %add = add i64 %i71, 1, !dbg !194
  store i64 %add, ptr %i, align 8, !dbg !194, !tbaa !7
  br label %while.cond, !dbg !194

while.end:                                        ; preds = %while.cond
  %struct72 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !195
  %result73 = load i64, ptr %result, align 8, !dbg !195, !tbaa !7
  %field74 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct72, i32 0, i32 0, !dbg !195
  store i64 %result73, ptr %field74, align 8, !dbg !195
  %result75 = load i64, ptr %result, align 8, !dbg !195, !tbaa !7
  %call76 = call i64 @List.len(i64 %result75), !dbg !195
  %field77 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct72, i32 0, i32 1, !dbg !195
  store i64 %call76, ptr %field77, align 8, !dbg !195
  %input78 = load i64, ptr %input, align 8, !dbg !195, !tbaa !7
  %s.ptr79 = inttoptr i64 %input78 to ptr, !dbg !195
  %field80 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 2, !dbg !195
  %generation81 = load i64, ptr %field80, align 8, !dbg !195
  %field82 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct72, i32 0, i32 2, !dbg !195
  store i64 %generation81, ptr %field82, align 8, !dbg !195
  %struct.i6483 = ptrtoint ptr %struct72 to i64, !dbg !195
  ret i64 %struct.i6483, !dbg !195
}

define i64 @record_result(i64 %0, i64 %1) !dbg !196 {
entry:
  %corpus = alloca i64, align 8, !dbg !195
  store i64 %0, ptr %corpus, align 8, !dbg !195
  %result = alloca i64, align 8, !dbg !195
  store i64 %1, ptr %result, align 8, !dbg !195
  %result1 = load i64, ptr %result, align 8, !dbg !195, !tbaa !7
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !195
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !195
  %status = load i64, ptr %field, align 8, !dbg !195
  %eq = icmp eq i64 %status, 0, !dbg !195
  %eq.i64 = zext i1 %eq to i64, !dbg !195
  %cond = trunc i64 %eq.i64 to i1, !dbg !195
  br i1 %cond, label %then, label %else, !dbg !195

then:                                             ; preds = %entry
  %corpus2 = load i64, ptr %corpus, align 8, !dbg !197, !tbaa !7
  %s.ptr3 = inttoptr i64 %corpus2 to ptr, !dbg !197
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !197
  %pass_count = load i64, ptr %field4, align 8, !dbg !197
  %add = add i64 %pass_count, 1, !dbg !197
  %corpus5 = load i64, ptr %corpus, align 8, !dbg !197, !tbaa !7
  %s.ptr6 = inttoptr i64 %corpus5 to ptr, !dbg !197
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 2, !dbg !197
  store i64 %add, ptr %field7, align 8, !dbg !197
  br label %merge, !dbg !197

else:                                             ; preds = %entry
  %result8 = load i64, ptr %result, align 8, !dbg !197, !tbaa !7
  %s.ptr9 = inttoptr i64 %result8 to ptr, !dbg !197
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !197
  %status11 = load i64, ptr %field10, align 8, !dbg !197
  %eq12 = icmp eq i64 %status11, 1, !dbg !197
  %eq.i6413 = zext i1 %eq12 to i64, !dbg !197
  %or.l = trunc i64 %eq.i6413 to i1, !dbg !197
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !197

merge:                                            ; preds = %merge23, %then
  %ifval31 = phi i64 [ %add, %then ], [ %ifval, %merge23 ], !dbg !198
  %corpus32 = load i64, ptr %corpus, align 8, !dbg !198, !tbaa !7
  %s.ptr33 = inttoptr i64 %corpus32 to ptr, !dbg !198
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !198
  %entries = load i64, ptr %field34, align 8, !dbg !198
  %result35 = load i64, ptr %result, align 8, !dbg !198, !tbaa !7
  %s.ptr36 = inttoptr i64 %result35 to ptr, !dbg !198
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 1, !dbg !198
  %input = load i64, ptr %field37, align 8, !dbg !198
  %call = call i64 @List.push(i64 %entries, i64 %input), !dbg !198
  ret i64 %call, !dbg !198

or.rhs:                                           ; preds = %else
  %result14 = load i64, ptr %result, align 8, !dbg !197, !tbaa !7
  %s.ptr15 = inttoptr i64 %result14 to ptr, !dbg !197
  %field16 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 0, !dbg !197
  %status17 = load i64, ptr %field16, align 8, !dbg !197
  %eq18 = icmp eq i64 %status17, 2, !dbg !197
  %eq.i6419 = zext i1 %eq18 to i64, !dbg !197
  br label %or.merge, !dbg !197

or.merge:                                         ; preds = %or.rhs, %else
  %or = phi i64 [ 1, %else ], [ %eq.i6419, %or.rhs ], !dbg !197
  %cond20 = trunc i64 %or to i1, !dbg !197
  br i1 %cond20, label %then21, label %else22, !dbg !197

then21:                                           ; preds = %or.merge
  %corpus24 = load i64, ptr %corpus, align 8, !dbg !198, !tbaa !7
  %s.ptr25 = inttoptr i64 %corpus24 to ptr, !dbg !198
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 1, !dbg !198
  %crash_count = load i64, ptr %field26, align 8, !dbg !198
  %add27 = add i64 %crash_count, 1, !dbg !198
  %corpus28 = load i64, ptr %corpus, align 8, !dbg !198, !tbaa !7
  %s.ptr29 = inttoptr i64 %corpus28 to ptr, !dbg !198
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 1, !dbg !198
  store i64 %add27, ptr %field30, align 8, !dbg !198
  br label %merge23, !dbg !198

else22:                                           ; preds = %or.merge
  br label %merge23, !dbg !198

merge23:                                          ; preds = %else22, %then21
  %ifval = phi i64 [ %add27, %then21 ], [ 0, %else22 ], !dbg !198
  br label %merge, !dbg !198
}

define i64 @is_interesting(i64 %0, i64 %1) !dbg !199 {
entry:
  %corpus = alloca i64, align 8, !dbg !198
  store i64 %0, ptr %corpus, align 8, !dbg !198
  %input = alloca i64, align 8, !dbg !198
  store i64 %1, ptr %input, align 8, !dbg !198
  %i = alloca i64, align 8, !dbg !205
  store i64 0, ptr %i, align 8, !dbg !205, !tbaa !7
    #dbg_declare(ptr %i, !201, !DIExpression(), !206)
  br label %while.cond, !dbg !207

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !207, !tbaa !7
  %corpus2 = load i64, ptr %corpus, align 8, !dbg !207, !tbaa !7
  %s.ptr = inttoptr i64 %corpus2 to ptr, !dbg !207
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !207
  %entries = load i64, ptr %field, align 8, !dbg !207
  %call = call i64 @List.len(i64 %entries), !dbg !207
  %lt = icmp slt i64 %i1, %call, !dbg !207
  %lt.i64 = zext i1 %lt to i64, !dbg !207
  %cond = trunc i64 %lt.i64 to i1, !dbg !207
  br i1 %cond, label %while.body, label %while.end, !dbg !207

while.body:                                       ; preds = %while.cond
  %corpus3 = load i64, ptr %corpus, align 8, !dbg !208, !tbaa !7
  %s.ptr4 = inttoptr i64 %corpus3 to ptr, !dbg !208
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !208
  %entries6 = load i64, ptr %field5, align 8, !dbg !208
  %i7 = load i64, ptr %i, align 8, !dbg !208, !tbaa !7
  %call8 = call i64 @List.get(i64 %entries6, i64 %i7), !dbg !208
  %entry9 = alloca i64, align 8, !dbg !208
  store i64 %call8, ptr %entry9, align 8, !dbg !208
    #dbg_declare(ptr %entry9, !202, !DIExpression(), !209)
  %fget = call i64 @FuzzInput.__field_get_size(i64 %call8), !dbg !208
  %input10 = load i64, ptr %input, align 8, !dbg !208, !tbaa !7
  %s.ptr11 = inttoptr i64 %input10 to ptr, !dbg !208
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !208
  %size = load i64, ptr %field12, align 8, !dbg !208
  %eq = icmp eq i64 %fget, %size, !dbg !208
  %eq.i64 = zext i1 %eq to i64, !dbg !208
  %and.l = trunc i64 %eq.i64 to i1, !dbg !208
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !208

while.end:                                        ; preds = %while.cond
  ret i64 1, !dbg !210

and.rhs:                                          ; preds = %while.body
  %fget13 = call i64 @FuzzInput.__field_get_data(i64 %call8), !dbg !208
  %call14 = call i64 @List.len(i64 %fget13), !dbg !208
  %input15 = load i64, ptr %input, align 8, !dbg !208, !tbaa !7
  %s.ptr16 = inttoptr i64 %input15 to ptr, !dbg !208
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 0, !dbg !208
  %data = load i64, ptr %field17, align 8, !dbg !208
  %call18 = call i64 @List.len(i64 %data), !dbg !208
  %eq19 = icmp eq i64 %call14, %call18, !dbg !208
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !208
  %and.r = trunc i64 %eq.i6420 to i1, !dbg !208
  br label %and.merge, !dbg !208

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i6420, %and.rhs ], !dbg !208
  %cond21 = trunc i64 %and to i1, !dbg !208
  br i1 %cond21, label %then, label %else, !dbg !208

then:                                             ; preds = %and.merge
  %same = alloca i64, align 8, !dbg !211
  store i64 1, ptr %same, align 8, !dbg !211, !tbaa !7
    #dbg_declare(ptr %same, !203, !DIExpression(), !212)
  %k = alloca i64, align 8, !dbg !213
  store i64 0, ptr %k, align 8, !dbg !213, !tbaa !7
    #dbg_declare(ptr %k, !204, !DIExpression(), !214)
  br label %while.cond22, !dbg !215

else:                                             ; preds = %and.merge
  br label %merge, !dbg !216

merge:                                            ; preds = %else, %merge49
  %ifval50 = phi i64 [ 0, %merge49 ], [ 0, %else ], !dbg !216
  %i51 = load i64, ptr %i, align 8, !dbg !217, !tbaa !7
  %add52 = add i64 %i51, 1, !dbg !217
  store i64 %add52, ptr %i, align 8, !dbg !217, !tbaa !7
  br label %while.cond, !dbg !217

while.cond22:                                     ; preds = %merge43, %then
  %k25 = load i64, ptr %k, align 8, !dbg !215, !tbaa !7
  %fget26 = call i64 @FuzzInput.__field_get_data(i64 %call8), !dbg !215
  %call27 = call i64 @List.len(i64 %fget26), !dbg !215
  %lt28 = icmp slt i64 %k25, %call27, !dbg !215
  %lt.i6429 = zext i1 %lt28 to i64, !dbg !215
  %cond30 = trunc i64 %lt.i6429 to i1, !dbg !215
  br i1 %cond30, label %while.body23, label %while.end24, !dbg !215

while.body23:                                     ; preds = %while.cond22
  %fget31 = call i64 @FuzzInput.__field_get_data(i64 %call8), !dbg !215
  %k32 = load i64, ptr %k, align 8, !dbg !215, !tbaa !7
  %call33 = call i64 @Map.get(i64 %fget31, i64 %k32), !dbg !215
  %input34 = load i64, ptr %input, align 8, !dbg !215, !tbaa !7
  %s.ptr35 = inttoptr i64 %input34 to ptr, !dbg !215
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 0, !dbg !215
  %data37 = load i64, ptr %field36, align 8, !dbg !215
  %k38 = load i64, ptr %k, align 8, !dbg !215, !tbaa !7
  %call39 = call i64 @List.get(i64 %data37, i64 %k38), !dbg !215
  %ne = icmp ne i64 %call33, %call39, !dbg !215
  %ne.i64 = zext i1 %ne to i64, !dbg !215
  %cond40 = trunc i64 %ne.i64 to i1, !dbg !215
  br i1 %cond40, label %then41, label %else42, !dbg !215

while.end24:                                      ; preds = %while.cond22
  %same45 = load i64, ptr %same, align 8, !dbg !218, !tbaa !7
  %cond46 = trunc i64 %same45 to i1, !dbg !218
  br i1 %cond46, label %then47, label %else48, !dbg !218

then41:                                           ; preds = %while.body23
  store i64 0, ptr %same, align 8, !dbg !219, !tbaa !7
  br label %merge43, !dbg !219

else42:                                           ; preds = %while.body23
  br label %merge43, !dbg !219

merge43:                                          ; preds = %else42, %then41
  %ifval = phi i64 [ 0, %then41 ], [ 0, %else42 ], !dbg !219
  %k44 = load i64, ptr %k, align 8, !dbg !218, !tbaa !7
  %add = add i64 %k44, 1, !dbg !218
  store i64 %add, ptr %k, align 8, !dbg !218, !tbaa !7
  br label %while.cond22, !dbg !218

then47:                                           ; preds = %while.end24
  ret i64 0, !dbg !216

else48:                                           ; preds = %while.end24
  br label %merge49, !dbg !216

merge49:                                          ; preds = %else48
  br label %merge, !dbg !216
}

declare i64 @Map.get(i64, i64)

define i64 @result_status_name(i64 %0) !dbg !220 {
entry:
  %status = alloca i64, align 8, !dbg !210
  store i64 %0, ptr %status, align 8, !dbg !210
  %status1 = load i64, ptr %status, align 8, !dbg !210, !tbaa !7
  %eq = icmp eq i64 %status1, 0, !dbg !210
  %eq.i64 = zext i1 %eq to i64, !dbg !210
  %cond = trunc i64 %eq.i64 to i1, !dbg !210
  br i1 %cond, label %then, label %else, !dbg !210

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), !dbg !221

else:                                             ; preds = %entry
  br label %merge, !dbg !221

merge:                                            ; preds = %else
  %status2 = load i64, ptr %status, align 8, !dbg !221, !tbaa !7
  %eq3 = icmp eq i64 %status2, 1, !dbg !221
  %eq.i644 = zext i1 %eq3 to i64, !dbg !221
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !221
  br i1 %cond5, label %then6, label %else7, !dbg !221

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), !dbg !222

else7:                                            ; preds = %merge
  br label %merge8, !dbg !222

merge8:                                           ; preds = %else7
  %status9 = load i64, ptr %status, align 8, !dbg !222, !tbaa !7
  %eq10 = icmp eq i64 %status9, 2, !dbg !222
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !222
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !222
  br i1 %cond12, label %then13, label %else14, !dbg !222

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), !dbg !223

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !223

merge15:                                          ; preds = %else14
  %status16 = load i64, ptr %status, align 8, !dbg !223, !tbaa !7
  %eq17 = icmp eq i64 %status16, 3, !dbg !223
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !223
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !223
  br i1 %cond19, label %then20, label %else21, !dbg !223

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), !dbg !224

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !224

merge22:                                          ; preds = %else21
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), !dbg !225
}

define i64 @create_fuzz_corpus() !dbg !226 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !227
  %call = call i64 @List.new(), !dbg !227
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !227
  store i64 %call, ptr %field, align 8, !dbg !227
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !227
  store i64 0, ptr %field1, align 8, !dbg !227
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !227
  store i64 0, ptr %field2, align 8, !dbg !227
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !227
  store i64 256, ptr %field3, align 8, !dbg !227
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !227
  ret i64 %struct.i64, !dbg !227
}

define i64 @apply_constraint(i64 %0, i64 %1) !dbg !228 {
entry:
  %input = alloca i64, align 8, !dbg !227
  store i64 %0, ptr %input, align 8, !dbg !227
  %constraint = alloca i64, align 8, !dbg !227
  store i64 %1, ptr %constraint, align 8, !dbg !227
  %constraint1 = load i64, ptr %constraint, align 8, !dbg !227, !tbaa !7
  %s.ptr = inttoptr i64 %constraint1 to ptr, !dbg !227
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !227
  %kind = load i64, ptr %field, align 8, !dbg !227
  %eq = icmp eq i64 %kind, 0, !dbg !227
  %eq.i64 = zext i1 %eq to i64, !dbg !227
  %or.l = trunc i64 %eq.i64 to i1, !dbg !227
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !227

or.rhs:                                           ; preds = %entry
  %constraint2 = load i64, ptr %constraint, align 8, !dbg !227, !tbaa !7
  %s.ptr3 = inttoptr i64 %constraint2 to ptr, !dbg !227
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !227
  %kind5 = load i64, ptr %field4, align 8, !dbg !227
  %eq6 = icmp eq i64 %kind5, 1, !dbg !227
  %eq.i647 = zext i1 %eq6 to i64, !dbg !227
  br label %or.merge, !dbg !227

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i647, %or.rhs ], !dbg !227
  %cond = trunc i64 %or to i1, !dbg !227
  br i1 %cond, label %then, label %else, !dbg !227

then:                                             ; preds = %or.merge
  %cl = alloca i64, align 8, !dbg !236
  %constraint8 = load i64, ptr %constraint, align 8, !dbg !236, !tbaa !7
  %s.ptr9 = inttoptr i64 %constraint8 to ptr, !dbg !236
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !236
  %value_int = load i64, ptr %field10, align 8, !dbg !236
  store i64 %value_int, ptr %cl, align 8, !dbg !236, !tbaa !7
    #dbg_declare(ptr %cl, !230, !DIExpression(), !237)
  %cl11 = load i64, ptr %cl, align 8, !dbg !236, !tbaa !7
  %lt = icmp slt i64 %cl11, 0, !dbg !236
  %lt.i64 = zext i1 %lt to i64, !dbg !236
  %cond12 = trunc i64 %lt.i64 to i1, !dbg !236
  br i1 %cond12, label %then13, label %else14, !dbg !236

else:                                             ; preds = %or.merge
  br label %merge, !dbg !238

merge:                                            ; preds = %else
  %constraint86 = load i64, ptr %constraint, align 8, !dbg !238, !tbaa !7
  %s.ptr87 = inttoptr i64 %constraint86 to ptr, !dbg !238
  %field88 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr87, i32 0, i32 1, !dbg !238
  %kind89 = load i64, ptr %field88, align 8, !dbg !238
  %eq90 = icmp eq i64 %kind89, 3, !dbg !238
  %eq.i6491 = zext i1 %eq90 to i64, !dbg !238
  %and.l92 = trunc i64 %eq.i6491 to i1, !dbg !238
  br i1 %and.l92, label %and.rhs93, label %and.merge94, !dbg !238

then13:                                           ; preds = %then
  store i64 0, ptr %cl, align 8, !dbg !239, !tbaa !7
  br label %merge15, !dbg !239

else14:                                           ; preds = %then
  br label %merge15, !dbg !239

merge15:                                          ; preds = %else14, %then13
  %ifval = phi i64 [ 0, %then13 ], [ 0, %else14 ], !dbg !239
  %cl16 = load i64, ptr %cl, align 8, !dbg !239, !tbaa !7
  %gt = icmp sgt i64 %cl16, 255, !dbg !239
  %gt.i64 = zext i1 %gt to i64, !dbg !239
  %cond17 = trunc i64 %gt.i64 to i1, !dbg !239
  br i1 %cond17, label %then18, label %else19, !dbg !239

then18:                                           ; preds = %merge15
  store i64 255, ptr %cl, align 8, !dbg !240, !tbaa !7
  br label %merge20, !dbg !240

else19:                                           ; preds = %merge15
  br label %merge20, !dbg !240

merge20:                                          ; preds = %else19, %then18
  %ifval21 = phi i64 [ 255, %then18 ], [ 0, %else19 ], !dbg !240
  %result = alloca i64, align 8, !dbg !241
  %call = call i64 @List.new(), !dbg !241
  store i64 %call, ptr %result, align 8, !dbg !241, !tbaa !7
    #dbg_declare(ptr %result, !231, !DIExpression(), !242)
  %i = alloca i64, align 8, !dbg !243
  store i64 0, ptr %i, align 8, !dbg !243, !tbaa !7
    #dbg_declare(ptr %i, !232, !DIExpression(), !244)
  br label %while.cond, !dbg !245

while.cond:                                       ; preds = %merge70, %merge20
  %i22 = load i64, ptr %i, align 8, !dbg !245, !tbaa !7
  %input23 = load i64, ptr %input, align 8, !dbg !245, !tbaa !7
  %s.ptr24 = inttoptr i64 %input23 to ptr, !dbg !245
  %field25 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !245
  %data = load i64, ptr %field25, align 8, !dbg !245
  %call26 = call i64 @List.len(i64 %data), !dbg !245
  %lt27 = icmp slt i64 %i22, %call26, !dbg !245
  %lt.i6428 = zext i1 %lt27 to i64, !dbg !245
  %cond29 = trunc i64 %lt.i6428 to i1, !dbg !245
  br i1 %cond29, label %while.body, label %while.end, !dbg !245

while.body:                                       ; preds = %while.cond
  %b = alloca i64, align 8, !dbg !246
  %input30 = load i64, ptr %input, align 8, !dbg !246, !tbaa !7
  %s.ptr31 = inttoptr i64 %input30 to ptr, !dbg !246
  %field32 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr31, i32 0, i32 0, !dbg !246
  %data33 = load i64, ptr %field32, align 8, !dbg !246
  %i34 = load i64, ptr %i, align 8, !dbg !246, !tbaa !7
  %call35 = call i64 @List.get(i64 %data33, i64 %i34), !dbg !246
  store i64 %call35, ptr %b, align 8, !dbg !246, !tbaa !7
    #dbg_declare(ptr %b, !233, !DIExpression(), !247)
  %constraint36 = load i64, ptr %constraint, align 8, !dbg !246, !tbaa !7
  %s.ptr37 = inttoptr i64 %constraint36 to ptr, !dbg !246
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 1, !dbg !246
  %kind39 = load i64, ptr %field38, align 8, !dbg !246
  %eq40 = icmp eq i64 %kind39, 0, !dbg !246
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !246
  %and.l = trunc i64 %eq.i6441 to i1, !dbg !246
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !246

while.end:                                        ; preds = %while.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !238
  %result77 = load i64, ptr %result, align 8, !dbg !238, !tbaa !7
  %field78 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !238
  store i64 %result77, ptr %field78, align 8, !dbg !238
  %result79 = load i64, ptr %result, align 8, !dbg !238, !tbaa !7
  %call80 = call i64 @List.len(i64 %result79), !dbg !238
  %field81 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !238
  store i64 %call80, ptr %field81, align 8, !dbg !238
  %input82 = load i64, ptr %input, align 8, !dbg !238, !tbaa !7
  %s.ptr83 = inttoptr i64 %input82 to ptr, !dbg !238
  %field84 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr83, i32 0, i32 2, !dbg !238
  %generation = load i64, ptr %field84, align 8, !dbg !238
  %field85 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !238
  store i64 %generation, ptr %field85, align 8, !dbg !238
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !238
  ret i64 %struct.i64, !dbg !238

and.rhs:                                          ; preds = %while.body
  %b42 = load i64, ptr %b, align 8, !dbg !246, !tbaa !7
  %cl43 = load i64, ptr %cl, align 8, !dbg !246, !tbaa !7
  %lt44 = icmp slt i64 %b42, %cl43, !dbg !246
  %lt.i6445 = zext i1 %lt44 to i64, !dbg !246
  %and.r = trunc i64 %lt.i6445 to i1, !dbg !246
  br label %and.merge, !dbg !246

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %lt.i6445, %and.rhs ], !dbg !246
  %cond46 = trunc i64 %and to i1, !dbg !246
  br i1 %cond46, label %then47, label %else48, !dbg !246

then47:                                           ; preds = %and.merge
  %cl50 = load i64, ptr %cl, align 8, !dbg !248, !tbaa !7
  store i64 %cl50, ptr %b, align 8, !dbg !248, !tbaa !7
  br label %merge49, !dbg !248

else48:                                           ; preds = %and.merge
  br label %merge49, !dbg !248

merge49:                                          ; preds = %else48, %then47
  %ifval51 = phi i64 [ %cl50, %then47 ], [ 0, %else48 ], !dbg !248
  %constraint52 = load i64, ptr %constraint, align 8, !dbg !248, !tbaa !7
  %s.ptr53 = inttoptr i64 %constraint52 to ptr, !dbg !248
  %field54 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr53, i32 0, i32 1, !dbg !248
  %kind55 = load i64, ptr %field54, align 8, !dbg !248
  %eq56 = icmp eq i64 %kind55, 1, !dbg !248
  %eq.i6457 = zext i1 %eq56 to i64, !dbg !248
  %and.l58 = trunc i64 %eq.i6457 to i1, !dbg !248
  br i1 %and.l58, label %and.rhs59, label %and.merge60, !dbg !248

and.rhs59:                                        ; preds = %merge49
  %b61 = load i64, ptr %b, align 8, !dbg !248, !tbaa !7
  %cl62 = load i64, ptr %cl, align 8, !dbg !248, !tbaa !7
  %gt63 = icmp sgt i64 %b61, %cl62, !dbg !248
  %gt.i6464 = zext i1 %gt63 to i64, !dbg !248
  %and.r65 = trunc i64 %gt.i6464 to i1, !dbg !248
  br label %and.merge60, !dbg !248

and.merge60:                                      ; preds = %and.rhs59, %merge49
  %and66 = phi i64 [ 0, %merge49 ], [ %gt.i6464, %and.rhs59 ], !dbg !248
  %cond67 = trunc i64 %and66 to i1, !dbg !248
  br i1 %cond67, label %then68, label %else69, !dbg !248

then68:                                           ; preds = %and.merge60
  %cl71 = load i64, ptr %cl, align 8, !dbg !249, !tbaa !7
  store i64 %cl71, ptr %b, align 8, !dbg !249, !tbaa !7
  br label %merge70, !dbg !249

else69:                                           ; preds = %and.merge60
  br label %merge70, !dbg !249

merge70:                                          ; preds = %else69, %then68
  %ifval72 = phi i64 [ %cl71, %then68 ], [ 0, %else69 ], !dbg !249
  %result73 = load i64, ptr %result, align 8, !dbg !249, !tbaa !7
  %b74 = load i64, ptr %b, align 8, !dbg !249, !tbaa !7
  %call75 = call i64 @List.push(i64 %result73, i64 %b74), !dbg !249
  %i76 = load i64, ptr %i, align 8, !dbg !250, !tbaa !7
  %add = add i64 %i76, 1, !dbg !250
  store i64 %add, ptr %i, align 8, !dbg !250, !tbaa !7
  br label %while.cond, !dbg !250

and.rhs93:                                        ; preds = %merge
  %input95 = load i64, ptr %input, align 8, !dbg !238, !tbaa !7
  %s.ptr96 = inttoptr i64 %input95 to ptr, !dbg !238
  %field97 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr96, i32 0, i32 0, !dbg !238
  %data98 = load i64, ptr %field97, align 8, !dbg !238
  %call99 = call i64 @List.len(i64 %data98), !dbg !238
  %constraint100 = load i64, ptr %constraint, align 8, !dbg !238, !tbaa !7
  %s.ptr101 = inttoptr i64 %constraint100 to ptr, !dbg !238
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 3, !dbg !238
  %value_int103 = load i64, ptr %field102, align 8, !dbg !238
  %gt104 = icmp sgt i64 %call99, %value_int103, !dbg !238
  %gt.i64105 = zext i1 %gt104 to i64, !dbg !238
  %and.r106 = trunc i64 %gt.i64105 to i1, !dbg !238
  br label %and.merge94, !dbg !238

and.merge94:                                      ; preds = %and.rhs93, %merge
  %and107 = phi i64 [ 0, %merge ], [ %gt.i64105, %and.rhs93 ], !dbg !238
  %cond108 = trunc i64 %and107 to i1, !dbg !238
  br i1 %cond108, label %then109, label %else110, !dbg !238

then109:                                          ; preds = %and.merge94
  %result112 = alloca i64, align 8, !dbg !251
  %call113 = call i64 @List.new(), !dbg !251
  store i64 %call113, ptr %result112, align 8, !dbg !251, !tbaa !7
    #dbg_declare(ptr %result112, !234, !DIExpression(), !252)
  %i114 = alloca i64, align 8, !dbg !253
  store i64 0, ptr %i114, align 8, !dbg !253, !tbaa !7
    #dbg_declare(ptr %i114, !235, !DIExpression(), !254)
  br label %while.cond115, !dbg !255

else110:                                          ; preds = %and.merge94
  br label %merge111, !dbg !256

merge111:                                         ; preds = %else110
  %struct148 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !257
  %input149 = load i64, ptr %input, align 8, !dbg !257, !tbaa !7
  %s.ptr150 = inttoptr i64 %input149 to ptr, !dbg !257
  %field151 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr150, i32 0, i32 0, !dbg !257
  %data152 = load i64, ptr %field151, align 8, !dbg !257
  %call153 = call i64 @copy_data(i64 %data152), !dbg !257
  %field154 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct148, i32 0, i32 0, !dbg !257
  store i64 %call153, ptr %field154, align 8, !dbg !257
  %input155 = load i64, ptr %input, align 8, !dbg !257, !tbaa !7
  %s.ptr156 = inttoptr i64 %input155 to ptr, !dbg !257
  %field157 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr156, i32 0, i32 0, !dbg !257
  %data158 = load i64, ptr %field157, align 8, !dbg !257
  %call159 = call i64 @List.len(i64 %data158), !dbg !257
  %field160 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct148, i32 0, i32 1, !dbg !257
  store i64 %call159, ptr %field160, align 8, !dbg !257
  %input161 = load i64, ptr %input, align 8, !dbg !257, !tbaa !7
  %s.ptr162 = inttoptr i64 %input161 to ptr, !dbg !257
  %field163 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr162, i32 0, i32 2, !dbg !257
  %generation164 = load i64, ptr %field163, align 8, !dbg !257
  %field165 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct148, i32 0, i32 2, !dbg !257
  store i64 %generation164, ptr %field165, align 8, !dbg !257
  %struct.i64166 = ptrtoint ptr %struct148 to i64, !dbg !257
  ret i64 %struct.i64166, !dbg !257

while.cond115:                                    ; preds = %while.body116, %then109
  %i118 = load i64, ptr %i114, align 8, !dbg !255, !tbaa !7
  %constraint119 = load i64, ptr %constraint, align 8, !dbg !255, !tbaa !7
  %s.ptr120 = inttoptr i64 %constraint119 to ptr, !dbg !255
  %field121 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr120, i32 0, i32 3, !dbg !255
  %value_int122 = load i64, ptr %field121, align 8, !dbg !255
  %lt123 = icmp slt i64 %i118, %value_int122, !dbg !255
  %lt.i64124 = zext i1 %lt123 to i64, !dbg !255
  %cond125 = trunc i64 %lt.i64124 to i1, !dbg !255
  br i1 %cond125, label %while.body116, label %while.end117, !dbg !255

while.body116:                                    ; preds = %while.cond115
  %result126 = load i64, ptr %result112, align 8, !dbg !255, !tbaa !7
  %input127 = load i64, ptr %input, align 8, !dbg !255, !tbaa !7
  %s.ptr128 = inttoptr i64 %input127 to ptr, !dbg !255
  %field129 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr128, i32 0, i32 0, !dbg !255
  %data130 = load i64, ptr %field129, align 8, !dbg !255
  %i131 = load i64, ptr %i114, align 8, !dbg !255, !tbaa !7
  %call132 = call i64 @List.get(i64 %data130, i64 %i131), !dbg !255
  %call133 = call i64 @List.push(i64 %result126, i64 %call132), !dbg !255
  %i134 = load i64, ptr %i114, align 8, !dbg !258, !tbaa !7
  %add135 = add i64 %i134, 1, !dbg !258
  store i64 %add135, ptr %i114, align 8, !dbg !258, !tbaa !7
  br label %while.cond115, !dbg !258

while.end117:                                     ; preds = %while.cond115
  %struct136 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !256
  %result137 = load i64, ptr %result112, align 8, !dbg !256, !tbaa !7
  %field138 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct136, i32 0, i32 0, !dbg !256
  store i64 %result137, ptr %field138, align 8, !dbg !256
  %result139 = load i64, ptr %result112, align 8, !dbg !256, !tbaa !7
  %call140 = call i64 @List.len(i64 %result139), !dbg !256
  %field141 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct136, i32 0, i32 1, !dbg !256
  store i64 %call140, ptr %field141, align 8, !dbg !256
  %input142 = load i64, ptr %input, align 8, !dbg !256, !tbaa !7
  %s.ptr143 = inttoptr i64 %input142 to ptr, !dbg !256
  %field144 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr143, i32 0, i32 2, !dbg !256
  %generation145 = load i64, ptr %field144, align 8, !dbg !256
  %field146 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct136, i32 0, i32 2, !dbg !256
  store i64 %generation145, ptr %field146, align 8, !dbg !256
  %struct.i64147 = ptrtoint ptr %struct136 to i64, !dbg !256
  ret i64 %struct.i64147, !dbg !256
}

define i64 @merge_corpus(i64 %0, i64 %1) !dbg !259 {
entry:
  %a = alloca i64, align 8, !dbg !257
  store i64 %0, ptr %a, align 8, !dbg !257
  %b = alloca i64, align 8, !dbg !257
  store i64 %1, ptr %b, align 8, !dbg !257
  %cov = alloca i64, align 8, !dbg !264
  %a1 = load i64, ptr %a, align 8, !dbg !264, !tbaa !7
  %s.ptr = inttoptr i64 %a1 to ptr, !dbg !264
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !264
  %coverage_map_size = load i64, ptr %field, align 8, !dbg !264
  store i64 %coverage_map_size, ptr %cov, align 8, !dbg !264, !tbaa !7
    #dbg_declare(ptr %cov, !261, !DIExpression(), !265)
  %b2 = load i64, ptr %b, align 8, !dbg !264, !tbaa !7
  %s.ptr3 = inttoptr i64 %b2 to ptr, !dbg !264
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 3, !dbg !264
  %coverage_map_size5 = load i64, ptr %field4, align 8, !dbg !264
  %cov6 = load i64, ptr %cov, align 8, !dbg !264, !tbaa !7
  %gt = icmp sgt i64 %coverage_map_size5, %cov6, !dbg !264
  %gt.i64 = zext i1 %gt to i64, !dbg !264
  %cond = trunc i64 %gt.i64 to i1, !dbg !264
  br i1 %cond, label %then, label %else, !dbg !264

then:                                             ; preds = %entry
  %b7 = load i64, ptr %b, align 8, !dbg !266, !tbaa !7
  %s.ptr8 = inttoptr i64 %b7 to ptr, !dbg !266
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 3, !dbg !266
  %coverage_map_size10 = load i64, ptr %field9, align 8, !dbg !266
  store i64 %coverage_map_size10, ptr %cov, align 8, !dbg !266, !tbaa !7
  br label %merge, !dbg !266

else:                                             ; preds = %entry
  br label %merge, !dbg !266

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %coverage_map_size10, %then ], [ 0, %else ], !dbg !266
  %merged = alloca i64, align 8, !dbg !267
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !267
  %call = call i64 @List.new(), !dbg !267
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !267
  store i64 %call, ptr %field11, align 8, !dbg !267
  %a12 = load i64, ptr %a, align 8, !dbg !267, !tbaa !7
  %s.ptr13 = inttoptr i64 %a12 to ptr, !dbg !267
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !267
  %crash_count = load i64, ptr %field14, align 8, !dbg !267
  %b15 = load i64, ptr %b, align 8, !dbg !267, !tbaa !7
  %s.ptr16 = inttoptr i64 %b15 to ptr, !dbg !267
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !267
  %crash_count18 = load i64, ptr %field17, align 8, !dbg !267
  %add = add i64 %crash_count, %crash_count18, !dbg !267
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !267
  store i64 %add, ptr %field19, align 8, !dbg !267
  %a20 = load i64, ptr %a, align 8, !dbg !267, !tbaa !7
  %s.ptr21 = inttoptr i64 %a20 to ptr, !dbg !267
  %field22 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 2, !dbg !267
  %pass_count = load i64, ptr %field22, align 8, !dbg !267
  %b23 = load i64, ptr %b, align 8, !dbg !267, !tbaa !7
  %s.ptr24 = inttoptr i64 %b23 to ptr, !dbg !267
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 2, !dbg !267
  %pass_count26 = load i64, ptr %field25, align 8, !dbg !267
  %add27 = add i64 %pass_count, %pass_count26, !dbg !267
  %field28 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !267
  store i64 %add27, ptr %field28, align 8, !dbg !267
  %cov29 = load i64, ptr %cov, align 8, !dbg !267, !tbaa !7
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !267
  store i64 %cov29, ptr %field30, align 8, !dbg !267
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !267
  store i64 %struct.i64, ptr %merged, align 8, !dbg !267, !tbaa !7
    #dbg_declare(ptr %merged, !262, !DIExpression(), !268)
  %i = alloca i64, align 8, !dbg !269
  store i64 0, ptr %i, align 8, !dbg !269, !tbaa !7
    #dbg_declare(ptr %i, !263, !DIExpression(), !270)
  br label %while.cond, !dbg !271

while.cond:                                       ; preds = %while.body, %merge
  %i31 = load i64, ptr %i, align 8, !dbg !271, !tbaa !7
  %a32 = load i64, ptr %a, align 8, !dbg !271, !tbaa !7
  %s.ptr33 = inttoptr i64 %a32 to ptr, !dbg !271
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !271
  %entries = load i64, ptr %field34, align 8, !dbg !271
  %call35 = call i64 @List.len(i64 %entries), !dbg !271
  %lt = icmp slt i64 %i31, %call35, !dbg !271
  %lt.i64 = zext i1 %lt to i64, !dbg !271
  %cond36 = trunc i64 %lt.i64 to i1, !dbg !271
  br i1 %cond36, label %while.body, label %while.end, !dbg !271

while.body:                                       ; preds = %while.cond
  %merged37 = load i64, ptr %merged, align 8, !dbg !271, !tbaa !7
  %s.ptr38 = inttoptr i64 %merged37 to ptr, !dbg !271
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 0, !dbg !271
  %entries40 = load i64, ptr %field39, align 8, !dbg !271
  %a41 = load i64, ptr %a, align 8, !dbg !271, !tbaa !7
  %s.ptr42 = inttoptr i64 %a41 to ptr, !dbg !271
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !271
  %entries44 = load i64, ptr %field43, align 8, !dbg !271
  %i45 = load i64, ptr %i, align 8, !dbg !271, !tbaa !7
  %call46 = call i64 @List.get(i64 %entries44, i64 %i45), !dbg !271
  %call47 = call i64 @List.push(i64 %entries40, i64 %call46), !dbg !271
  %i48 = load i64, ptr %i, align 8, !dbg !272, !tbaa !7
  %add49 = add i64 %i48, 1, !dbg !272
  store i64 %add49, ptr %i, align 8, !dbg !272, !tbaa !7
  br label %while.cond, !dbg !272

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 8, !dbg !273, !tbaa !7
  br label %while.cond50, !dbg !274

while.cond50:                                     ; preds = %while.body51, %while.end
  %i53 = load i64, ptr %i, align 8, !dbg !274, !tbaa !7
  %b54 = load i64, ptr %b, align 8, !dbg !274, !tbaa !7
  %s.ptr55 = inttoptr i64 %b54 to ptr, !dbg !274
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 0, !dbg !274
  %entries57 = load i64, ptr %field56, align 8, !dbg !274
  %call58 = call i64 @List.len(i64 %entries57), !dbg !274
  %lt59 = icmp slt i64 %i53, %call58, !dbg !274
  %lt.i6460 = zext i1 %lt59 to i64, !dbg !274
  %cond61 = trunc i64 %lt.i6460 to i1, !dbg !274
  br i1 %cond61, label %while.body51, label %while.end52, !dbg !274

while.body51:                                     ; preds = %while.cond50
  %merged62 = load i64, ptr %merged, align 8, !dbg !274, !tbaa !7
  %s.ptr63 = inttoptr i64 %merged62 to ptr, !dbg !274
  %field64 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 0, !dbg !274
  %entries65 = load i64, ptr %field64, align 8, !dbg !274
  %b66 = load i64, ptr %b, align 8, !dbg !274, !tbaa !7
  %s.ptr67 = inttoptr i64 %b66 to ptr, !dbg !274
  %field68 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr67, i32 0, i32 0, !dbg !274
  %entries69 = load i64, ptr %field68, align 8, !dbg !274
  %i70 = load i64, ptr %i, align 8, !dbg !274, !tbaa !7
  %call71 = call i64 @List.get(i64 %entries69, i64 %i70), !dbg !274
  %call72 = call i64 @List.push(i64 %entries65, i64 %call71), !dbg !274
  %i73 = load i64, ptr %i, align 8, !dbg !275, !tbaa !7
  %add74 = add i64 %i73, 1, !dbg !275
  store i64 %add74, ptr %i, align 8, !dbg !275, !tbaa !7
  br label %while.cond50, !dbg !275

while.end52:                                      ; preds = %while.cond50
  %merged75 = load i64, ptr %merged, align 8, !dbg !276, !tbaa !7
  ret i64 %merged75, !dbg !276
}

define i64 @format_stats(i64 %0) !dbg !277 {
entry:
  %stats = alloca i64, align 8, !dbg !276
  store i64 %0, ptr %stats, align 8, !dbg !276
  %stats1 = load i64, ptr %stats, align 8, !dbg !278, !tbaa !7
  %s.ptr = inttoptr i64 %stats1 to ptr, !dbg !278
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !278
  %total_runs = load i64, ptr %field, align 8, !dbg !278
  %istr = call i64 @__vela_i64_to_string(i64 %total_runs), !dbg !278
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %istr), !dbg !278
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !278
  %stats3 = load i64, ptr %stats, align 8, !dbg !278, !tbaa !7
  %s.ptr4 = inttoptr i64 %stats3 to ptr, !dbg !278
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !278
  %crashes = load i64, ptr %field5, align 8, !dbg !278
  %istr6 = call i64 @__vela_i64_to_string(i64 %crashes), !dbg !278
  %concat7 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr6), !dbg !278
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !278
  %stats9 = load i64, ptr %stats, align 8, !dbg !278, !tbaa !7
  %s.ptr10 = inttoptr i64 %stats9 to ptr, !dbg !278
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 2, !dbg !278
  %timeouts = load i64, ptr %field11, align 8, !dbg !278
  %istr12 = call i64 @__vela_i64_to_string(i64 %timeouts), !dbg !278
  %concat13 = call i64 @__vela_string_concat(i64 %concat8, i64 %istr12), !dbg !278
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !278
  %stats15 = load i64, ptr %stats, align 8, !dbg !278, !tbaa !7
  %s.ptr16 = inttoptr i64 %stats15 to ptr, !dbg !278
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 3, !dbg !278
  %unique_crashes = load i64, ptr %field17, align 8, !dbg !278
  %istr18 = call i64 @__vela_i64_to_string(i64 %unique_crashes), !dbg !278
  %concat19 = call i64 @__vela_string_concat(i64 %concat14, i64 %istr18), !dbg !278
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !278
  %stats21 = load i64, ptr %stats, align 8, !dbg !278, !tbaa !7
  %s.ptr22 = inttoptr i64 %stats21 to ptr, !dbg !278
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 4, !dbg !278
  %corpus_size = load i64, ptr %field23, align 8, !dbg !278
  %istr24 = call i64 @__vela_i64_to_string(i64 %corpus_size), !dbg !278
  %concat25 = call i64 @__vela_string_concat(i64 %concat20, i64 %istr24), !dbg !278
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !278
  %stats27 = load i64, ptr %stats, align 8, !dbg !278, !tbaa !7
  %s.ptr28 = inttoptr i64 %stats27 to ptr, !dbg !278
  %field29 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 5, !dbg !278
  %coverage_pct = load i64, ptr %field29, align 8, !dbg !278
  %istr30 = call i64 @__vela_i64_to_string(i64 %coverage_pct), !dbg !278
  %concat31 = call i64 @__vela_string_concat(i64 %concat26, i64 %istr30), !dbg !278
  %concat32 = call i64 @__vela_string_concat(i64 %concat31, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !278
  ret i64 %concat32, !dbg !278
}

declare i64 @__vela_i64_to_string(i64)

declare i64 @__vela_string_concat(i64, i64)

define i64 @format_crash_report(i64 %0, i64 %1) !dbg !279 {
entry:
  %result = alloca i64, align 8, !dbg !278
  store i64 %0, ptr %result, align 8, !dbg !278
  %target = alloca i64, align 8, !dbg !278
  store i64 %1, ptr %target, align 8, !dbg !278
  %result1 = load i64, ptr %result, align 8, !dbg !283, !tbaa !7
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !283
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !283
  %status = load i64, ptr %field, align 8, !dbg !283
  %call = call i64 @result_status_name(i64 %status), !dbg !283
  %status2 = alloca i64, align 8, !dbg !283
  store i64 %call, ptr %status2, align 8, !dbg !283
    #dbg_declare(ptr %status2, !281, !DIExpression(), !284)
  %r = alloca i64, align 8, !dbg !285
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %r, align 8, !dbg !285, !tbaa !7
    #dbg_declare(ptr %r, !282, !DIExpression(), !286)
  %r3 = load i64, ptr %r, align 8, !dbg !287, !tbaa !7
  %concat = call i64 @__vela_string_concat(i64 %r3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !287
  %target4 = load i64, ptr %target, align 8, !dbg !287, !tbaa !7
  %s.ptr5 = inttoptr i64 %target4 to ptr, !dbg !287
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !287
  %name = load i64, ptr %field6, align 8, !dbg !287
  %concat7 = call i64 @__vela_string_concat(i64 %concat, i64 %name), !dbg !287
  store i64 %concat7, ptr %r, align 8, !dbg !287, !tbaa !7
  %r8 = load i64, ptr %r, align 8, !dbg !288, !tbaa !7
  %concat9 = call i64 @__vela_string_concat(i64 %r8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !288
  %target10 = load i64, ptr %target, align 8, !dbg !288, !tbaa !7
  %s.ptr11 = inttoptr i64 %target10 to ptr, !dbg !288
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 1, !dbg !288
  %input_type = load i64, ptr %field12, align 8, !dbg !288
  %concat13 = call i64 @__vela_string_concat(i64 %concat9, i64 %input_type), !dbg !288
  store i64 %concat13, ptr %r, align 8, !dbg !288, !tbaa !7
  %r14 = load i64, ptr %r, align 8, !dbg !289, !tbaa !7
  %concat15 = call i64 @__vela_string_concat(i64 %r14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !289
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 %call), !dbg !289
  store i64 %concat16, ptr %r, align 8, !dbg !289, !tbaa !7
  %r17 = load i64, ptr %r, align 8, !dbg !290, !tbaa !7
  %concat18 = call i64 @__vela_string_concat(i64 %r17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !290
  %result19 = load i64, ptr %result, align 8, !dbg !290, !tbaa !7
  %s.ptr20 = inttoptr i64 %result19 to ptr, !dbg !290
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 2, !dbg !290
  %message = load i64, ptr %field21, align 8, !dbg !290
  %concat22 = call i64 @__vela_string_concat(i64 %concat18, i64 %message), !dbg !290
  store i64 %concat22, ptr %r, align 8, !dbg !290, !tbaa !7
  %r23 = load i64, ptr %r, align 8, !dbg !291, !tbaa !7
  %concat24 = call i64 @__vela_string_concat(i64 %r23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !291
  %result25 = load i64, ptr %result, align 8, !dbg !291, !tbaa !7
  %s.ptr26 = inttoptr i64 %result25 to ptr, !dbg !291
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 1, !dbg !291
  %input = load i64, ptr %field27, align 8, !dbg !291
  %s.ptr28 = inttoptr i64 %input to ptr, !dbg !291
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 1, !dbg !291
  %size = load i64, ptr %field29, align 8, !dbg !291
  %istr = call i64 @__vela_i64_to_string(i64 %size), !dbg !291
  %concat30 = call i64 @__vela_string_concat(i64 %concat24, i64 %istr), !dbg !291
  %concat31 = call i64 @__vela_string_concat(i64 %concat30, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !291
  store i64 %concat31, ptr %r, align 8, !dbg !291, !tbaa !7
  %r32 = load i64, ptr %r, align 8, !dbg !292, !tbaa !7
  %concat33 = call i64 @__vela_string_concat(i64 %r32, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !292
  %result34 = load i64, ptr %result, align 8, !dbg !292, !tbaa !7
  %s.ptr35 = inttoptr i64 %result34 to ptr, !dbg !292
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !292
  %input37 = load i64, ptr %field36, align 8, !dbg !292
  %s.ptr38 = inttoptr i64 %input37 to ptr, !dbg !292
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 2, !dbg !292
  %generation = load i64, ptr %field39, align 8, !dbg !292
  %istr40 = call i64 @__vela_i64_to_string(i64 %generation), !dbg !292
  %concat41 = call i64 @__vela_string_concat(i64 %concat33, i64 %istr40), !dbg !292
  store i64 %concat41, ptr %r, align 8, !dbg !292, !tbaa !7
  %result42 = load i64, ptr %result, align 8, !dbg !292, !tbaa !7
  %s.ptr43 = inttoptr i64 %result42 to ptr, !dbg !292
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 3, !dbg !292
  %shrunk_input = load i64, ptr %field44, align 8, !dbg !292
  %s.ptr45 = inttoptr i64 %shrunk_input to ptr, !dbg !292
  %field46 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 1, !dbg !292
  %size47 = load i64, ptr %field46, align 8, !dbg !292
  %gt = icmp sgt i64 %size47, 0, !dbg !292
  %gt.i64 = zext i1 %gt to i64, !dbg !292
  %cond = trunc i64 %gt.i64 to i1, !dbg !292
  br i1 %cond, label %then, label %else, !dbg !292

then:                                             ; preds = %entry
  %r48 = load i64, ptr %r, align 8, !dbg !293, !tbaa !7
  %concat49 = call i64 @__vela_string_concat(i64 %r48, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !293
  %result50 = load i64, ptr %result, align 8, !dbg !293, !tbaa !7
  %s.ptr51 = inttoptr i64 %result50 to ptr, !dbg !293
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 3, !dbg !293
  %shrunk_input53 = load i64, ptr %field52, align 8, !dbg !293
  %s.ptr54 = inttoptr i64 %shrunk_input53 to ptr, !dbg !293
  %field55 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 1, !dbg !293
  %size56 = load i64, ptr %field55, align 8, !dbg !293
  %istr57 = call i64 @__vela_i64_to_string(i64 %size56), !dbg !293
  %concat58 = call i64 @__vela_string_concat(i64 %concat49, i64 %istr57), !dbg !293
  %concat59 = call i64 @__vela_string_concat(i64 %concat58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !293
  store i64 %concat59, ptr %r, align 8, !dbg !293, !tbaa !7
  br label %merge, !dbg !293

else:                                             ; preds = %entry
  br label %merge, !dbg !293

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat59, %then ], [ 0, %else ], !dbg !293
  %r60 = load i64, ptr %r, align 8, !dbg !294, !tbaa !7
  %concat61 = call i64 @__vela_string_concat(i64 %r60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !294
  %target62 = load i64, ptr %target, align 8, !dbg !294, !tbaa !7
  %s.ptr63 = inttoptr i64 %target62 to ptr, !dbg !294
  %field64 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr63, i32 0, i32 2, !dbg !294
  %constraints = load i64, ptr %field64, align 8, !dbg !294
  %call65 = call i64 @List.len(i64 %constraints), !dbg !294
  %istr66 = call i64 @__vela_i64_to_string(i64 %call65), !dbg !294
  %concat67 = call i64 @__vela_string_concat(i64 %concat61, i64 %istr66), !dbg !294
  store i64 %concat67, ptr %r, align 8, !dbg !294, !tbaa !7
  %r68 = load i64, ptr %r, align 8, !dbg !295, !tbaa !7
  %concat69 = call i64 @__vela_string_concat(i64 %r68, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !295
  store i64 %concat69, ptr %r, align 8, !dbg !295, !tbaa !7
  %r70 = load i64, ptr %r, align 8, !dbg !296, !tbaa !7
  ret i64 %r70, !dbg !296
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/fuzz/engine.vl", directory: ".")
!2 = distinct !DISubprogram(name: "create_fuzz_config", linkageName: "create_fuzz_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 52, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "validate_fuzz_config", linkageName: "validate_fuzz_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !{!8, !8, i64 0}
!8 = !{!"vela_i64", !9, i64 0}
!9 = !{!"omnipotent_char", !10, i64 0}
!10 = !{!"Vela TBAA"}
!11 = !DILocation(line: 58, column: 37, scope: !6)
!12 = !DILocation(line: 59, column: 34, scope: !6)
!13 = !DILocation(line: 60, column: 30, scope: !6)
!14 = !DILocation(line: 61, column: 30, scope: !6)
!15 = !DILocation(line: 62, column: 26, scope: !6)
!16 = !DILocation(line: 63, column: 5, scope: !6)
!17 = distinct !DISubprogram(name: "constraint_kind_name", linkageName: "constraint_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!18 = !DILocation(line: 66, column: 20, scope: !17)
!19 = !DILocation(line: 67, column: 20, scope: !17)
!20 = !DILocation(line: 68, column: 20, scope: !17)
!21 = !DILocation(line: 69, column: 20, scope: !17)
!22 = !DILocation(line: 70, column: 20, scope: !17)
!23 = !DILocation(line: 71, column: 20, scope: !17)
!24 = !DILocation(line: 72, column: 5, scope: !17)
!25 = distinct !DISubprogram(name: "create_fuzz_target", linkageName: "create_fuzz_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!26 = !DILocation(line: 75, column: 5, scope: !25)
!27 = distinct !DISubprogram(name: "add_constraint", linkageName: "add_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!28 = distinct !DISubprogram(name: "make_empty_input", linkageName: "make_empty_input", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!29 = !DILocation(line: 84, column: 5, scope: !28)
!30 = distinct !DISubprogram(name: "next_seed", linkageName: "next_seed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !31)
!31 = !{!32}
!32 = !DILocalVariable(name: "x", scope: !30, file: !1, line: 87, type: !33)
!33 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!34 = !DILocation(line: 87, column: 5, scope: !30)
!35 = !DILocation(line: 87, scope: !30)
!36 = !DILocation(line: 88, column: 19, scope: !30)
!37 = !DILocation(line: 89, column: 7, scope: !30)
!38 = !DILocation(line: 90, column: 18, scope: !30)
!39 = !DILocation(line: 91, column: 5, scope: !30)
!40 = distinct !DISubprogram(name: "copy_data", linkageName: "copy_data", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !41)
!41 = !{!42, !43}
!42 = !DILocalVariable(name: "out", scope: !40, file: !1, line: 94, type: !33)
!43 = !DILocalVariable(name: "i", scope: !40, file: !1, line: 95, type: !33)
!44 = !DILocation(line: 94, column: 5, scope: !40)
!45 = !DILocation(line: 94, scope: !40)
!46 = !DILocation(line: 95, column: 5, scope: !40)
!47 = !DILocation(line: 95, scope: !40)
!48 = !DILocation(line: 96, column: 5, scope: !40)
!49 = !DILocation(line: 98, column: 11, scope: !40)
!50 = !DILocation(line: 100, column: 5, scope: !40)
!51 = distinct !DISubprogram(name: "generate_input", linkageName: "generate_input", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !52)
!52 = !{!53, !54, !55, !56, !57, !58, !59, !60}
!53 = !DILocalVariable(name: "rng", scope: !51, file: !1, line: 103, type: !33)
!54 = !DILocalVariable(name: "sz", scope: !51, file: !1, line: 107, type: !33)
!55 = !DILocalVariable(name: "i", scope: !51, file: !1, line: 109, type: !33)
!56 = !DILocalVariable(name: "c", scope: !51, file: !1, line: 111, type: !33)
!57 = !DILocalVariable(name: "max_v", scope: !51, file: !1, line: 113, type: !33)
!58 = !DILocalVariable(name: "data", scope: !51, file: !1, line: 121, type: !33)
!59 = !DILocalVariable(name: "j", scope: !51, file: !1, line: 122, type: !33)
!60 = !DILocalVariable(name: "bv", scope: !51, file: !1, line: 125, type: !33)
!61 = !DILocation(line: 103, column: 5, scope: !51)
!62 = !DILocation(line: 103, scope: !51)
!63 = !DILocation(line: 104, column: 23, scope: !51)
!64 = !DILocation(line: 105, column: 23, scope: !51)
!65 = !DILocation(line: 106, column: 9, scope: !51)
!66 = !DILocation(line: 107, column: 5, scope: !51)
!67 = !DILocation(line: 107, scope: !51)
!68 = !DILocation(line: 108, column: 20, scope: !51)
!69 = !DILocation(line: 109, column: 5, scope: !51)
!70 = !DILocation(line: 109, scope: !51)
!71 = !DILocation(line: 110, column: 5, scope: !51)
!72 = !DILocation(line: 111, column: 9, scope: !51)
!73 = !DILocation(line: 111, scope: !51)
!74 = !DILocation(line: 118, column: 11, scope: !51)
!75 = !DILocation(line: 113, column: 13, scope: !51)
!76 = !DILocation(line: 113, scope: !51)
!77 = !DILocation(line: 115, column: 32, scope: !51)
!78 = !DILocation(line: 114, column: 34, scope: !51)
!79 = !DILocation(line: 117, column: 50, scope: !51)
!80 = !DILocation(line: 120, column: 20, scope: !51)
!81 = !DILocation(line: 121, column: 5, scope: !51)
!82 = !DILocation(line: 121, scope: !51)
!83 = !DILocation(line: 122, column: 5, scope: !51)
!84 = !DILocation(line: 122, scope: !51)
!85 = !DILocation(line: 123, column: 5, scope: !51)
!86 = !DILocation(line: 124, column: 13, scope: !51)
!87 = !DILocation(line: 125, column: 9, scope: !51)
!88 = !DILocation(line: 125, scope: !51)
!89 = !DILocation(line: 130, column: 5, scope: !51)
!90 = !DILocation(line: 126, column: 24, scope: !51)
!91 = !DILocation(line: 128, column: 11, scope: !51)
!92 = distinct !DISubprogram(name: "mutate_input", linkageName: "mutate_input", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !93)
!93 = !{!94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111}
!94 = !DILocalVariable(name: "rng", scope: !92, file: !1, line: 133, type: !33)
!95 = !DILocalVariable(name: "strategy", scope: !92, file: !1, line: 136, type: !33)
!96 = !DILocalVariable(name: "orig", scope: !92, file: !1, line: 138, type: !33)
!97 = !DILocalVariable(name: "gen", scope: !92, file: !1, line: 139, type: !33)
!98 = !DILocalVariable(name: "pos", scope: !92, file: !1, line: 142, type: !33)
!99 = !DILocalVariable(name: "result", scope: !92, file: !1, line: 144, type: !33)
!100 = !DILocalVariable(name: "k", scope: !92, file: !1, line: 145, type: !33)
!101 = !DILocalVariable(name: "flipped", scope: !92, file: !1, line: 148, type: !33)
!102 = !DILocalVariable(name: "pos", scope: !92, file: !1, line: 156, type: !33)
!103 = !DILocalVariable(name: "nb", scope: !92, file: !1, line: 159, type: !33)
!104 = !DILocalVariable(name: "result", scope: !92, file: !1, line: 161, type: !33)
!105 = !DILocalVariable(name: "k", scope: !92, file: !1, line: 162, type: !33)
!106 = !DILocalVariable(name: "pos", scope: !92, file: !1, line: 172, type: !33)
!107 = !DILocalVariable(name: "result", scope: !92, file: !1, line: 174, type: !33)
!108 = !DILocalVariable(name: "k", scope: !92, file: !1, line: 175, type: !33)
!109 = !DILocalVariable(name: "half", scope: !92, file: !1, line: 182, type: !33)
!110 = !DILocalVariable(name: "result", scope: !92, file: !1, line: 183, type: !33)
!111 = !DILocalVariable(name: "k", scope: !92, file: !1, line: 184, type: !33)
!112 = !DILocation(line: 133, column: 5, scope: !92)
!113 = !DILocation(line: 133, scope: !92)
!114 = !DILocation(line: 134, column: 23, scope: !92)
!115 = !DILocation(line: 135, column: 9, scope: !92)
!116 = !DILocation(line: 136, column: 5, scope: !92)
!117 = !DILocation(line: 136, scope: !92)
!118 = !DILocation(line: 137, column: 32, scope: !92)
!119 = !DILocation(line: 138, column: 5, scope: !92)
!120 = !DILocation(line: 138, scope: !92)
!121 = !DILocation(line: 139, column: 5, scope: !92)
!122 = !DILocation(line: 139, scope: !92)
!123 = !DILocation(line: 141, column: 13, scope: !92)
!124 = !DILocation(line: 142, column: 9, scope: !92)
!125 = !DILocation(line: 142, scope: !92)
!126 = !DILocation(line: 153, column: 9, scope: !92)
!127 = !DILocation(line: 196, column: 5, scope: !92)
!128 = !DILocation(line: 143, column: 26, scope: !92)
!129 = !DILocation(line: 144, column: 9, scope: !92)
!130 = !DILocation(line: 144, scope: !92)
!131 = !DILocation(line: 145, column: 9, scope: !92)
!132 = !DILocation(line: 145, scope: !92)
!133 = !DILocation(line: 146, column: 9, scope: !92)
!134 = !DILocation(line: 148, column: 17, scope: !92)
!135 = !DILocation(line: 148, scope: !92)
!136 = !DILocation(line: 151, column: 15, scope: !92)
!137 = !DILocation(line: 155, column: 13, scope: !92)
!138 = !DILocation(line: 156, column: 9, scope: !92)
!139 = !DILocation(line: 156, scope: !92)
!140 = !DILocation(line: 169, column: 9, scope: !92)
!141 = !DILocation(line: 194, column: 9, scope: !92)
!142 = !DILocation(line: 157, column: 26, scope: !92)
!143 = !DILocation(line: 158, column: 13, scope: !92)
!144 = !DILocation(line: 159, column: 9, scope: !92)
!145 = !DILocation(line: 159, scope: !92)
!146 = !DILocation(line: 160, column: 24, scope: !92)
!147 = !DILocation(line: 161, column: 9, scope: !92)
!148 = !DILocation(line: 161, scope: !92)
!149 = !DILocation(line: 162, column: 9, scope: !92)
!150 = !DILocation(line: 162, scope: !92)
!151 = !DILocation(line: 163, column: 9, scope: !92)
!152 = !DILocation(line: 166, column: 15, scope: !92)
!153 = !DILocation(line: 171, column: 13, scope: !92)
!154 = !DILocation(line: 172, column: 9, scope: !92)
!155 = !DILocation(line: 172, scope: !92)
!156 = !DILocation(line: 180, column: 9, scope: !92)
!157 = !DILocation(line: 173, column: 26, scope: !92)
!158 = !DILocation(line: 174, column: 9, scope: !92)
!159 = !DILocation(line: 174, scope: !92)
!160 = !DILocation(line: 175, column: 9, scope: !92)
!161 = !DILocation(line: 175, scope: !92)
!162 = !DILocation(line: 176, column: 9, scope: !92)
!163 = !DILocation(line: 178, column: 15, scope: !92)
!164 = !DILocation(line: 182, column: 9, scope: !92)
!165 = !DILocation(line: 182, scope: !92)
!166 = !DILocation(line: 183, column: 9, scope: !92)
!167 = !DILocation(line: 183, scope: !92)
!168 = !DILocation(line: 184, column: 9, scope: !92)
!169 = !DILocation(line: 184, scope: !92)
!170 = !DILocation(line: 185, column: 9, scope: !92)
!171 = !DILocation(line: 187, column: 15, scope: !92)
!172 = !DILocation(line: 189, column: 11, scope: !92)
!173 = !DILocation(line: 190, column: 9, scope: !92)
!174 = !DILocation(line: 192, column: 15, scope: !92)
!175 = distinct !DISubprogram(name: "shrink_input", linkageName: "shrink_input", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !176)
!176 = !{!177, !178, !179, !180}
!177 = !DILocalVariable(name: "remove", scope: !175, file: !1, line: 202, type: !33)
!178 = !DILocalVariable(name: "new_size", scope: !175, file: !1, line: 205, type: !33)
!179 = !DILocalVariable(name: "result", scope: !175, file: !1, line: 207, type: !33)
!180 = !DILocalVariable(name: "i", scope: !175, file: !1, line: 208, type: !33)
!181 = !DILocation(line: 200, column: 9, scope: !175)
!182 = !DILocation(line: 202, column: 5, scope: !175)
!183 = !DILocation(line: 202, scope: !175)
!184 = !DILocation(line: 203, column: 29, scope: !175)
!185 = !DILocation(line: 204, column: 44, scope: !175)
!186 = !DILocation(line: 205, column: 5, scope: !175)
!187 = !DILocation(line: 205, scope: !175)
!188 = !DILocation(line: 206, column: 32, scope: !175)
!189 = !DILocation(line: 207, column: 5, scope: !175)
!190 = !DILocation(line: 207, scope: !175)
!191 = !DILocation(line: 208, column: 5, scope: !175)
!192 = !DILocation(line: 208, scope: !175)
!193 = !DILocation(line: 209, column: 5, scope: !175)
!194 = !DILocation(line: 211, column: 11, scope: !175)
!195 = !DILocation(line: 213, column: 5, scope: !175)
!196 = distinct !DISubprogram(name: "record_result", linkageName: "record_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!197 = !DILocation(line: 217, column: 27, scope: !196)
!198 = !DILocation(line: 219, column: 28, scope: !196)
!199 = distinct !DISubprogram(name: "is_interesting", linkageName: "is_interesting", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !200)
!200 = !{!201, !202, !203, !204}
!201 = !DILocalVariable(name: "i", scope: !199, file: !1, line: 224, type: !33)
!202 = !DILocalVariable(name: "entry", scope: !199, file: !1, line: 226, type: !33)
!203 = !DILocalVariable(name: "same", scope: !199, file: !1, line: 228, type: !33)
!204 = !DILocalVariable(name: "k", scope: !199, file: !1, line: 229, type: !33)
!205 = !DILocation(line: 224, column: 5, scope: !199)
!206 = !DILocation(line: 224, scope: !199)
!207 = !DILocation(line: 225, column: 5, scope: !199)
!208 = !DILocation(line: 226, column: 9, scope: !199)
!209 = !DILocation(line: 226, scope: !199)
!210 = !DILocation(line: 238, column: 5, scope: !199)
!211 = !DILocation(line: 228, column: 13, scope: !199)
!212 = !DILocation(line: 228, scope: !199)
!213 = !DILocation(line: 229, column: 13, scope: !199)
!214 = !DILocation(line: 229, scope: !199)
!215 = !DILocation(line: 230, column: 13, scope: !199)
!216 = !DILocation(line: 234, column: 23, scope: !199)
!217 = !DILocation(line: 236, column: 11, scope: !199)
!218 = !DILocation(line: 232, column: 19, scope: !199)
!219 = !DILocation(line: 231, column: 66, scope: !199)
!220 = distinct !DISubprogram(name: "result_status_name", linkageName: "result_status_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!221 = !DILocation(line: 241, column: 22, scope: !220)
!222 = !DILocation(line: 242, column: 22, scope: !220)
!223 = !DILocation(line: 243, column: 22, scope: !220)
!224 = !DILocation(line: 244, column: 22, scope: !220)
!225 = !DILocation(line: 245, column: 5, scope: !220)
!226 = distinct !DISubprogram(name: "create_fuzz_corpus", linkageName: "create_fuzz_corpus", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!227 = !DILocation(line: 248, column: 5, scope: !226)
!228 = distinct !DISubprogram(name: "apply_constraint", linkageName: "apply_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !229)
!229 = !{!230, !231, !232, !233, !234, !235}
!230 = !DILocalVariable(name: "cl", scope: !228, file: !1, line: 255, type: !33)
!231 = !DILocalVariable(name: "result", scope: !228, file: !1, line: 258, type: !33)
!232 = !DILocalVariable(name: "i", scope: !228, file: !1, line: 259, type: !33)
!233 = !DILocalVariable(name: "b", scope: !228, file: !1, line: 261, type: !33)
!234 = !DILocalVariable(name: "result", scope: !228, file: !1, line: 270, type: !33)
!235 = !DILocalVariable(name: "i", scope: !228, file: !1, line: 271, type: !33)
!236 = !DILocation(line: 255, column: 9, scope: !228)
!237 = !DILocation(line: 255, scope: !228)
!238 = !DILocation(line: 267, column: 9, scope: !228)
!239 = !DILocation(line: 256, column: 24, scope: !228)
!240 = !DILocation(line: 257, column: 26, scope: !228)
!241 = !DILocation(line: 258, column: 9, scope: !228)
!242 = !DILocation(line: 258, scope: !228)
!243 = !DILocation(line: 259, column: 9, scope: !228)
!244 = !DILocation(line: 259, scope: !228)
!245 = !DILocation(line: 260, column: 9, scope: !228)
!246 = !DILocation(line: 261, column: 13, scope: !228)
!247 = !DILocation(line: 261, scope: !228)
!248 = !DILocation(line: 262, column: 52, scope: !228)
!249 = !DILocation(line: 263, column: 52, scope: !228)
!250 = !DILocation(line: 265, column: 15, scope: !228)
!251 = !DILocation(line: 270, column: 9, scope: !228)
!252 = !DILocation(line: 270, scope: !228)
!253 = !DILocation(line: 271, column: 9, scope: !228)
!254 = !DILocation(line: 271, scope: !228)
!255 = !DILocation(line: 272, column: 9, scope: !228)
!256 = !DILocation(line: 276, column: 9, scope: !228)
!257 = !DILocation(line: 278, column: 5, scope: !228)
!258 = !DILocation(line: 274, column: 15, scope: !228)
!259 = distinct !DISubprogram(name: "merge_corpus", linkageName: "merge_corpus", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !260)
!260 = !{!261, !262, !263}
!261 = !DILocalVariable(name: "cov", scope: !259, file: !1, line: 281, type: !33)
!262 = !DILocalVariable(name: "merged", scope: !259, file: !1, line: 283, type: !33)
!263 = !DILocalVariable(name: "i", scope: !259, file: !1, line: 289, type: !33)
!264 = !DILocation(line: 281, column: 5, scope: !259)
!265 = !DILocation(line: 281, scope: !259)
!266 = !DILocation(line: 282, column: 40, scope: !259)
!267 = !DILocation(line: 283, column: 5, scope: !259)
!268 = !DILocation(line: 283, scope: !259)
!269 = !DILocation(line: 289, column: 5, scope: !259)
!270 = !DILocation(line: 289, scope: !259)
!271 = !DILocation(line: 290, column: 5, scope: !259)
!272 = !DILocation(line: 292, column: 11, scope: !259)
!273 = !DILocation(line: 294, column: 7, scope: !259)
!274 = !DILocation(line: 295, column: 5, scope: !259)
!275 = !DILocation(line: 297, column: 11, scope: !259)
!276 = !DILocation(line: 299, column: 5, scope: !259)
!277 = distinct !DISubprogram(name: "format_stats", linkageName: "format_stats", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!278 = !DILocation(line: 302, column: 5, scope: !277)
!279 = distinct !DISubprogram(name: "format_crash_report", linkageName: "format_crash_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !280)
!280 = !{!281, !282}
!281 = !DILocalVariable(name: "status", scope: !279, file: !1, line: 305, type: !33)
!282 = !DILocalVariable(name: "r", scope: !279, file: !1, line: 306, type: !33)
!283 = !DILocation(line: 305, column: 5, scope: !279)
!284 = !DILocation(line: 305, scope: !279)
!285 = !DILocation(line: 306, column: 5, scope: !279)
!286 = !DILocation(line: 306, scope: !279)
!287 = !DILocation(line: 307, column: 7, scope: !279)
!288 = !DILocation(line: 308, column: 7, scope: !279)
!289 = !DILocation(line: 309, column: 7, scope: !279)
!290 = !DILocation(line: 310, column: 7, scope: !279)
!291 = !DILocation(line: 311, column: 7, scope: !279)
!292 = !DILocation(line: 312, column: 7, scope: !279)
!293 = !DILocation(line: 314, column: 11, scope: !279)
!294 = !DILocation(line: 316, column: 7, scope: !279)
!295 = !DILocation(line: 317, column: 7, scope: !279)
!296 = !DILocation(line: 318, column: 5, scope: !279)

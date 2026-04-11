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
@.vstr.32 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"result.input.size}\00" }>
@.vstr.33 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" bytes\00" }>
@.vstr.34 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"\0AGeneration: \00" }>
@.vstr.35 = internal constant <{ i64, [25 x i8] }> <{ i64 24, [25 x i8] c"result.input.generation}\00" }>
@.vstr.36 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"\0AShrunk size: \00" }>
@.vstr.37 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"result.shrunk_input.size}\00" }>
@.vstr.38 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c" bytes\00" }>
@.vstr.39 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"\0AConstraints: \00" }>
@.vstr.40 = internal constant <{ i64, [26 x i8] }> <{ i64 25, [26 x i8] c"target.constraints.len()}\00" }>
@.vstr.41 = internal constant <{ i64, [20 x i8] }> <{ i64 19, [20 x i8] c"\0A=== End Report ===\00" }>

declare void @println(ptr)

define i64 @FuzzConfig.__field_get_max_iterations(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %max_iterations = load i64, ptr %f.ptr, align 8
  ret i64 %max_iterations
}

define i64 @FuzzConfig.__field_set_max_iterations(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConfig.__field_get_max_time_ms(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %max_time_ms = load i64, ptr %f.ptr, align 8
  ret i64 %max_time_ms
}

define i64 @FuzzConfig.__field_set_max_time_ms(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConfig.__field_get_seed(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %seed = load i64, ptr %f.ptr, align 8
  ret i64 %seed
}

define i64 @FuzzConfig.__field_set_seed(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConfig.__field_get_corpus_dir(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %corpus_dir = load i64, ptr %f.ptr, align 8
  ret i64 %corpus_dir
}

define i64 @FuzzConfig.__field_set_corpus_dir(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConfig.__field_get_workers(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %workers = load i64, ptr %f.ptr, align 8
  ret i64 %workers
}

define i64 @FuzzConfig.__field_set_workers(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConfig.__field_get_shrink_enabled(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %shrink_enabled = load i64, ptr %f.ptr, align 8
  ret i64 %shrink_enabled
}

define i64 @FuzzConfig.__field_set_shrink_enabled(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConfig.__field_get_adversarial(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %adversarial = load i64, ptr %f.ptr, align 8
  ret i64 %adversarial
}

define i64 @FuzzConfig.__field_set_adversarial(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConstraint.__field_get_field_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %field_name = load i64, ptr %f.ptr, align 8
  ret i64 %field_name
}

define i64 @FuzzConstraint.__field_set_field_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConstraint.__field_get_kind(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %kind = load i64, ptr %f.ptr, align 8
  ret i64 %kind
}

define i64 @FuzzConstraint.__field_set_kind(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConstraint.__field_get_value_str(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %value_str = load i64, ptr %f.ptr, align 8
  ret i64 %value_str
}

define i64 @FuzzConstraint.__field_set_value_str(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzConstraint.__field_get_value_int(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %value_int = load i64, ptr %f.ptr, align 8
  ret i64 %value_int
}

define i64 @FuzzConstraint.__field_set_value_int(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzTarget.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @FuzzTarget.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzTarget.__field_get_input_type(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %input_type = load i64, ptr %f.ptr, align 8
  ret i64 %input_type
}

define i64 @FuzzTarget.__field_set_input_type(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzTarget.__field_get_constraints(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %constraints = load i64, ptr %f.ptr, align 8
  ret i64 %constraints
}

define i64 @FuzzTarget.__field_set_constraints(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzInput.__field_get_data(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %data = load i64, ptr %f.ptr, align 8
  ret i64 %data
}

define i64 @FuzzInput.__field_set_data(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzInput.__field_get_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %size = load i64, ptr %f.ptr, align 8
  ret i64 %size
}

define i64 @FuzzInput.__field_set_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzInput.__field_get_generation(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %generation = load i64, ptr %f.ptr, align 8
  ret i64 %generation
}

define i64 @FuzzInput.__field_set_generation(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzResult.__field_get_status(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %status = load i64, ptr %f.ptr, align 8
  ret i64 %status
}

define i64 @FuzzResult.__field_set_status(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzResult.__field_get_input(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %input = load i64, ptr %f.ptr, align 8
  ret i64 %input
}

define i64 @FuzzResult.__field_set_input(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzResult.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @FuzzResult.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzResult.__field_get_shrunk_input(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %shrunk_input = load i64, ptr %f.ptr, align 8
  ret i64 %shrunk_input
}

define i64 @FuzzResult.__field_set_shrunk_input(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzCorpus.__field_get_entries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %entries = load i64, ptr %f.ptr, align 8
  ret i64 %entries
}

define i64 @FuzzCorpus.__field_set_entries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzCorpus.__field_get_crash_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %crash_count = load i64, ptr %f.ptr, align 8
  ret i64 %crash_count
}

define i64 @FuzzCorpus.__field_set_crash_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzCorpus.__field_get_pass_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %pass_count = load i64, ptr %f.ptr, align 8
  ret i64 %pass_count
}

define i64 @FuzzCorpus.__field_set_pass_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzCorpus.__field_get_coverage_map_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %coverage_map_size = load i64, ptr %f.ptr, align 8
  ret i64 %coverage_map_size
}

define i64 @FuzzCorpus.__field_set_coverage_map_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzStats.__field_get_total_runs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %total_runs = load i64, ptr %f.ptr, align 8
  ret i64 %total_runs
}

define i64 @FuzzStats.__field_set_total_runs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzStats.__field_get_crashes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %crashes = load i64, ptr %f.ptr, align 8
  ret i64 %crashes
}

define i64 @FuzzStats.__field_set_crashes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzStats.__field_get_timeouts(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %timeouts = load i64, ptr %f.ptr, align 8
  ret i64 %timeouts
}

define i64 @FuzzStats.__field_set_timeouts(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzStats.__field_get_unique_crashes(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %unique_crashes = load i64, ptr %f.ptr, align 8
  ret i64 %unique_crashes
}

define i64 @FuzzStats.__field_set_unique_crashes(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzStats.__field_get_corpus_size(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %corpus_size = load i64, ptr %f.ptr, align 8
  ret i64 %corpus_size
}

define i64 @FuzzStats.__field_set_corpus_size(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @FuzzStats.__field_get_coverage_pct(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %coverage_pct = load i64, ptr %f.ptr, align 8
  ret i64 %coverage_pct
}

define i64 @FuzzStats.__field_set_coverage_pct(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @create_fuzz_config() !dbg !2 {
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
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

define ptr @validate_fuzz_config(ptr %0) !dbg !6 {
entry:
  %config = alloca ptr, align 8, !dbg !5
  store ptr %0, ptr %config, align 8, !dbg !5
  %config1 = load ptr, ptr %config, align 8, !dbg !5
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !5
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !5
  %max_iterations = load i64, ptr %field, align 8, !dbg !5
  %le = icmp sle i64 %max_iterations, 0, !dbg !5
  %le.i64 = zext i1 %le to i64, !dbg !5
  %cond = trunc i64 %le.i64 to i1, !dbg !5
  br i1 %cond, label %then, label %else, !dbg !5

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [32 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64) to ptr), !dbg !7

else:                                             ; preds = %entry
  br label %merge, !dbg !7

merge:                                            ; preds = %else
  %config2 = load ptr, ptr %config, align 8, !dbg !7
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !7
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !7
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !7
  %max_time_ms = load i64, ptr %field5, align 8, !dbg !7
  %le6 = icmp sle i64 %max_time_ms, 0, !dbg !7
  %le.i647 = zext i1 %le6 to i64, !dbg !7
  %cond8 = trunc i64 %le.i647 to i1, !dbg !7
  br i1 %cond8, label %then9, label %else10, !dbg !7

then9:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [29 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !8

else10:                                           ; preds = %merge
  br label %merge11, !dbg !8

merge11:                                          ; preds = %else10
  %config12 = load ptr, ptr %config, align 8, !dbg !8
  %v.i6413 = ptrtoint ptr %config12 to i64, !dbg !8
  %s.ptr14 = inttoptr i64 %v.i6413 to ptr, !dbg !8
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 4, !dbg !8
  %workers = load i64, ptr %field15, align 8, !dbg !8
  %le16 = icmp sle i64 %workers, 0, !dbg !8
  %le.i6417 = zext i1 %le16 to i64, !dbg !8
  %cond18 = trunc i64 %le.i6417 to i1, !dbg !8
  br i1 %cond18, label %then19, label %else20, !dbg !8

then19:                                           ; preds = %merge11
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !9

else20:                                           ; preds = %merge11
  br label %merge21, !dbg !9

merge21:                                          ; preds = %else20
  %config22 = load ptr, ptr %config, align 8, !dbg !9
  %v.i6423 = ptrtoint ptr %config22 to i64, !dbg !9
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !9
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 4, !dbg !9
  %workers26 = load i64, ptr %field25, align 8, !dbg !9
  %gt = icmp sgt i64 %workers26, 64, !dbg !9
  %gt.i64 = zext i1 %gt to i64, !dbg !9
  %cond27 = trunc i64 %gt.i64 to i1, !dbg !9
  br i1 %cond27, label %then28, label %else29, !dbg !9

then28:                                           ; preds = %merge21
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !10

else29:                                           ; preds = %merge21
  br label %merge30, !dbg !10

merge30:                                          ; preds = %else29
  %config31 = load ptr, ptr %config, align 8, !dbg !10
  %v.i6432 = ptrtoint ptr %config31 to i64, !dbg !10
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !10
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !10
  %seed = load i64, ptr %field34, align 8, !dbg !10
  %lt = icmp slt i64 %seed, 0, !dbg !10
  %lt.i64 = zext i1 %lt to i64, !dbg !10
  %cond35 = trunc i64 %lt.i64 to i1, !dbg !10
  br i1 %cond35, label %then36, label %else37, !dbg !10

then36:                                           ; preds = %merge30
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !11

else37:                                           ; preds = %merge30
  br label %merge38, !dbg !11

merge38:                                          ; preds = %else37
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !12
}

define ptr @constraint_kind_name(i64 %0) !dbg !13 {
entry:
  %kind = alloca i64, align 8, !dbg !12
  store i64 %0, ptr %kind, align 8, !dbg !12
  %kind1 = load i64, ptr %kind, align 8, !dbg !12
  %eq = icmp eq i64 %kind1, 0, !dbg !12
  %eq.i64 = zext i1 %eq to i64, !dbg !12
  %cond = trunc i64 %eq.i64 to i1, !dbg !12
  br i1 %cond, label %then, label %else, !dbg !12

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !14

else:                                             ; preds = %entry
  br label %merge, !dbg !14

merge:                                            ; preds = %else
  %kind2 = load i64, ptr %kind, align 8, !dbg !14
  %eq3 = icmp eq i64 %kind2, 1, !dbg !14
  %eq.i644 = zext i1 %eq3 to i64, !dbg !14
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !14
  br i1 %cond5, label %then6, label %else7, !dbg !14

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !15

else7:                                            ; preds = %merge
  br label %merge8, !dbg !15

merge8:                                           ; preds = %else7
  %kind9 = load i64, ptr %kind, align 8, !dbg !15
  %eq10 = icmp eq i64 %kind9, 2, !dbg !15
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !15
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !15
  br i1 %cond12, label %then13, label %else14, !dbg !15

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64) to ptr), !dbg !16

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !16

merge15:                                          ; preds = %else14
  %kind16 = load i64, ptr %kind, align 8, !dbg !16
  %eq17 = icmp eq i64 %kind16, 3, !dbg !16
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !16
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !16
  br i1 %cond19, label %then20, label %else21, !dbg !16

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64) to ptr), !dbg !17

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !17

merge22:                                          ; preds = %else21
  %kind23 = load i64, ptr %kind, align 8, !dbg !17
  %eq24 = icmp eq i64 %kind23, 4, !dbg !17
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !17
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !17
  br i1 %cond26, label %then27, label %else28, !dbg !17

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64) to ptr), !dbg !18

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !18

merge29:                                          ; preds = %else28
  %kind30 = load i64, ptr %kind, align 8, !dbg !18
  %eq31 = icmp eq i64 %kind30, 5, !dbg !18
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !18
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !18
  br i1 %cond33, label %then34, label %else35, !dbg !18

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64) to ptr), !dbg !19

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !19

merge36:                                          ; preds = %else35
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64) to ptr), !dbg !20
}

define ptr @create_fuzz_target(ptr %0, ptr %1) !dbg !21 {
entry:
  %name = alloca ptr, align 8, !dbg !20
  store ptr %0, ptr %name, align 8, !dbg !20
  %input_type = alloca ptr, align 8, !dbg !20
  store ptr %1, ptr %input_type, align 8, !dbg !20
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %name1 = load ptr, ptr %name, align 8, !dbg !22
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !22
  store i64 %v.i64, ptr %field, align 8, !dbg !22
  %input_type2 = load ptr, ptr %input_type, align 8, !dbg !22
  %v.i643 = ptrtoint ptr %input_type2 to i64, !dbg !22
  %field4 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !22
  store i64 %v.i643, ptr %field4, align 8, !dbg !22
  %call = call i64 @List.new(), !dbg !22
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !22
  store i64 %call, ptr %field5, align 8, !dbg !22
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !22
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !22
  ret ptr %ret.ptr, !dbg !22
}

declare i64 @List.new()

define void @add_constraint(ptr %0, ptr %1) !dbg !23 {
entry:
  %target = alloca ptr, align 8, !dbg !22
  store ptr %0, ptr %target, align 8, !dbg !22
  %constraint = alloca ptr, align 8, !dbg !22
  store ptr %1, ptr %constraint, align 8, !dbg !22
  %target1 = load ptr, ptr %target, align 8, !dbg !22
  %v.i64 = ptrtoint ptr %target1 to i64, !dbg !22
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !22
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !22
  %constraints = load i64, ptr %field, align 8, !dbg !22
  %constraint2 = load ptr, ptr %constraint, align 8, !dbg !22
  %v.i643 = ptrtoint ptr %constraint2 to i64, !dbg !22
  %call = call i64 @List.push(i64 %constraints, i64 %v.i643), !dbg !22
  ret void, !dbg !22
}

declare i64 @List.push(i64, i64)

define internal ptr @make_empty_input() !dbg !24 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !25
  %call = call i64 @List.new(), !dbg !25
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !25
  store i64 %call, ptr %field, align 8, !dbg !25
  %field1 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !25
  store i64 0, ptr %field1, align 8, !dbg !25
  %field2 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !25
  store i64 0, ptr %field2, align 8, !dbg !25
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !25
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !25
  ret ptr %ret.ptr, !dbg !25
}

define internal i64 @next_seed(i64 %0) !dbg !26 {
entry:
  %s = alloca i64, align 8, !dbg !25
  store i64 %0, ptr %s, align 8, !dbg !25
  %x = alloca i64, align 8, !dbg !30
  %s1 = load i64, ptr %s, align 8, !dbg !30
  store i64 %s1, ptr %x, align 8, !dbg !30
    #dbg_declare(ptr %x, !28, !DIExpression(), !31)
  %x2 = load i64, ptr %x, align 8, !dbg !30
  %eq = icmp eq i64 %x2, 0, !dbg !30
  %eq.i64 = zext i1 %eq to i64, !dbg !30
  %cond = trunc i64 %eq.i64 to i1, !dbg !30
  br i1 %cond, label %then, label %else, !dbg !30

then:                                             ; preds = %entry
  store i64 1, ptr %x, align 8, !dbg !32
  br label %merge, !dbg !32

else:                                             ; preds = %entry
  br label %merge, !dbg !32

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !32
  %x3 = load i64, ptr %x, align 8, !dbg !33
  %mul = mul i64 %x3, 6364136223846793005, !dbg !33
  %add = add i64 %mul, 1442695040888963407, !dbg !33
  store i64 %add, ptr %x, align 8, !dbg !33
  %x4 = load i64, ptr %x, align 8, !dbg !33
  %lt = icmp slt i64 %x4, 0, !dbg !33
  %lt.i64 = zext i1 %lt to i64, !dbg !33
  %cond5 = trunc i64 %lt.i64 to i1, !dbg !33
  br i1 %cond5, label %then6, label %else7, !dbg !33

then6:                                            ; preds = %merge
  %x9 = load i64, ptr %x, align 8, !dbg !34
  %sub = sub i64 0, %x9, !dbg !34
  store i64 %sub, ptr %x, align 8, !dbg !34
  br label %merge8, !dbg !34

else7:                                            ; preds = %merge
  br label %merge8, !dbg !34

merge8:                                           ; preds = %else7, %then6
  %ifval10 = phi i64 [ %sub, %then6 ], [ 0, %else7 ], !dbg !34
  %x11 = load i64, ptr %x, align 8, !dbg !35
  ret i64 %x11, !dbg !35
}

define internal ptr @copy_data(ptr %0) !dbg !36 {
entry:
  %src = alloca ptr, align 8, !dbg !35
  store ptr %0, ptr %src, align 8, !dbg !35
  %out = alloca i64, align 8, !dbg !40
  %call = call i64 @List.new(), !dbg !40
  store i64 %call, ptr %out, align 8, !dbg !40
    #dbg_declare(ptr %out, !38, !DIExpression(), !41)
  %i = alloca i64, align 8, !dbg !42
  store i64 0, ptr %i, align 8, !dbg !42
    #dbg_declare(ptr %i, !39, !DIExpression(), !43)
  br label %while.cond, !dbg !44

while.cond:                                       ; preds = %while.body, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !44
  %src2 = load i64, ptr %src, align 8, !dbg !44
  %call3 = call i64 @List.len(i64 %src2), !dbg !44
  %lt = icmp slt i64 %i1, %call3, !dbg !44
  %lt.i64 = zext i1 %lt to i64, !dbg !44
  %cond = trunc i64 %lt.i64 to i1, !dbg !44
  br i1 %cond, label %while.body, label %while.end, !dbg !44

while.body:                                       ; preds = %while.cond
  %out4 = load i64, ptr %out, align 8, !dbg !44
  %src5 = load i64, ptr %src, align 8, !dbg !44
  %i6 = load i64, ptr %i, align 8, !dbg !44
  %call7 = call i64 @List.get(i64 %src5, i64 %i6), !dbg !44
  %call8 = call i64 @List.push(i64 %out4, i64 %call7), !dbg !44
  %i9 = load i64, ptr %i, align 8, !dbg !45
  %add = add i64 %i9, 1, !dbg !45
  store i64 %add, ptr %i, align 8, !dbg !45
  br label %while.cond, !dbg !45

while.end:                                        ; preds = %while.cond
  %out10 = load i64, ptr %out, align 8, !dbg !46
  %ret.ptr = inttoptr i64 %out10 to ptr, !dbg !46
  ret ptr %ret.ptr, !dbg !46
}

declare i64 @List.len(i64)

declare i64 @List.get(i64, i64)

define ptr @generate_input(ptr %0, ptr %1, i64 %2) !dbg !47 {
entry:
  %config = alloca ptr, align 8, !dbg !46
  store ptr %0, ptr %config, align 8, !dbg !46
  %target = alloca ptr, align 8, !dbg !46
  store ptr %1, ptr %target, align 8, !dbg !46
  %seed = alloca i64, align 8, !dbg !46
  store i64 %2, ptr %seed, align 8, !dbg !46
  %rng = alloca i64, align 8, !dbg !57
  %seed1 = load i64, ptr %seed, align 8, !dbg !57
  store i64 %seed1, ptr %rng, align 8, !dbg !57
    #dbg_declare(ptr %rng, !49, !DIExpression(), !58)
  %rng2 = load i64, ptr %rng, align 8, !dbg !57
  %eq = icmp eq i64 %rng2, 0, !dbg !57
  %eq.i64 = zext i1 %eq to i64, !dbg !57
  %cond = trunc i64 %eq.i64 to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  %config3 = load ptr, ptr %config, align 8, !dbg !59
  %v.i64 = ptrtoint ptr %config3 to i64, !dbg !59
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !59
  %seed4 = load i64, ptr %field, align 8, !dbg !59
  store i64 %seed4, ptr %rng, align 8, !dbg !59
  br label %merge, !dbg !59

else:                                             ; preds = %entry
  br label %merge, !dbg !59

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %seed4, %then ], [ 0, %else ], !dbg !59
  %rng5 = load i64, ptr %rng, align 8, !dbg !59
  %eq6 = icmp eq i64 %rng5, 0, !dbg !59
  %eq.i647 = zext i1 %eq6 to i64, !dbg !59
  %cond8 = trunc i64 %eq.i647 to i1, !dbg !59
  br i1 %cond8, label %then9, label %else10, !dbg !59

then9:                                            ; preds = %merge
  store i64 1, ptr %rng, align 8, !dbg !60
  br label %merge11, !dbg !60

else10:                                           ; preds = %merge
  br label %merge11, !dbg !60

merge11:                                          ; preds = %else10, %then9
  %ifval12 = phi i64 [ 1, %then9 ], [ 0, %else10 ], !dbg !60
  %rng13 = load i64, ptr %rng, align 8, !dbg !61
  %call = call i64 @next_seed(i64 %rng13), !dbg !61
  store i64 %call, ptr %rng, align 8, !dbg !61
  %sz = alloca i64, align 8, !dbg !62
  %rng14 = load i64, ptr %rng, align 8, !dbg !62
  %rem = srem i64 %rng14, 121, !dbg !62
  %add = add i64 %rem, 8, !dbg !62
  store i64 %add, ptr %sz, align 8, !dbg !62
    #dbg_declare(ptr %sz, !50, !DIExpression(), !63)
  %sz15 = load i64, ptr %sz, align 8, !dbg !62
  %lt = icmp slt i64 %sz15, 0, !dbg !62
  %lt.i64 = zext i1 %lt to i64, !dbg !62
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !62
  br i1 %cond16, label %then17, label %else18, !dbg !62

then17:                                           ; preds = %merge11
  %sz20 = load i64, ptr %sz, align 8, !dbg !64
  %sub = sub i64 0, %sz20, !dbg !64
  store i64 %sub, ptr %sz, align 8, !dbg !64
  br label %merge19, !dbg !64

else18:                                           ; preds = %merge11
  br label %merge19, !dbg !64

merge19:                                          ; preds = %else18, %then17
  %ifval21 = phi i64 [ %sub, %then17 ], [ 0, %else18 ], !dbg !64
  %i = alloca i64, align 8, !dbg !65
  store i64 0, ptr %i, align 8, !dbg !65
    #dbg_declare(ptr %i, !51, !DIExpression(), !66)
  br label %while.cond, !dbg !67

while.cond:                                       ; preds = %merge75, %merge19
  %i22 = load i64, ptr %i, align 8, !dbg !67
  %target23 = load ptr, ptr %target, align 8, !dbg !67
  %v.i6424 = ptrtoint ptr %target23 to i64, !dbg !67
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !67
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 2, !dbg !67
  %constraints = load i64, ptr %field26, align 8, !dbg !67
  %call27 = call i64 @List.len(i64 %constraints), !dbg !67
  %lt28 = icmp slt i64 %i22, %call27, !dbg !67
  %lt.i6429 = zext i1 %lt28 to i64, !dbg !67
  %cond30 = trunc i64 %lt.i6429 to i1, !dbg !67
  br i1 %cond30, label %while.body, label %while.end, !dbg !67

while.body:                                       ; preds = %while.cond
  %target31 = load ptr, ptr %target, align 8, !dbg !68
  %v.i6432 = ptrtoint ptr %target31 to i64, !dbg !68
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !68
  %field34 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 2, !dbg !68
  %constraints35 = load i64, ptr %field34, align 8, !dbg !68
  %i36 = load i64, ptr %i, align 8, !dbg !68
  %call37 = call i64 @List.get(i64 %constraints35, i64 %i36), !dbg !68
  %c = alloca i64, align 8, !dbg !68
  store i64 %call37, ptr %c, align 8, !dbg !68
    #dbg_declare(ptr %c, !52, !DIExpression(), !69)
  %f.ptr = inttoptr i64 %call37 to ptr, !dbg !68
  %fget = call i64 @FuzzConstraint.__field_get_kind(ptr %f.ptr), !dbg !68
  %eq38 = icmp eq i64 %fget, 3, !dbg !68
  %eq.i6439 = zext i1 %eq38 to i64, !dbg !68
  %cond40 = trunc i64 %eq.i6439 to i1, !dbg !68
  br i1 %cond40, label %then41, label %else42, !dbg !68

while.end:                                        ; preds = %while.cond
  %sz81 = load i64, ptr %sz, align 8, !dbg !70
  %lt82 = icmp slt i64 %sz81, 0, !dbg !70
  %lt.i6483 = zext i1 %lt82 to i64, !dbg !70
  %cond84 = trunc i64 %lt.i6483 to i1, !dbg !70
  br i1 %cond84, label %then85, label %else86, !dbg !70

then41:                                           ; preds = %while.body
  %max_v = alloca i64, align 8, !dbg !71
  %f.ptr44 = inttoptr i64 %call37 to ptr, !dbg !71
  %fget45 = call i64 @FuzzConstraint.__field_get_value_int(ptr %f.ptr44), !dbg !71
  store i64 %fget45, ptr %max_v, align 8, !dbg !71
    #dbg_declare(ptr %max_v, !53, !DIExpression(), !72)
  %max_v46 = load i64, ptr %max_v, align 8, !dbg !71
  %lt47 = icmp slt i64 %max_v46, 0, !dbg !71
  %lt.i6448 = zext i1 %lt47 to i64, !dbg !71
  %cond49 = trunc i64 %lt.i6448 to i1, !dbg !71
  br i1 %cond49, label %then50, label %else51, !dbg !71

else42:                                           ; preds = %while.body
  br label %merge43, !dbg !73

merge43:                                          ; preds = %else42, %merge59
  %ifval62 = phi i64 [ %ifval61, %merge59 ], [ 0, %else42 ], !dbg !73
  %f.ptr63 = inttoptr i64 %call37 to ptr, !dbg !73
  %fget64 = call i64 @FuzzConstraint.__field_get_kind(ptr %f.ptr63), !dbg !73
  %eq65 = icmp eq i64 %fget64, 2, !dbg !73
  %eq.i6466 = zext i1 %eq65 to i64, !dbg !73
  %and.l = trunc i64 %eq.i6466 to i1, !dbg !73
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !73

then50:                                           ; preds = %then41
  store i64 0, ptr %max_v, align 8, !dbg !74
  br label %merge52, !dbg !74

else51:                                           ; preds = %then41
  br label %merge52, !dbg !74

merge52:                                          ; preds = %else51, %then50
  %ifval53 = phi i64 [ 0, %then50 ], [ 0, %else51 ], !dbg !74
  %sz54 = load i64, ptr %sz, align 8, !dbg !74
  %max_v55 = load i64, ptr %max_v, align 8, !dbg !74
  %gt = icmp sgt i64 %sz54, %max_v55, !dbg !74
  %gt.i64 = zext i1 %gt to i64, !dbg !74
  %cond56 = trunc i64 %gt.i64 to i1, !dbg !74
  br i1 %cond56, label %then57, label %else58, !dbg !74

then57:                                           ; preds = %merge52
  %max_v60 = load i64, ptr %max_v, align 8, !dbg !73
  store i64 %max_v60, ptr %sz, align 8, !dbg !73
  br label %merge59, !dbg !73

else58:                                           ; preds = %merge52
  br label %merge59, !dbg !73

merge59:                                          ; preds = %else58, %then57
  %ifval61 = phi i64 [ %max_v60, %then57 ], [ 0, %else58 ], !dbg !73
  br label %merge43, !dbg !73

and.rhs:                                          ; preds = %merge43
  %sz67 = load i64, ptr %sz, align 8, !dbg !73
  %f.ptr68 = inttoptr i64 %call37 to ptr, !dbg !73
  %fget69 = call i64 @FuzzConstraint.__field_get_value_int(ptr %f.ptr68), !dbg !73
  %lt70 = icmp slt i64 %sz67, %fget69, !dbg !73
  %lt.i6471 = zext i1 %lt70 to i64, !dbg !73
  %and.r = trunc i64 %lt.i6471 to i1, !dbg !73
  br label %and.merge, !dbg !73

and.merge:                                        ; preds = %and.rhs, %merge43
  %and = phi i64 [ 0, %merge43 ], [ %lt.i6471, %and.rhs ], !dbg !73
  %cond72 = trunc i64 %and to i1, !dbg !73
  br i1 %cond72, label %then73, label %else74, !dbg !73

then73:                                           ; preds = %and.merge
  %f.ptr76 = inttoptr i64 %call37 to ptr, !dbg !75
  %fget77 = call i64 @FuzzConstraint.__field_get_value_int(ptr %f.ptr76), !dbg !75
  store i64 %fget77, ptr %sz, align 8, !dbg !75
  br label %merge75, !dbg !75

else74:                                           ; preds = %and.merge
  br label %merge75, !dbg !75

merge75:                                          ; preds = %else74, %then73
  %ifval78 = phi i64 [ %fget77, %then73 ], [ 0, %else74 ], !dbg !75
  %i79 = load i64, ptr %i, align 8, !dbg !70
  %add80 = add i64 %i79, 1, !dbg !70
  store i64 %add80, ptr %i, align 8, !dbg !70
  br label %while.cond, !dbg !70

then85:                                           ; preds = %while.end
  store i64 0, ptr %sz, align 8, !dbg !76
  br label %merge87, !dbg !76

else86:                                           ; preds = %while.end
  br label %merge87, !dbg !76

merge87:                                          ; preds = %else86, %then85
  %ifval88 = phi i64 [ 0, %then85 ], [ 0, %else86 ], !dbg !76
  %data = alloca i64, align 8, !dbg !77
  %call89 = call i64 @List.new(), !dbg !77
  store i64 %call89, ptr %data, align 8, !dbg !77
    #dbg_declare(ptr %data, !54, !DIExpression(), !78)
  %j = alloca i64, align 8, !dbg !79
  store i64 0, ptr %j, align 8, !dbg !79
    #dbg_declare(ptr %j, !55, !DIExpression(), !80)
  br label %while.cond90, !dbg !81

while.cond90:                                     ; preds = %merge108, %merge87
  %j93 = load i64, ptr %j, align 8, !dbg !81
  %sz94 = load i64, ptr %sz, align 8, !dbg !81
  %lt95 = icmp slt i64 %j93, %sz94, !dbg !81
  %lt.i6496 = zext i1 %lt95 to i64, !dbg !81
  %cond97 = trunc i64 %lt.i6496 to i1, !dbg !81
  br i1 %cond97, label %while.body91, label %while.end92, !dbg !81

while.body91:                                     ; preds = %while.cond90
  %rng98 = load i64, ptr %rng, align 8, !dbg !82
  %call99 = call i64 @next_seed(i64 %rng98), !dbg !82
  store i64 %call99, ptr %rng, align 8, !dbg !82
  %bv = alloca i64, align 8, !dbg !83
  %rng100 = load i64, ptr %rng, align 8, !dbg !83
  %rem101 = srem i64 %rng100, 256, !dbg !83
  store i64 %rem101, ptr %bv, align 8, !dbg !83
    #dbg_declare(ptr %bv, !56, !DIExpression(), !84)
  %bv102 = load i64, ptr %bv, align 8, !dbg !83
  %lt103 = icmp slt i64 %bv102, 0, !dbg !83
  %lt.i64104 = zext i1 %lt103 to i64, !dbg !83
  %cond105 = trunc i64 %lt.i64104 to i1, !dbg !83
  br i1 %cond105, label %then106, label %else107, !dbg !83

while.end92:                                      ; preds = %while.cond90
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !85
  %data117 = load i64, ptr %data, align 8, !dbg !85
  %field118 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !85
  store i64 %data117, ptr %field118, align 8, !dbg !85
  %sz119 = load i64, ptr %sz, align 8, !dbg !85
  %field120 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !85
  store i64 %sz119, ptr %field120, align 8, !dbg !85
  %field121 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !85
  store i64 0, ptr %field121, align 8, !dbg !85
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !85
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !85
  ret ptr %ret.ptr, !dbg !85

then106:                                          ; preds = %while.body91
  %bv109 = load i64, ptr %bv, align 8, !dbg !86
  %sub110 = sub i64 0, %bv109, !dbg !86
  store i64 %sub110, ptr %bv, align 8, !dbg !86
  br label %merge108, !dbg !86

else107:                                          ; preds = %while.body91
  br label %merge108, !dbg !86

merge108:                                         ; preds = %else107, %then106
  %ifval111 = phi i64 [ %sub110, %then106 ], [ 0, %else107 ], !dbg !86
  %data112 = load i64, ptr %data, align 8, !dbg !86
  %bv113 = load i64, ptr %bv, align 8, !dbg !86
  %call114 = call i64 @List.push(i64 %data112, i64 %bv113), !dbg !86
  %j115 = load i64, ptr %j, align 8, !dbg !87
  %add116 = add i64 %j115, 1, !dbg !87
  store i64 %add116, ptr %j, align 8, !dbg !87
  br label %while.cond90, !dbg !87
}

define ptr @mutate_input(ptr %0, i64 %1) !dbg !88 {
entry:
  %input = alloca ptr, align 8, !dbg !85
  store ptr %0, ptr %input, align 8, !dbg !85
  %seed = alloca i64, align 8, !dbg !85
  store i64 %1, ptr %seed, align 8, !dbg !85
  %rng = alloca i64, align 8, !dbg !108
  %seed1 = load i64, ptr %seed, align 8, !dbg !108
  store i64 %seed1, ptr %rng, align 8, !dbg !108
    #dbg_declare(ptr %rng, !90, !DIExpression(), !109)
  %rng2 = load i64, ptr %rng, align 8, !dbg !108
  %eq = icmp eq i64 %rng2, 0, !dbg !108
  %eq.i64 = zext i1 %eq to i64, !dbg !108
  %cond = trunc i64 %eq.i64 to i1, !dbg !108
  br i1 %cond, label %then, label %else, !dbg !108

then:                                             ; preds = %entry
  store i64 1, ptr %rng, align 8, !dbg !110
  br label %merge, !dbg !110

else:                                             ; preds = %entry
  br label %merge, !dbg !110

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 1, %then ], [ 0, %else ], !dbg !110
  %rng3 = load i64, ptr %rng, align 8, !dbg !111
  %call = call i64 @next_seed(i64 %rng3), !dbg !111
  store i64 %call, ptr %rng, align 8, !dbg !111
  %strategy = alloca i64, align 8, !dbg !112
  %rng4 = load i64, ptr %rng, align 8, !dbg !112
  %rem = srem i64 %rng4, 4, !dbg !112
  store i64 %rem, ptr %strategy, align 8, !dbg !112
    #dbg_declare(ptr %strategy, !91, !DIExpression(), !113)
  %strategy5 = load i64, ptr %strategy, align 8, !dbg !112
  %lt = icmp slt i64 %strategy5, 0, !dbg !112
  %lt.i64 = zext i1 %lt to i64, !dbg !112
  %cond6 = trunc i64 %lt.i64 to i1, !dbg !112
  br i1 %cond6, label %then7, label %else8, !dbg !112

then7:                                            ; preds = %merge
  %strategy10 = load i64, ptr %strategy, align 8, !dbg !114
  %sub = sub i64 0, %strategy10, !dbg !114
  store i64 %sub, ptr %strategy, align 8, !dbg !114
  br label %merge9, !dbg !114

else8:                                            ; preds = %merge
  br label %merge9, !dbg !114

merge9:                                           ; preds = %else8, %then7
  %ifval11 = phi i64 [ %sub, %then7 ], [ 0, %else8 ], !dbg !114
  %orig = alloca i64, align 8, !dbg !115
  %input12 = load ptr, ptr %input, align 8, !dbg !115
  %v.i64 = ptrtoint ptr %input12 to i64, !dbg !115
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !115
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !115
  %data = load i64, ptr %field, align 8, !dbg !115
  %a.ptr = inttoptr i64 %data to ptr, !dbg !115
  %call13 = call ptr @copy_data(ptr %a.ptr), !dbg !115
  %r.i64 = ptrtoint ptr %call13 to i64, !dbg !115
  store i64 %r.i64, ptr %orig, align 8, !dbg !115
    #dbg_declare(ptr %orig, !92, !DIExpression(), !116)
  %gen = alloca i64, align 8, !dbg !117
  %input14 = load ptr, ptr %input, align 8, !dbg !117
  %v.i6415 = ptrtoint ptr %input14 to i64, !dbg !117
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !117
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !117
  %generation = load i64, ptr %field17, align 8, !dbg !117
  %add = add i64 %generation, 1, !dbg !117
  store i64 %add, ptr %gen, align 8, !dbg !117
    #dbg_declare(ptr %gen, !93, !DIExpression(), !118)
  %strategy18 = load i64, ptr %strategy, align 8, !dbg !117
  %eq19 = icmp eq i64 %strategy18, 0, !dbg !117
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !117
  %and.l = trunc i64 %eq.i6420 to i1, !dbg !117
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !117

and.rhs:                                          ; preds = %merge9
  %orig21 = load i64, ptr %orig, align 8, !dbg !117
  %call22 = call i64 @List.len(i64 %orig21), !dbg !117
  %gt = icmp sgt i64 %call22, 0, !dbg !117
  %gt.i64 = zext i1 %gt to i64, !dbg !117
  %and.r = trunc i64 %gt.i64 to i1, !dbg !117
  br label %and.merge, !dbg !117

and.merge:                                        ; preds = %and.rhs, %merge9
  %and = phi i64 [ 0, %merge9 ], [ %gt.i64, %and.rhs ], !dbg !117
  %cond23 = trunc i64 %and to i1, !dbg !117
  br i1 %cond23, label %then24, label %else25, !dbg !117

then24:                                           ; preds = %and.merge
  %rng27 = load i64, ptr %rng, align 8, !dbg !119
  %call28 = call i64 @next_seed(i64 %rng27), !dbg !119
  store i64 %call28, ptr %rng, align 8, !dbg !119
  %pos = alloca i64, align 8, !dbg !120
  %rng29 = load i64, ptr %rng, align 8, !dbg !120
  %orig30 = load i64, ptr %orig, align 8, !dbg !120
  %call31 = call i64 @List.len(i64 %orig30), !dbg !120
  %rem32 = srem i64 %rng29, %call31, !dbg !120
  store i64 %rem32, ptr %pos, align 8, !dbg !120
    #dbg_declare(ptr %pos, !94, !DIExpression(), !121)
  %pos33 = load i64, ptr %pos, align 8, !dbg !120
  %lt34 = icmp slt i64 %pos33, 0, !dbg !120
  %lt.i6435 = zext i1 %lt34 to i64, !dbg !120
  %cond36 = trunc i64 %lt.i6435 to i1, !dbg !120
  br i1 %cond36, label %then37, label %else38, !dbg !120

else25:                                           ; preds = %and.merge
  %strategy81 = load i64, ptr %strategy, align 8, !dbg !122
  %eq82 = icmp eq i64 %strategy81, 1, !dbg !122
  %eq.i6483 = zext i1 %eq82 to i64, !dbg !122
  %cond84 = trunc i64 %eq.i6483 to i1, !dbg !122
  br i1 %cond84, label %then85, label %else86, !dbg !122

merge26:                                          ; preds = %merge87
  %struct296 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !123
  %orig297 = load i64, ptr %orig, align 8, !dbg !123
  %field298 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct296, i32 0, i32 0, !dbg !123
  store i64 %orig297, ptr %field298, align 8, !dbg !123
  %orig299 = load i64, ptr %orig, align 8, !dbg !123
  %call300 = call i64 @List.len(i64 %orig299), !dbg !123
  %field301 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct296, i32 0, i32 1, !dbg !123
  store i64 %call300, ptr %field301, align 8, !dbg !123
  %gen302 = load i64, ptr %gen, align 8, !dbg !123
  %field303 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct296, i32 0, i32 2, !dbg !123
  store i64 %gen302, ptr %field303, align 8, !dbg !123
  %struct.i64304 = ptrtoint ptr %struct296 to i64, !dbg !123
  %ret.ptr305 = inttoptr i64 %struct.i64304 to ptr, !dbg !123
  ret ptr %ret.ptr305, !dbg !123

then37:                                           ; preds = %then24
  %pos40 = load i64, ptr %pos, align 8, !dbg !124
  %sub41 = sub i64 0, %pos40, !dbg !124
  store i64 %sub41, ptr %pos, align 8, !dbg !124
  br label %merge39, !dbg !124

else38:                                           ; preds = %then24
  br label %merge39, !dbg !124

merge39:                                          ; preds = %else38, %then37
  %ifval42 = phi i64 [ %sub41, %then37 ], [ 0, %else38 ], !dbg !124
  %result = alloca i64, align 8, !dbg !125
  %call43 = call i64 @List.new(), !dbg !125
  store i64 %call43, ptr %result, align 8, !dbg !125
    #dbg_declare(ptr %result, !95, !DIExpression(), !126)
  %k = alloca i64, align 8, !dbg !127
  store i64 0, ptr %k, align 8, !dbg !127
    #dbg_declare(ptr %k, !96, !DIExpression(), !128)
  br label %while.cond, !dbg !129

while.cond:                                       ; preds = %merge57, %merge39
  %k44 = load i64, ptr %k, align 8, !dbg !129
  %orig45 = load i64, ptr %orig, align 8, !dbg !129
  %call46 = call i64 @List.len(i64 %orig45), !dbg !129
  %lt47 = icmp slt i64 %k44, %call46, !dbg !129
  %lt.i6448 = zext i1 %lt47 to i64, !dbg !129
  %cond49 = trunc i64 %lt.i6448 to i1, !dbg !129
  br i1 %cond49, label %while.body, label %while.end, !dbg !129

while.body:                                       ; preds = %while.cond
  %k50 = load i64, ptr %k, align 8, !dbg !129
  %pos51 = load i64, ptr %pos, align 8, !dbg !129
  %eq52 = icmp eq i64 %k50, %pos51, !dbg !129
  %eq.i6453 = zext i1 %eq52 to i64, !dbg !129
  %cond54 = trunc i64 %eq.i6453 to i1, !dbg !129
  br i1 %cond54, label %then55, label %else56, !dbg !129

while.end:                                        ; preds = %while.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !122
  %result74 = load i64, ptr %result, align 8, !dbg !122
  %field75 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !122
  store i64 %result74, ptr %field75, align 8, !dbg !122
  %result76 = load i64, ptr %result, align 8, !dbg !122
  %call77 = call i64 @List.len(i64 %result76), !dbg !122
  %field78 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !122
  store i64 %call77, ptr %field78, align 8, !dbg !122
  %gen79 = load i64, ptr %gen, align 8, !dbg !122
  %field80 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !122
  store i64 %gen79, ptr %field80, align 8, !dbg !122
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !122
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !122
  ret ptr %ret.ptr, !dbg !122

then55:                                           ; preds = %while.body
  %flipped = alloca i64, align 8, !dbg !130
  %orig58 = load i64, ptr %orig, align 8, !dbg !130
  %pos59 = load i64, ptr %pos, align 8, !dbg !130
  %call60 = call i64 @List.get(i64 %orig58, i64 %pos59), !dbg !130
  %add61 = add i64 %call60, 1, !dbg !130
  %rem62 = srem i64 %add61, 256, !dbg !130
  store i64 %rem62, ptr %flipped, align 8, !dbg !130
    #dbg_declare(ptr %flipped, !97, !DIExpression(), !131)
  %result63 = load i64, ptr %result, align 8, !dbg !130
  %flipped64 = load i64, ptr %flipped, align 8, !dbg !130
  %call65 = call i64 @List.push(i64 %result63, i64 %flipped64), !dbg !130
  br label %merge57, !dbg !130

else56:                                           ; preds = %while.body
  %result66 = load i64, ptr %result, align 8, !dbg !130
  %orig67 = load i64, ptr %orig, align 8, !dbg !130
  %k68 = load i64, ptr %k, align 8, !dbg !130
  %call69 = call i64 @List.get(i64 %orig67, i64 %k68), !dbg !130
  %call70 = call i64 @List.push(i64 %result66, i64 %call69), !dbg !130
  br label %merge57, !dbg !130

merge57:                                          ; preds = %else56, %then55
  %ifval71 = phi i64 [ %call65, %then55 ], [ %call70, %else56 ], !dbg !130
  %k72 = load i64, ptr %k, align 8, !dbg !132
  %add73 = add i64 %k72, 1, !dbg !132
  store i64 %add73, ptr %k, align 8, !dbg !132
  br label %while.cond, !dbg !132

then85:                                           ; preds = %else25
  %rng88 = load i64, ptr %rng, align 8, !dbg !133
  %call89 = call i64 @next_seed(i64 %rng88), !dbg !133
  store i64 %call89, ptr %rng, align 8, !dbg !133
  %pos90 = alloca i64, align 8, !dbg !134
  %rng91 = load i64, ptr %rng, align 8, !dbg !134
  %orig92 = load i64, ptr %orig, align 8, !dbg !134
  %call93 = call i64 @List.len(i64 %orig92), !dbg !134
  %add94 = add i64 %call93, 1, !dbg !134
  %rem95 = srem i64 %rng91, %add94, !dbg !134
  store i64 %rem95, ptr %pos90, align 8, !dbg !134
    #dbg_declare(ptr %pos90, !98, !DIExpression(), !135)
  %pos96 = load i64, ptr %pos90, align 8, !dbg !134
  %lt97 = icmp slt i64 %pos96, 0, !dbg !134
  %lt.i6498 = zext i1 %lt97 to i64, !dbg !134
  %cond99 = trunc i64 %lt.i6498 to i1, !dbg !134
  br i1 %cond99, label %then100, label %else101, !dbg !134

else86:                                           ; preds = %else25
  %strategy174 = load i64, ptr %strategy, align 8, !dbg !136
  %eq175 = icmp eq i64 %strategy174, 2, !dbg !136
  %eq.i64176 = zext i1 %eq175 to i64, !dbg !136
  %and.l177 = trunc i64 %eq.i64176 to i1, !dbg !136
  br i1 %and.l177, label %and.rhs178, label %and.merge179, !dbg !136

merge87:                                          ; preds = %merge189
  br label %merge26, !dbg !137

then100:                                          ; preds = %then85
  %pos103 = load i64, ptr %pos90, align 8, !dbg !138
  %sub104 = sub i64 0, %pos103, !dbg !138
  store i64 %sub104, ptr %pos90, align 8, !dbg !138
  br label %merge102, !dbg !138

else101:                                          ; preds = %then85
  br label %merge102, !dbg !138

merge102:                                         ; preds = %else101, %then100
  %ifval105 = phi i64 [ %sub104, %then100 ], [ 0, %else101 ], !dbg !138
  %rng106 = load i64, ptr %rng, align 8, !dbg !139
  %call107 = call i64 @next_seed(i64 %rng106), !dbg !139
  store i64 %call107, ptr %rng, align 8, !dbg !139
  %nb = alloca i64, align 8, !dbg !140
  %rng108 = load i64, ptr %rng, align 8, !dbg !140
  %rem109 = srem i64 %rng108, 256, !dbg !140
  store i64 %rem109, ptr %nb, align 8, !dbg !140
    #dbg_declare(ptr %nb, !99, !DIExpression(), !141)
  %nb110 = load i64, ptr %nb, align 8, !dbg !140
  %lt111 = icmp slt i64 %nb110, 0, !dbg !140
  %lt.i64112 = zext i1 %lt111 to i64, !dbg !140
  %cond113 = trunc i64 %lt.i64112 to i1, !dbg !140
  br i1 %cond113, label %then114, label %else115, !dbg !140

then114:                                          ; preds = %merge102
  %nb117 = load i64, ptr %nb, align 8, !dbg !142
  %sub118 = sub i64 0, %nb117, !dbg !142
  store i64 %sub118, ptr %nb, align 8, !dbg !142
  br label %merge116, !dbg !142

else115:                                          ; preds = %merge102
  br label %merge116, !dbg !142

merge116:                                         ; preds = %else115, %then114
  %ifval119 = phi i64 [ %sub118, %then114 ], [ 0, %else115 ], !dbg !142
  %result120 = alloca i64, align 8, !dbg !143
  %call121 = call i64 @List.new(), !dbg !143
  store i64 %call121, ptr %result120, align 8, !dbg !143
    #dbg_declare(ptr %result120, !100, !DIExpression(), !144)
  %k122 = alloca i64, align 8, !dbg !145
  store i64 0, ptr %k122, align 8, !dbg !145
    #dbg_declare(ptr %k122, !101, !DIExpression(), !146)
  br label %while.cond123, !dbg !147

while.cond123:                                    ; preds = %merge139, %merge116
  %k126 = load i64, ptr %k122, align 8, !dbg !147
  %orig127 = load i64, ptr %orig, align 8, !dbg !147
  %call128 = call i64 @List.len(i64 %orig127), !dbg !147
  %lt129 = icmp slt i64 %k126, %call128, !dbg !147
  %lt.i64130 = zext i1 %lt129 to i64, !dbg !147
  %cond131 = trunc i64 %lt.i64130 to i1, !dbg !147
  br i1 %cond131, label %while.body124, label %while.end125, !dbg !147

while.body124:                                    ; preds = %while.cond123
  %k132 = load i64, ptr %k122, align 8, !dbg !147
  %pos133 = load i64, ptr %pos90, align 8, !dbg !147
  %eq134 = icmp eq i64 %k132, %pos133, !dbg !147
  %eq.i64135 = zext i1 %eq134 to i64, !dbg !147
  %cond136 = trunc i64 %eq.i64135 to i1, !dbg !147
  br i1 %cond136, label %then137, label %else138, !dbg !147

while.end125:                                     ; preds = %while.cond123
  %pos151 = load i64, ptr %pos90, align 8, !dbg !148
  %orig152 = load i64, ptr %orig, align 8, !dbg !148
  %call153 = call i64 @List.len(i64 %orig152), !dbg !148
  %eq154 = icmp eq i64 %pos151, %call153, !dbg !148
  %eq.i64155 = zext i1 %eq154 to i64, !dbg !148
  %cond156 = trunc i64 %eq.i64155 to i1, !dbg !148
  br i1 %cond156, label %then157, label %else158, !dbg !148

then137:                                          ; preds = %while.body124
  %result140 = load i64, ptr %result120, align 8, !dbg !147
  %nb141 = load i64, ptr %nb, align 8, !dbg !147
  %call142 = call i64 @List.push(i64 %result140, i64 %nb141), !dbg !147
  br label %merge139, !dbg !147

else138:                                          ; preds = %while.body124
  br label %merge139, !dbg !147

merge139:                                         ; preds = %else138, %then137
  %ifval143 = phi i64 [ %call142, %then137 ], [ 0, %else138 ], !dbg !147
  %result144 = load i64, ptr %result120, align 8, !dbg !147
  %orig145 = load i64, ptr %orig, align 8, !dbg !147
  %k146 = load i64, ptr %k122, align 8, !dbg !147
  %call147 = call i64 @List.get(i64 %orig145, i64 %k146), !dbg !147
  %call148 = call i64 @List.push(i64 %result144, i64 %call147), !dbg !147
  %k149 = load i64, ptr %k122, align 8, !dbg !148
  %add150 = add i64 %k149, 1, !dbg !148
  store i64 %add150, ptr %k122, align 8, !dbg !148
  br label %while.cond123, !dbg !148

then157:                                          ; preds = %while.end125
  %result160 = load i64, ptr %result120, align 8, !dbg !148
  %nb161 = load i64, ptr %nb, align 8, !dbg !148
  %call162 = call i64 @List.push(i64 %result160, i64 %nb161), !dbg !148
  br label %merge159, !dbg !148

else158:                                          ; preds = %while.end125
  br label %merge159, !dbg !148

merge159:                                         ; preds = %else158, %then157
  %ifval163 = phi i64 [ %call162, %then157 ], [ 0, %else158 ], !dbg !148
  %struct164 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !136
  %result165 = load i64, ptr %result120, align 8, !dbg !136
  %field166 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct164, i32 0, i32 0, !dbg !136
  store i64 %result165, ptr %field166, align 8, !dbg !136
  %result167 = load i64, ptr %result120, align 8, !dbg !136
  %call168 = call i64 @List.len(i64 %result167), !dbg !136
  %field169 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct164, i32 0, i32 1, !dbg !136
  store i64 %call168, ptr %field169, align 8, !dbg !136
  %gen170 = load i64, ptr %gen, align 8, !dbg !136
  %field171 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct164, i32 0, i32 2, !dbg !136
  store i64 %gen170, ptr %field171, align 8, !dbg !136
  %struct.i64172 = ptrtoint ptr %struct164 to i64, !dbg !136
  %ret.ptr173 = inttoptr i64 %struct.i64172 to ptr, !dbg !136
  ret ptr %ret.ptr173, !dbg !136

and.rhs178:                                       ; preds = %else86
  %orig180 = load i64, ptr %orig, align 8, !dbg !136
  %call181 = call i64 @List.len(i64 %orig180), !dbg !136
  %gt182 = icmp sgt i64 %call181, 1, !dbg !136
  %gt.i64183 = zext i1 %gt182 to i64, !dbg !136
  %and.r184 = trunc i64 %gt.i64183 to i1, !dbg !136
  br label %and.merge179, !dbg !136

and.merge179:                                     ; preds = %and.rhs178, %else86
  %and185 = phi i64 [ 0, %else86 ], [ %gt.i64183, %and.rhs178 ], !dbg !136
  %cond186 = trunc i64 %and185 to i1, !dbg !136
  br i1 %cond186, label %then187, label %else188, !dbg !136

then187:                                          ; preds = %and.merge179
  %rng190 = load i64, ptr %rng, align 8, !dbg !149
  %call191 = call i64 @next_seed(i64 %rng190), !dbg !149
  store i64 %call191, ptr %rng, align 8, !dbg !149
  %pos192 = alloca i64, align 8, !dbg !150
  %rng193 = load i64, ptr %rng, align 8, !dbg !150
  %orig194 = load i64, ptr %orig, align 8, !dbg !150
  %call195 = call i64 @List.len(i64 %orig194), !dbg !150
  %rem196 = srem i64 %rng193, %call195, !dbg !150
  store i64 %rem196, ptr %pos192, align 8, !dbg !150
    #dbg_declare(ptr %pos192, !102, !DIExpression(), !151)
  %pos197 = load i64, ptr %pos192, align 8, !dbg !150
  %lt198 = icmp slt i64 %pos197, 0, !dbg !150
  %lt.i64199 = zext i1 %lt198 to i64, !dbg !150
  %cond200 = trunc i64 %lt.i64199 to i1, !dbg !150
  br i1 %cond200, label %then201, label %else202, !dbg !150

else188:                                          ; preds = %and.merge179
  %orig243 = load i64, ptr %orig, align 8, !dbg !152
  %call244 = call i64 @List.len(i64 %orig243), !dbg !152
  %ge = icmp sge i64 %call244, 2, !dbg !152
  %ge.i64 = zext i1 %ge to i64, !dbg !152
  %cond245 = trunc i64 %ge.i64 to i1, !dbg !152
  br i1 %cond245, label %then246, label %else247, !dbg !152

merge189:                                         ; preds = %merge248
  br label %merge87, !dbg !137

then201:                                          ; preds = %then187
  %pos204 = load i64, ptr %pos192, align 8, !dbg !153
  %sub205 = sub i64 0, %pos204, !dbg !153
  store i64 %sub205, ptr %pos192, align 8, !dbg !153
  br label %merge203, !dbg !153

else202:                                          ; preds = %then187
  br label %merge203, !dbg !153

merge203:                                         ; preds = %else202, %then201
  %ifval206 = phi i64 [ %sub205, %then201 ], [ 0, %else202 ], !dbg !153
  %result207 = alloca i64, align 8, !dbg !154
  %call208 = call i64 @List.new(), !dbg !154
  store i64 %call208, ptr %result207, align 8, !dbg !154
    #dbg_declare(ptr %result207, !103, !DIExpression(), !155)
  %k209 = alloca i64, align 8, !dbg !156
  store i64 0, ptr %k209, align 8, !dbg !156
    #dbg_declare(ptr %k209, !104, !DIExpression(), !157)
  br label %while.cond210, !dbg !158

while.cond210:                                    ; preds = %merge224, %merge203
  %k213 = load i64, ptr %k209, align 8, !dbg !158
  %orig214 = load i64, ptr %orig, align 8, !dbg !158
  %call215 = call i64 @List.len(i64 %orig214), !dbg !158
  %lt216 = icmp slt i64 %k213, %call215, !dbg !158
  %lt.i64217 = zext i1 %lt216 to i64, !dbg !158
  %cond218 = trunc i64 %lt.i64217 to i1, !dbg !158
  br i1 %cond218, label %while.body211, label %while.end212, !dbg !158

while.body211:                                    ; preds = %while.cond210
  %k219 = load i64, ptr %k209, align 8, !dbg !158
  %pos220 = load i64, ptr %pos192, align 8, !dbg !158
  %ne = icmp ne i64 %k219, %pos220, !dbg !158
  %ne.i64 = zext i1 %ne to i64, !dbg !158
  %cond221 = trunc i64 %ne.i64 to i1, !dbg !158
  br i1 %cond221, label %then222, label %else223, !dbg !158

while.end212:                                     ; preds = %while.cond210
  %struct233 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !152
  %result234 = load i64, ptr %result207, align 8, !dbg !152
  %field235 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct233, i32 0, i32 0, !dbg !152
  store i64 %result234, ptr %field235, align 8, !dbg !152
  %result236 = load i64, ptr %result207, align 8, !dbg !152
  %call237 = call i64 @List.len(i64 %result236), !dbg !152
  %field238 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct233, i32 0, i32 1, !dbg !152
  store i64 %call237, ptr %field238, align 8, !dbg !152
  %gen239 = load i64, ptr %gen, align 8, !dbg !152
  %field240 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct233, i32 0, i32 2, !dbg !152
  store i64 %gen239, ptr %field240, align 8, !dbg !152
  %struct.i64241 = ptrtoint ptr %struct233 to i64, !dbg !152
  %ret.ptr242 = inttoptr i64 %struct.i64241 to ptr, !dbg !152
  ret ptr %ret.ptr242, !dbg !152

then222:                                          ; preds = %while.body211
  %result225 = load i64, ptr %result207, align 8, !dbg !158
  %orig226 = load i64, ptr %orig, align 8, !dbg !158
  %k227 = load i64, ptr %k209, align 8, !dbg !158
  %call228 = call i64 @List.get(i64 %orig226, i64 %k227), !dbg !158
  %call229 = call i64 @List.push(i64 %result225, i64 %call228), !dbg !158
  br label %merge224, !dbg !158

else223:                                          ; preds = %while.body211
  br label %merge224, !dbg !158

merge224:                                         ; preds = %else223, %then222
  %ifval230 = phi i64 [ %call229, %then222 ], [ 0, %else223 ], !dbg !158
  %k231 = load i64, ptr %k209, align 8, !dbg !159
  %add232 = add i64 %k231, 1, !dbg !159
  store i64 %add232, ptr %k209, align 8, !dbg !159
  br label %while.cond210, !dbg !159

then246:                                          ; preds = %else188
  %half = alloca i64, align 8, !dbg !160
  %orig249 = load i64, ptr %orig, align 8, !dbg !160
  %call250 = call i64 @List.len(i64 %orig249), !dbg !160
  %div = sdiv i64 %call250, 2, !dbg !160
  store i64 %div, ptr %half, align 8, !dbg !160
    #dbg_declare(ptr %half, !105, !DIExpression(), !161)
  %result251 = alloca i64, align 8, !dbg !162
  %call252 = call i64 @List.new(), !dbg !162
  store i64 %call252, ptr %result251, align 8, !dbg !162
    #dbg_declare(ptr %result251, !106, !DIExpression(), !163)
  %k253 = alloca i64, align 8, !dbg !164
  %half254 = load i64, ptr %half, align 8, !dbg !164
  store i64 %half254, ptr %k253, align 8, !dbg !164
    #dbg_declare(ptr %k253, !107, !DIExpression(), !165)
  br label %while.cond255, !dbg !166

else247:                                          ; preds = %else188
  br label %merge248, !dbg !137

merge248:                                         ; preds = %else247
  br label %merge189, !dbg !137

while.cond255:                                    ; preds = %while.body256, %then246
  %k258 = load i64, ptr %k253, align 8, !dbg !166
  %orig259 = load i64, ptr %orig, align 8, !dbg !166
  %call260 = call i64 @List.len(i64 %orig259), !dbg !166
  %lt261 = icmp slt i64 %k258, %call260, !dbg !166
  %lt.i64262 = zext i1 %lt261 to i64, !dbg !166
  %cond263 = trunc i64 %lt.i64262 to i1, !dbg !166
  br i1 %cond263, label %while.body256, label %while.end257, !dbg !166

while.body256:                                    ; preds = %while.cond255
  %result264 = load i64, ptr %result251, align 8, !dbg !166
  %orig265 = load i64, ptr %orig, align 8, !dbg !166
  %k266 = load i64, ptr %k253, align 8, !dbg !166
  %call267 = call i64 @List.get(i64 %orig265, i64 %k266), !dbg !166
  %call268 = call i64 @List.push(i64 %result264, i64 %call267), !dbg !166
  %k269 = load i64, ptr %k253, align 8, !dbg !167
  %add270 = add i64 %k269, 1, !dbg !167
  store i64 %add270, ptr %k253, align 8, !dbg !167
  br label %while.cond255, !dbg !167

while.end257:                                     ; preds = %while.cond255
  store i64 0, ptr %k253, align 8, !dbg !168
  br label %while.cond271, !dbg !169

while.cond271:                                    ; preds = %while.body272, %while.end257
  %k274 = load i64, ptr %k253, align 8, !dbg !169
  %half275 = load i64, ptr %half, align 8, !dbg !169
  %lt276 = icmp slt i64 %k274, %half275, !dbg !169
  %lt.i64277 = zext i1 %lt276 to i64, !dbg !169
  %cond278 = trunc i64 %lt.i64277 to i1, !dbg !169
  br i1 %cond278, label %while.body272, label %while.end273, !dbg !169

while.body272:                                    ; preds = %while.cond271
  %result279 = load i64, ptr %result251, align 8, !dbg !169
  %orig280 = load i64, ptr %orig, align 8, !dbg !169
  %k281 = load i64, ptr %k253, align 8, !dbg !169
  %call282 = call i64 @List.get(i64 %orig280, i64 %k281), !dbg !169
  %call283 = call i64 @List.push(i64 %result279, i64 %call282), !dbg !169
  %k284 = load i64, ptr %k253, align 8, !dbg !170
  %add285 = add i64 %k284, 1, !dbg !170
  store i64 %add285, ptr %k253, align 8, !dbg !170
  br label %while.cond271, !dbg !170

while.end273:                                     ; preds = %while.cond271
  %struct286 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !137
  %result287 = load i64, ptr %result251, align 8, !dbg !137
  %field288 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct286, i32 0, i32 0, !dbg !137
  store i64 %result287, ptr %field288, align 8, !dbg !137
  %result289 = load i64, ptr %result251, align 8, !dbg !137
  %call290 = call i64 @List.len(i64 %result289), !dbg !137
  %field291 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct286, i32 0, i32 1, !dbg !137
  store i64 %call290, ptr %field291, align 8, !dbg !137
  %gen292 = load i64, ptr %gen, align 8, !dbg !137
  %field293 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct286, i32 0, i32 2, !dbg !137
  store i64 %gen292, ptr %field293, align 8, !dbg !137
  %struct.i64294 = ptrtoint ptr %struct286 to i64, !dbg !137
  %ret.ptr295 = inttoptr i64 %struct.i64294 to ptr, !dbg !137
  ret ptr %ret.ptr295, !dbg !137
}

define ptr @shrink_input(ptr %0, i64 %1) !dbg !171 {
entry:
  %input = alloca ptr, align 8, !dbg !123
  store ptr %0, ptr %input, align 8, !dbg !123
  %step = alloca i64, align 8, !dbg !123
  store i64 %1, ptr %step, align 8, !dbg !123
  %input1 = load ptr, ptr %input, align 8, !dbg !123
  %v.i64 = ptrtoint ptr %input1 to i64, !dbg !123
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !123
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !123
  %data = load i64, ptr %field, align 8, !dbg !123
  %call = call i64 @List.len(i64 %data), !dbg !123
  %le = icmp sle i64 %call, 1, !dbg !123
  %le.i64 = zext i1 %le to i64, !dbg !123
  %cond = trunc i64 %le.i64 to i1, !dbg !123
  br i1 %cond, label %then, label %else, !dbg !123

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !177
  %input2 = load ptr, ptr %input, align 8, !dbg !177
  %v.i643 = ptrtoint ptr %input2 to i64, !dbg !177
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !177
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !177
  %data6 = load i64, ptr %field5, align 8, !dbg !177
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !177
  store i64 %data6, ptr %field7, align 8, !dbg !177
  %input8 = load ptr, ptr %input, align 8, !dbg !177
  %v.i649 = ptrtoint ptr %input8 to i64, !dbg !177
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !177
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 1, !dbg !177
  %size = load i64, ptr %field11, align 8, !dbg !177
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !177
  store i64 %size, ptr %field12, align 8, !dbg !177
  %input13 = load ptr, ptr %input, align 8, !dbg !177
  %v.i6414 = ptrtoint ptr %input13 to i64, !dbg !177
  %s.ptr15 = inttoptr i64 %v.i6414 to ptr, !dbg !177
  %field16 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr15, i32 0, i32 2, !dbg !177
  %generation = load i64, ptr %field16, align 8, !dbg !177
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !177
  store i64 %generation, ptr %field17, align 8, !dbg !177
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !177
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !177
  ret ptr %ret.ptr, !dbg !177

else:                                             ; preds = %entry
  br label %merge, !dbg !177

merge:                                            ; preds = %else
  %remove = alloca i64, align 8, !dbg !178
  %step18 = load i64, ptr %step, align 8, !dbg !178
  store i64 %step18, ptr %remove, align 8, !dbg !178
    #dbg_declare(ptr %remove, !173, !DIExpression(), !179)
  %remove19 = load i64, ptr %remove, align 8, !dbg !178
  %le20 = icmp sle i64 %remove19, 0, !dbg !178
  %le.i6421 = zext i1 %le20 to i64, !dbg !178
  %cond22 = trunc i64 %le.i6421 to i1, !dbg !178
  br i1 %cond22, label %then23, label %else24, !dbg !178

then23:                                           ; preds = %merge
  %input26 = load ptr, ptr %input, align 8, !dbg !180
  %v.i6427 = ptrtoint ptr %input26 to i64, !dbg !180
  %s.ptr28 = inttoptr i64 %v.i6427 to ptr, !dbg !180
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr28, i32 0, i32 0, !dbg !180
  %data30 = load i64, ptr %field29, align 8, !dbg !180
  %call31 = call i64 @List.len(i64 %data30), !dbg !180
  %div = sdiv i64 %call31, 2, !dbg !180
  store i64 %div, ptr %remove, align 8, !dbg !180
  br label %merge25, !dbg !180

else24:                                           ; preds = %merge
  br label %merge25, !dbg !180

merge25:                                          ; preds = %else24, %then23
  %ifval = phi i64 [ %div, %then23 ], [ 0, %else24 ], !dbg !180
  %remove32 = load i64, ptr %remove, align 8, !dbg !180
  %input33 = load ptr, ptr %input, align 8, !dbg !180
  %v.i6434 = ptrtoint ptr %input33 to i64, !dbg !180
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !180
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 0, !dbg !180
  %data37 = load i64, ptr %field36, align 8, !dbg !180
  %call38 = call i64 @List.len(i64 %data37), !dbg !180
  %ge = icmp sge i64 %remove32, %call38, !dbg !180
  %ge.i64 = zext i1 %ge to i64, !dbg !180
  %cond39 = trunc i64 %ge.i64 to i1, !dbg !180
  br i1 %cond39, label %then40, label %else41, !dbg !180

then40:                                           ; preds = %merge25
  %input43 = load ptr, ptr %input, align 8, !dbg !181
  %v.i6444 = ptrtoint ptr %input43 to i64, !dbg !181
  %s.ptr45 = inttoptr i64 %v.i6444 to ptr, !dbg !181
  %field46 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 0, !dbg !181
  %data47 = load i64, ptr %field46, align 8, !dbg !181
  %call48 = call i64 @List.len(i64 %data47), !dbg !181
  %sub = sub i64 %call48, 1, !dbg !181
  store i64 %sub, ptr %remove, align 8, !dbg !181
  br label %merge42, !dbg !181

else41:                                           ; preds = %merge25
  br label %merge42, !dbg !181

merge42:                                          ; preds = %else41, %then40
  %ifval49 = phi i64 [ %sub, %then40 ], [ 0, %else41 ], !dbg !181
  %new_size = alloca i64, align 8, !dbg !182
  %input50 = load ptr, ptr %input, align 8, !dbg !182
  %v.i6451 = ptrtoint ptr %input50 to i64, !dbg !182
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !182
  %field53 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !182
  %data54 = load i64, ptr %field53, align 8, !dbg !182
  %call55 = call i64 @List.len(i64 %data54), !dbg !182
  %remove56 = load i64, ptr %remove, align 8, !dbg !182
  %sub57 = sub i64 %call55, %remove56, !dbg !182
  store i64 %sub57, ptr %new_size, align 8, !dbg !182
    #dbg_declare(ptr %new_size, !174, !DIExpression(), !183)
  %new_size58 = load i64, ptr %new_size, align 8, !dbg !182
  %lt = icmp slt i64 %new_size58, 1, !dbg !182
  %lt.i64 = zext i1 %lt to i64, !dbg !182
  %cond59 = trunc i64 %lt.i64 to i1, !dbg !182
  br i1 %cond59, label %then60, label %else61, !dbg !182

then60:                                           ; preds = %merge42
  store i64 1, ptr %new_size, align 8, !dbg !184
  br label %merge62, !dbg !184

else61:                                           ; preds = %merge42
  br label %merge62, !dbg !184

merge62:                                          ; preds = %else61, %then60
  %ifval63 = phi i64 [ 1, %then60 ], [ 0, %else61 ], !dbg !184
  %result = alloca i64, align 8, !dbg !185
  %call64 = call i64 @List.new(), !dbg !185
  store i64 %call64, ptr %result, align 8, !dbg !185
    #dbg_declare(ptr %result, !175, !DIExpression(), !186)
  %i = alloca i64, align 8, !dbg !187
  store i64 0, ptr %i, align 8, !dbg !187
    #dbg_declare(ptr %i, !176, !DIExpression(), !188)
  br label %while.cond, !dbg !189

while.cond:                                       ; preds = %while.body, %merge62
  %i65 = load i64, ptr %i, align 8, !dbg !189
  %new_size66 = load i64, ptr %new_size, align 8, !dbg !189
  %lt67 = icmp slt i64 %i65, %new_size66, !dbg !189
  %lt.i6468 = zext i1 %lt67 to i64, !dbg !189
  %cond69 = trunc i64 %lt.i6468 to i1, !dbg !189
  br i1 %cond69, label %while.body, label %while.end, !dbg !189

while.body:                                       ; preds = %while.cond
  %result70 = load i64, ptr %result, align 8, !dbg !189
  %input71 = load ptr, ptr %input, align 8, !dbg !189
  %v.i6472 = ptrtoint ptr %input71 to i64, !dbg !189
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !189
  %field74 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 0, !dbg !189
  %data75 = load i64, ptr %field74, align 8, !dbg !189
  %i76 = load i64, ptr %i, align 8, !dbg !189
  %call77 = call i64 @List.get(i64 %data75, i64 %i76), !dbg !189
  %call78 = call i64 @List.push(i64 %result70, i64 %call77), !dbg !189
  %i79 = load i64, ptr %i, align 8, !dbg !190
  %add = add i64 %i79, 1, !dbg !190
  store i64 %add, ptr %i, align 8, !dbg !190
  br label %while.cond, !dbg !190

while.end:                                        ; preds = %while.cond
  %struct80 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !191
  %result81 = load i64, ptr %result, align 8, !dbg !191
  %field82 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct80, i32 0, i32 0, !dbg !191
  store i64 %result81, ptr %field82, align 8, !dbg !191
  %result83 = load i64, ptr %result, align 8, !dbg !191
  %call84 = call i64 @List.len(i64 %result83), !dbg !191
  %field85 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct80, i32 0, i32 1, !dbg !191
  store i64 %call84, ptr %field85, align 8, !dbg !191
  %input86 = load ptr, ptr %input, align 8, !dbg !191
  %v.i6487 = ptrtoint ptr %input86 to i64, !dbg !191
  %s.ptr88 = inttoptr i64 %v.i6487 to ptr, !dbg !191
  %field89 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr88, i32 0, i32 2, !dbg !191
  %generation90 = load i64, ptr %field89, align 8, !dbg !191
  %field91 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct80, i32 0, i32 2, !dbg !191
  store i64 %generation90, ptr %field91, align 8, !dbg !191
  %struct.i6492 = ptrtoint ptr %struct80 to i64, !dbg !191
  %ret.ptr93 = inttoptr i64 %struct.i6492 to ptr, !dbg !191
  ret ptr %ret.ptr93, !dbg !191
}

define void @record_result(ptr %0, ptr %1) !dbg !192 {
entry:
  %corpus = alloca ptr, align 8, !dbg !191
  store ptr %0, ptr %corpus, align 8, !dbg !191
  %result = alloca ptr, align 8, !dbg !191
  store ptr %1, ptr %result, align 8, !dbg !191
  %result1 = load ptr, ptr %result, align 8, !dbg !191
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !191
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !191
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !191
  %status = load i64, ptr %field, align 8, !dbg !191
  %eq = icmp eq i64 %status, 0, !dbg !191
  %eq.i64 = zext i1 %eq to i64, !dbg !191
  %cond = trunc i64 %eq.i64 to i1, !dbg !191
  br i1 %cond, label %then, label %else, !dbg !191

then:                                             ; preds = %entry
  %corpus2 = load ptr, ptr %corpus, align 8, !dbg !193
  %v.i643 = ptrtoint ptr %corpus2 to i64, !dbg !193
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !193
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !193
  %pass_count = load i64, ptr %field5, align 8, !dbg !193
  %add = add i64 %pass_count, 1, !dbg !193
  %corpus6 = load ptr, ptr %corpus, align 8, !dbg !193
  %v.i647 = ptrtoint ptr %corpus6 to i64, !dbg !193
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !193
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !193
  store i64 %add, ptr %field9, align 8, !dbg !193
  br label %merge, !dbg !193

else:                                             ; preds = %entry
  %result10 = load ptr, ptr %result, align 8, !dbg !193
  %v.i6411 = ptrtoint ptr %result10 to i64, !dbg !193
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !193
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 0, !dbg !193
  %status14 = load i64, ptr %field13, align 8, !dbg !193
  %eq15 = icmp eq i64 %status14, 1, !dbg !193
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !193
  %or.l = trunc i64 %eq.i6416 to i1, !dbg !193
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !193

merge:                                            ; preds = %merge27, %then
  %ifval37 = phi i64 [ %add, %then ], [ %ifval, %merge27 ], !dbg !194
  %corpus38 = load ptr, ptr %corpus, align 8, !dbg !194
  %v.i6439 = ptrtoint ptr %corpus38 to i64, !dbg !194
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !194
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !194
  %entries = load i64, ptr %field41, align 8, !dbg !194
  %result42 = load ptr, ptr %result, align 8, !dbg !194
  %v.i6443 = ptrtoint ptr %result42 to i64, !dbg !194
  %s.ptr44 = inttoptr i64 %v.i6443 to ptr, !dbg !194
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 1, !dbg !194
  %input = load i64, ptr %field45, align 8, !dbg !194
  %call = call i64 @List.push(i64 %entries, i64 %input), !dbg !194
  ret void, !dbg !194

or.rhs:                                           ; preds = %else
  %result17 = load ptr, ptr %result, align 8, !dbg !193
  %v.i6418 = ptrtoint ptr %result17 to i64, !dbg !193
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !193
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 0, !dbg !193
  %status21 = load i64, ptr %field20, align 8, !dbg !193
  %eq22 = icmp eq i64 %status21, 2, !dbg !193
  %eq.i6423 = zext i1 %eq22 to i64, !dbg !193
  br label %or.merge, !dbg !193

or.merge:                                         ; preds = %or.rhs, %else
  %or = phi i64 [ 1, %else ], [ %eq.i6423, %or.rhs ], !dbg !193
  %cond24 = trunc i64 %or to i1, !dbg !193
  br i1 %cond24, label %then25, label %else26, !dbg !193

then25:                                           ; preds = %or.merge
  %corpus28 = load ptr, ptr %corpus, align 8, !dbg !194
  %v.i6429 = ptrtoint ptr %corpus28 to i64, !dbg !194
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !194
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 1, !dbg !194
  %crash_count = load i64, ptr %field31, align 8, !dbg !194
  %add32 = add i64 %crash_count, 1, !dbg !194
  %corpus33 = load ptr, ptr %corpus, align 8, !dbg !194
  %v.i6434 = ptrtoint ptr %corpus33 to i64, !dbg !194
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !194
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 1, !dbg !194
  store i64 %add32, ptr %field36, align 8, !dbg !194
  br label %merge27, !dbg !194

else26:                                           ; preds = %or.merge
  br label %merge27, !dbg !194

merge27:                                          ; preds = %else26, %then25
  %ifval = phi i64 [ %add32, %then25 ], [ 0, %else26 ], !dbg !194
  br label %merge, !dbg !194
}

define i1 @is_interesting(ptr %0, ptr %1) !dbg !195 {
entry:
  %corpus = alloca ptr, align 8, !dbg !194
  store ptr %0, ptr %corpus, align 8, !dbg !194
  %input = alloca ptr, align 8, !dbg !194
  store ptr %1, ptr %input, align 8, !dbg !194
  %i = alloca i64, align 8, !dbg !201
  store i64 0, ptr %i, align 8, !dbg !201
    #dbg_declare(ptr %i, !197, !DIExpression(), !202)
  br label %while.cond, !dbg !203

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !203
  %corpus2 = load ptr, ptr %corpus, align 8, !dbg !203
  %v.i64 = ptrtoint ptr %corpus2 to i64, !dbg !203
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !203
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !203
  %entries = load i64, ptr %field, align 8, !dbg !203
  %call = call i64 @List.len(i64 %entries), !dbg !203
  %lt = icmp slt i64 %i1, %call, !dbg !203
  %lt.i64 = zext i1 %lt to i64, !dbg !203
  %cond = trunc i64 %lt.i64 to i1, !dbg !203
  br i1 %cond, label %while.body, label %while.end, !dbg !203

while.body:                                       ; preds = %while.cond
  %corpus3 = load ptr, ptr %corpus, align 8, !dbg !204
  %v.i644 = ptrtoint ptr %corpus3 to i64, !dbg !204
  %s.ptr5 = inttoptr i64 %v.i644 to ptr, !dbg !204
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !204
  %entries7 = load i64, ptr %field6, align 8, !dbg !204
  %i8 = load i64, ptr %i, align 8, !dbg !204
  %call9 = call i64 @List.get(i64 %entries7, i64 %i8), !dbg !204
  %entry10 = alloca i64, align 8, !dbg !204
  store i64 %call9, ptr %entry10, align 8, !dbg !204
    #dbg_declare(ptr %entry10, !198, !DIExpression(), !205)
  %f.ptr = inttoptr i64 %call9 to ptr, !dbg !204
  %fget = call i64 @FuzzInput.__field_get_size(ptr %f.ptr), !dbg !204
  %input11 = load ptr, ptr %input, align 8, !dbg !204
  %v.i6412 = ptrtoint ptr %input11 to i64, !dbg !204
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !204
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 1, !dbg !204
  %size = load i64, ptr %field14, align 8, !dbg !204
  %eq = icmp eq i64 %fget, %size, !dbg !204
  %eq.i64 = zext i1 %eq to i64, !dbg !204
  %and.l = trunc i64 %eq.i64 to i1, !dbg !204
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !204

while.end:                                        ; preds = %while.cond
  ret i1 true, !dbg !206

and.rhs:                                          ; preds = %while.body
  %f.ptr15 = inttoptr i64 %call9 to ptr, !dbg !204
  %fget16 = call i64 @FuzzInput.__field_get_data(ptr %f.ptr15), !dbg !204
  %call17 = call i64 @List.len(i64 %fget16), !dbg !204
  %input18 = load ptr, ptr %input, align 8, !dbg !204
  %v.i6419 = ptrtoint ptr %input18 to i64, !dbg !204
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !204
  %field21 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 0, !dbg !204
  %data = load i64, ptr %field21, align 8, !dbg !204
  %call22 = call i64 @List.len(i64 %data), !dbg !204
  %eq23 = icmp eq i64 %call17, %call22, !dbg !204
  %eq.i6424 = zext i1 %eq23 to i64, !dbg !204
  %and.r = trunc i64 %eq.i6424 to i1, !dbg !204
  br label %and.merge, !dbg !204

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %eq.i6424, %and.rhs ], !dbg !204
  %cond25 = trunc i64 %and to i1, !dbg !204
  br i1 %cond25, label %then, label %else, !dbg !204

then:                                             ; preds = %and.merge
  %same = alloca i64, align 8, !dbg !207
  store i64 1, ptr %same, align 8, !dbg !207
    #dbg_declare(ptr %same, !199, !DIExpression(), !208)
  %k = alloca i64, align 8, !dbg !209
  store i64 0, ptr %k, align 8, !dbg !209
    #dbg_declare(ptr %k, !200, !DIExpression(), !210)
  br label %while.cond26, !dbg !211

else:                                             ; preds = %and.merge
  br label %merge, !dbg !212

merge:                                            ; preds = %else, %merge56
  %ifval57 = phi i64 [ 0, %merge56 ], [ 0, %else ], !dbg !212
  %i58 = load i64, ptr %i, align 8, !dbg !213
  %add59 = add i64 %i58, 1, !dbg !213
  store i64 %add59, ptr %i, align 8, !dbg !213
  br label %while.cond, !dbg !213

while.cond26:                                     ; preds = %merge50, %then
  %k29 = load i64, ptr %k, align 8, !dbg !211
  %f.ptr30 = inttoptr i64 %call9 to ptr, !dbg !211
  %fget31 = call i64 @FuzzInput.__field_get_data(ptr %f.ptr30), !dbg !211
  %call32 = call i64 @List.len(i64 %fget31), !dbg !211
  %lt33 = icmp slt i64 %k29, %call32, !dbg !211
  %lt.i6434 = zext i1 %lt33 to i64, !dbg !211
  %cond35 = trunc i64 %lt.i6434 to i1, !dbg !211
  br i1 %cond35, label %while.body27, label %while.end28, !dbg !211

while.body27:                                     ; preds = %while.cond26
  %f.ptr36 = inttoptr i64 %call9 to ptr, !dbg !211
  %fget37 = call i64 @FuzzInput.__field_get_data(ptr %f.ptr36), !dbg !211
  %k38 = load i64, ptr %k, align 8, !dbg !211
  %call39 = call i64 @Map.get(i64 %fget37, i64 %k38), !dbg !211
  %input40 = load ptr, ptr %input, align 8, !dbg !211
  %v.i6441 = ptrtoint ptr %input40 to i64, !dbg !211
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !211
  %field43 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 0, !dbg !211
  %data44 = load i64, ptr %field43, align 8, !dbg !211
  %k45 = load i64, ptr %k, align 8, !dbg !211
  %call46 = call i64 @List.get(i64 %data44, i64 %k45), !dbg !211
  %ne = icmp ne i64 %call39, %call46, !dbg !211
  %ne.i64 = zext i1 %ne to i64, !dbg !211
  %cond47 = trunc i64 %ne.i64 to i1, !dbg !211
  br i1 %cond47, label %then48, label %else49, !dbg !211

while.end28:                                      ; preds = %while.cond26
  %same52 = load i64, ptr %same, align 8, !dbg !214
  %cond53 = trunc i64 %same52 to i1, !dbg !214
  br i1 %cond53, label %then54, label %else55, !dbg !214

then48:                                           ; preds = %while.body27
  store i64 0, ptr %same, align 8, !dbg !215
  br label %merge50, !dbg !215

else49:                                           ; preds = %while.body27
  br label %merge50, !dbg !215

merge50:                                          ; preds = %else49, %then48
  %ifval = phi i64 [ 0, %then48 ], [ 0, %else49 ], !dbg !215
  %k51 = load i64, ptr %k, align 8, !dbg !214
  %add = add i64 %k51, 1, !dbg !214
  store i64 %add, ptr %k, align 8, !dbg !214
  br label %while.cond26, !dbg !214

then54:                                           ; preds = %while.end28
  ret i1 false, !dbg !212

else55:                                           ; preds = %while.end28
  br label %merge56, !dbg !212

merge56:                                          ; preds = %else55
  br label %merge, !dbg !212
}

declare i64 @Map.get(i64, i64)

define ptr @result_status_name(i64 %0) !dbg !216 {
entry:
  %status = alloca i64, align 8, !dbg !206
  store i64 %0, ptr %status, align 8, !dbg !206
  %status1 = load i64, ptr %status, align 8, !dbg !206
  %eq = icmp eq i64 %status1, 0, !dbg !206
  %eq.i64 = zext i1 %eq to i64, !dbg !206
  %cond = trunc i64 %eq.i64 to i1, !dbg !206
  br i1 %cond, label %then, label %else, !dbg !206

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64) to ptr), !dbg !217

else:                                             ; preds = %entry
  br label %merge, !dbg !217

merge:                                            ; preds = %else
  %status2 = load i64, ptr %status, align 8, !dbg !217
  %eq3 = icmp eq i64 %status2, 1, !dbg !217
  %eq.i644 = zext i1 %eq3 to i64, !dbg !217
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !217
  br i1 %cond5, label %then6, label %else7, !dbg !217

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64) to ptr), !dbg !218

else7:                                            ; preds = %merge
  br label %merge8, !dbg !218

merge8:                                           ; preds = %else7
  %status9 = load i64, ptr %status, align 8, !dbg !218
  %eq10 = icmp eq i64 %status9, 2, !dbg !218
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !218
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !218
  br i1 %cond12, label %then13, label %else14, !dbg !218

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64) to ptr), !dbg !219

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !219

merge15:                                          ; preds = %else14
  %status16 = load i64, ptr %status, align 8, !dbg !219
  %eq17 = icmp eq i64 %status16, 3, !dbg !219
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !219
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !219
  br i1 %cond19, label %then20, label %else21, !dbg !219

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64) to ptr), !dbg !220

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !220

merge22:                                          ; preds = %else21
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64) to ptr), !dbg !221
}

define ptr @create_fuzz_corpus() !dbg !222 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !223
  %call = call i64 @List.new(), !dbg !223
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !223
  store i64 %call, ptr %field, align 8, !dbg !223
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !223
  store i64 0, ptr %field1, align 8, !dbg !223
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !223
  store i64 0, ptr %field2, align 8, !dbg !223
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !223
  store i64 256, ptr %field3, align 8, !dbg !223
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !223
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !223
  ret ptr %ret.ptr, !dbg !223
}

define ptr @apply_constraint(ptr %0, ptr %1) !dbg !224 {
entry:
  %input = alloca ptr, align 8, !dbg !223
  store ptr %0, ptr %input, align 8, !dbg !223
  %constraint = alloca ptr, align 8, !dbg !223
  store ptr %1, ptr %constraint, align 8, !dbg !223
  %constraint1 = load ptr, ptr %constraint, align 8, !dbg !223
  %v.i64 = ptrtoint ptr %constraint1 to i64, !dbg !223
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !223
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !223
  %kind = load i64, ptr %field, align 8, !dbg !223
  %eq = icmp eq i64 %kind, 0, !dbg !223
  %eq.i64 = zext i1 %eq to i64, !dbg !223
  %or.l = trunc i64 %eq.i64 to i1, !dbg !223
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !223

or.rhs:                                           ; preds = %entry
  %constraint2 = load ptr, ptr %constraint, align 8, !dbg !223
  %v.i643 = ptrtoint ptr %constraint2 to i64, !dbg !223
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !223
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 1, !dbg !223
  %kind6 = load i64, ptr %field5, align 8, !dbg !223
  %eq7 = icmp eq i64 %kind6, 1, !dbg !223
  %eq.i648 = zext i1 %eq7 to i64, !dbg !223
  br label %or.merge, !dbg !223

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i648, %or.rhs ], !dbg !223
  %cond = trunc i64 %or to i1, !dbg !223
  br i1 %cond, label %then, label %else, !dbg !223

then:                                             ; preds = %or.merge
  %cl = alloca i64, align 8, !dbg !232
  %constraint9 = load ptr, ptr %constraint, align 8, !dbg !232
  %v.i6410 = ptrtoint ptr %constraint9 to i64, !dbg !232
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !232
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 3, !dbg !232
  %value_int = load i64, ptr %field12, align 8, !dbg !232
  store i64 %value_int, ptr %cl, align 8, !dbg !232
    #dbg_declare(ptr %cl, !226, !DIExpression(), !233)
  %cl13 = load i64, ptr %cl, align 8, !dbg !232
  %lt = icmp slt i64 %cl13, 0, !dbg !232
  %lt.i64 = zext i1 %lt to i64, !dbg !232
  %cond14 = trunc i64 %lt.i64 to i1, !dbg !232
  br i1 %cond14, label %then15, label %else16, !dbg !232

else:                                             ; preds = %or.merge
  br label %merge, !dbg !234

merge:                                            ; preds = %else
  %constraint93 = load ptr, ptr %constraint, align 8, !dbg !234
  %v.i6494 = ptrtoint ptr %constraint93 to i64, !dbg !234
  %s.ptr95 = inttoptr i64 %v.i6494 to ptr, !dbg !234
  %field96 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr95, i32 0, i32 1, !dbg !234
  %kind97 = load i64, ptr %field96, align 8, !dbg !234
  %eq98 = icmp eq i64 %kind97, 3, !dbg !234
  %eq.i6499 = zext i1 %eq98 to i64, !dbg !234
  %and.l100 = trunc i64 %eq.i6499 to i1, !dbg !234
  br i1 %and.l100, label %and.rhs101, label %and.merge102, !dbg !234

then15:                                           ; preds = %then
  store i64 0, ptr %cl, align 8, !dbg !235
  br label %merge17, !dbg !235

else16:                                           ; preds = %then
  br label %merge17, !dbg !235

merge17:                                          ; preds = %else16, %then15
  %ifval = phi i64 [ 0, %then15 ], [ 0, %else16 ], !dbg !235
  %cl18 = load i64, ptr %cl, align 8, !dbg !235
  %gt = icmp sgt i64 %cl18, 255, !dbg !235
  %gt.i64 = zext i1 %gt to i64, !dbg !235
  %cond19 = trunc i64 %gt.i64 to i1, !dbg !235
  br i1 %cond19, label %then20, label %else21, !dbg !235

then20:                                           ; preds = %merge17
  store i64 255, ptr %cl, align 8, !dbg !236
  br label %merge22, !dbg !236

else21:                                           ; preds = %merge17
  br label %merge22, !dbg !236

merge22:                                          ; preds = %else21, %then20
  %ifval23 = phi i64 [ 255, %then20 ], [ 0, %else21 ], !dbg !236
  %result = alloca i64, align 8, !dbg !237
  %call = call i64 @List.new(), !dbg !237
  store i64 %call, ptr %result, align 8, !dbg !237
    #dbg_declare(ptr %result, !227, !DIExpression(), !238)
  %i = alloca i64, align 8, !dbg !239
  store i64 0, ptr %i, align 8, !dbg !239
    #dbg_declare(ptr %i, !228, !DIExpression(), !240)
  br label %while.cond, !dbg !241

while.cond:                                       ; preds = %merge76, %merge22
  %i24 = load i64, ptr %i, align 8, !dbg !241
  %input25 = load ptr, ptr %input, align 8, !dbg !241
  %v.i6426 = ptrtoint ptr %input25 to i64, !dbg !241
  %s.ptr27 = inttoptr i64 %v.i6426 to ptr, !dbg !241
  %field28 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr27, i32 0, i32 0, !dbg !241
  %data = load i64, ptr %field28, align 8, !dbg !241
  %call29 = call i64 @List.len(i64 %data), !dbg !241
  %lt30 = icmp slt i64 %i24, %call29, !dbg !241
  %lt.i6431 = zext i1 %lt30 to i64, !dbg !241
  %cond32 = trunc i64 %lt.i6431 to i1, !dbg !241
  br i1 %cond32, label %while.body, label %while.end, !dbg !241

while.body:                                       ; preds = %while.cond
  %b = alloca i64, align 8, !dbg !242
  %input33 = load ptr, ptr %input, align 8, !dbg !242
  %v.i6434 = ptrtoint ptr %input33 to i64, !dbg !242
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !242
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 0, !dbg !242
  %data37 = load i64, ptr %field36, align 8, !dbg !242
  %i38 = load i64, ptr %i, align 8, !dbg !242
  %call39 = call i64 @List.get(i64 %data37, i64 %i38), !dbg !242
  store i64 %call39, ptr %b, align 8, !dbg !242
    #dbg_declare(ptr %b, !229, !DIExpression(), !243)
  %constraint40 = load ptr, ptr %constraint, align 8, !dbg !242
  %v.i6441 = ptrtoint ptr %constraint40 to i64, !dbg !242
  %s.ptr42 = inttoptr i64 %v.i6441 to ptr, !dbg !242
  %field43 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr42, i32 0, i32 1, !dbg !242
  %kind44 = load i64, ptr %field43, align 8, !dbg !242
  %eq45 = icmp eq i64 %kind44, 0, !dbg !242
  %eq.i6446 = zext i1 %eq45 to i64, !dbg !242
  %and.l = trunc i64 %eq.i6446 to i1, !dbg !242
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !242

while.end:                                        ; preds = %while.cond
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !234
  %result83 = load i64, ptr %result, align 8, !dbg !234
  %field84 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !234
  store i64 %result83, ptr %field84, align 8, !dbg !234
  %result85 = load i64, ptr %result, align 8, !dbg !234
  %call86 = call i64 @List.len(i64 %result85), !dbg !234
  %field87 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !234
  store i64 %call86, ptr %field87, align 8, !dbg !234
  %input88 = load ptr, ptr %input, align 8, !dbg !234
  %v.i6489 = ptrtoint ptr %input88 to i64, !dbg !234
  %s.ptr90 = inttoptr i64 %v.i6489 to ptr, !dbg !234
  %field91 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr90, i32 0, i32 2, !dbg !234
  %generation = load i64, ptr %field91, align 8, !dbg !234
  %field92 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !234
  store i64 %generation, ptr %field92, align 8, !dbg !234
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !234
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !234
  ret ptr %ret.ptr, !dbg !234

and.rhs:                                          ; preds = %while.body
  %b47 = load i64, ptr %b, align 8, !dbg !242
  %cl48 = load i64, ptr %cl, align 8, !dbg !242
  %lt49 = icmp slt i64 %b47, %cl48, !dbg !242
  %lt.i6450 = zext i1 %lt49 to i64, !dbg !242
  %and.r = trunc i64 %lt.i6450 to i1, !dbg !242
  br label %and.merge, !dbg !242

and.merge:                                        ; preds = %and.rhs, %while.body
  %and = phi i64 [ 0, %while.body ], [ %lt.i6450, %and.rhs ], !dbg !242
  %cond51 = trunc i64 %and to i1, !dbg !242
  br i1 %cond51, label %then52, label %else53, !dbg !242

then52:                                           ; preds = %and.merge
  %cl55 = load i64, ptr %cl, align 8, !dbg !244
  store i64 %cl55, ptr %b, align 8, !dbg !244
  br label %merge54, !dbg !244

else53:                                           ; preds = %and.merge
  br label %merge54, !dbg !244

merge54:                                          ; preds = %else53, %then52
  %ifval56 = phi i64 [ %cl55, %then52 ], [ 0, %else53 ], !dbg !244
  %constraint57 = load ptr, ptr %constraint, align 8, !dbg !244
  %v.i6458 = ptrtoint ptr %constraint57 to i64, !dbg !244
  %s.ptr59 = inttoptr i64 %v.i6458 to ptr, !dbg !244
  %field60 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr59, i32 0, i32 1, !dbg !244
  %kind61 = load i64, ptr %field60, align 8, !dbg !244
  %eq62 = icmp eq i64 %kind61, 1, !dbg !244
  %eq.i6463 = zext i1 %eq62 to i64, !dbg !244
  %and.l64 = trunc i64 %eq.i6463 to i1, !dbg !244
  br i1 %and.l64, label %and.rhs65, label %and.merge66, !dbg !244

and.rhs65:                                        ; preds = %merge54
  %b67 = load i64, ptr %b, align 8, !dbg !244
  %cl68 = load i64, ptr %cl, align 8, !dbg !244
  %gt69 = icmp sgt i64 %b67, %cl68, !dbg !244
  %gt.i6470 = zext i1 %gt69 to i64, !dbg !244
  %and.r71 = trunc i64 %gt.i6470 to i1, !dbg !244
  br label %and.merge66, !dbg !244

and.merge66:                                      ; preds = %and.rhs65, %merge54
  %and72 = phi i64 [ 0, %merge54 ], [ %gt.i6470, %and.rhs65 ], !dbg !244
  %cond73 = trunc i64 %and72 to i1, !dbg !244
  br i1 %cond73, label %then74, label %else75, !dbg !244

then74:                                           ; preds = %and.merge66
  %cl77 = load i64, ptr %cl, align 8, !dbg !245
  store i64 %cl77, ptr %b, align 8, !dbg !245
  br label %merge76, !dbg !245

else75:                                           ; preds = %and.merge66
  br label %merge76, !dbg !245

merge76:                                          ; preds = %else75, %then74
  %ifval78 = phi i64 [ %cl77, %then74 ], [ 0, %else75 ], !dbg !245
  %result79 = load i64, ptr %result, align 8, !dbg !245
  %b80 = load i64, ptr %b, align 8, !dbg !245
  %call81 = call i64 @List.push(i64 %result79, i64 %b80), !dbg !245
  %i82 = load i64, ptr %i, align 8, !dbg !246
  %add = add i64 %i82, 1, !dbg !246
  store i64 %add, ptr %i, align 8, !dbg !246
  br label %while.cond, !dbg !246

and.rhs101:                                       ; preds = %merge
  %input103 = load ptr, ptr %input, align 8, !dbg !234
  %v.i64104 = ptrtoint ptr %input103 to i64, !dbg !234
  %s.ptr105 = inttoptr i64 %v.i64104 to ptr, !dbg !234
  %field106 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr105, i32 0, i32 0, !dbg !234
  %data107 = load i64, ptr %field106, align 8, !dbg !234
  %call108 = call i64 @List.len(i64 %data107), !dbg !234
  %constraint109 = load ptr, ptr %constraint, align 8, !dbg !234
  %v.i64110 = ptrtoint ptr %constraint109 to i64, !dbg !234
  %s.ptr111 = inttoptr i64 %v.i64110 to ptr, !dbg !234
  %field112 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr111, i32 0, i32 3, !dbg !234
  %value_int113 = load i64, ptr %field112, align 8, !dbg !234
  %gt114 = icmp sgt i64 %call108, %value_int113, !dbg !234
  %gt.i64115 = zext i1 %gt114 to i64, !dbg !234
  %and.r116 = trunc i64 %gt.i64115 to i1, !dbg !234
  br label %and.merge102, !dbg !234

and.merge102:                                     ; preds = %and.rhs101, %merge
  %and117 = phi i64 [ 0, %merge ], [ %gt.i64115, %and.rhs101 ], !dbg !234
  %cond118 = trunc i64 %and117 to i1, !dbg !234
  br i1 %cond118, label %then119, label %else120, !dbg !234

then119:                                          ; preds = %and.merge102
  %result122 = alloca i64, align 8, !dbg !247
  %call123 = call i64 @List.new(), !dbg !247
  store i64 %call123, ptr %result122, align 8, !dbg !247
    #dbg_declare(ptr %result122, !230, !DIExpression(), !248)
  %i124 = alloca i64, align 8, !dbg !249
  store i64 0, ptr %i124, align 8, !dbg !249
    #dbg_declare(ptr %i124, !231, !DIExpression(), !250)
  br label %while.cond125, !dbg !251

else120:                                          ; preds = %and.merge102
  br label %merge121, !dbg !252

merge121:                                         ; preds = %else120
  %struct162 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !253
  %input163 = load ptr, ptr %input, align 8, !dbg !253
  %v.i64164 = ptrtoint ptr %input163 to i64, !dbg !253
  %s.ptr165 = inttoptr i64 %v.i64164 to ptr, !dbg !253
  %field166 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr165, i32 0, i32 0, !dbg !253
  %data167 = load i64, ptr %field166, align 8, !dbg !253
  %a.ptr = inttoptr i64 %data167 to ptr, !dbg !253
  %call168 = call ptr @copy_data(ptr %a.ptr), !dbg !253
  %r.i64 = ptrtoint ptr %call168 to i64, !dbg !253
  %field169 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct162, i32 0, i32 0, !dbg !253
  store i64 %r.i64, ptr %field169, align 8, !dbg !253
  %input170 = load ptr, ptr %input, align 8, !dbg !253
  %v.i64171 = ptrtoint ptr %input170 to i64, !dbg !253
  %s.ptr172 = inttoptr i64 %v.i64171 to ptr, !dbg !253
  %field173 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr172, i32 0, i32 0, !dbg !253
  %data174 = load i64, ptr %field173, align 8, !dbg !253
  %call175 = call i64 @List.len(i64 %data174), !dbg !253
  %field176 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct162, i32 0, i32 1, !dbg !253
  store i64 %call175, ptr %field176, align 8, !dbg !253
  %input177 = load ptr, ptr %input, align 8, !dbg !253
  %v.i64178 = ptrtoint ptr %input177 to i64, !dbg !253
  %s.ptr179 = inttoptr i64 %v.i64178 to ptr, !dbg !253
  %field180 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr179, i32 0, i32 2, !dbg !253
  %generation181 = load i64, ptr %field180, align 8, !dbg !253
  %field182 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct162, i32 0, i32 2, !dbg !253
  store i64 %generation181, ptr %field182, align 8, !dbg !253
  %struct.i64183 = ptrtoint ptr %struct162 to i64, !dbg !253
  %ret.ptr184 = inttoptr i64 %struct.i64183 to ptr, !dbg !253
  ret ptr %ret.ptr184, !dbg !253

while.cond125:                                    ; preds = %while.body126, %then119
  %i128 = load i64, ptr %i124, align 8, !dbg !251
  %constraint129 = load ptr, ptr %constraint, align 8, !dbg !251
  %v.i64130 = ptrtoint ptr %constraint129 to i64, !dbg !251
  %s.ptr131 = inttoptr i64 %v.i64130 to ptr, !dbg !251
  %field132 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr131, i32 0, i32 3, !dbg !251
  %value_int133 = load i64, ptr %field132, align 8, !dbg !251
  %lt134 = icmp slt i64 %i128, %value_int133, !dbg !251
  %lt.i64135 = zext i1 %lt134 to i64, !dbg !251
  %cond136 = trunc i64 %lt.i64135 to i1, !dbg !251
  br i1 %cond136, label %while.body126, label %while.end127, !dbg !251

while.body126:                                    ; preds = %while.cond125
  %result137 = load i64, ptr %result122, align 8, !dbg !251
  %input138 = load ptr, ptr %input, align 8, !dbg !251
  %v.i64139 = ptrtoint ptr %input138 to i64, !dbg !251
  %s.ptr140 = inttoptr i64 %v.i64139 to ptr, !dbg !251
  %field141 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr140, i32 0, i32 0, !dbg !251
  %data142 = load i64, ptr %field141, align 8, !dbg !251
  %i143 = load i64, ptr %i124, align 8, !dbg !251
  %call144 = call i64 @List.get(i64 %data142, i64 %i143), !dbg !251
  %call145 = call i64 @List.push(i64 %result137, i64 %call144), !dbg !251
  %i146 = load i64, ptr %i124, align 8, !dbg !254
  %add147 = add i64 %i146, 1, !dbg !254
  store i64 %add147, ptr %i124, align 8, !dbg !254
  br label %while.cond125, !dbg !254

while.end127:                                     ; preds = %while.cond125
  %struct148 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !252
  %result149 = load i64, ptr %result122, align 8, !dbg !252
  %field150 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct148, i32 0, i32 0, !dbg !252
  store i64 %result149, ptr %field150, align 8, !dbg !252
  %result151 = load i64, ptr %result122, align 8, !dbg !252
  %call152 = call i64 @List.len(i64 %result151), !dbg !252
  %field153 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct148, i32 0, i32 1, !dbg !252
  store i64 %call152, ptr %field153, align 8, !dbg !252
  %input154 = load ptr, ptr %input, align 8, !dbg !252
  %v.i64155 = ptrtoint ptr %input154 to i64, !dbg !252
  %s.ptr156 = inttoptr i64 %v.i64155 to ptr, !dbg !252
  %field157 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr156, i32 0, i32 2, !dbg !252
  %generation158 = load i64, ptr %field157, align 8, !dbg !252
  %field159 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct148, i32 0, i32 2, !dbg !252
  store i64 %generation158, ptr %field159, align 8, !dbg !252
  %struct.i64160 = ptrtoint ptr %struct148 to i64, !dbg !252
  %ret.ptr161 = inttoptr i64 %struct.i64160 to ptr, !dbg !252
  ret ptr %ret.ptr161, !dbg !252
}

define ptr @merge_corpus(ptr %0, ptr %1) !dbg !255 {
entry:
  %a = alloca ptr, align 8, !dbg !253
  store ptr %0, ptr %a, align 8, !dbg !253
  %b = alloca ptr, align 8, !dbg !253
  store ptr %1, ptr %b, align 8, !dbg !253
  %cov = alloca i64, align 8, !dbg !260
  %a1 = load ptr, ptr %a, align 8, !dbg !260
  %v.i64 = ptrtoint ptr %a1 to i64, !dbg !260
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !260
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !260
  %coverage_map_size = load i64, ptr %field, align 8, !dbg !260
  store i64 %coverage_map_size, ptr %cov, align 8, !dbg !260
    #dbg_declare(ptr %cov, !257, !DIExpression(), !261)
  %b2 = load ptr, ptr %b, align 8, !dbg !260
  %v.i643 = ptrtoint ptr %b2 to i64, !dbg !260
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !260
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !260
  %coverage_map_size6 = load i64, ptr %field5, align 8, !dbg !260
  %cov7 = load i64, ptr %cov, align 8, !dbg !260
  %gt = icmp sgt i64 %coverage_map_size6, %cov7, !dbg !260
  %gt.i64 = zext i1 %gt to i64, !dbg !260
  %cond = trunc i64 %gt.i64 to i1, !dbg !260
  br i1 %cond, label %then, label %else, !dbg !260

then:                                             ; preds = %entry
  %b8 = load ptr, ptr %b, align 8, !dbg !262
  %v.i649 = ptrtoint ptr %b8 to i64, !dbg !262
  %s.ptr10 = inttoptr i64 %v.i649 to ptr, !dbg !262
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !262
  %coverage_map_size12 = load i64, ptr %field11, align 8, !dbg !262
  store i64 %coverage_map_size12, ptr %cov, align 8, !dbg !262
  br label %merge, !dbg !262

else:                                             ; preds = %entry
  br label %merge, !dbg !262

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %coverage_map_size12, %then ], [ 0, %else ], !dbg !262
  %merged = alloca ptr, align 8, !dbg !263
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !263
  %call = call i64 @List.new(), !dbg !263
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !263
  store i64 %call, ptr %field13, align 8, !dbg !263
  %a14 = load ptr, ptr %a, align 8, !dbg !263
  %v.i6415 = ptrtoint ptr %a14 to i64, !dbg !263
  %s.ptr16 = inttoptr i64 %v.i6415 to ptr, !dbg !263
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !263
  %crash_count = load i64, ptr %field17, align 8, !dbg !263
  %b18 = load ptr, ptr %b, align 8, !dbg !263
  %v.i6419 = ptrtoint ptr %b18 to i64, !dbg !263
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !263
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 1, !dbg !263
  %crash_count22 = load i64, ptr %field21, align 8, !dbg !263
  %add = add i64 %crash_count, %crash_count22, !dbg !263
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !263
  store i64 %add, ptr %field23, align 8, !dbg !263
  %a24 = load ptr, ptr %a, align 8, !dbg !263
  %v.i6425 = ptrtoint ptr %a24 to i64, !dbg !263
  %s.ptr26 = inttoptr i64 %v.i6425 to ptr, !dbg !263
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 2, !dbg !263
  %pass_count = load i64, ptr %field27, align 8, !dbg !263
  %b28 = load ptr, ptr %b, align 8, !dbg !263
  %v.i6429 = ptrtoint ptr %b28 to i64, !dbg !263
  %s.ptr30 = inttoptr i64 %v.i6429 to ptr, !dbg !263
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 2, !dbg !263
  %pass_count32 = load i64, ptr %field31, align 8, !dbg !263
  %add33 = add i64 %pass_count, %pass_count32, !dbg !263
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !263
  store i64 %add33, ptr %field34, align 8, !dbg !263
  %cov35 = load i64, ptr %cov, align 8, !dbg !263
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !263
  store i64 %cov35, ptr %field36, align 8, !dbg !263
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !263
  store i64 %struct.i64, ptr %merged, align 8, !dbg !263
    #dbg_declare(ptr %merged, !258, !DIExpression(), !264)
  %i = alloca i64, align 8, !dbg !265
  store i64 0, ptr %i, align 8, !dbg !265
    #dbg_declare(ptr %i, !259, !DIExpression(), !266)
  br label %while.cond, !dbg !267

while.cond:                                       ; preds = %while.body, %merge
  %i37 = load i64, ptr %i, align 8, !dbg !267
  %a38 = load ptr, ptr %a, align 8, !dbg !267
  %v.i6439 = ptrtoint ptr %a38 to i64, !dbg !267
  %s.ptr40 = inttoptr i64 %v.i6439 to ptr, !dbg !267
  %field41 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr40, i32 0, i32 0, !dbg !267
  %entries = load i64, ptr %field41, align 8, !dbg !267
  %call42 = call i64 @List.len(i64 %entries), !dbg !267
  %lt = icmp slt i64 %i37, %call42, !dbg !267
  %lt.i64 = zext i1 %lt to i64, !dbg !267
  %cond43 = trunc i64 %lt.i64 to i1, !dbg !267
  br i1 %cond43, label %while.body, label %while.end, !dbg !267

while.body:                                       ; preds = %while.cond
  %merged44 = load ptr, ptr %merged, align 8, !dbg !267
  %v.i6445 = ptrtoint ptr %merged44 to i64, !dbg !267
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !267
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !267
  %entries48 = load i64, ptr %field47, align 8, !dbg !267
  %a49 = load ptr, ptr %a, align 8, !dbg !267
  %v.i6450 = ptrtoint ptr %a49 to i64, !dbg !267
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !267
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !267
  %entries53 = load i64, ptr %field52, align 8, !dbg !267
  %i54 = load i64, ptr %i, align 8, !dbg !267
  %call55 = call i64 @List.get(i64 %entries53, i64 %i54), !dbg !267
  %call56 = call i64 @List.push(i64 %entries48, i64 %call55), !dbg !267
  %i57 = load i64, ptr %i, align 8, !dbg !268
  %add58 = add i64 %i57, 1, !dbg !268
  store i64 %add58, ptr %i, align 8, !dbg !268
  br label %while.cond, !dbg !268

while.end:                                        ; preds = %while.cond
  store i64 0, ptr %i, align 8, !dbg !269
  br label %while.cond59, !dbg !270

while.cond59:                                     ; preds = %while.body60, %while.end
  %i62 = load i64, ptr %i, align 8, !dbg !270
  %b63 = load ptr, ptr %b, align 8, !dbg !270
  %v.i6464 = ptrtoint ptr %b63 to i64, !dbg !270
  %s.ptr65 = inttoptr i64 %v.i6464 to ptr, !dbg !270
  %field66 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr65, i32 0, i32 0, !dbg !270
  %entries67 = load i64, ptr %field66, align 8, !dbg !270
  %call68 = call i64 @List.len(i64 %entries67), !dbg !270
  %lt69 = icmp slt i64 %i62, %call68, !dbg !270
  %lt.i6470 = zext i1 %lt69 to i64, !dbg !270
  %cond71 = trunc i64 %lt.i6470 to i1, !dbg !270
  br i1 %cond71, label %while.body60, label %while.end61, !dbg !270

while.body60:                                     ; preds = %while.cond59
  %merged72 = load ptr, ptr %merged, align 8, !dbg !270
  %v.i6473 = ptrtoint ptr %merged72 to i64, !dbg !270
  %s.ptr74 = inttoptr i64 %v.i6473 to ptr, !dbg !270
  %field75 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr74, i32 0, i32 0, !dbg !270
  %entries76 = load i64, ptr %field75, align 8, !dbg !270
  %b77 = load ptr, ptr %b, align 8, !dbg !270
  %v.i6478 = ptrtoint ptr %b77 to i64, !dbg !270
  %s.ptr79 = inttoptr i64 %v.i6478 to ptr, !dbg !270
  %field80 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr79, i32 0, i32 0, !dbg !270
  %entries81 = load i64, ptr %field80, align 8, !dbg !270
  %i82 = load i64, ptr %i, align 8, !dbg !270
  %call83 = call i64 @List.get(i64 %entries81, i64 %i82), !dbg !270
  %call84 = call i64 @List.push(i64 %entries76, i64 %call83), !dbg !270
  %i85 = load i64, ptr %i, align 8, !dbg !271
  %add86 = add i64 %i85, 1, !dbg !271
  store i64 %add86, ptr %i, align 8, !dbg !271
  br label %while.cond59, !dbg !271

while.end61:                                      ; preds = %while.cond59
  %merged87 = load ptr, ptr %merged, align 8, !dbg !272
  %v.i6488 = ptrtoint ptr %merged87 to i64, !dbg !272
  %ret.ptr = inttoptr i64 %v.i6488 to ptr, !dbg !272
  ret ptr %ret.ptr, !dbg !272
}

define ptr @format_stats(ptr %0) !dbg !273 {
entry:
  %stats = alloca ptr, align 8, !dbg !272
  store ptr %0, ptr %stats, align 8, !dbg !272
  %stats1 = load ptr, ptr %stats, align 8, !dbg !274
  %field = call i64 @FuzzStats.__field_get_total_runs(ptr %stats1), !dbg !274
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !274
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !274
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !274
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !274
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64)), !dbg !274
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !274
  %stats4 = load ptr, ptr %stats, align 8, !dbg !274
  %field5 = call i64 @FuzzStats.__field_get_crashes(ptr %stats4), !dbg !274
  %istr6 = call ptr @__vela_i64_to_string(i64 %field5), !dbg !274
  %istr.i647 = ptrtoint ptr %istr6 to i64, !dbg !274
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i647), !dbg !274
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !274
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [13 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64)), !dbg !274
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !274
  %stats12 = load ptr, ptr %stats, align 8, !dbg !274
  %field13 = call i64 @FuzzStats.__field_get_timeouts(ptr %stats12), !dbg !274
  %istr14 = call ptr @__vela_i64_to_string(i64 %field13), !dbg !274
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !274
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %istr.i6415), !dbg !274
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !274
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64)), !dbg !274
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !274
  %stats20 = load ptr, ptr %stats, align 8, !dbg !274
  %field21 = call i64 @FuzzStats.__field_get_unique_crashes(ptr %stats20), !dbg !274
  %istr22 = call ptr @__vela_i64_to_string(i64 %field21), !dbg !274
  %istr.i6423 = ptrtoint ptr %istr22 to i64, !dbg !274
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %istr.i6423), !dbg !274
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !274
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64)), !dbg !274
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !274
  %stats28 = load ptr, ptr %stats, align 8, !dbg !274
  %field29 = call i64 @FuzzStats.__field_get_corpus_size(ptr %stats28), !dbg !274
  %istr30 = call ptr @__vela_i64_to_string(i64 %field29), !dbg !274
  %istr.i6431 = ptrtoint ptr %istr30 to i64, !dbg !274
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 %istr.i6431), !dbg !274
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !274
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !274
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !274
  %stats36 = load ptr, ptr %stats, align 8, !dbg !274
  %field37 = call i64 @FuzzStats.__field_get_coverage_pct(ptr %stats36), !dbg !274
  %istr38 = call ptr @__vela_i64_to_string(i64 %field37), !dbg !274
  %istr.i6439 = ptrtoint ptr %istr38 to i64, !dbg !274
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 %istr.i6439), !dbg !274
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !274
  %concat42 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !274
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !274
  %ret.ptr = inttoptr i64 %concat.i6443 to ptr, !dbg !274
  ret ptr %ret.ptr, !dbg !274
}

declare ptr @__vela_i64_to_string(i64)

declare ptr @__vela_string_concat(ptr, ptr)

define ptr @format_crash_report(ptr %0, ptr %1) !dbg !275 {
entry:
  %result = alloca ptr, align 8, !dbg !274
  store ptr %0, ptr %result, align 8, !dbg !274
  %target = alloca ptr, align 8, !dbg !274
  store ptr %1, ptr %target, align 8, !dbg !274
  %result1 = load ptr, ptr %result, align 8, !dbg !279
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !279
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !279
  %field = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !279
  %status = load i64, ptr %field, align 8, !dbg !279
  %call = call ptr @result_status_name(i64 %status), !dbg !279
  %r.i64 = ptrtoint ptr %call to i64, !dbg !279
  %status2 = alloca i64, align 8, !dbg !279
  store i64 %r.i64, ptr %status2, align 8, !dbg !279
    #dbg_declare(ptr %status2, !277, !DIExpression(), !280)
  %r = alloca ptr, align 8, !dbg !281
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), ptr %r, align 8, !dbg !281
    #dbg_declare(ptr %r, !278, !DIExpression(), !282)
  %r3 = load ptr, ptr %r, align 8, !dbg !283
  %concat = call ptr @__vela_string_concat(ptr %r3, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !283
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !283
  %target4 = load ptr, ptr %target, align 8, !dbg !283
  %field5 = call i64 @FuzzTarget.__field_get_name(ptr %target4), !dbg !283
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %field5), !dbg !283
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !283
  store i64 %concat.i647, ptr %r, align 8, !dbg !283
  %r8 = load ptr, ptr %r, align 8, !dbg !284
  %concat9 = call ptr @__vela_string_concat(ptr %r8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64)), !dbg !284
  %concat.i6410 = ptrtoint ptr %concat9 to i64, !dbg !284
  %target11 = load ptr, ptr %target, align 8, !dbg !284
  %field12 = call i64 @FuzzTarget.__field_get_input_type(ptr %target11), !dbg !284
  %istr = call ptr @__vela_i64_to_string(i64 %field12), !dbg !284
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !284
  %concat13 = call ptr @__vela_string_concat(i64 %concat.i6410, i64 %istr.i64), !dbg !284
  %concat.i6414 = ptrtoint ptr %concat13 to i64, !dbg !284
  store i64 %concat.i6414, ptr %r, align 8, !dbg !284
  %r15 = load ptr, ptr %r, align 8, !dbg !285
  %concat16 = call ptr @__vela_string_concat(ptr %r15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !285
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !285
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %r.i64), !dbg !285
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !285
  store i64 %concat.i6419, ptr %r, align 8, !dbg !285
  %r20 = load ptr, ptr %r, align 8, !dbg !286
  %concat21 = call ptr @__vela_string_concat(ptr %r20, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !286
  %concat.i6422 = ptrtoint ptr %concat21 to i64, !dbg !286
  %result23 = load ptr, ptr %result, align 8, !dbg !286
  %field24 = call i64 @FuzzResult.__field_get_message(ptr %result23), !dbg !286
  %concat25 = call ptr @__vela_string_concat(i64 %concat.i6422, i64 %field24), !dbg !286
  %concat.i6426 = ptrtoint ptr %concat25 to i64, !dbg !286
  store i64 %concat.i6426, ptr %r, align 8, !dbg !286
  %r27 = load ptr, ptr %r, align 8, !dbg !287
  %concat28 = call ptr @__vela_string_concat(ptr %r27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !287
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !287
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !287
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !287
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !287
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !287
  store i64 %concat.i6433, ptr %r, align 8, !dbg !287
  %r34 = load ptr, ptr %r, align 8, !dbg !288
  %concat35 = call ptr @__vela_string_concat(ptr %r34, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !288
  %concat.i6436 = ptrtoint ptr %concat35 to i64, !dbg !288
  %concat37 = call ptr @__vela_string_concat(i64 %concat.i6436, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [25 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !288
  %concat.i6438 = ptrtoint ptr %concat37 to i64, !dbg !288
  store i64 %concat.i6438, ptr %r, align 8, !dbg !288
  %result39 = load ptr, ptr %result, align 8, !dbg !288
  %v.i6440 = ptrtoint ptr %result39 to i64, !dbg !288
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !288
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 3, !dbg !288
  %shrunk_input = load i64, ptr %field42, align 8, !dbg !288
  %s.ptr43 = inttoptr i64 %shrunk_input to ptr, !dbg !288
  %field44 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 1, !dbg !288
  %size = load i64, ptr %field44, align 8, !dbg !288
  %gt = icmp sgt i64 %size, 0, !dbg !288
  %gt.i64 = zext i1 %gt to i64, !dbg !288
  %cond = trunc i64 %gt.i64 to i1, !dbg !288
  br i1 %cond, label %then, label %else, !dbg !288

then:                                             ; preds = %entry
  %r45 = load ptr, ptr %r, align 8, !dbg !289
  %concat46 = call ptr @__vela_string_concat(ptr %r45, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !289
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !289
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !289
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !289
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !289
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !289
  store i64 %concat.i6451, ptr %r, align 8, !dbg !289
  br label %merge, !dbg !289

else:                                             ; preds = %entry
  br label %merge, !dbg !289

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6451, %then ], [ 0, %else ], !dbg !289
  %r52 = load ptr, ptr %r, align 8, !dbg !290
  %concat53 = call ptr @__vela_string_concat(ptr %r52, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !290
  %concat.i6454 = ptrtoint ptr %concat53 to i64, !dbg !290
  %concat55 = call ptr @__vela_string_concat(i64 %concat.i6454, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [26 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !290
  %concat.i6456 = ptrtoint ptr %concat55 to i64, !dbg !290
  store i64 %concat.i6456, ptr %r, align 8, !dbg !290
  %r57 = load ptr, ptr %r, align 8, !dbg !291
  %concat58 = call ptr @__vela_string_concat(ptr %r57, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [20 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !291
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !291
  store i64 %concat.i6459, ptr %r, align 8, !dbg !291
  %r60 = load ptr, ptr %r, align 8, !dbg !292
  %v.i6461 = ptrtoint ptr %r60 to i64, !dbg !292
  %ret.ptr = inttoptr i64 %v.i6461 to ptr, !dbg !292
  ret ptr %ret.ptr, !dbg !292
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/fuzz/engine.vl", directory: ".")
!2 = distinct !DISubprogram(name: "create_fuzz_config", linkageName: "create_fuzz_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 52, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "validate_fuzz_config", linkageName: "validate_fuzz_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 58, column: 37, scope: !6)
!8 = !DILocation(line: 59, column: 34, scope: !6)
!9 = !DILocation(line: 60, column: 30, scope: !6)
!10 = !DILocation(line: 61, column: 30, scope: !6)
!11 = !DILocation(line: 62, column: 26, scope: !6)
!12 = !DILocation(line: 63, column: 5, scope: !6)
!13 = distinct !DISubprogram(name: "constraint_kind_name", linkageName: "constraint_kind_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!14 = !DILocation(line: 66, column: 20, scope: !13)
!15 = !DILocation(line: 67, column: 20, scope: !13)
!16 = !DILocation(line: 68, column: 20, scope: !13)
!17 = !DILocation(line: 69, column: 20, scope: !13)
!18 = !DILocation(line: 70, column: 20, scope: !13)
!19 = !DILocation(line: 71, column: 20, scope: !13)
!20 = !DILocation(line: 72, column: 5, scope: !13)
!21 = distinct !DISubprogram(name: "create_fuzz_target", linkageName: "create_fuzz_target", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!22 = !DILocation(line: 75, column: 5, scope: !21)
!23 = distinct !DISubprogram(name: "add_constraint", linkageName: "add_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!24 = distinct !DISubprogram(name: "make_empty_input", linkageName: "make_empty_input", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 84, column: 5, scope: !24)
!26 = distinct !DISubprogram(name: "next_seed", linkageName: "next_seed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !27)
!27 = !{!28}
!28 = !DILocalVariable(name: "x", scope: !26, file: !1, line: 87, type: !29)
!29 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!30 = !DILocation(line: 87, column: 5, scope: !26)
!31 = !DILocation(line: 87, scope: !26)
!32 = !DILocation(line: 88, column: 19, scope: !26)
!33 = !DILocation(line: 89, column: 7, scope: !26)
!34 = !DILocation(line: 90, column: 18, scope: !26)
!35 = !DILocation(line: 91, column: 5, scope: !26)
!36 = distinct !DISubprogram(name: "copy_data", linkageName: "copy_data", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !37)
!37 = !{!38, !39}
!38 = !DILocalVariable(name: "out", scope: !36, file: !1, line: 94, type: !29)
!39 = !DILocalVariable(name: "i", scope: !36, file: !1, line: 95, type: !29)
!40 = !DILocation(line: 94, column: 5, scope: !36)
!41 = !DILocation(line: 94, scope: !36)
!42 = !DILocation(line: 95, column: 5, scope: !36)
!43 = !DILocation(line: 95, scope: !36)
!44 = !DILocation(line: 96, column: 5, scope: !36)
!45 = !DILocation(line: 98, column: 11, scope: !36)
!46 = !DILocation(line: 100, column: 5, scope: !36)
!47 = distinct !DISubprogram(name: "generate_input", linkageName: "generate_input", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !48)
!48 = !{!49, !50, !51, !52, !53, !54, !55, !56}
!49 = !DILocalVariable(name: "rng", scope: !47, file: !1, line: 103, type: !29)
!50 = !DILocalVariable(name: "sz", scope: !47, file: !1, line: 107, type: !29)
!51 = !DILocalVariable(name: "i", scope: !47, file: !1, line: 109, type: !29)
!52 = !DILocalVariable(name: "c", scope: !47, file: !1, line: 111, type: !29)
!53 = !DILocalVariable(name: "max_v", scope: !47, file: !1, line: 113, type: !29)
!54 = !DILocalVariable(name: "data", scope: !47, file: !1, line: 121, type: !29)
!55 = !DILocalVariable(name: "j", scope: !47, file: !1, line: 122, type: !29)
!56 = !DILocalVariable(name: "bv", scope: !47, file: !1, line: 125, type: !29)
!57 = !DILocation(line: 103, column: 5, scope: !47)
!58 = !DILocation(line: 103, scope: !47)
!59 = !DILocation(line: 104, column: 23, scope: !47)
!60 = !DILocation(line: 105, column: 23, scope: !47)
!61 = !DILocation(line: 106, column: 9, scope: !47)
!62 = !DILocation(line: 107, column: 5, scope: !47)
!63 = !DILocation(line: 107, scope: !47)
!64 = !DILocation(line: 108, column: 20, scope: !47)
!65 = !DILocation(line: 109, column: 5, scope: !47)
!66 = !DILocation(line: 109, scope: !47)
!67 = !DILocation(line: 110, column: 5, scope: !47)
!68 = !DILocation(line: 111, column: 9, scope: !47)
!69 = !DILocation(line: 111, scope: !47)
!70 = !DILocation(line: 118, column: 11, scope: !47)
!71 = !DILocation(line: 113, column: 13, scope: !47)
!72 = !DILocation(line: 113, scope: !47)
!73 = !DILocation(line: 115, column: 32, scope: !47)
!74 = !DILocation(line: 114, column: 34, scope: !47)
!75 = !DILocation(line: 117, column: 50, scope: !47)
!76 = !DILocation(line: 120, column: 20, scope: !47)
!77 = !DILocation(line: 121, column: 5, scope: !47)
!78 = !DILocation(line: 121, scope: !47)
!79 = !DILocation(line: 122, column: 5, scope: !47)
!80 = !DILocation(line: 122, scope: !47)
!81 = !DILocation(line: 123, column: 5, scope: !47)
!82 = !DILocation(line: 124, column: 13, scope: !47)
!83 = !DILocation(line: 125, column: 9, scope: !47)
!84 = !DILocation(line: 125, scope: !47)
!85 = !DILocation(line: 130, column: 5, scope: !47)
!86 = !DILocation(line: 126, column: 24, scope: !47)
!87 = !DILocation(line: 128, column: 11, scope: !47)
!88 = distinct !DISubprogram(name: "mutate_input", linkageName: "mutate_input", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !89)
!89 = !{!90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107}
!90 = !DILocalVariable(name: "rng", scope: !88, file: !1, line: 133, type: !29)
!91 = !DILocalVariable(name: "strategy", scope: !88, file: !1, line: 136, type: !29)
!92 = !DILocalVariable(name: "orig", scope: !88, file: !1, line: 138, type: !29)
!93 = !DILocalVariable(name: "gen", scope: !88, file: !1, line: 139, type: !29)
!94 = !DILocalVariable(name: "pos", scope: !88, file: !1, line: 142, type: !29)
!95 = !DILocalVariable(name: "result", scope: !88, file: !1, line: 144, type: !29)
!96 = !DILocalVariable(name: "k", scope: !88, file: !1, line: 145, type: !29)
!97 = !DILocalVariable(name: "flipped", scope: !88, file: !1, line: 148, type: !29)
!98 = !DILocalVariable(name: "pos", scope: !88, file: !1, line: 156, type: !29)
!99 = !DILocalVariable(name: "nb", scope: !88, file: !1, line: 159, type: !29)
!100 = !DILocalVariable(name: "result", scope: !88, file: !1, line: 161, type: !29)
!101 = !DILocalVariable(name: "k", scope: !88, file: !1, line: 162, type: !29)
!102 = !DILocalVariable(name: "pos", scope: !88, file: !1, line: 172, type: !29)
!103 = !DILocalVariable(name: "result", scope: !88, file: !1, line: 174, type: !29)
!104 = !DILocalVariable(name: "k", scope: !88, file: !1, line: 175, type: !29)
!105 = !DILocalVariable(name: "half", scope: !88, file: !1, line: 182, type: !29)
!106 = !DILocalVariable(name: "result", scope: !88, file: !1, line: 183, type: !29)
!107 = !DILocalVariable(name: "k", scope: !88, file: !1, line: 184, type: !29)
!108 = !DILocation(line: 133, column: 5, scope: !88)
!109 = !DILocation(line: 133, scope: !88)
!110 = !DILocation(line: 134, column: 23, scope: !88)
!111 = !DILocation(line: 135, column: 9, scope: !88)
!112 = !DILocation(line: 136, column: 5, scope: !88)
!113 = !DILocation(line: 136, scope: !88)
!114 = !DILocation(line: 137, column: 32, scope: !88)
!115 = !DILocation(line: 138, column: 5, scope: !88)
!116 = !DILocation(line: 138, scope: !88)
!117 = !DILocation(line: 139, column: 5, scope: !88)
!118 = !DILocation(line: 139, scope: !88)
!119 = !DILocation(line: 141, column: 13, scope: !88)
!120 = !DILocation(line: 142, column: 9, scope: !88)
!121 = !DILocation(line: 142, scope: !88)
!122 = !DILocation(line: 153, column: 9, scope: !88)
!123 = !DILocation(line: 196, column: 5, scope: !88)
!124 = !DILocation(line: 143, column: 26, scope: !88)
!125 = !DILocation(line: 144, column: 9, scope: !88)
!126 = !DILocation(line: 144, scope: !88)
!127 = !DILocation(line: 145, column: 9, scope: !88)
!128 = !DILocation(line: 145, scope: !88)
!129 = !DILocation(line: 146, column: 9, scope: !88)
!130 = !DILocation(line: 148, column: 17, scope: !88)
!131 = !DILocation(line: 148, scope: !88)
!132 = !DILocation(line: 151, column: 15, scope: !88)
!133 = !DILocation(line: 155, column: 13, scope: !88)
!134 = !DILocation(line: 156, column: 9, scope: !88)
!135 = !DILocation(line: 156, scope: !88)
!136 = !DILocation(line: 169, column: 9, scope: !88)
!137 = !DILocation(line: 194, column: 9, scope: !88)
!138 = !DILocation(line: 157, column: 26, scope: !88)
!139 = !DILocation(line: 158, column: 13, scope: !88)
!140 = !DILocation(line: 159, column: 9, scope: !88)
!141 = !DILocation(line: 159, scope: !88)
!142 = !DILocation(line: 160, column: 24, scope: !88)
!143 = !DILocation(line: 161, column: 9, scope: !88)
!144 = !DILocation(line: 161, scope: !88)
!145 = !DILocation(line: 162, column: 9, scope: !88)
!146 = !DILocation(line: 162, scope: !88)
!147 = !DILocation(line: 163, column: 9, scope: !88)
!148 = !DILocation(line: 166, column: 15, scope: !88)
!149 = !DILocation(line: 171, column: 13, scope: !88)
!150 = !DILocation(line: 172, column: 9, scope: !88)
!151 = !DILocation(line: 172, scope: !88)
!152 = !DILocation(line: 180, column: 9, scope: !88)
!153 = !DILocation(line: 173, column: 26, scope: !88)
!154 = !DILocation(line: 174, column: 9, scope: !88)
!155 = !DILocation(line: 174, scope: !88)
!156 = !DILocation(line: 175, column: 9, scope: !88)
!157 = !DILocation(line: 175, scope: !88)
!158 = !DILocation(line: 176, column: 9, scope: !88)
!159 = !DILocation(line: 178, column: 15, scope: !88)
!160 = !DILocation(line: 182, column: 9, scope: !88)
!161 = !DILocation(line: 182, scope: !88)
!162 = !DILocation(line: 183, column: 9, scope: !88)
!163 = !DILocation(line: 183, scope: !88)
!164 = !DILocation(line: 184, column: 9, scope: !88)
!165 = !DILocation(line: 184, scope: !88)
!166 = !DILocation(line: 185, column: 9, scope: !88)
!167 = !DILocation(line: 187, column: 15, scope: !88)
!168 = !DILocation(line: 189, column: 11, scope: !88)
!169 = !DILocation(line: 190, column: 9, scope: !88)
!170 = !DILocation(line: 192, column: 15, scope: !88)
!171 = distinct !DISubprogram(name: "shrink_input", linkageName: "shrink_input", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !172)
!172 = !{!173, !174, !175, !176}
!173 = !DILocalVariable(name: "remove", scope: !171, file: !1, line: 202, type: !29)
!174 = !DILocalVariable(name: "new_size", scope: !171, file: !1, line: 205, type: !29)
!175 = !DILocalVariable(name: "result", scope: !171, file: !1, line: 207, type: !29)
!176 = !DILocalVariable(name: "i", scope: !171, file: !1, line: 208, type: !29)
!177 = !DILocation(line: 200, column: 9, scope: !171)
!178 = !DILocation(line: 202, column: 5, scope: !171)
!179 = !DILocation(line: 202, scope: !171)
!180 = !DILocation(line: 203, column: 29, scope: !171)
!181 = !DILocation(line: 204, column: 44, scope: !171)
!182 = !DILocation(line: 205, column: 5, scope: !171)
!183 = !DILocation(line: 205, scope: !171)
!184 = !DILocation(line: 206, column: 32, scope: !171)
!185 = !DILocation(line: 207, column: 5, scope: !171)
!186 = !DILocation(line: 207, scope: !171)
!187 = !DILocation(line: 208, column: 5, scope: !171)
!188 = !DILocation(line: 208, scope: !171)
!189 = !DILocation(line: 209, column: 5, scope: !171)
!190 = !DILocation(line: 211, column: 11, scope: !171)
!191 = !DILocation(line: 213, column: 5, scope: !171)
!192 = distinct !DISubprogram(name: "record_result", linkageName: "record_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!193 = !DILocation(line: 217, column: 27, scope: !192)
!194 = !DILocation(line: 219, column: 28, scope: !192)
!195 = distinct !DISubprogram(name: "is_interesting", linkageName: "is_interesting", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !196)
!196 = !{!197, !198, !199, !200}
!197 = !DILocalVariable(name: "i", scope: !195, file: !1, line: 224, type: !29)
!198 = !DILocalVariable(name: "entry", scope: !195, file: !1, line: 226, type: !29)
!199 = !DILocalVariable(name: "same", scope: !195, file: !1, line: 228, type: !29)
!200 = !DILocalVariable(name: "k", scope: !195, file: !1, line: 229, type: !29)
!201 = !DILocation(line: 224, column: 5, scope: !195)
!202 = !DILocation(line: 224, scope: !195)
!203 = !DILocation(line: 225, column: 5, scope: !195)
!204 = !DILocation(line: 226, column: 9, scope: !195)
!205 = !DILocation(line: 226, scope: !195)
!206 = !DILocation(line: 238, column: 5, scope: !195)
!207 = !DILocation(line: 228, column: 13, scope: !195)
!208 = !DILocation(line: 228, scope: !195)
!209 = !DILocation(line: 229, column: 13, scope: !195)
!210 = !DILocation(line: 229, scope: !195)
!211 = !DILocation(line: 230, column: 13, scope: !195)
!212 = !DILocation(line: 234, column: 23, scope: !195)
!213 = !DILocation(line: 236, column: 11, scope: !195)
!214 = !DILocation(line: 232, column: 19, scope: !195)
!215 = !DILocation(line: 231, column: 66, scope: !195)
!216 = distinct !DISubprogram(name: "result_status_name", linkageName: "result_status_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!217 = !DILocation(line: 241, column: 22, scope: !216)
!218 = !DILocation(line: 242, column: 22, scope: !216)
!219 = !DILocation(line: 243, column: 22, scope: !216)
!220 = !DILocation(line: 244, column: 22, scope: !216)
!221 = !DILocation(line: 245, column: 5, scope: !216)
!222 = distinct !DISubprogram(name: "create_fuzz_corpus", linkageName: "create_fuzz_corpus", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!223 = !DILocation(line: 248, column: 5, scope: !222)
!224 = distinct !DISubprogram(name: "apply_constraint", linkageName: "apply_constraint", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !225)
!225 = !{!226, !227, !228, !229, !230, !231}
!226 = !DILocalVariable(name: "cl", scope: !224, file: !1, line: 255, type: !29)
!227 = !DILocalVariable(name: "result", scope: !224, file: !1, line: 258, type: !29)
!228 = !DILocalVariable(name: "i", scope: !224, file: !1, line: 259, type: !29)
!229 = !DILocalVariable(name: "b", scope: !224, file: !1, line: 261, type: !29)
!230 = !DILocalVariable(name: "result", scope: !224, file: !1, line: 270, type: !29)
!231 = !DILocalVariable(name: "i", scope: !224, file: !1, line: 271, type: !29)
!232 = !DILocation(line: 255, column: 9, scope: !224)
!233 = !DILocation(line: 255, scope: !224)
!234 = !DILocation(line: 267, column: 9, scope: !224)
!235 = !DILocation(line: 256, column: 24, scope: !224)
!236 = !DILocation(line: 257, column: 26, scope: !224)
!237 = !DILocation(line: 258, column: 9, scope: !224)
!238 = !DILocation(line: 258, scope: !224)
!239 = !DILocation(line: 259, column: 9, scope: !224)
!240 = !DILocation(line: 259, scope: !224)
!241 = !DILocation(line: 260, column: 9, scope: !224)
!242 = !DILocation(line: 261, column: 13, scope: !224)
!243 = !DILocation(line: 261, scope: !224)
!244 = !DILocation(line: 262, column: 52, scope: !224)
!245 = !DILocation(line: 263, column: 52, scope: !224)
!246 = !DILocation(line: 265, column: 15, scope: !224)
!247 = !DILocation(line: 270, column: 9, scope: !224)
!248 = !DILocation(line: 270, scope: !224)
!249 = !DILocation(line: 271, column: 9, scope: !224)
!250 = !DILocation(line: 271, scope: !224)
!251 = !DILocation(line: 272, column: 9, scope: !224)
!252 = !DILocation(line: 276, column: 9, scope: !224)
!253 = !DILocation(line: 278, column: 5, scope: !224)
!254 = !DILocation(line: 274, column: 15, scope: !224)
!255 = distinct !DISubprogram(name: "merge_corpus", linkageName: "merge_corpus", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !256)
!256 = !{!257, !258, !259}
!257 = !DILocalVariable(name: "cov", scope: !255, file: !1, line: 281, type: !29)
!258 = !DILocalVariable(name: "merged", scope: !255, file: !1, line: 283, type: !29)
!259 = !DILocalVariable(name: "i", scope: !255, file: !1, line: 289, type: !29)
!260 = !DILocation(line: 281, column: 5, scope: !255)
!261 = !DILocation(line: 281, scope: !255)
!262 = !DILocation(line: 282, column: 40, scope: !255)
!263 = !DILocation(line: 283, column: 5, scope: !255)
!264 = !DILocation(line: 283, scope: !255)
!265 = !DILocation(line: 289, column: 5, scope: !255)
!266 = !DILocation(line: 289, scope: !255)
!267 = !DILocation(line: 290, column: 5, scope: !255)
!268 = !DILocation(line: 292, column: 11, scope: !255)
!269 = !DILocation(line: 294, column: 7, scope: !255)
!270 = !DILocation(line: 295, column: 5, scope: !255)
!271 = !DILocation(line: 297, column: 11, scope: !255)
!272 = !DILocation(line: 299, column: 5, scope: !255)
!273 = distinct !DISubprogram(name: "format_stats", linkageName: "format_stats", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!274 = !DILocation(line: 302, column: 5, scope: !273)
!275 = distinct !DISubprogram(name: "format_crash_report", linkageName: "format_crash_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !276)
!276 = !{!277, !278}
!277 = !DILocalVariable(name: "status", scope: !275, file: !1, line: 305, type: !29)
!278 = !DILocalVariable(name: "r", scope: !275, file: !1, line: 306, type: !29)
!279 = !DILocation(line: 305, column: 5, scope: !275)
!280 = !DILocation(line: 305, scope: !275)
!281 = !DILocation(line: 306, column: 5, scope: !275)
!282 = !DILocation(line: 306, scope: !275)
!283 = !DILocation(line: 307, column: 7, scope: !275)
!284 = !DILocation(line: 308, column: 7, scope: !275)
!285 = !DILocation(line: 309, column: 7, scope: !275)
!286 = !DILocation(line: 310, column: 7, scope: !275)
!287 = !DILocation(line: 311, column: 7, scope: !275)
!288 = !DILocation(line: 312, column: 7, scope: !275)
!289 = !DILocation(line: 314, column: 11, scope: !275)
!290 = !DILocation(line: 316, column: 7, scope: !275)
!291 = !DILocation(line: 317, column: 7, scope: !275)
!292 = !DILocation(line: 318, column: 5, scope: !275)

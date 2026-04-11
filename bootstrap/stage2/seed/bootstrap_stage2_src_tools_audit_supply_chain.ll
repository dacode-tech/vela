; ModuleID = 'bootstrap/stage2/src/tools/audit/supply_chain.vl'
source_filename = "bootstrap/stage2/src/tools/audit/supply_chain.vl"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-darwin24.6.0"

@.vstr = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.1 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.2 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"ok\00" }>
@.vstr.3 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"checksum_mismatch\00" }>
@.vstr.4 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"no_checksum\00" }>
@.vstr.5 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"sig_invalid\00" }>
@.vstr.6 = internal constant <{ i64, [17 x i8] }> <{ i64 16, [17 x i8] c"registry_blocked\00" }>
@.vstr.7 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"stale\00" }>
@.vstr.8 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"unknown\00" }>
@.vstr.9 = internal constant <{ i64, [27 x i8] }> <{ i64 26, [27 x i8] c"no checksum available for \00" }>
@.vstr.10 = internal constant <{ i64, [30 x i8] }> <{ i64 29, [30 x i8] c"algorithm mismatch: expected \00" }>
@.vstr.11 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c", got \00" }>
@.vstr.12 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"checksum mismatch for \00" }>
@.vstr.13 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"checksum verified for \00" }>
@.vstr.14 = internal constant <{ i64, [36 x i8] }> <{ i64 35, [36 x i8] c"no registry restrictions configured\00" }>
@.vstr.15 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"registry allowed: \00" }>
@.vstr.16 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"registry blocked: \00" }>
@.vstr.17 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c"no signature for \00" }>
@.vstr.18 = internal constant <{ i64, [21 x i8] }> <{ i64 20, [21 x i8] c"signature valid for \00" }>
@.vstr.19 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"signature invalid for \00" }>
@.vstr.20 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c"signature expired for \00" }>
@.vstr.21 = internal constant <{ i64, [24 x i8] }> <{ i64 23, [24 x i8] c"no audit timestamp for \00" }>
@.vstr.22 = internal constant <{ i64, [28 x i8] }> <{ i64 27, [28 x i8] c"future audit timestamp for \00" }>
@.vstr.23 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"dependency \00" }>
@.vstr.24 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c" is stale: \00" }>
@.vstr.25 = internal constant <{ i64, [23 x i8] }> <{ i64 22, [23 x i8] c" days since last audit\00" }>
@.vstr.26 = internal constant <{ i64, [12 x i8] }> <{ i64 11, [12 x i8] c"dependency \00" }>
@.vstr.27 = internal constant <{ i64, [18 x i8] }> <{ i64 17, [18 x i8] c" audit is current\00" }>
@.vstr.28 = internal constant <{ i64, [1 x i8] }> zeroinitializer
@.vstr.29 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\\\\00" }>
@.vstr.30 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"\\n\00" }>
@.vstr.31 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"\\\00" }>
@.vstr.32 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.33 = internal constant <{ i64, [19 x i8] }> <{ i64 18, [19 x i8] c"s.slice(i, i + 1)}\00" }>
@.vstr.34 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.35 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"] \00" }>
@.vstr.36 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.37 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.38 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -> \00" }>
@.vstr.39 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" (+\00" }>
@.vstr.40 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" -\00" }>
@.vstr.41 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" ~\00" }>
@.vstr.42 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", risk: \00" }>
@.vstr.43 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.44 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"Supply Chain Report: \00" }>
@.vstr.45 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" deps, \00" }>
@.vstr.46 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c" ok, \00" }>
@.vstr.47 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" failed, \00" }>
@.vstr.48 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" blocked\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A  \00" }>
@.vstr.50 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"\0ADiffs:\00" }>
@.vstr.51 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A  \00" }>
@.vstr.52 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.53 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.54 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.55 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"total_deps\00" }>
@.vstr.56 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.58 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"verified\00" }>
@.vstr.59 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.61 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"failed\00" }>
@.vstr.62 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.63 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.64 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"blocked\00" }>
@.vstr.65 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.66 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.67 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"results\00" }>
@.vstr.68 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.69 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.70 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"dep\00" }>
@.vstr.71 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.72 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.73 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"status\00" }>
@.vstr.74 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.75 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.76 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"message\00" }>
@.vstr.77 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.78 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"], \00" }>
@.vstr.79 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"diffs\00" }>
@.vstr.80 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.81 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.82 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"dep\00" }>
@.vstr.83 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.84 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.85 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"old\00" }>
@.vstr.86 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.87 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.88 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"new\00" }>
@.vstr.89 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.90 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.91 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"risk\00" }>
@.vstr.92 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.93 = internal constant <{ i64, [14 x i8] }> <{ i64 13, [14 x i8] c"d.risk_score}\00" }>
@.vstr.94 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.95 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"max_dependency_age_days must be positive\00" }>
@.vstr.96 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"at least one verification method must be enabled\00" }>
@.vstr.97 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare void @println(ptr)

define i64 @SupplyChainConfig.__field_get_verify_checksums(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %verify_checksums = load i64, ptr %f.ptr, align 8
  ret i64 %verify_checksums
}

define i64 @SupplyChainConfig.__field_set_verify_checksums(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainConfig.__field_get_verify_signatures(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %verify_signatures = load i64, ptr %f.ptr, align 8
  ret i64 %verify_signatures
}

define i64 @SupplyChainConfig.__field_set_verify_signatures(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainConfig.__field_get_check_transparency(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %check_transparency = load i64, ptr %f.ptr, align 8
  ret i64 %check_transparency
}

define i64 @SupplyChainConfig.__field_set_check_transparency(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainConfig.__field_get_allowed_registries(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %allowed_registries = load i64, ptr %f.ptr, align 8
  ret i64 %allowed_registries
}

define i64 @SupplyChainConfig.__field_set_allowed_registries(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainConfig.__field_get_max_dependency_age_days(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %max_dependency_age_days = load i64, ptr %f.ptr, align 8
  ret i64 %max_dependency_age_days
}

define i64 @SupplyChainConfig.__field_set_max_dependency_age_days(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DependencyInfo.__field_get_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @DependencyInfo.__field_set_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DependencyInfo.__field_get_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %version = load i64, ptr %f.ptr, align 8
  ret i64 %version
}

define i64 @DependencyInfo.__field_set_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DependencyInfo.__field_get_registry(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %registry = load i64, ptr %f.ptr, align 8
  ret i64 %registry
}

define i64 @DependencyInfo.__field_set_registry(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DependencyInfo.__field_get_checksum_algo(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %checksum_algo = load i64, ptr %f.ptr, align 8
  ret i64 %checksum_algo
}

define i64 @DependencyInfo.__field_set_checksum_algo(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DependencyInfo.__field_get_checksum_value(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %checksum_value = load i64, ptr %f.ptr, align 8
  ret i64 %checksum_value
}

define i64 @DependencyInfo.__field_set_checksum_value(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DependencyInfo.__field_get_signature_status(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %signature_status = load i64, ptr %f.ptr, align 8
  ret i64 %signature_status
}

define i64 @DependencyInfo.__field_set_signature_status(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DependencyInfo.__field_get_last_audit_timestamp(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %last_audit_timestamp = load i64, ptr %f.ptr, align 8
  ret i64 %last_audit_timestamp
}

define i64 @DependencyInfo.__field_set_last_audit_timestamp(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VerifyResult.__field_get_dep_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  %dep_name = load i64, ptr %f.ptr, align 8
  ret i64 %dep_name
}

define i64 @VerifyResult.__field_set_dep_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VerifyResult.__field_get_status(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  %status = load i64, ptr %f.ptr, align 8
  ret i64 %status
}

define i64 @VerifyResult.__field_set_status(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VerifyResult.__field_get_message(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @VerifyResult.__field_set_message(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DiffEntry.__field_get_dep_name(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %dep_name = load i64, ptr %f.ptr, align 8
  ret i64 %dep_name
}

define i64 @DiffEntry.__field_set_dep_name(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DiffEntry.__field_get_old_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %old_version = load i64, ptr %f.ptr, align 8
  ret i64 %old_version
}

define i64 @DiffEntry.__field_set_old_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DiffEntry.__field_get_new_version(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %new_version = load i64, ptr %f.ptr, align 8
  ret i64 %new_version
}

define i64 @DiffEntry.__field_set_new_version(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DiffEntry.__field_get_added_files(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %added_files = load i64, ptr %f.ptr, align 8
  ret i64 %added_files
}

define i64 @DiffEntry.__field_set_added_files(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DiffEntry.__field_get_removed_files(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %removed_files = load i64, ptr %f.ptr, align 8
  ret i64 %removed_files
}

define i64 @DiffEntry.__field_set_removed_files(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DiffEntry.__field_get_changed_files(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %changed_files = load i64, ptr %f.ptr, align 8
  ret i64 %changed_files
}

define i64 @DiffEntry.__field_set_changed_files(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DiffEntry.__field_get_risk_score(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  %risk_score = load i64, ptr %f.ptr, align 8
  ret i64 %risk_score
}

define i64 @DiffEntry.__field_set_risk_score(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainReport.__field_get_results(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  %results = load i64, ptr %f.ptr, align 8
  ret i64 %results
}

define i64 @SupplyChainReport.__field_set_results(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainReport.__field_get_diffs(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  %diffs = load i64, ptr %f.ptr, align 8
  ret i64 %diffs
}

define i64 @SupplyChainReport.__field_set_diffs(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainReport.__field_get_total_deps(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  %total_deps = load i64, ptr %f.ptr, align 8
  ret i64 %total_deps
}

define i64 @SupplyChainReport.__field_set_total_deps(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainReport.__field_get_verified_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  %verified_count = load i64, ptr %f.ptr, align 8
  ret i64 %verified_count
}

define i64 @SupplyChainReport.__field_set_verified_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainReport.__field_get_failed_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  %failed_count = load i64, ptr %f.ptr, align 8
  ret i64 %failed_count
}

define i64 @SupplyChainReport.__field_set_failed_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainReport.__field_get_blocked_count(ptr %0) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  %blocked_count = load i64, ptr %f.ptr, align 8
  ret i64 %blocked_count
}

define i64 @SupplyChainReport.__field_set_blocked_count(ptr %0, i64 %1) {
entry:
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %0, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define ptr @create_supply_chain_config() !dbg !2 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !5
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !5
  store i64 1, ptr %field, align 8, !dbg !5
  %field1 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !5
  store i64 1, ptr %field1, align 8, !dbg !5
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !5
  store i64 1, ptr %field2, align 8, !dbg !5
  %call = call i64 @List.new(), !dbg !5
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !5
  store i64 %call, ptr %field3, align 8, !dbg !5
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !5
  store i64 365, ptr %field4, align 8, !dbg !5
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !5
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !5
  ret ptr %ret.ptr, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define ptr @create_supply_chain_report() !dbg !6 {
entry:
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !7
  %call = call i64 @List.new(), !dbg !7
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !7
  store i64 %call, ptr %field, align 8, !dbg !7
  %call1 = call i64 @List.new(), !dbg !7
  %field2 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !7
  store i64 %call1, ptr %field2, align 8, !dbg !7
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !7
  store i64 0, ptr %field3, align 8, !dbg !7
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !7
  store i64 0, ptr %field4, align 8, !dbg !7
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !7
  store i64 0, ptr %field5, align 8, !dbg !7
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !7
  store i64 0, ptr %field6, align 8, !dbg !7
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !7
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !7
  ret ptr %ret.ptr, !dbg !7
}

define ptr @create_dep_info(ptr %0, ptr %1, ptr %2) !dbg !8 {
entry:
  %name = alloca ptr, align 8, !dbg !7
  store ptr %0, ptr %name, align 8, !dbg !7
  %version = alloca ptr, align 8, !dbg !7
  store ptr %1, ptr %version, align 8, !dbg !7
  %registry = alloca ptr, align 8, !dbg !7
  store ptr %2, ptr %registry, align 8, !dbg !7
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !9
  %name1 = load ptr, ptr %name, align 8, !dbg !9
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !9
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !9
  store i64 %v.i64, ptr %field, align 8, !dbg !9
  %version2 = load ptr, ptr %version, align 8, !dbg !9
  %v.i643 = ptrtoint ptr %version2 to i64, !dbg !9
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !9
  store i64 %v.i643, ptr %field4, align 8, !dbg !9
  %registry5 = load ptr, ptr %registry, align 8, !dbg !9
  %v.i646 = ptrtoint ptr %registry5 to i64, !dbg !9
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !9
  store i64 %v.i646, ptr %field7, align 8, !dbg !9
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !9
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !9
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !9
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field9, align 8, !dbg !9
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !9
  store i64 0, ptr %field10, align 8, !dbg !9
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !9
  store i64 0, ptr %field11, align 8, !dbg !9
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !9
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !9
  ret ptr %ret.ptr, !dbg !9
}

define ptr @create_diff_entry(ptr %0, ptr %1, ptr %2) !dbg !10 {
entry:
  %name = alloca ptr, align 8, !dbg !9
  store ptr %0, ptr %name, align 8, !dbg !9
  %old_ver = alloca ptr, align 8, !dbg !9
  store ptr %1, ptr %old_ver, align 8, !dbg !9
  %new_ver = alloca ptr, align 8, !dbg !9
  store ptr %2, ptr %new_ver, align 8, !dbg !9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !11
  %name1 = load ptr, ptr %name, align 8, !dbg !11
  %v.i64 = ptrtoint ptr %name1 to i64, !dbg !11
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !11
  store i64 %v.i64, ptr %field, align 8, !dbg !11
  %old_ver2 = load ptr, ptr %old_ver, align 8, !dbg !11
  %v.i643 = ptrtoint ptr %old_ver2 to i64, !dbg !11
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !11
  store i64 %v.i643, ptr %field4, align 8, !dbg !11
  %new_ver5 = load ptr, ptr %new_ver, align 8, !dbg !11
  %v.i646 = ptrtoint ptr %new_ver5 to i64, !dbg !11
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !11
  store i64 %v.i646, ptr %field7, align 8, !dbg !11
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !11
  store i64 0, ptr %field8, align 8, !dbg !11
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !11
  store i64 0, ptr %field9, align 8, !dbg !11
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !11
  store i64 0, ptr %field10, align 8, !dbg !11
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !11
  store i64 0, ptr %field11, align 8, !dbg !11
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !11
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !11
  ret ptr %ret.ptr, !dbg !11
}

define ptr @sc_status_name(i64 %0) !dbg !12 {
entry:
  %status = alloca i64, align 8, !dbg !11
  store i64 %0, ptr %status, align 8, !dbg !11
  %status1 = load i64, ptr %status, align 8, !dbg !11
  %eq = icmp eq i64 %status1, 0, !dbg !11
  %eq.i64 = zext i1 %eq to i64, !dbg !11
  %cond = trunc i64 %eq.i64 to i1, !dbg !11
  br i1 %cond, label %then, label %else, !dbg !11

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64) to ptr), !dbg !13

else:                                             ; preds = %entry
  br label %merge, !dbg !13

merge:                                            ; preds = %else
  %status2 = load i64, ptr %status, align 8, !dbg !13
  %eq3 = icmp eq i64 %status2, 1, !dbg !13
  %eq.i644 = zext i1 %eq3 to i64, !dbg !13
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !13
  br i1 %cond5, label %then6, label %else7, !dbg !13

then6:                                            ; preds = %merge
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64) to ptr), !dbg !14

else7:                                            ; preds = %merge
  br label %merge8, !dbg !14

merge8:                                           ; preds = %else7
  %status9 = load i64, ptr %status, align 8, !dbg !14
  %eq10 = icmp eq i64 %status9, 2, !dbg !14
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !14
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !14
  br i1 %cond12, label %then13, label %else14, !dbg !14

then13:                                           ; preds = %merge8
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64) to ptr), !dbg !15

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !15

merge15:                                          ; preds = %else14
  %status16 = load i64, ptr %status, align 8, !dbg !15
  %eq17 = icmp eq i64 %status16, 3, !dbg !15
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !15
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !15
  br i1 %cond19, label %then20, label %else21, !dbg !15

then20:                                           ; preds = %merge15
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64) to ptr), !dbg !16

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !16

merge22:                                          ; preds = %else21
  %status23 = load i64, ptr %status, align 8, !dbg !16
  %eq24 = icmp eq i64 %status23, 4, !dbg !16
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !16
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !16
  br i1 %cond26, label %then27, label %else28, !dbg !16

then27:                                           ; preds = %merge22
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64) to ptr), !dbg !17

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !17

merge29:                                          ; preds = %else28
  %status30 = load i64, ptr %status, align 8, !dbg !17
  %eq31 = icmp eq i64 %status30, 5, !dbg !17
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !17
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !17
  br i1 %cond33, label %then34, label %else35, !dbg !17

then34:                                           ; preds = %merge29
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64) to ptr), !dbg !18

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !18

merge36:                                          ; preds = %else35
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64) to ptr), !dbg !19
}

define ptr @verify_checksum(ptr %0, ptr %1, ptr %2) !dbg !20 {
entry:
  %dep = alloca ptr, align 8, !dbg !19
  store ptr %0, ptr %dep, align 8, !dbg !19
  %expected_algo = alloca ptr, align 8, !dbg !19
  store ptr %1, ptr %expected_algo, align 8, !dbg !19
  %expected_hash = alloca ptr, align 8, !dbg !19
  store ptr %2, ptr %expected_hash, align 8, !dbg !19
  %dep1 = load ptr, ptr %dep, align 8, !dbg !19
  %v.i64 = ptrtoint ptr %dep1 to i64, !dbg !19
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !19
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !19
  %checksum_algo = load i64, ptr %field, align 8, !dbg !19
  %call = call i64 @len(i64 %checksum_algo), !dbg !19
  %eq = icmp eq i64 %call, 0, !dbg !19
  %eq.i64 = zext i1 %eq to i64, !dbg !19
  %or.l = trunc i64 %eq.i64 to i1, !dbg !19
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !19

or.rhs:                                           ; preds = %entry
  %dep2 = load ptr, ptr %dep, align 8, !dbg !19
  %v.i643 = ptrtoint ptr %dep2 to i64, !dbg !19
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !19
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 4, !dbg !19
  %checksum_value = load i64, ptr %field5, align 8, !dbg !19
  %call6 = call i64 @len(i64 %checksum_value), !dbg !19
  %eq7 = icmp eq i64 %call6, 0, !dbg !19
  %eq.i648 = zext i1 %eq7 to i64, !dbg !19
  br label %or.merge, !dbg !19

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i648, %or.rhs ], !dbg !19
  %cond = trunc i64 %or to i1, !dbg !19
  br i1 %cond, label %then, label %else, !dbg !19

then:                                             ; preds = %or.merge
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !21
  %dep9 = load ptr, ptr %dep, align 8, !dbg !21
  %v.i6410 = ptrtoint ptr %dep9 to i64, !dbg !21
  %s.ptr11 = inttoptr i64 %v.i6410 to ptr, !dbg !21
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 0, !dbg !21
  %name = load i64, ptr %field12, align 8, !dbg !21
  %field13 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !21
  store i64 %name, ptr %field13, align 8, !dbg !21
  %field14 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !21
  store i64 2, ptr %field14, align 8, !dbg !21
  %dep15 = load ptr, ptr %dep, align 8, !dbg !21
  %field16 = call i64 @DependencyInfo.__field_get_name(ptr %dep15), !dbg !21
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %field16), !dbg !21
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !21
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !21
  store i64 %concat.i64, ptr %field17, align 8, !dbg !21
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !21
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !21
  ret ptr %ret.ptr, !dbg !21

else:                                             ; preds = %or.merge
  br label %merge, !dbg !21

merge:                                            ; preds = %else
  %dep18 = load ptr, ptr %dep, align 8, !dbg !21
  %v.i6419 = ptrtoint ptr %dep18 to i64, !dbg !21
  %s.ptr20 = inttoptr i64 %v.i6419 to ptr, !dbg !21
  %field21 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr20, i32 0, i32 3, !dbg !21
  %checksum_algo22 = load i64, ptr %field21, align 8, !dbg !21
  %expected_algo23 = load ptr, ptr %expected_algo, align 8, !dbg !21
  %v.i6424 = ptrtoint ptr %expected_algo23 to i64, !dbg !21
  %streq = call i64 @str_eq(i64 %checksum_algo22, i64 %v.i6424), !dbg !21
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !21
  %strne = zext i1 %strne.cmp to i64, !dbg !21
  %cond25 = trunc i64 %strne to i1, !dbg !21
  br i1 %cond25, label %then26, label %else27, !dbg !21

then26:                                           ; preds = %merge
  %struct29 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !22
  %dep30 = load ptr, ptr %dep, align 8, !dbg !22
  %v.i6431 = ptrtoint ptr %dep30 to i64, !dbg !22
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !22
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 0, !dbg !22
  %name34 = load i64, ptr %field33, align 8, !dbg !22
  %field35 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct29, i32 0, i32 0, !dbg !22
  store i64 %name34, ptr %field35, align 8, !dbg !22
  %field36 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct29, i32 0, i32 1, !dbg !22
  store i64 1, ptr %field36, align 8, !dbg !22
  %expected_algo37 = load ptr, ptr %expected_algo, align 8, !dbg !22
  %concat38 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), ptr %expected_algo37), !dbg !22
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !22
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !22
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !22
  %dep42 = load ptr, ptr %dep, align 8, !dbg !22
  %field43 = call i64 @DependencyInfo.__field_get_checksum_algo(ptr %dep42), !dbg !22
  %istr = call ptr @__vela_i64_to_string(i64 %field43), !dbg !22
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !22
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 %istr.i64), !dbg !22
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !22
  %field46 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct29, i32 0, i32 2, !dbg !22
  store i64 %concat.i6445, ptr %field46, align 8, !dbg !22
  %struct.i6447 = ptrtoint ptr %struct29 to i64, !dbg !22
  %ret.ptr48 = inttoptr i64 %struct.i6447 to ptr, !dbg !22
  ret ptr %ret.ptr48, !dbg !22

else27:                                           ; preds = %merge
  br label %merge28, !dbg !22

merge28:                                          ; preds = %else27
  %dep49 = load ptr, ptr %dep, align 8, !dbg !22
  %v.i6450 = ptrtoint ptr %dep49 to i64, !dbg !22
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !22
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 4, !dbg !22
  %checksum_value53 = load i64, ptr %field52, align 8, !dbg !22
  %expected_hash54 = load ptr, ptr %expected_hash, align 8, !dbg !22
  %v.i6455 = ptrtoint ptr %expected_hash54 to i64, !dbg !22
  %streq56 = call i64 @str_eq(i64 %checksum_value53, i64 %v.i6455), !dbg !22
  %strne.cmp57 = icmp eq i64 %streq56, 0, !dbg !22
  %strne58 = zext i1 %strne.cmp57 to i64, !dbg !22
  %cond59 = trunc i64 %strne58 to i1, !dbg !22
  br i1 %cond59, label %then60, label %else61, !dbg !22

then60:                                           ; preds = %merge28
  %struct63 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !23
  %dep64 = load ptr, ptr %dep, align 8, !dbg !23
  %v.i6465 = ptrtoint ptr %dep64 to i64, !dbg !23
  %s.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !23
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 0, !dbg !23
  %name68 = load i64, ptr %field67, align 8, !dbg !23
  %field69 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct63, i32 0, i32 0, !dbg !23
  store i64 %name68, ptr %field69, align 8, !dbg !23
  %field70 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct63, i32 0, i32 1, !dbg !23
  store i64 1, ptr %field70, align 8, !dbg !23
  %dep71 = load ptr, ptr %dep, align 8, !dbg !23
  %field72 = call i64 @DependencyInfo.__field_get_name(ptr %dep71), !dbg !23
  %concat73 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %field72), !dbg !23
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !23
  %field75 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct63, i32 0, i32 2, !dbg !23
  store i64 %concat.i6474, ptr %field75, align 8, !dbg !23
  %struct.i6476 = ptrtoint ptr %struct63 to i64, !dbg !23
  %ret.ptr77 = inttoptr i64 %struct.i6476 to ptr, !dbg !23
  ret ptr %ret.ptr77, !dbg !23

else61:                                           ; preds = %merge28
  br label %merge62, !dbg !23

merge62:                                          ; preds = %else61
  %struct78 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !24
  %dep79 = load ptr, ptr %dep, align 8, !dbg !24
  %v.i6480 = ptrtoint ptr %dep79 to i64, !dbg !24
  %s.ptr81 = inttoptr i64 %v.i6480 to ptr, !dbg !24
  %field82 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr81, i32 0, i32 0, !dbg !24
  %name83 = load i64, ptr %field82, align 8, !dbg !24
  %field84 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct78, i32 0, i32 0, !dbg !24
  store i64 %name83, ptr %field84, align 8, !dbg !24
  %field85 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct78, i32 0, i32 1, !dbg !24
  store i64 0, ptr %field85, align 8, !dbg !24
  %dep86 = load ptr, ptr %dep, align 8, !dbg !24
  %field87 = call i64 @DependencyInfo.__field_get_name(ptr %dep86), !dbg !24
  %concat88 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %field87), !dbg !24
  %concat.i6489 = ptrtoint ptr %concat88 to i64, !dbg !24
  %field90 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct78, i32 0, i32 2, !dbg !24
  store i64 %concat.i6489, ptr %field90, align 8, !dbg !24
  %struct.i6491 = ptrtoint ptr %struct78 to i64, !dbg !24
  %ret.ptr92 = inttoptr i64 %struct.i6491 to ptr, !dbg !24
  ret ptr %ret.ptr92, !dbg !24
}

declare i64 @len(ptr)

declare ptr @__vela_string_concat(ptr, ptr)

declare i64 @str_eq(ptr, ptr)

declare ptr @__vela_i64_to_string(i64)

define ptr @verify_registry(ptr %0, ptr %1) !dbg !25 {
entry:
  %dep = alloca ptr, align 8, !dbg !24
  store ptr %0, ptr %dep, align 8, !dbg !24
  %config = alloca ptr, align 8, !dbg !24
  store ptr %1, ptr %config, align 8, !dbg !24
  %config1 = load ptr, ptr %config, align 8, !dbg !24
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !24
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !24
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !24
  %allowed_registries = load i64, ptr %field, align 8, !dbg !24
  %call = call i64 @List.len(i64 %allowed_registries), !dbg !24
  %eq = icmp eq i64 %call, 0, !dbg !24
  %eq.i64 = zext i1 %eq to i64, !dbg !24
  %cond = trunc i64 %eq.i64 to i1, !dbg !24
  br i1 %cond, label %then, label %else, !dbg !24

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !29
  %dep2 = load ptr, ptr %dep, align 8, !dbg !29
  %v.i643 = ptrtoint ptr %dep2 to i64, !dbg !29
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !29
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !29
  %name = load i64, ptr %field5, align 8, !dbg !29
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !29
  store i64 %name, ptr %field6, align 8, !dbg !29
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !29
  store i64 0, ptr %field7, align 8, !dbg !29
  %field8 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !29
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field8, align 8, !dbg !29
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !29
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !29
  ret ptr %ret.ptr, !dbg !29

else:                                             ; preds = %entry
  br label %merge, !dbg !29

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !30
  store i64 0, ptr %i, align 8, !dbg !30
    #dbg_declare(ptr %i, !27, !DIExpression(), !31)
  br label %while.cond, !dbg !32

while.cond:                                       ; preds = %merge31, %merge
  %i9 = load i64, ptr %i, align 8, !dbg !32
  %config10 = load ptr, ptr %config, align 8, !dbg !32
  %v.i6411 = ptrtoint ptr %config10 to i64, !dbg !32
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !32
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !32
  %allowed_registries14 = load i64, ptr %field13, align 8, !dbg !32
  %call15 = call i64 @List.len(i64 %allowed_registries14), !dbg !32
  %lt = icmp slt i64 %i9, %call15, !dbg !32
  %lt.i64 = zext i1 %lt to i64, !dbg !32
  %cond16 = trunc i64 %lt.i64 to i1, !dbg !32
  br i1 %cond16, label %while.body, label %while.end, !dbg !32

while.body:                                       ; preds = %while.cond
  %dep17 = load ptr, ptr %dep, align 8, !dbg !32
  %v.i6418 = ptrtoint ptr %dep17 to i64, !dbg !32
  %s.ptr19 = inttoptr i64 %v.i6418 to ptr, !dbg !32
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 2, !dbg !32
  %registry = load i64, ptr %field20, align 8, !dbg !32
  %config21 = load ptr, ptr %config, align 8, !dbg !32
  %v.i6422 = ptrtoint ptr %config21 to i64, !dbg !32
  %s.ptr23 = inttoptr i64 %v.i6422 to ptr, !dbg !32
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 3, !dbg !32
  %allowed_registries25 = load i64, ptr %field24, align 8, !dbg !32
  %i26 = load i64, ptr %i, align 8, !dbg !32
  %call27 = call i64 @List.get(i64 %allowed_registries25, i64 %i26), !dbg !32
  %streq = call i64 @str_eq(i64 %registry, i64 %call27), !dbg !32
  %cond28 = trunc i64 %streq to i1, !dbg !32
  br i1 %cond28, label %then29, label %else30, !dbg !32

while.end:                                        ; preds = %while.cond
  %struct46 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !33
  %dep47 = load ptr, ptr %dep, align 8, !dbg !33
  %v.i6448 = ptrtoint ptr %dep47 to i64, !dbg !33
  %s.ptr49 = inttoptr i64 %v.i6448 to ptr, !dbg !33
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !33
  %name51 = load i64, ptr %field50, align 8, !dbg !33
  %field52 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct46, i32 0, i32 0, !dbg !33
  store i64 %name51, ptr %field52, align 8, !dbg !33
  %field53 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct46, i32 0, i32 1, !dbg !33
  store i64 4, ptr %field53, align 8, !dbg !33
  %dep54 = load ptr, ptr %dep, align 8, !dbg !33
  %field55 = call i64 @DependencyInfo.__field_get_registry(ptr %dep54), !dbg !33
  %istr56 = call ptr @__vela_i64_to_string(i64 %field55), !dbg !33
  %istr.i6457 = ptrtoint ptr %istr56 to i64, !dbg !33
  %concat58 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %istr.i6457), !dbg !33
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !33
  %field60 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct46, i32 0, i32 2, !dbg !33
  store i64 %concat.i6459, ptr %field60, align 8, !dbg !33
  %struct.i6461 = ptrtoint ptr %struct46 to i64, !dbg !33
  %ret.ptr62 = inttoptr i64 %struct.i6461 to ptr, !dbg !33
  ret ptr %ret.ptr62, !dbg !33

then29:                                           ; preds = %while.body
  %struct32 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !34
  %dep33 = load ptr, ptr %dep, align 8, !dbg !34
  %v.i6434 = ptrtoint ptr %dep33 to i64, !dbg !34
  %s.ptr35 = inttoptr i64 %v.i6434 to ptr, !dbg !34
  %field36 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr35, i32 0, i32 0, !dbg !34
  %name37 = load i64, ptr %field36, align 8, !dbg !34
  %field38 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 0, !dbg !34
  store i64 %name37, ptr %field38, align 8, !dbg !34
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 1, !dbg !34
  store i64 0, ptr %field39, align 8, !dbg !34
  %dep40 = load ptr, ptr %dep, align 8, !dbg !34
  %field41 = call i64 @DependencyInfo.__field_get_registry(ptr %dep40), !dbg !34
  %istr = call ptr @__vela_i64_to_string(i64 %field41), !dbg !34
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !34
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !34
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !34
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct32, i32 0, i32 2, !dbg !34
  store i64 %concat.i64, ptr %field42, align 8, !dbg !34
  %struct.i6443 = ptrtoint ptr %struct32 to i64, !dbg !34
  %ret.ptr44 = inttoptr i64 %struct.i6443 to ptr, !dbg !34
  ret ptr %ret.ptr44, !dbg !34

else30:                                           ; preds = %while.body
  br label %merge31, !dbg !34

merge31:                                          ; preds = %else30
  %i45 = load i64, ptr %i, align 8, !dbg !35
  %add = add i64 %i45, 1, !dbg !35
  store i64 %add, ptr %i, align 8, !dbg !35
  br label %while.cond, !dbg !35
}

declare i64 @List.len(i64)

declare i64 @List.get(i64, i64)

define ptr @verify_signature_status(ptr %0) !dbg !36 {
entry:
  %dep = alloca ptr, align 8, !dbg !33
  store ptr %0, ptr %dep, align 8, !dbg !33
  %dep1 = load ptr, ptr %dep, align 8, !dbg !33
  %v.i64 = ptrtoint ptr %dep1 to i64, !dbg !33
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !33
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !33
  %signature_status = load i64, ptr %field, align 8, !dbg !33
  %eq = icmp eq i64 %signature_status, 0, !dbg !33
  %eq.i64 = zext i1 %eq to i64, !dbg !33
  %cond = trunc i64 %eq.i64 to i1, !dbg !33
  br i1 %cond, label %then, label %else, !dbg !33

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %dep2 = load ptr, ptr %dep, align 8, !dbg !37
  %v.i643 = ptrtoint ptr %dep2 to i64, !dbg !37
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !37
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !37
  %name = load i64, ptr %field5, align 8, !dbg !37
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !37
  store i64 %name, ptr %field6, align 8, !dbg !37
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !37
  store i64 2, ptr %field7, align 8, !dbg !37
  %dep8 = load ptr, ptr %dep, align 8, !dbg !37
  %field9 = call i64 @DependencyInfo.__field_get_name(ptr %dep8), !dbg !37
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %field9), !dbg !37
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !37
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !37
  store i64 %concat.i64, ptr %field10, align 8, !dbg !37
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !37
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !37
  ret ptr %ret.ptr, !dbg !37

else:                                             ; preds = %entry
  br label %merge, !dbg !37

merge:                                            ; preds = %else
  %dep11 = load ptr, ptr %dep, align 8, !dbg !37
  %v.i6412 = ptrtoint ptr %dep11 to i64, !dbg !37
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !37
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 5, !dbg !37
  %signature_status15 = load i64, ptr %field14, align 8, !dbg !37
  %eq16 = icmp eq i64 %signature_status15, 1, !dbg !37
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !37
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !37
  br i1 %cond18, label %then19, label %else20, !dbg !37

then19:                                           ; preds = %merge
  %struct22 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %dep23 = load ptr, ptr %dep, align 8, !dbg !38
  %v.i6424 = ptrtoint ptr %dep23 to i64, !dbg !38
  %s.ptr25 = inttoptr i64 %v.i6424 to ptr, !dbg !38
  %field26 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr25, i32 0, i32 0, !dbg !38
  %name27 = load i64, ptr %field26, align 8, !dbg !38
  %field28 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct22, i32 0, i32 0, !dbg !38
  store i64 %name27, ptr %field28, align 8, !dbg !38
  %field29 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct22, i32 0, i32 1, !dbg !38
  store i64 0, ptr %field29, align 8, !dbg !38
  %dep30 = load ptr, ptr %dep, align 8, !dbg !38
  %field31 = call i64 @DependencyInfo.__field_get_name(ptr %dep30), !dbg !38
  %concat32 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %field31), !dbg !38
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !38
  %field34 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct22, i32 0, i32 2, !dbg !38
  store i64 %concat.i6433, ptr %field34, align 8, !dbg !38
  %struct.i6435 = ptrtoint ptr %struct22 to i64, !dbg !38
  %ret.ptr36 = inttoptr i64 %struct.i6435 to ptr, !dbg !38
  ret ptr %ret.ptr36, !dbg !38

else20:                                           ; preds = %merge
  br label %merge21, !dbg !38

merge21:                                          ; preds = %else20
  %dep37 = load ptr, ptr %dep, align 8, !dbg !38
  %v.i6438 = ptrtoint ptr %dep37 to i64, !dbg !38
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !38
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 5, !dbg !38
  %signature_status41 = load i64, ptr %field40, align 8, !dbg !38
  %eq42 = icmp eq i64 %signature_status41, 2, !dbg !38
  %eq.i6443 = zext i1 %eq42 to i64, !dbg !38
  %cond44 = trunc i64 %eq.i6443 to i1, !dbg !38
  br i1 %cond44, label %then45, label %else46, !dbg !38

then45:                                           ; preds = %merge21
  %struct48 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !39
  %dep49 = load ptr, ptr %dep, align 8, !dbg !39
  %v.i6450 = ptrtoint ptr %dep49 to i64, !dbg !39
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !39
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !39
  %name53 = load i64, ptr %field52, align 8, !dbg !39
  %field54 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct48, i32 0, i32 0, !dbg !39
  store i64 %name53, ptr %field54, align 8, !dbg !39
  %field55 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct48, i32 0, i32 1, !dbg !39
  store i64 3, ptr %field55, align 8, !dbg !39
  %dep56 = load ptr, ptr %dep, align 8, !dbg !39
  %field57 = call i64 @DependencyInfo.__field_get_name(ptr %dep56), !dbg !39
  %concat58 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %field57), !dbg !39
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !39
  %field60 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct48, i32 0, i32 2, !dbg !39
  store i64 %concat.i6459, ptr %field60, align 8, !dbg !39
  %struct.i6461 = ptrtoint ptr %struct48 to i64, !dbg !39
  %ret.ptr62 = inttoptr i64 %struct.i6461 to ptr, !dbg !39
  ret ptr %ret.ptr62, !dbg !39

else46:                                           ; preds = %merge21
  br label %merge47, !dbg !39

merge47:                                          ; preds = %else46
  %struct63 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !40
  %dep64 = load ptr, ptr %dep, align 8, !dbg !40
  %v.i6465 = ptrtoint ptr %dep64 to i64, !dbg !40
  %s.ptr66 = inttoptr i64 %v.i6465 to ptr, !dbg !40
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 0, !dbg !40
  %name68 = load i64, ptr %field67, align 8, !dbg !40
  %field69 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct63, i32 0, i32 0, !dbg !40
  store i64 %name68, ptr %field69, align 8, !dbg !40
  %field70 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct63, i32 0, i32 1, !dbg !40
  store i64 3, ptr %field70, align 8, !dbg !40
  %dep71 = load ptr, ptr %dep, align 8, !dbg !40
  %field72 = call i64 @DependencyInfo.__field_get_name(ptr %dep71), !dbg !40
  %concat73 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %field72), !dbg !40
  %concat.i6474 = ptrtoint ptr %concat73 to i64, !dbg !40
  %field75 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct63, i32 0, i32 2, !dbg !40
  store i64 %concat.i6474, ptr %field75, align 8, !dbg !40
  %struct.i6476 = ptrtoint ptr %struct63 to i64, !dbg !40
  %ret.ptr77 = inttoptr i64 %struct.i6476 to ptr, !dbg !40
  ret ptr %ret.ptr77, !dbg !40
}

define ptr @check_staleness(ptr %0, i64 %1, i64 %2) !dbg !41 {
entry:
  %dep = alloca ptr, align 8, !dbg !40
  store ptr %0, ptr %dep, align 8, !dbg !40
  %max_age_days = alloca i64, align 8, !dbg !40
  store i64 %1, ptr %max_age_days, align 8, !dbg !40
  %current_day = alloca i64, align 8, !dbg !40
  store i64 %2, ptr %current_day, align 8, !dbg !40
  %dep1 = load ptr, ptr %dep, align 8, !dbg !40
  %v.i64 = ptrtoint ptr %dep1 to i64, !dbg !40
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !40
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !40
  %last_audit_timestamp = load i64, ptr %field, align 8, !dbg !40
  %eq = icmp eq i64 %last_audit_timestamp, 0, !dbg !40
  %eq.i64 = zext i1 %eq to i64, !dbg !40
  %cond = trunc i64 %eq.i64 to i1, !dbg !40
  br i1 %cond, label %then, label %else, !dbg !40

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !44
  %dep2 = load ptr, ptr %dep, align 8, !dbg !44
  %v.i643 = ptrtoint ptr %dep2 to i64, !dbg !44
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !44
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !44
  %name = load i64, ptr %field5, align 8, !dbg !44
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !44
  store i64 %name, ptr %field6, align 8, !dbg !44
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !44
  store i64 5, ptr %field7, align 8, !dbg !44
  %dep8 = load ptr, ptr %dep, align 8, !dbg !44
  %field9 = call i64 @DependencyInfo.__field_get_name(ptr %dep8), !dbg !44
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %field9), !dbg !44
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !44
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !44
  store i64 %concat.i64, ptr %field10, align 8, !dbg !44
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !44
  %ret.ptr = inttoptr i64 %struct.i64 to ptr, !dbg !44
  ret ptr %ret.ptr, !dbg !44

else:                                             ; preds = %entry
  br label %merge, !dbg !44

merge:                                            ; preds = %else
  %dep11 = load ptr, ptr %dep, align 8, !dbg !44
  %v.i6412 = ptrtoint ptr %dep11 to i64, !dbg !44
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !44
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 6, !dbg !44
  %last_audit_timestamp15 = load i64, ptr %field14, align 8, !dbg !44
  %current_day16 = load i64, ptr %current_day, align 8, !dbg !44
  %gt = icmp sgt i64 %last_audit_timestamp15, %current_day16, !dbg !44
  %gt.i64 = zext i1 %gt to i64, !dbg !44
  %cond17 = trunc i64 %gt.i64 to i1, !dbg !44
  br i1 %cond17, label %then18, label %else19, !dbg !44

then18:                                           ; preds = %merge
  %struct21 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !45
  %dep22 = load ptr, ptr %dep, align 8, !dbg !45
  %v.i6423 = ptrtoint ptr %dep22 to i64, !dbg !45
  %s.ptr24 = inttoptr i64 %v.i6423 to ptr, !dbg !45
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !45
  %name26 = load i64, ptr %field25, align 8, !dbg !45
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct21, i32 0, i32 0, !dbg !45
  store i64 %name26, ptr %field27, align 8, !dbg !45
  %field28 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct21, i32 0, i32 1, !dbg !45
  store i64 5, ptr %field28, align 8, !dbg !45
  %dep29 = load ptr, ptr %dep, align 8, !dbg !45
  %field30 = call i64 @DependencyInfo.__field_get_name(ptr %dep29), !dbg !45
  %concat31 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %field30), !dbg !45
  %concat.i6432 = ptrtoint ptr %concat31 to i64, !dbg !45
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct21, i32 0, i32 2, !dbg !45
  store i64 %concat.i6432, ptr %field33, align 8, !dbg !45
  %struct.i6434 = ptrtoint ptr %struct21 to i64, !dbg !45
  %ret.ptr35 = inttoptr i64 %struct.i6434 to ptr, !dbg !45
  ret ptr %ret.ptr35, !dbg !45

else19:                                           ; preds = %merge
  br label %merge20, !dbg !45

merge20:                                          ; preds = %else19
  %current_day36 = load i64, ptr %current_day, align 8, !dbg !46
  %dep37 = load ptr, ptr %dep, align 8, !dbg !46
  %v.i6438 = ptrtoint ptr %dep37 to i64, !dbg !46
  %s.ptr39 = inttoptr i64 %v.i6438 to ptr, !dbg !46
  %field40 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr39, i32 0, i32 6, !dbg !46
  %last_audit_timestamp41 = load i64, ptr %field40, align 8, !dbg !46
  %sub = sub i64 %current_day36, %last_audit_timestamp41, !dbg !46
  %age = alloca i64, align 8, !dbg !46
  store i64 %sub, ptr %age, align 8, !dbg !46
    #dbg_declare(ptr %age, !43, !DIExpression(), !47)
  %max_age_days42 = load i64, ptr %max_age_days, align 8, !dbg !46
  %gt43 = icmp sgt i64 %sub, %max_age_days42, !dbg !46
  %gt.i6444 = zext i1 %gt43 to i64, !dbg !46
  %cond45 = trunc i64 %gt.i6444 to i1, !dbg !46
  br i1 %cond45, label %then46, label %else47, !dbg !46

then46:                                           ; preds = %merge20
  %struct49 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !48
  %dep50 = load ptr, ptr %dep, align 8, !dbg !48
  %v.i6451 = ptrtoint ptr %dep50 to i64, !dbg !48
  %s.ptr52 = inttoptr i64 %v.i6451 to ptr, !dbg !48
  %field53 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr52, i32 0, i32 0, !dbg !48
  %name54 = load i64, ptr %field53, align 8, !dbg !48
  %field55 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct49, i32 0, i32 0, !dbg !48
  store i64 %name54, ptr %field55, align 8, !dbg !48
  %field56 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct49, i32 0, i32 1, !dbg !48
  store i64 5, ptr %field56, align 8, !dbg !48
  %dep57 = load ptr, ptr %dep, align 8, !dbg !48
  %field58 = call i64 @DependencyInfo.__field_get_name(ptr %dep57), !dbg !48
  %concat59 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %field58), !dbg !48
  %concat.i6460 = ptrtoint ptr %concat59 to i64, !dbg !48
  %concat61 = call ptr @__vela_string_concat(i64 %concat.i6460, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !48
  %concat.i6462 = ptrtoint ptr %concat61 to i64, !dbg !48
  %istr = call ptr @__vela_i64_to_string(i64 %sub), !dbg !48
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !48
  %concat63 = call ptr @__vela_string_concat(i64 %concat.i6462, i64 %istr.i64), !dbg !48
  %concat.i6464 = ptrtoint ptr %concat63 to i64, !dbg !48
  %concat65 = call ptr @__vela_string_concat(i64 %concat.i6464, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !48
  %concat.i6466 = ptrtoint ptr %concat65 to i64, !dbg !48
  %field67 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct49, i32 0, i32 2, !dbg !48
  store i64 %concat.i6466, ptr %field67, align 8, !dbg !48
  %struct.i6468 = ptrtoint ptr %struct49 to i64, !dbg !48
  %ret.ptr69 = inttoptr i64 %struct.i6468 to ptr, !dbg !48
  ret ptr %ret.ptr69, !dbg !48

else47:                                           ; preds = %merge20
  br label %merge48, !dbg !48

merge48:                                          ; preds = %else47
  %struct70 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %dep71 = load ptr, ptr %dep, align 8, !dbg !49
  %v.i6472 = ptrtoint ptr %dep71 to i64, !dbg !49
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !49
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 0, !dbg !49
  %name75 = load i64, ptr %field74, align 8, !dbg !49
  %field76 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct70, i32 0, i32 0, !dbg !49
  store i64 %name75, ptr %field76, align 8, !dbg !49
  %field77 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct70, i32 0, i32 1, !dbg !49
  store i64 0, ptr %field77, align 8, !dbg !49
  %dep78 = load ptr, ptr %dep, align 8, !dbg !49
  %field79 = call i64 @DependencyInfo.__field_get_name(ptr %dep78), !dbg !49
  %concat80 = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %field79), !dbg !49
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !49
  %concat82 = call ptr @__vela_string_concat(i64 %concat.i6481, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !49
  %concat.i6483 = ptrtoint ptr %concat82 to i64, !dbg !49
  %field84 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct70, i32 0, i32 2, !dbg !49
  store i64 %concat.i6483, ptr %field84, align 8, !dbg !49
  %struct.i6485 = ptrtoint ptr %struct70 to i64, !dbg !49
  %ret.ptr86 = inttoptr i64 %struct.i6485 to ptr, !dbg !49
  ret ptr %ret.ptr86, !dbg !49
}

define i64 @compute_risk_score(ptr %0) !dbg !50 {
entry:
  %diff = alloca ptr, align 8, !dbg !49
  store ptr %0, ptr %diff, align 8, !dbg !49
  %score = alloca i64, align 8, !dbg !53
  store i64 0, ptr %score, align 8, !dbg !53
    #dbg_declare(ptr %score, !52, !DIExpression(), !54)
  %score1 = load i64, ptr %score, align 8, !dbg !55
  %diff2 = load ptr, ptr %diff, align 8, !dbg !55
  %v.i64 = ptrtoint ptr %diff2 to i64, !dbg !55
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !55
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !55
  %changed_files = load i64, ptr %field, align 8, !dbg !55
  %mul = mul i64 %changed_files, 3, !dbg !55
  %add = add i64 %score1, %mul, !dbg !55
  store i64 %add, ptr %score, align 8, !dbg !55
  %score3 = load i64, ptr %score, align 8, !dbg !56
  %diff4 = load ptr, ptr %diff, align 8, !dbg !56
  %v.i645 = ptrtoint ptr %diff4 to i64, !dbg !56
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !56
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 3, !dbg !56
  %added_files = load i64, ptr %field7, align 8, !dbg !56
  %mul8 = mul i64 %added_files, 2, !dbg !56
  %add9 = add i64 %score3, %mul8, !dbg !56
  store i64 %add9, ptr %score, align 8, !dbg !56
  %score10 = load i64, ptr %score, align 8, !dbg !57
  %diff11 = load ptr, ptr %diff, align 8, !dbg !57
  %v.i6412 = ptrtoint ptr %diff11 to i64, !dbg !57
  %s.ptr13 = inttoptr i64 %v.i6412 to ptr, !dbg !57
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 4, !dbg !57
  %removed_files = load i64, ptr %field14, align 8, !dbg !57
  %mul15 = mul i64 %removed_files, 1, !dbg !57
  %add16 = add i64 %score10, %mul15, !dbg !57
  store i64 %add16, ptr %score, align 8, !dbg !57
  %score17 = load i64, ptr %score, align 8, !dbg !57
  %gt = icmp sgt i64 %score17, 100, !dbg !57
  %gt.i64 = zext i1 %gt to i64, !dbg !57
  %cond = trunc i64 %gt.i64 to i1, !dbg !57
  br i1 %cond, label %then, label %else, !dbg !57

then:                                             ; preds = %entry
  store i64 100, ptr %score, align 8, !dbg !58
  br label %merge, !dbg !58

else:                                             ; preds = %entry
  br label %merge, !dbg !58

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 100, %then ], [ 0, %else ], !dbg !58
  %score18 = load i64, ptr %score, align 8, !dbg !58
  %lt = icmp slt i64 %score18, 0, !dbg !58
  %lt.i64 = zext i1 %lt to i64, !dbg !58
  %cond19 = trunc i64 %lt.i64 to i1, !dbg !58
  br i1 %cond19, label %then20, label %else21, !dbg !58

then20:                                           ; preds = %merge
  store i64 0, ptr %score, align 8, !dbg !59
  br label %merge22, !dbg !59

else21:                                           ; preds = %merge
  br label %merge22, !dbg !59

merge22:                                          ; preds = %else21, %then20
  %ifval23 = phi i64 [ 0, %then20 ], [ 0, %else21 ], !dbg !59
  %score24 = load i64, ptr %score, align 8, !dbg !60
  ret i64 %score24, !dbg !60
}

define void @add_verify_result(ptr %0, ptr %1) !dbg !61 {
entry:
  %report = alloca ptr, align 8, !dbg !60
  store ptr %0, ptr %report, align 8, !dbg !60
  %result = alloca ptr, align 8, !dbg !60
  store ptr %1, ptr %result, align 8, !dbg !60
  %report1 = load ptr, ptr %report, align 8, !dbg !62
  %v.i64 = ptrtoint ptr %report1 to i64, !dbg !62
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !62
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !62
  %total_deps = load i64, ptr %field, align 8, !dbg !62
  %add = add i64 %total_deps, 1, !dbg !62
  %report2 = load ptr, ptr %report, align 8, !dbg !62
  %v.i643 = ptrtoint ptr %report2 to i64, !dbg !62
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !62
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 2, !dbg !62
  store i64 %add, ptr %field5, align 8, !dbg !62
  %result6 = load ptr, ptr %result, align 8, !dbg !62
  %v.i647 = ptrtoint ptr %result6 to i64, !dbg !62
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !62
  %field9 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !62
  %status = load i64, ptr %field9, align 8, !dbg !62
  %eq = icmp eq i64 %status, 0, !dbg !62
  %eq.i64 = zext i1 %eq to i64, !dbg !62
  %cond = trunc i64 %eq.i64 to i1, !dbg !62
  br i1 %cond, label %then, label %else, !dbg !62

then:                                             ; preds = %entry
  %report10 = load ptr, ptr %report, align 8, !dbg !63
  %v.i6411 = ptrtoint ptr %report10 to i64, !dbg !63
  %s.ptr12 = inttoptr i64 %v.i6411 to ptr, !dbg !63
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !63
  %verified_count = load i64, ptr %field13, align 8, !dbg !63
  %add14 = add i64 %verified_count, 1, !dbg !63
  %report15 = load ptr, ptr %report, align 8, !dbg !63
  %v.i6416 = ptrtoint ptr %report15 to i64, !dbg !63
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !63
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 3, !dbg !63
  store i64 %add14, ptr %field18, align 8, !dbg !63
  br label %merge, !dbg !63

else:                                             ; preds = %entry
  %result19 = load ptr, ptr %result, align 8, !dbg !63
  %v.i6420 = ptrtoint ptr %result19 to i64, !dbg !63
  %s.ptr21 = inttoptr i64 %v.i6420 to ptr, !dbg !63
  %field22 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr21, i32 0, i32 1, !dbg !63
  %status23 = load i64, ptr %field22, align 8, !dbg !63
  %eq24 = icmp eq i64 %status23, 4, !dbg !63
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !63
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !63
  br i1 %cond26, label %then27, label %else28, !dbg !63

merge:                                            ; preds = %merge29, %then
  %ifval48 = phi i64 [ %add14, %then ], [ %ifval, %merge29 ], !dbg !64
  %report49 = load ptr, ptr %report, align 8, !dbg !64
  %v.i6450 = ptrtoint ptr %report49 to i64, !dbg !64
  %s.ptr51 = inttoptr i64 %v.i6450 to ptr, !dbg !64
  %field52 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr51, i32 0, i32 0, !dbg !64
  %results = load i64, ptr %field52, align 8, !dbg !64
  %result53 = load ptr, ptr %result, align 8, !dbg !64
  %v.i6454 = ptrtoint ptr %result53 to i64, !dbg !64
  %call = call i64 @List.push(i64 %results, i64 %v.i6454), !dbg !64
  ret void, !dbg !64

then27:                                           ; preds = %else
  %report30 = load ptr, ptr %report, align 8, !dbg !65
  %v.i6431 = ptrtoint ptr %report30 to i64, !dbg !65
  %s.ptr32 = inttoptr i64 %v.i6431 to ptr, !dbg !65
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 5, !dbg !65
  %blocked_count = load i64, ptr %field33, align 8, !dbg !65
  %add34 = add i64 %blocked_count, 1, !dbg !65
  %report35 = load ptr, ptr %report, align 8, !dbg !65
  %v.i6436 = ptrtoint ptr %report35 to i64, !dbg !65
  %s.ptr37 = inttoptr i64 %v.i6436 to ptr, !dbg !65
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 5, !dbg !65
  store i64 %add34, ptr %field38, align 8, !dbg !65
  br label %merge29, !dbg !65

else28:                                           ; preds = %else
  %report39 = load ptr, ptr %report, align 8, !dbg !64
  %v.i6440 = ptrtoint ptr %report39 to i64, !dbg !64
  %s.ptr41 = inttoptr i64 %v.i6440 to ptr, !dbg !64
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 4, !dbg !64
  %failed_count = load i64, ptr %field42, align 8, !dbg !64
  %add43 = add i64 %failed_count, 1, !dbg !64
  %report44 = load ptr, ptr %report, align 8, !dbg !64
  %v.i6445 = ptrtoint ptr %report44 to i64, !dbg !64
  %s.ptr46 = inttoptr i64 %v.i6445 to ptr, !dbg !64
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 4, !dbg !64
  store i64 %add43, ptr %field47, align 8, !dbg !64
  br label %merge29, !dbg !64

merge29:                                          ; preds = %else28, %then27
  %ifval = phi i64 [ %add34, %then27 ], [ %add43, %else28 ], !dbg !64
  br label %merge, !dbg !64
}

declare i64 @List.push(i64, i64)

define ptr @sc_filter_failed(ptr %0) !dbg !66 {
entry:
  %report = alloca ptr, align 8, !dbg !64
  store ptr %0, ptr %report, align 8, !dbg !64
  %out = alloca i64, align 8, !dbg !71
  %call = call i64 @List.new(), !dbg !71
  store i64 %call, ptr %out, align 8, !dbg !71
    #dbg_declare(ptr %out, !68, !DIExpression(), !72)
  %i = alloca i64, align 8, !dbg !73
  store i64 0, ptr %i, align 8, !dbg !73
    #dbg_declare(ptr %i, !69, !DIExpression(), !74)
  br label %while.cond, !dbg !75

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !75
  %report2 = load ptr, ptr %report, align 8, !dbg !75
  %v.i64 = ptrtoint ptr %report2 to i64, !dbg !75
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !75
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !75
  %results = load i64, ptr %field, align 8, !dbg !75
  %call3 = call i64 @List.len(i64 %results), !dbg !75
  %lt = icmp slt i64 %i1, %call3, !dbg !75
  %lt.i64 = zext i1 %lt to i64, !dbg !75
  %cond = trunc i64 %lt.i64 to i1, !dbg !75
  br i1 %cond, label %while.body, label %while.end, !dbg !75

while.body:                                       ; preds = %while.cond
  %report4 = load ptr, ptr %report, align 8, !dbg !76
  %v.i645 = ptrtoint ptr %report4 to i64, !dbg !76
  %s.ptr6 = inttoptr i64 %v.i645 to ptr, !dbg !76
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 0, !dbg !76
  %results8 = load i64, ptr %field7, align 8, !dbg !76
  %i9 = load i64, ptr %i, align 8, !dbg !76
  %call10 = call i64 @List.get(i64 %results8, i64 %i9), !dbg !76
  %r = alloca i64, align 8, !dbg !76
  store i64 %call10, ptr %r, align 8, !dbg !76
    #dbg_declare(ptr %r, !70, !DIExpression(), !77)
  %f.ptr = inttoptr i64 %call10 to ptr, !dbg !76
  %fget = call i64 @VerifyResult.__field_get_status(ptr %f.ptr), !dbg !76
  %ne = icmp ne i64 %fget, 0, !dbg !76
  %ne.i64 = zext i1 %ne to i64, !dbg !76
  %cond11 = trunc i64 %ne.i64 to i1, !dbg !76
  br i1 %cond11, label %then, label %else, !dbg !76

while.end:                                        ; preds = %while.cond
  %out15 = load i64, ptr %out, align 8, !dbg !78
  %ret.ptr = inttoptr i64 %out15 to ptr, !dbg !78
  ret ptr %ret.ptr, !dbg !78

then:                                             ; preds = %while.body
  %out12 = load i64, ptr %out, align 8, !dbg !76
  %call13 = call i64 @List.push(i64 %out12, i64 %call10), !dbg !76
  br label %merge, !dbg !76

else:                                             ; preds = %while.body
  br label %merge, !dbg !76

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call13, %then ], [ 0, %else ], !dbg !76
  %i14 = load i64, ptr %i, align 8, !dbg !79
  %add = add i64 %i14, 1, !dbg !79
  store i64 %add, ptr %i, align 8, !dbg !79
  br label %while.cond, !dbg !79
}

define internal ptr @escape_json_str(ptr %0) !dbg !80 {
entry:
  %s = alloca ptr, align 8, !dbg !78
  store ptr %0, ptr %s, align 8, !dbg !78
  %out = alloca ptr, align 8, !dbg !85
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !85
    #dbg_declare(ptr %out, !82, !DIExpression(), !86)
  %i = alloca i64, align 8, !dbg !87
  store i64 0, ptr %i, align 8, !dbg !87
    #dbg_declare(ptr %i, !83, !DIExpression(), !88)
  br label %while.cond, !dbg !89

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !89
  %s2 = load ptr, ptr %s, align 8, !dbg !89
  %v.i64 = ptrtoint ptr %s2 to i64, !dbg !89
  %call = call i64 @len(i64 %v.i64), !dbg !89
  %lt = icmp slt i64 %i1, %call, !dbg !89
  %lt.i64 = zext i1 %lt to i64, !dbg !89
  %cond = trunc i64 %lt.i64 to i1, !dbg !89
  br i1 %cond, label %while.body, label %while.end, !dbg !89

while.body:                                       ; preds = %while.cond
  %s3 = load ptr, ptr %s, align 8, !dbg !90
  %v.i644 = ptrtoint ptr %s3 to i64, !dbg !90
  %i5 = load i64, ptr %i, align 8, !dbg !90
  %chr = call i64 @byte_at(i64 %v.i644, i64 %i5), !dbg !90
  %b = alloca i64, align 8, !dbg !90
  store i64 %chr, ptr %b, align 8, !dbg !90
    #dbg_declare(ptr %b, !84, !DIExpression(), !91)
  %eq = icmp eq i64 %chr, 92, !dbg !90
  %eq.i64 = zext i1 %eq to i64, !dbg !90
  %cond6 = trunc i64 %eq.i64 to i1, !dbg !90
  br i1 %cond6, label %then, label %else, !dbg !90

while.end:                                        ; preds = %while.cond
  %out34 = load ptr, ptr %out, align 8, !dbg !92
  %v.i6435 = ptrtoint ptr %out34 to i64, !dbg !92
  %ret.ptr = inttoptr i64 %v.i6435 to ptr, !dbg !92
  ret ptr %ret.ptr, !dbg !92

then:                                             ; preds = %while.body
  %out7 = load ptr, ptr %out, align 8, !dbg !93
  %concat = call ptr @__vela_string_concat(ptr %out7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !93
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !93
  store i64 %concat.i64, ptr %out, align 8, !dbg !93
  br label %merge, !dbg !93

else:                                             ; preds = %while.body
  %eq8 = icmp eq i64 %chr, 10, !dbg !93
  %eq.i649 = zext i1 %eq8 to i64, !dbg !93
  %cond10 = trunc i64 %eq.i649 to i1, !dbg !93
  br i1 %cond10, label %then11, label %else12, !dbg !93

merge:                                            ; preds = %merge13, %then
  %ifval32 = phi i64 [ %concat.i64, %then ], [ %ifval31, %merge13 ], !dbg !94
  %i33 = load i64, ptr %i, align 8, !dbg !95
  %add = add i64 %i33, 1, !dbg !95
  store i64 %add, ptr %i, align 8, !dbg !95
  br label %while.cond, !dbg !95

then11:                                           ; preds = %else
  %out14 = load ptr, ptr %out, align 8, !dbg !96
  %concat15 = call ptr @__vela_string_concat(ptr %out14, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !96
  %concat.i6416 = ptrtoint ptr %concat15 to i64, !dbg !96
  store i64 %concat.i6416, ptr %out, align 8, !dbg !96
  br label %merge13, !dbg !96

else12:                                           ; preds = %else
  %eq17 = icmp eq i64 %chr, 34, !dbg !96
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !96
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !96
  br i1 %cond19, label %then20, label %else21, !dbg !96

merge13:                                          ; preds = %merge22, %then11
  %ifval31 = phi i64 [ %concat.i6416, %then11 ], [ %ifval, %merge22 ], !dbg !94
  br label %merge, !dbg !94

then20:                                           ; preds = %else12
  %out23 = load ptr, ptr %out, align 8, !dbg !97
  %concat24 = call ptr @__vela_string_concat(ptr %out23, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !97
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !97
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64)), !dbg !97
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !97
  store i64 %concat.i6427, ptr %out, align 8, !dbg !97
  br label %merge22, !dbg !97

else21:                                           ; preds = %else12
  %out28 = load ptr, ptr %out, align 8, !dbg !94
  %concat29 = call ptr @__vela_string_concat(ptr %out28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !94
  %concat.i6430 = ptrtoint ptr %concat29 to i64, !dbg !94
  store i64 %concat.i6430, ptr %out, align 8, !dbg !94
  br label %merge22, !dbg !94

merge22:                                          ; preds = %else21, %then20
  %ifval = phi i64 [ %concat.i6427, %then20 ], [ %concat.i6430, %else21 ], !dbg !94
  br label %merge13, !dbg !94
}

declare i64 @byte_at(ptr, i64)

define ptr @sc_format_verify(ptr %0) !dbg !98 {
entry:
  %result = alloca ptr, align 8, !dbg !92
  store ptr %0, ptr %result, align 8, !dbg !92
  %result1 = load ptr, ptr %result, align 8, !dbg !101
  %v.i64 = ptrtoint ptr %result1 to i64, !dbg !101
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !101
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !101
  %status = load i64, ptr %field, align 8, !dbg !101
  %call = call ptr @sc_status_name(i64 %status), !dbg !101
  %r.i64 = ptrtoint ptr %call to i64, !dbg !101
  %sn = alloca i64, align 8, !dbg !101
  store i64 %r.i64, ptr %sn, align 8, !dbg !101
    #dbg_declare(ptr %sn, !100, !DIExpression(), !102)
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64), i64 %r.i64), !dbg !103
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !103
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !103
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !103
  %result4 = load ptr, ptr %result, align 8, !dbg !103
  %field5 = call i64 @VerifyResult.__field_get_dep_name(ptr %result4), !dbg !103
  %istr = call ptr @__vela_i64_to_string(i64 %field5), !dbg !103
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !103
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i64), !dbg !103
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !103
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !103
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !103
  %result10 = load ptr, ptr %result, align 8, !dbg !103
  %field11 = call i64 @VerifyResult.__field_get_message(ptr %result10), !dbg !103
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %field11), !dbg !103
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !103
  %ret.ptr = inttoptr i64 %concat.i6413 to ptr, !dbg !103
  ret ptr %ret.ptr, !dbg !103
}

define ptr @sc_format_diff(ptr %0) !dbg !104 {
entry:
  %diff = alloca ptr, align 8, !dbg !103
  store ptr %0, ptr %diff, align 8, !dbg !103
  %diff1 = load ptr, ptr %diff, align 8, !dbg !105
  %field = call i64 @DiffEntry.__field_get_dep_name(ptr %diff1), !dbg !105
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !105
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !105
  %concat = call ptr @__vela_string_concat(i64 %istr.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !105
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !105
  %diff2 = load ptr, ptr %diff, align 8, !dbg !105
  %field3 = call i64 @DiffEntry.__field_get_old_version(ptr %diff2), !dbg !105
  %istr4 = call ptr @__vela_i64_to_string(i64 %field3), !dbg !105
  %istr.i645 = ptrtoint ptr %istr4 to i64, !dbg !105
  %concat6 = call ptr @__vela_string_concat(i64 %concat.i64, i64 %istr.i645), !dbg !105
  %concat.i647 = ptrtoint ptr %concat6 to i64, !dbg !105
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i647, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !105
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !105
  %diff10 = load ptr, ptr %diff, align 8, !dbg !105
  %field11 = call i64 @DiffEntry.__field_get_new_version(ptr %diff10), !dbg !105
  %istr12 = call ptr @__vela_i64_to_string(i64 %field11), !dbg !105
  %istr.i6413 = ptrtoint ptr %istr12 to i64, !dbg !105
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i649, i64 %istr.i6413), !dbg !105
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !105
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !105
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !105
  %diff18 = load ptr, ptr %diff, align 8, !dbg !105
  %field19 = call i64 @DiffEntry.__field_get_added_files(ptr %diff18), !dbg !105
  %istr20 = call ptr @__vela_i64_to_string(i64 %field19), !dbg !105
  %istr.i6421 = ptrtoint ptr %istr20 to i64, !dbg !105
  %concat22 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 %istr.i6421), !dbg !105
  %concat.i6423 = ptrtoint ptr %concat22 to i64, !dbg !105
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6423, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !105
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !105
  %diff26 = load ptr, ptr %diff, align 8, !dbg !105
  %field27 = call i64 @DiffEntry.__field_get_removed_files(ptr %diff26), !dbg !105
  %istr28 = call ptr @__vela_i64_to_string(i64 %field27), !dbg !105
  %istr.i6429 = ptrtoint ptr %istr28 to i64, !dbg !105
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 %istr.i6429), !dbg !105
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !105
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !105
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !105
  %diff34 = load ptr, ptr %diff, align 8, !dbg !105
  %field35 = call i64 @DiffEntry.__field_get_changed_files(ptr %diff34), !dbg !105
  %istr36 = call ptr @__vela_i64_to_string(i64 %field35), !dbg !105
  %istr.i6437 = ptrtoint ptr %istr36 to i64, !dbg !105
  %concat38 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 %istr.i6437), !dbg !105
  %concat.i6439 = ptrtoint ptr %concat38 to i64, !dbg !105
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6439, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64)), !dbg !105
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !105
  %diff42 = load ptr, ptr %diff, align 8, !dbg !105
  %field43 = call i64 @DiffEntry.__field_get_risk_score(ptr %diff42), !dbg !105
  %istr44 = call ptr @__vela_i64_to_string(i64 %field43), !dbg !105
  %istr.i6445 = ptrtoint ptr %istr44 to i64, !dbg !105
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 %istr.i6445), !dbg !105
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !105
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !105
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !105
  %ret.ptr = inttoptr i64 %concat.i6449 to ptr, !dbg !105
  ret ptr %ret.ptr, !dbg !105
}

define ptr @sc_format_text(ptr %0) !dbg !106 {
entry:
  %report = alloca ptr, align 8, !dbg !105
  store ptr %0, ptr %report, align 8, !dbg !105
  %out = alloca ptr, align 8, !dbg !115
  %report1 = load ptr, ptr %report, align 8, !dbg !115
  %field = call i64 @SupplyChainReport.__field_get_total_deps(ptr %report1), !dbg !115
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !115
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !115
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64), i64 %istr.i64), !dbg !115
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !115
  %concat2 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !115
  %concat.i643 = ptrtoint ptr %concat2 to i64, !dbg !115
  %report4 = load ptr, ptr %report, align 8, !dbg !115
  %field5 = call i64 @SupplyChainReport.__field_get_verified_count(ptr %report4), !dbg !115
  %istr6 = call ptr @__vela_i64_to_string(i64 %field5), !dbg !115
  %istr.i647 = ptrtoint ptr %istr6 to i64, !dbg !115
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i643, i64 %istr.i647), !dbg !115
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !115
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !115
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !115
  %report12 = load ptr, ptr %report, align 8, !dbg !115
  %field13 = call i64 @SupplyChainReport.__field_get_failed_count(ptr %report12), !dbg !115
  %istr14 = call ptr @__vela_i64_to_string(i64 %field13), !dbg !115
  %istr.i6415 = ptrtoint ptr %istr14 to i64, !dbg !115
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 %istr.i6415), !dbg !115
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !115
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !115
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !115
  %report20 = load ptr, ptr %report, align 8, !dbg !115
  %field21 = call i64 @SupplyChainReport.__field_get_blocked_count(ptr %report20), !dbg !115
  %istr22 = call ptr @__vela_i64_to_string(i64 %field21), !dbg !115
  %istr.i6423 = ptrtoint ptr %istr22 to i64, !dbg !115
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %istr.i6423), !dbg !115
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !115
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !115
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !115
  store i64 %concat.i6427, ptr %out, align 8, !dbg !115
    #dbg_declare(ptr %out, !108, !DIExpression(), !116)
  %i = alloca i64, align 8, !dbg !117
  store i64 0, ptr %i, align 8, !dbg !117
    #dbg_declare(ptr %i, !109, !DIExpression(), !118)
  br label %while.cond, !dbg !119

while.cond:                                       ; preds = %while.body, %entry
  %i28 = load i64, ptr %i, align 8, !dbg !119
  %report29 = load ptr, ptr %report, align 8, !dbg !119
  %v.i64 = ptrtoint ptr %report29 to i64, !dbg !119
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !119
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !119
  %results = load i64, ptr %field30, align 8, !dbg !119
  %call = call i64 @List.len(i64 %results), !dbg !119
  %lt = icmp slt i64 %i28, %call, !dbg !119
  %lt.i64 = zext i1 %lt to i64, !dbg !119
  %cond = trunc i64 %lt.i64 to i1, !dbg !119
  br i1 %cond, label %while.body, label %while.end, !dbg !119

while.body:                                       ; preds = %while.cond
  %report31 = load ptr, ptr %report, align 8, !dbg !120
  %v.i6432 = ptrtoint ptr %report31 to i64, !dbg !120
  %s.ptr33 = inttoptr i64 %v.i6432 to ptr, !dbg !120
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 0, !dbg !120
  %results35 = load i64, ptr %field34, align 8, !dbg !120
  %i36 = load i64, ptr %i, align 8, !dbg !120
  %call37 = call i64 @List.get(i64 %results35, i64 %i36), !dbg !120
  %r = alloca i64, align 8, !dbg !120
  store i64 %call37, ptr %r, align 8, !dbg !120
    #dbg_declare(ptr %r, !110, !DIExpression(), !121)
  %a.ptr = inttoptr i64 %call37 to ptr, !dbg !122
  %call38 = call ptr @sc_format_verify(ptr %a.ptr), !dbg !122
  %r.i64 = ptrtoint ptr %call38 to i64, !dbg !122
  %line = alloca i64, align 8, !dbg !122
  store i64 %r.i64, ptr %line, align 8, !dbg !122
    #dbg_declare(ptr %line, !111, !DIExpression(), !123)
  %out39 = load ptr, ptr %out, align 8, !dbg !124
  %concat40 = call ptr @__vela_string_concat(ptr %out39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !124
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !124
  %concat42 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 %r.i64), !dbg !124
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !124
  store i64 %concat.i6443, ptr %out, align 8, !dbg !124
  %i44 = load i64, ptr %i, align 8, !dbg !125
  %add = add i64 %i44, 1, !dbg !125
  store i64 %add, ptr %i, align 8, !dbg !125
  br label %while.cond, !dbg !125

while.end:                                        ; preds = %while.cond
  %report45 = load ptr, ptr %report, align 8, !dbg !125
  %v.i6446 = ptrtoint ptr %report45 to i64, !dbg !125
  %s.ptr47 = inttoptr i64 %v.i6446 to ptr, !dbg !125
  %field48 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr47, i32 0, i32 1, !dbg !125
  %diffs = load i64, ptr %field48, align 8, !dbg !125
  %call49 = call i64 @List.len(i64 %diffs), !dbg !125
  %gt = icmp sgt i64 %call49, 0, !dbg !125
  %gt.i64 = zext i1 %gt to i64, !dbg !125
  %cond50 = trunc i64 %gt.i64 to i1, !dbg !125
  br i1 %cond50, label %then, label %else, !dbg !125

then:                                             ; preds = %while.end
  %out51 = load ptr, ptr %out, align 8, !dbg !126
  %concat52 = call ptr @__vela_string_concat(ptr %out51, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !126
  %concat.i6453 = ptrtoint ptr %concat52 to i64, !dbg !126
  store i64 %concat.i6453, ptr %out, align 8, !dbg !126
  %j = alloca i64, align 8, !dbg !127
  store i64 0, ptr %j, align 8, !dbg !127
    #dbg_declare(ptr %j, !112, !DIExpression(), !128)
  br label %while.cond54, !dbg !129

else:                                             ; preds = %while.end
  br label %merge, !dbg !130

merge:                                            ; preds = %else, %while.end56
  %ifval = phi i64 [ 0, %while.end56 ], [ 0, %else ], !dbg !130
  %out84 = load ptr, ptr %out, align 8, !dbg !131
  %v.i6485 = ptrtoint ptr %out84 to i64, !dbg !131
  %ret.ptr = inttoptr i64 %v.i6485 to ptr, !dbg !131
  ret ptr %ret.ptr, !dbg !131

while.cond54:                                     ; preds = %while.body55, %then
  %j57 = load i64, ptr %j, align 8, !dbg !129
  %report58 = load ptr, ptr %report, align 8, !dbg !129
  %v.i6459 = ptrtoint ptr %report58 to i64, !dbg !129
  %s.ptr60 = inttoptr i64 %v.i6459 to ptr, !dbg !129
  %field61 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr60, i32 0, i32 1, !dbg !129
  %diffs62 = load i64, ptr %field61, align 8, !dbg !129
  %call63 = call i64 @List.len(i64 %diffs62), !dbg !129
  %lt64 = icmp slt i64 %j57, %call63, !dbg !129
  %lt.i6465 = zext i1 %lt64 to i64, !dbg !129
  %cond66 = trunc i64 %lt.i6465 to i1, !dbg !129
  br i1 %cond66, label %while.body55, label %while.end56, !dbg !129

while.body55:                                     ; preds = %while.cond54
  %report67 = load ptr, ptr %report, align 8, !dbg !132
  %v.i6468 = ptrtoint ptr %report67 to i64, !dbg !132
  %s.ptr69 = inttoptr i64 %v.i6468 to ptr, !dbg !132
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr69, i32 0, i32 1, !dbg !132
  %diffs71 = load i64, ptr %field70, align 8, !dbg !132
  %j72 = load i64, ptr %j, align 8, !dbg !132
  %call73 = call i64 @List.get(i64 %diffs71, i64 %j72), !dbg !132
  %d = alloca i64, align 8, !dbg !132
  store i64 %call73, ptr %d, align 8, !dbg !132
    #dbg_declare(ptr %d, !113, !DIExpression(), !133)
  %a.ptr74 = inttoptr i64 %call73 to ptr, !dbg !134
  %call75 = call ptr @sc_format_diff(ptr %a.ptr74), !dbg !134
  %r.i6476 = ptrtoint ptr %call75 to i64, !dbg !134
  %dl = alloca i64, align 8, !dbg !134
  store i64 %r.i6476, ptr %dl, align 8, !dbg !134
    #dbg_declare(ptr %dl, !114, !DIExpression(), !135)
  %out77 = load ptr, ptr %out, align 8, !dbg !136
  %concat78 = call ptr @__vela_string_concat(ptr %out77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !136
  %concat.i6479 = ptrtoint ptr %concat78 to i64, !dbg !136
  %concat80 = call ptr @__vela_string_concat(i64 %concat.i6479, i64 %r.i6476), !dbg !136
  %concat.i6481 = ptrtoint ptr %concat80 to i64, !dbg !136
  store i64 %concat.i6481, ptr %out, align 8, !dbg !136
  %j82 = load i64, ptr %j, align 8, !dbg !130
  %add83 = add i64 %j82, 1, !dbg !130
  store i64 %add83, ptr %j, align 8, !dbg !130
  br label %while.cond54, !dbg !130

while.end56:                                      ; preds = %while.cond54
  br label %merge, !dbg !130
}

define ptr @sc_format_json(ptr %0) !dbg !137 {
entry:
  %report = alloca ptr, align 8, !dbg !131
  store ptr %0, ptr %report, align 8, !dbg !131
  %lb = alloca i64, align 8, !dbg !153
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !153
    #dbg_declare(ptr %lb, !139, !DIExpression(), !154)
  %rb = alloca i64, align 8, !dbg !155
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !155
    #dbg_declare(ptr %rb, !140, !DIExpression(), !156)
  %q = alloca i64, align 8, !dbg !157
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !157
    #dbg_declare(ptr %q, !141, !DIExpression(), !158)
  %out = alloca ptr, align 8, !dbg !159
  %concat = call ptr @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !159
  %concat.i64 = ptrtoint ptr %concat to i64, !dbg !159
  %concat1 = call ptr @__vela_string_concat(i64 %concat.i64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !159
  %concat.i642 = ptrtoint ptr %concat1 to i64, !dbg !159
  %concat3 = call ptr @__vela_string_concat(i64 %concat.i642, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !159
  %concat.i644 = ptrtoint ptr %concat3 to i64, !dbg !159
  %concat5 = call ptr @__vela_string_concat(i64 %concat.i644, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !159
  %concat.i646 = ptrtoint ptr %concat5 to i64, !dbg !159
  %report7 = load ptr, ptr %report, align 8, !dbg !159
  %field = call i64 @SupplyChainReport.__field_get_total_deps(ptr %report7), !dbg !159
  %istr = call ptr @__vela_i64_to_string(i64 %field), !dbg !159
  %istr.i64 = ptrtoint ptr %istr to i64, !dbg !159
  %concat8 = call ptr @__vela_string_concat(i64 %concat.i646, i64 %istr.i64), !dbg !159
  %concat.i649 = ptrtoint ptr %concat8 to i64, !dbg !159
  %concat10 = call ptr @__vela_string_concat(i64 %concat.i649, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6411 = ptrtoint ptr %concat10 to i64, !dbg !159
  %concat12 = call ptr @__vela_string_concat(i64 %concat.i6411, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6413 = ptrtoint ptr %concat12 to i64, !dbg !159
  %concat14 = call ptr @__vela_string_concat(i64 %concat.i6413, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6415 = ptrtoint ptr %concat14 to i64, !dbg !159
  %concat16 = call ptr @__vela_string_concat(i64 %concat.i6415, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6417 = ptrtoint ptr %concat16 to i64, !dbg !159
  %concat18 = call ptr @__vela_string_concat(i64 %concat.i6417, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6419 = ptrtoint ptr %concat18 to i64, !dbg !159
  %report20 = load ptr, ptr %report, align 8, !dbg !159
  %field21 = call i64 @SupplyChainReport.__field_get_verified_count(ptr %report20), !dbg !159
  %istr22 = call ptr @__vela_i64_to_string(i64 %field21), !dbg !159
  %istr.i6423 = ptrtoint ptr %istr22 to i64, !dbg !159
  %concat24 = call ptr @__vela_string_concat(i64 %concat.i6419, i64 %istr.i6423), !dbg !159
  %concat.i6425 = ptrtoint ptr %concat24 to i64, !dbg !159
  %concat26 = call ptr @__vela_string_concat(i64 %concat.i6425, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6427 = ptrtoint ptr %concat26 to i64, !dbg !159
  %concat28 = call ptr @__vela_string_concat(i64 %concat.i6427, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6429 = ptrtoint ptr %concat28 to i64, !dbg !159
  %concat30 = call ptr @__vela_string_concat(i64 %concat.i6429, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6431 = ptrtoint ptr %concat30 to i64, !dbg !159
  %concat32 = call ptr @__vela_string_concat(i64 %concat.i6431, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6433 = ptrtoint ptr %concat32 to i64, !dbg !159
  %concat34 = call ptr @__vela_string_concat(i64 %concat.i6433, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6435 = ptrtoint ptr %concat34 to i64, !dbg !159
  %report36 = load ptr, ptr %report, align 8, !dbg !159
  %field37 = call i64 @SupplyChainReport.__field_get_failed_count(ptr %report36), !dbg !159
  %istr38 = call ptr @__vela_i64_to_string(i64 %field37), !dbg !159
  %istr.i6439 = ptrtoint ptr %istr38 to i64, !dbg !159
  %concat40 = call ptr @__vela_string_concat(i64 %concat.i6435, i64 %istr.i6439), !dbg !159
  %concat.i6441 = ptrtoint ptr %concat40 to i64, !dbg !159
  %concat42 = call ptr @__vela_string_concat(i64 %concat.i6441, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6443 = ptrtoint ptr %concat42 to i64, !dbg !159
  %concat44 = call ptr @__vela_string_concat(i64 %concat.i6443, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6445 = ptrtoint ptr %concat44 to i64, !dbg !159
  %concat46 = call ptr @__vela_string_concat(i64 %concat.i6445, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6447 = ptrtoint ptr %concat46 to i64, !dbg !159
  %concat48 = call ptr @__vela_string_concat(i64 %concat.i6447, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6449 = ptrtoint ptr %concat48 to i64, !dbg !159
  %concat50 = call ptr @__vela_string_concat(i64 %concat.i6449, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6451 = ptrtoint ptr %concat50 to i64, !dbg !159
  %report52 = load ptr, ptr %report, align 8, !dbg !159
  %field53 = call i64 @SupplyChainReport.__field_get_blocked_count(ptr %report52), !dbg !159
  %istr54 = call ptr @__vela_i64_to_string(i64 %field53), !dbg !159
  %istr.i6455 = ptrtoint ptr %istr54 to i64, !dbg !159
  %concat56 = call ptr @__vela_string_concat(i64 %concat.i6451, i64 %istr.i6455), !dbg !159
  %concat.i6457 = ptrtoint ptr %concat56 to i64, !dbg !159
  %concat58 = call ptr @__vela_string_concat(i64 %concat.i6457, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6459 = ptrtoint ptr %concat58 to i64, !dbg !159
  %concat60 = call ptr @__vela_string_concat(i64 %concat.i6459, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6461 = ptrtoint ptr %concat60 to i64, !dbg !159
  %concat62 = call ptr @__vela_string_concat(i64 %concat.i6461, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6463 = ptrtoint ptr %concat62 to i64, !dbg !159
  %concat64 = call ptr @__vela_string_concat(i64 %concat.i6463, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6465 = ptrtoint ptr %concat64 to i64, !dbg !159
  %concat66 = call ptr @__vela_string_concat(i64 %concat.i6465, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !159
  %concat.i6467 = ptrtoint ptr %concat66 to i64, !dbg !159
  store i64 %concat.i6467, ptr %out, align 8, !dbg !159
    #dbg_declare(ptr %out, !142, !DIExpression(), !160)
  %i = alloca i64, align 8, !dbg !161
  store i64 0, ptr %i, align 8, !dbg !161
    #dbg_declare(ptr %i, !143, !DIExpression(), !162)
  br label %while.cond, !dbg !163

while.cond:                                       ; preds = %merge, %entry
  %i68 = load i64, ptr %i, align 8, !dbg !163
  %report69 = load ptr, ptr %report, align 8, !dbg !163
  %v.i64 = ptrtoint ptr %report69 to i64, !dbg !163
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !163
  %field70 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !163
  %results = load i64, ptr %field70, align 8, !dbg !163
  %call = call i64 @List.len(i64 %results), !dbg !163
  %lt = icmp slt i64 %i68, %call, !dbg !163
  %lt.i64 = zext i1 %lt to i64, !dbg !163
  %cond = trunc i64 %lt.i64 to i1, !dbg !163
  br i1 %cond, label %while.body, label %while.end, !dbg !163

while.body:                                       ; preds = %while.cond
  %report71 = load ptr, ptr %report, align 8, !dbg !164
  %v.i6472 = ptrtoint ptr %report71 to i64, !dbg !164
  %s.ptr73 = inttoptr i64 %v.i6472 to ptr, !dbg !164
  %field74 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr73, i32 0, i32 0, !dbg !164
  %results75 = load i64, ptr %field74, align 8, !dbg !164
  %i76 = load i64, ptr %i, align 8, !dbg !164
  %call77 = call i64 @List.get(i64 %results75, i64 %i76), !dbg !164
  %r = alloca i64, align 8, !dbg !164
  store i64 %call77, ptr %r, align 8, !dbg !164
    #dbg_declare(ptr %r, !144, !DIExpression(), !165)
  %f.ptr = inttoptr i64 %call77 to ptr, !dbg !166
  %fget = call i64 @DiffEntry.__field_get_dep_name(ptr %f.ptr), !dbg !166
  %a.ptr = inttoptr i64 %fget to ptr, !dbg !166
  %call78 = call ptr @escape_json_str(ptr %a.ptr), !dbg !166
  %r.i64 = ptrtoint ptr %call78 to i64, !dbg !166
  %esc_name = alloca i64, align 8, !dbg !166
  store i64 %r.i64, ptr %esc_name, align 8, !dbg !166
    #dbg_declare(ptr %esc_name, !145, !DIExpression(), !167)
  %f.ptr79 = inttoptr i64 %call77 to ptr, !dbg !168
  %fget80 = call i64 @VerifyResult.__field_get_message(ptr %f.ptr79), !dbg !168
  %a.ptr81 = inttoptr i64 %fget80 to ptr, !dbg !168
  %call82 = call ptr @escape_json_str(ptr %a.ptr81), !dbg !168
  %r.i6483 = ptrtoint ptr %call82 to i64, !dbg !168
  %esc_msg = alloca i64, align 8, !dbg !168
  store i64 %r.i6483, ptr %esc_msg, align 8, !dbg !168
    #dbg_declare(ptr %esc_msg, !146, !DIExpression(), !169)
  %f.ptr84 = inttoptr i64 %call77 to ptr, !dbg !170
  %fget85 = call i64 @VerifyResult.__field_get_status(ptr %f.ptr84), !dbg !170
  %call86 = call ptr @sc_status_name(i64 %fget85), !dbg !170
  %r.i6487 = ptrtoint ptr %call86 to i64, !dbg !170
  %sn = alloca i64, align 8, !dbg !170
  store i64 %r.i6487, ptr %sn, align 8, !dbg !170
    #dbg_declare(ptr %sn, !147, !DIExpression(), !171)
  %i88 = load i64, ptr %i, align 8, !dbg !170
  %gt = icmp sgt i64 %i88, 0, !dbg !170
  %gt.i64 = zext i1 %gt to i64, !dbg !170
  %cond89 = trunc i64 %gt.i64 to i1, !dbg !170
  br i1 %cond89, label %then, label %else, !dbg !170

while.end:                                        ; preds = %while.cond
  %out145 = load ptr, ptr %out, align 8, !dbg !172
  %concat146 = call ptr @__vela_string_concat(ptr %out145, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !172
  %concat.i64147 = ptrtoint ptr %concat146 to i64, !dbg !172
  %concat148 = call ptr @__vela_string_concat(i64 %concat.i64147, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !172
  %concat.i64149 = ptrtoint ptr %concat148 to i64, !dbg !172
  %concat150 = call ptr @__vela_string_concat(i64 %concat.i64149, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !172
  %concat.i64151 = ptrtoint ptr %concat150 to i64, !dbg !172
  %concat152 = call ptr @__vela_string_concat(i64 %concat.i64151, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !172
  %concat.i64153 = ptrtoint ptr %concat152 to i64, !dbg !172
  %concat154 = call ptr @__vela_string_concat(i64 %concat.i64153, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !172
  %concat.i64155 = ptrtoint ptr %concat154 to i64, !dbg !172
  store i64 %concat.i64155, ptr %out, align 8, !dbg !172
  %j = alloca i64, align 8, !dbg !173
  store i64 0, ptr %j, align 8, !dbg !173
    #dbg_declare(ptr %j, !148, !DIExpression(), !174)
  br label %while.cond156, !dbg !175

then:                                             ; preds = %while.body
  %out90 = load ptr, ptr %out, align 8, !dbg !176
  %concat91 = call ptr @__vela_string_concat(ptr %out90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !176
  %concat.i6492 = ptrtoint ptr %concat91 to i64, !dbg !176
  store i64 %concat.i6492, ptr %out, align 8, !dbg !176
  br label %merge, !dbg !176

else:                                             ; preds = %while.body
  br label %merge, !dbg !176

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat.i6492, %then ], [ 0, %else ], !dbg !176
  %out93 = load ptr, ptr %out, align 8, !dbg !177
  %concat94 = call ptr @__vela_string_concat(ptr %out93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6495 = ptrtoint ptr %concat94 to i64, !dbg !177
  %concat96 = call ptr @__vela_string_concat(i64 %concat.i6495, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6497 = ptrtoint ptr %concat96 to i64, !dbg !177
  %concat98 = call ptr @__vela_string_concat(i64 %concat.i6497, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !177
  %concat.i6499 = ptrtoint ptr %concat98 to i64, !dbg !177
  %concat100 = call ptr @__vela_string_concat(i64 %concat.i6499, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64101 = ptrtoint ptr %concat100 to i64, !dbg !177
  %concat102 = call ptr @__vela_string_concat(i64 %concat.i64101, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64103 = ptrtoint ptr %concat102 to i64, !dbg !177
  %concat104 = call ptr @__vela_string_concat(i64 %concat.i64103, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64105 = ptrtoint ptr %concat104 to i64, !dbg !177
  %concat106 = call ptr @__vela_string_concat(i64 %concat.i64105, i64 %r.i64), !dbg !177
  %concat.i64107 = ptrtoint ptr %concat106 to i64, !dbg !177
  %concat108 = call ptr @__vela_string_concat(i64 %concat.i64107, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64109 = ptrtoint ptr %concat108 to i64, !dbg !177
  %concat110 = call ptr @__vela_string_concat(i64 %concat.i64109, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64111 = ptrtoint ptr %concat110 to i64, !dbg !177
  %concat112 = call ptr @__vela_string_concat(i64 %concat.i64111, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64113 = ptrtoint ptr %concat112 to i64, !dbg !177
  %concat114 = call ptr @__vela_string_concat(i64 %concat.i64113, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64115 = ptrtoint ptr %concat114 to i64, !dbg !177
  %concat116 = call ptr @__vela_string_concat(i64 %concat.i64115, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64117 = ptrtoint ptr %concat116 to i64, !dbg !177
  %concat118 = call ptr @__vela_string_concat(i64 %concat.i64117, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64119 = ptrtoint ptr %concat118 to i64, !dbg !177
  %concat120 = call ptr @__vela_string_concat(i64 %concat.i64119, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64121 = ptrtoint ptr %concat120 to i64, !dbg !177
  %concat122 = call ptr @__vela_string_concat(i64 %concat.i64121, i64 %r.i6487), !dbg !177
  %concat.i64123 = ptrtoint ptr %concat122 to i64, !dbg !177
  %concat124 = call ptr @__vela_string_concat(i64 %concat.i64123, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64125 = ptrtoint ptr %concat124 to i64, !dbg !177
  %concat126 = call ptr @__vela_string_concat(i64 %concat.i64125, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64127 = ptrtoint ptr %concat126 to i64, !dbg !177
  %concat128 = call ptr @__vela_string_concat(i64 %concat.i64127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64129 = ptrtoint ptr %concat128 to i64, !dbg !177
  %concat130 = call ptr @__vela_string_concat(i64 %concat.i64129, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64131 = ptrtoint ptr %concat130 to i64, !dbg !177
  %concat132 = call ptr @__vela_string_concat(i64 %concat.i64131, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64133 = ptrtoint ptr %concat132 to i64, !dbg !177
  %concat134 = call ptr @__vela_string_concat(i64 %concat.i64133, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64135 = ptrtoint ptr %concat134 to i64, !dbg !177
  %concat136 = call ptr @__vela_string_concat(i64 %concat.i64135, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64137 = ptrtoint ptr %concat136 to i64, !dbg !177
  %concat138 = call ptr @__vela_string_concat(i64 %concat.i64137, i64 %r.i6483), !dbg !177
  %concat.i64139 = ptrtoint ptr %concat138 to i64, !dbg !177
  %concat140 = call ptr @__vela_string_concat(i64 %concat.i64139, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64141 = ptrtoint ptr %concat140 to i64, !dbg !177
  %concat142 = call ptr @__vela_string_concat(i64 %concat.i64141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !177
  %concat.i64143 = ptrtoint ptr %concat142 to i64, !dbg !177
  store i64 %concat.i64143, ptr %out, align 8, !dbg !177
  %i144 = load i64, ptr %i, align 8, !dbg !178
  %add = add i64 %i144, 1, !dbg !178
  store i64 %add, ptr %i, align 8, !dbg !178
  br label %while.cond, !dbg !178

while.cond156:                                    ; preds = %merge196, %while.end
  %j159 = load i64, ptr %j, align 8, !dbg !175
  %report160 = load ptr, ptr %report, align 8, !dbg !175
  %v.i64161 = ptrtoint ptr %report160 to i64, !dbg !175
  %s.ptr162 = inttoptr i64 %v.i64161 to ptr, !dbg !175
  %field163 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr162, i32 0, i32 1, !dbg !175
  %diffs = load i64, ptr %field163, align 8, !dbg !175
  %call164 = call i64 @List.len(i64 %diffs), !dbg !175
  %lt165 = icmp slt i64 %j159, %call164, !dbg !175
  %lt.i64166 = zext i1 %lt165 to i64, !dbg !175
  %cond167 = trunc i64 %lt.i64166 to i1, !dbg !175
  br i1 %cond167, label %while.body157, label %while.end158, !dbg !175

while.body157:                                    ; preds = %while.cond156
  %report168 = load ptr, ptr %report, align 8, !dbg !179
  %v.i64169 = ptrtoint ptr %report168 to i64, !dbg !179
  %s.ptr170 = inttoptr i64 %v.i64169 to ptr, !dbg !179
  %field171 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr170, i32 0, i32 1, !dbg !179
  %diffs172 = load i64, ptr %field171, align 8, !dbg !179
  %j173 = load i64, ptr %j, align 8, !dbg !179
  %call174 = call i64 @List.get(i64 %diffs172, i64 %j173), !dbg !179
  %d = alloca i64, align 8, !dbg !179
  store i64 %call174, ptr %d, align 8, !dbg !179
    #dbg_declare(ptr %d, !149, !DIExpression(), !180)
  %f.ptr175 = inttoptr i64 %call174 to ptr, !dbg !181
  %fget176 = call i64 @DiffEntry.__field_get_dep_name(ptr %f.ptr175), !dbg !181
  %a.ptr177 = inttoptr i64 %fget176 to ptr, !dbg !181
  %call178 = call ptr @escape_json_str(ptr %a.ptr177), !dbg !181
  %r.i64179 = ptrtoint ptr %call178 to i64, !dbg !181
  %esc_dep = alloca i64, align 8, !dbg !181
  store i64 %r.i64179, ptr %esc_dep, align 8, !dbg !181
    #dbg_declare(ptr %esc_dep, !150, !DIExpression(), !182)
  %f.ptr180 = inttoptr i64 %call174 to ptr, !dbg !183
  %fget181 = call i64 @DiffEntry.__field_get_old_version(ptr %f.ptr180), !dbg !183
  %a.ptr182 = inttoptr i64 %fget181 to ptr, !dbg !183
  %call183 = call ptr @escape_json_str(ptr %a.ptr182), !dbg !183
  %r.i64184 = ptrtoint ptr %call183 to i64, !dbg !183
  %esc_old = alloca i64, align 8, !dbg !183
  store i64 %r.i64184, ptr %esc_old, align 8, !dbg !183
    #dbg_declare(ptr %esc_old, !151, !DIExpression(), !184)
  %f.ptr185 = inttoptr i64 %call174 to ptr, !dbg !185
  %fget186 = call i64 @DiffEntry.__field_get_new_version(ptr %f.ptr185), !dbg !185
  %a.ptr187 = inttoptr i64 %fget186 to ptr, !dbg !185
  %call188 = call ptr @escape_json_str(ptr %a.ptr187), !dbg !185
  %r.i64189 = ptrtoint ptr %call188 to i64, !dbg !185
  %esc_new = alloca i64, align 8, !dbg !185
  store i64 %r.i64189, ptr %esc_new, align 8, !dbg !185
    #dbg_declare(ptr %esc_new, !152, !DIExpression(), !186)
  %j190 = load i64, ptr %j, align 8, !dbg !185
  %gt191 = icmp sgt i64 %j190, 0, !dbg !185
  %gt.i64192 = zext i1 %gt191 to i64, !dbg !185
  %cond193 = trunc i64 %gt.i64192 to i1, !dbg !185
  br i1 %cond193, label %then194, label %else195, !dbg !185

while.end158:                                     ; preds = %while.cond156
  %out266 = load ptr, ptr %out, align 8, !dbg !187
  %concat267 = call ptr @__vela_string_concat(ptr %out266, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64)), !dbg !187
  %concat.i64268 = ptrtoint ptr %concat267 to i64, !dbg !187
  %concat269 = call ptr @__vela_string_concat(i64 %concat.i64268, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !187
  %concat.i64270 = ptrtoint ptr %concat269 to i64, !dbg !187
  store i64 %concat.i64270, ptr %out, align 8, !dbg !187
  %out271 = load ptr, ptr %out, align 8, !dbg !188
  %v.i64272 = ptrtoint ptr %out271 to i64, !dbg !188
  %ret.ptr = inttoptr i64 %v.i64272 to ptr, !dbg !188
  ret ptr %ret.ptr, !dbg !188

then194:                                          ; preds = %while.body157
  %out197 = load ptr, ptr %out, align 8, !dbg !189
  %concat198 = call ptr @__vela_string_concat(ptr %out197, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !189
  %concat.i64199 = ptrtoint ptr %concat198 to i64, !dbg !189
  store i64 %concat.i64199, ptr %out, align 8, !dbg !189
  br label %merge196, !dbg !189

else195:                                          ; preds = %while.body157
  br label %merge196, !dbg !189

merge196:                                         ; preds = %else195, %then194
  %ifval200 = phi i64 [ %concat.i64199, %then194 ], [ 0, %else195 ], !dbg !189
  %out201 = load ptr, ptr %out, align 8, !dbg !190
  %concat202 = call ptr @__vela_string_concat(ptr %out201, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64203 = ptrtoint ptr %concat202 to i64, !dbg !190
  %concat204 = call ptr @__vela_string_concat(i64 %concat.i64203, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64205 = ptrtoint ptr %concat204 to i64, !dbg !190
  %concat206 = call ptr @__vela_string_concat(i64 %concat.i64205, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64207 = ptrtoint ptr %concat206 to i64, !dbg !190
  %concat208 = call ptr @__vela_string_concat(i64 %concat.i64207, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64209 = ptrtoint ptr %concat208 to i64, !dbg !190
  %concat210 = call ptr @__vela_string_concat(i64 %concat.i64209, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64211 = ptrtoint ptr %concat210 to i64, !dbg !190
  %concat212 = call ptr @__vela_string_concat(i64 %concat.i64211, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64213 = ptrtoint ptr %concat212 to i64, !dbg !190
  %concat214 = call ptr @__vela_string_concat(i64 %concat.i64213, i64 %r.i64179), !dbg !190
  %concat.i64215 = ptrtoint ptr %concat214 to i64, !dbg !190
  %concat216 = call ptr @__vela_string_concat(i64 %concat.i64215, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64217 = ptrtoint ptr %concat216 to i64, !dbg !190
  %concat218 = call ptr @__vela_string_concat(i64 %concat.i64217, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64219 = ptrtoint ptr %concat218 to i64, !dbg !190
  %concat220 = call ptr @__vela_string_concat(i64 %concat.i64219, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64221 = ptrtoint ptr %concat220 to i64, !dbg !190
  %concat222 = call ptr @__vela_string_concat(i64 %concat.i64221, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64223 = ptrtoint ptr %concat222 to i64, !dbg !190
  %concat224 = call ptr @__vela_string_concat(i64 %concat.i64223, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64225 = ptrtoint ptr %concat224 to i64, !dbg !190
  %concat226 = call ptr @__vela_string_concat(i64 %concat.i64225, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64227 = ptrtoint ptr %concat226 to i64, !dbg !190
  %concat228 = call ptr @__vela_string_concat(i64 %concat.i64227, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64229 = ptrtoint ptr %concat228 to i64, !dbg !190
  %concat230 = call ptr @__vela_string_concat(i64 %concat.i64229, i64 %r.i64184), !dbg !190
  %concat.i64231 = ptrtoint ptr %concat230 to i64, !dbg !190
  %concat232 = call ptr @__vela_string_concat(i64 %concat.i64231, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64233 = ptrtoint ptr %concat232 to i64, !dbg !190
  %concat234 = call ptr @__vela_string_concat(i64 %concat.i64233, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64235 = ptrtoint ptr %concat234 to i64, !dbg !190
  %concat236 = call ptr @__vela_string_concat(i64 %concat.i64235, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64237 = ptrtoint ptr %concat236 to i64, !dbg !190
  %concat238 = call ptr @__vela_string_concat(i64 %concat.i64237, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64239 = ptrtoint ptr %concat238 to i64, !dbg !190
  %concat240 = call ptr @__vela_string_concat(i64 %concat.i64239, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64241 = ptrtoint ptr %concat240 to i64, !dbg !190
  %concat242 = call ptr @__vela_string_concat(i64 %concat.i64241, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64243 = ptrtoint ptr %concat242 to i64, !dbg !190
  %concat244 = call ptr @__vela_string_concat(i64 %concat.i64243, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64245 = ptrtoint ptr %concat244 to i64, !dbg !190
  %concat246 = call ptr @__vela_string_concat(i64 %concat.i64245, i64 %r.i64189), !dbg !190
  %concat.i64247 = ptrtoint ptr %concat246 to i64, !dbg !190
  %concat248 = call ptr @__vela_string_concat(i64 %concat.i64247, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64249 = ptrtoint ptr %concat248 to i64, !dbg !190
  %concat250 = call ptr @__vela_string_concat(i64 %concat.i64249, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64251 = ptrtoint ptr %concat250 to i64, !dbg !190
  %concat252 = call ptr @__vela_string_concat(i64 %concat.i64251, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64253 = ptrtoint ptr %concat252 to i64, !dbg !190
  %concat254 = call ptr @__vela_string_concat(i64 %concat.i64253, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64255 = ptrtoint ptr %concat254 to i64, !dbg !190
  %concat256 = call ptr @__vela_string_concat(i64 %concat.i64255, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64257 = ptrtoint ptr %concat256 to i64, !dbg !190
  %concat258 = call ptr @__vela_string_concat(i64 %concat.i64257, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64259 = ptrtoint ptr %concat258 to i64, !dbg !190
  %concat260 = call ptr @__vela_string_concat(i64 %concat.i64259, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [14 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64261 = ptrtoint ptr %concat260 to i64, !dbg !190
  %concat262 = call ptr @__vela_string_concat(i64 %concat.i64261, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !190
  %concat.i64263 = ptrtoint ptr %concat262 to i64, !dbg !190
  store i64 %concat.i64263, ptr %out, align 8, !dbg !190
  %j264 = load i64, ptr %j, align 8, !dbg !191
  %add265 = add i64 %j264, 1, !dbg !191
  store i64 %add265, ptr %j, align 8, !dbg !191
  br label %while.cond156, !dbg !191
}

define ptr @validate_supply_chain_config(ptr %0) !dbg !192 {
entry:
  %config = alloca ptr, align 8, !dbg !188
  store ptr %0, ptr %config, align 8, !dbg !188
  %config1 = load ptr, ptr %config, align 8, !dbg !188
  %v.i64 = ptrtoint ptr %config1 to i64, !dbg !188
  %s.ptr = inttoptr i64 %v.i64 to ptr, !dbg !188
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !188
  %max_dependency_age_days = load i64, ptr %field, align 8, !dbg !188
  %le = icmp sle i64 %max_dependency_age_days, 0, !dbg !188
  %le.i64 = zext i1 %le to i64, !dbg !188
  %cond = trunc i64 %le.i64 to i1, !dbg !188
  br i1 %cond, label %then, label %else, !dbg !188

then:                                             ; preds = %entry
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64) to ptr), !dbg !193

else:                                             ; preds = %entry
  br label %merge, !dbg !193

merge:                                            ; preds = %else
  %config2 = load ptr, ptr %config, align 8, !dbg !193
  %v.i643 = ptrtoint ptr %config2 to i64, !dbg !193
  %s.ptr4 = inttoptr i64 %v.i643 to ptr, !dbg !193
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !193
  %verify_checksums = load i64, ptr %field5, align 8, !dbg !193
  %not.cmp = icmp eq i64 %verify_checksums, 0, !dbg !193
  %not = zext i1 %not.cmp to i64, !dbg !193
  %and.l = trunc i64 %not to i1, !dbg !193
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !193

and.rhs:                                          ; preds = %merge
  %config6 = load ptr, ptr %config, align 8, !dbg !193
  %v.i647 = ptrtoint ptr %config6 to i64, !dbg !193
  %s.ptr8 = inttoptr i64 %v.i647 to ptr, !dbg !193
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 1, !dbg !193
  %verify_signatures = load i64, ptr %field9, align 8, !dbg !193
  %not.cmp10 = icmp eq i64 %verify_signatures, 0, !dbg !193
  %not11 = zext i1 %not.cmp10 to i64, !dbg !193
  %and.r = trunc i64 %not11 to i1, !dbg !193
  br label %and.merge, !dbg !193

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %not11, %and.rhs ], !dbg !193
  %and.l12 = trunc i64 %and to i1, !dbg !193
  br i1 %and.l12, label %and.rhs13, label %and.merge14, !dbg !193

and.rhs13:                                        ; preds = %and.merge
  %config15 = load ptr, ptr %config, align 8, !dbg !193
  %v.i6416 = ptrtoint ptr %config15 to i64, !dbg !193
  %s.ptr17 = inttoptr i64 %v.i6416 to ptr, !dbg !193
  %field18 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr17, i32 0, i32 2, !dbg !193
  %check_transparency = load i64, ptr %field18, align 8, !dbg !193
  %not.cmp19 = icmp eq i64 %check_transparency, 0, !dbg !193
  %not20 = zext i1 %not.cmp19 to i64, !dbg !193
  %and.r21 = trunc i64 %not20 to i1, !dbg !193
  br label %and.merge14, !dbg !193

and.merge14:                                      ; preds = %and.rhs13, %and.merge
  %and22 = phi i64 [ 0, %and.merge ], [ %not20, %and.rhs13 ], !dbg !193
  %cond23 = trunc i64 %and22 to i1, !dbg !193
  br i1 %cond23, label %then24, label %else25, !dbg !193

then24:                                           ; preds = %and.merge14
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.96, i32 0, i32 1) to i64) to ptr), !dbg !194

else25:                                           ; preds = %and.merge14
  br label %merge26, !dbg !194

merge26:                                          ; preds = %else25
  ret ptr inttoptr (i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.97, i32 0, i32 1) to i64) to ptr), !dbg !195
}

!llvm.dbg.cu = !{!0}

!0 = distinct !DICompileUnit(language: DW_LANG_C, file: !1, producer: "vela", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug)
!1 = !DIFile(filename: "bootstrap/stage2/src/tools/audit/supply_chain.vl", directory: ".")
!2 = distinct !DISubprogram(name: "create_supply_chain_config", linkageName: "create_supply_chain_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!3 = !DISubroutineType(types: !4)
!4 = !{}
!5 = !DILocation(line: 46, column: 5, scope: !2)
!6 = distinct !DISubprogram(name: "create_supply_chain_report", linkageName: "create_supply_chain_report", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!7 = !DILocation(line: 53, column: 5, scope: !6)
!8 = distinct !DISubprogram(name: "create_dep_info", linkageName: "create_dep_info", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!9 = !DILocation(line: 59, column: 5, scope: !8)
!10 = distinct !DISubprogram(name: "create_diff_entry", linkageName: "create_diff_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!11 = !DILocation(line: 66, column: 5, scope: !10)
!12 = distinct !DISubprogram(name: "sc_status_name", linkageName: "sc_status_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!13 = !DILocation(line: 72, column: 22, scope: !12)
!14 = !DILocation(line: 73, column: 22, scope: !12)
!15 = !DILocation(line: 74, column: 22, scope: !12)
!16 = !DILocation(line: 75, column: 22, scope: !12)
!17 = !DILocation(line: 76, column: 22, scope: !12)
!18 = !DILocation(line: 77, column: 22, scope: !12)
!19 = !DILocation(line: 78, column: 5, scope: !12)
!20 = distinct !DISubprogram(name: "verify_checksum", linkageName: "verify_checksum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!21 = !DILocation(line: 82, column: 9, scope: !20)
!22 = !DILocation(line: 85, column: 9, scope: !20)
!23 = !DILocation(line: 89, column: 9, scope: !20)
!24 = !DILocation(line: 91, column: 5, scope: !20)
!25 = distinct !DISubprogram(name: "verify_registry", linkageName: "verify_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !26)
!26 = !{!27}
!27 = !DILocalVariable(name: "i", scope: !25, file: !1, line: 97, type: !28)
!28 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!29 = !DILocation(line: 95, column: 9, scope: !25)
!30 = !DILocation(line: 97, column: 5, scope: !25)
!31 = !DILocation(line: 97, scope: !25)
!32 = !DILocation(line: 98, column: 5, scope: !25)
!33 = !DILocation(line: 104, column: 5, scope: !25)
!34 = !DILocation(line: 100, column: 13, scope: !25)
!35 = !DILocation(line: 102, column: 11, scope: !25)
!36 = distinct !DISubprogram(name: "verify_signature_status", linkageName: "verify_signature_status", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!37 = !DILocation(line: 108, column: 9, scope: !36)
!38 = !DILocation(line: 111, column: 9, scope: !36)
!39 = !DILocation(line: 114, column: 9, scope: !36)
!40 = !DILocation(line: 116, column: 5, scope: !36)
!41 = distinct !DISubprogram(name: "check_staleness", linkageName: "check_staleness", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !42)
!42 = !{!43}
!43 = !DILocalVariable(name: "age", scope: !41, file: !1, line: 125, type: !28)
!44 = !DILocation(line: 120, column: 9, scope: !41)
!45 = !DILocation(line: 123, column: 9, scope: !41)
!46 = !DILocation(line: 125, column: 5, scope: !41)
!47 = !DILocation(line: 125, scope: !41)
!48 = !DILocation(line: 127, column: 9, scope: !41)
!49 = !DILocation(line: 129, column: 5, scope: !41)
!50 = distinct !DISubprogram(name: "compute_risk_score", linkageName: "compute_risk_score", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !51)
!51 = !{!52}
!52 = !DILocalVariable(name: "score", scope: !50, file: !1, line: 132, type: !28)
!53 = !DILocation(line: 132, column: 5, scope: !50)
!54 = !DILocation(line: 132, scope: !50)
!55 = !DILocation(line: 133, column: 11, scope: !50)
!56 = !DILocation(line: 134, column: 11, scope: !50)
!57 = !DILocation(line: 135, column: 11, scope: !50)
!58 = !DILocation(line: 136, column: 28, scope: !50)
!59 = !DILocation(line: 137, column: 26, scope: !50)
!60 = !DILocation(line: 138, column: 5, scope: !50)
!61 = distinct !DISubprogram(name: "add_verify_result", linkageName: "add_verify_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!62 = !DILocation(line: 141, column: 23, scope: !61)
!63 = !DILocation(line: 143, column: 31, scope: !61)
!64 = !DILocation(line: 147, column: 29, scope: !61)
!65 = !DILocation(line: 145, column: 30, scope: !61)
!66 = distinct !DISubprogram(name: "sc_filter_failed", linkageName: "sc_filter_failed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !67)
!67 = !{!68, !69, !70}
!68 = !DILocalVariable(name: "out", scope: !66, file: !1, line: 152, type: !28)
!69 = !DILocalVariable(name: "i", scope: !66, file: !1, line: 153, type: !28)
!70 = !DILocalVariable(name: "r", scope: !66, file: !1, line: 155, type: !28)
!71 = !DILocation(line: 152, column: 5, scope: !66)
!72 = !DILocation(line: 152, scope: !66)
!73 = !DILocation(line: 153, column: 5, scope: !66)
!74 = !DILocation(line: 153, scope: !66)
!75 = !DILocation(line: 154, column: 5, scope: !66)
!76 = !DILocation(line: 155, column: 9, scope: !66)
!77 = !DILocation(line: 155, scope: !66)
!78 = !DILocation(line: 161, column: 5, scope: !66)
!79 = !DILocation(line: 159, column: 11, scope: !66)
!80 = distinct !DISubprogram(name: "escape_json_str", linkageName: "escape_json_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !81)
!81 = !{!82, !83, !84}
!82 = !DILocalVariable(name: "out", scope: !80, file: !1, line: 164, type: !28)
!83 = !DILocalVariable(name: "i", scope: !80, file: !1, line: 165, type: !28)
!84 = !DILocalVariable(name: "b", scope: !80, file: !1, line: 167, type: !28)
!85 = !DILocation(line: 164, column: 5, scope: !80)
!86 = !DILocation(line: 164, scope: !80)
!87 = !DILocation(line: 165, column: 5, scope: !80)
!88 = !DILocation(line: 165, scope: !80)
!89 = !DILocation(line: 166, column: 5, scope: !80)
!90 = !DILocation(line: 167, column: 9, scope: !80)
!91 = !DILocation(line: 167, scope: !80)
!92 = !DILocation(line: 174, column: 5, scope: !80)
!93 = !DILocation(line: 168, column: 26, scope: !80)
!94 = !DILocation(line: 171, column: 20, scope: !80)
!95 = !DILocation(line: 172, column: 11, scope: !80)
!96 = !DILocation(line: 169, column: 31, scope: !80)
!97 = !DILocation(line: 170, column: 31, scope: !80)
!98 = distinct !DISubprogram(name: "sc_format_verify", linkageName: "sc_format_verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !99)
!99 = !{!100}
!100 = !DILocalVariable(name: "sn", scope: !98, file: !1, line: 177, type: !28)
!101 = !DILocation(line: 177, column: 5, scope: !98)
!102 = !DILocation(line: 177, scope: !98)
!103 = !DILocation(line: 178, column: 5, scope: !98)
!104 = distinct !DISubprogram(name: "sc_format_diff", linkageName: "sc_format_diff", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!105 = !DILocation(line: 181, column: 5, scope: !104)
!106 = distinct !DISubprogram(name: "sc_format_text", linkageName: "sc_format_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !107)
!107 = !{!108, !109, !110, !111, !112, !113, !114}
!108 = !DILocalVariable(name: "out", scope: !106, file: !1, line: 184, type: !28)
!109 = !DILocalVariable(name: "i", scope: !106, file: !1, line: 185, type: !28)
!110 = !DILocalVariable(name: "r", scope: !106, file: !1, line: 187, type: !28)
!111 = !DILocalVariable(name: "line", scope: !106, file: !1, line: 188, type: !28)
!112 = !DILocalVariable(name: "j", scope: !106, file: !1, line: 194, type: !28)
!113 = !DILocalVariable(name: "d", scope: !106, file: !1, line: 196, type: !28)
!114 = !DILocalVariable(name: "dl", scope: !106, file: !1, line: 197, type: !28)
!115 = !DILocation(line: 184, column: 5, scope: !106)
!116 = !DILocation(line: 184, scope: !106)
!117 = !DILocation(line: 185, column: 5, scope: !106)
!118 = !DILocation(line: 185, scope: !106)
!119 = !DILocation(line: 186, column: 5, scope: !106)
!120 = !DILocation(line: 187, column: 9, scope: !106)
!121 = !DILocation(line: 187, scope: !106)
!122 = !DILocation(line: 188, column: 9, scope: !106)
!123 = !DILocation(line: 188, scope: !106)
!124 = !DILocation(line: 189, column: 13, scope: !106)
!125 = !DILocation(line: 190, column: 11, scope: !106)
!126 = !DILocation(line: 193, column: 13, scope: !106)
!127 = !DILocation(line: 194, column: 9, scope: !106)
!128 = !DILocation(line: 194, scope: !106)
!129 = !DILocation(line: 195, column: 9, scope: !106)
!130 = !DILocation(line: 199, column: 15, scope: !106)
!131 = !DILocation(line: 202, column: 5, scope: !106)
!132 = !DILocation(line: 196, column: 13, scope: !106)
!133 = !DILocation(line: 196, scope: !106)
!134 = !DILocation(line: 197, column: 13, scope: !106)
!135 = !DILocation(line: 197, scope: !106)
!136 = !DILocation(line: 198, column: 17, scope: !106)
!137 = distinct !DISubprogram(name: "sc_format_json", linkageName: "sc_format_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !138)
!138 = !{!139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152}
!139 = !DILocalVariable(name: "lb", scope: !137, file: !1, line: 205, type: !28)
!140 = !DILocalVariable(name: "rb", scope: !137, file: !1, line: 206, type: !28)
!141 = !DILocalVariable(name: "q", scope: !137, file: !1, line: 207, type: !28)
!142 = !DILocalVariable(name: "out", scope: !137, file: !1, line: 210, type: !28)
!143 = !DILocalVariable(name: "i", scope: !137, file: !1, line: 211, type: !28)
!144 = !DILocalVariable(name: "r", scope: !137, file: !1, line: 213, type: !28)
!145 = !DILocalVariable(name: "esc_name", scope: !137, file: !1, line: 214, type: !28)
!146 = !DILocalVariable(name: "esc_msg", scope: !137, file: !1, line: 215, type: !28)
!147 = !DILocalVariable(name: "sn", scope: !137, file: !1, line: 216, type: !28)
!148 = !DILocalVariable(name: "j", scope: !137, file: !1, line: 222, type: !28)
!149 = !DILocalVariable(name: "d", scope: !137, file: !1, line: 224, type: !28)
!150 = !DILocalVariable(name: "esc_dep", scope: !137, file: !1, line: 225, type: !28)
!151 = !DILocalVariable(name: "esc_old", scope: !137, file: !1, line: 226, type: !28)
!152 = !DILocalVariable(name: "esc_new", scope: !137, file: !1, line: 227, type: !28)
!153 = !DILocation(line: 205, column: 5, scope: !137)
!154 = !DILocation(line: 205, scope: !137)
!155 = !DILocation(line: 206, column: 5, scope: !137)
!156 = !DILocation(line: 206, scope: !137)
!157 = !DILocation(line: 207, column: 5, scope: !137)
!158 = !DILocation(line: 207, scope: !137)
!159 = !DILocation(line: 210, column: 5, scope: !137)
!160 = !DILocation(line: 210, scope: !137)
!161 = !DILocation(line: 211, column: 5, scope: !137)
!162 = !DILocation(line: 211, scope: !137)
!163 = !DILocation(line: 212, column: 5, scope: !137)
!164 = !DILocation(line: 213, column: 9, scope: !137)
!165 = !DILocation(line: 213, scope: !137)
!166 = !DILocation(line: 214, column: 9, scope: !137)
!167 = !DILocation(line: 214, scope: !137)
!168 = !DILocation(line: 215, column: 9, scope: !137)
!169 = !DILocation(line: 215, scope: !137)
!170 = !DILocation(line: 216, column: 9, scope: !137)
!171 = !DILocation(line: 216, scope: !137)
!172 = !DILocation(line: 221, column: 9, scope: !137)
!173 = !DILocation(line: 222, column: 5, scope: !137)
!174 = !DILocation(line: 222, scope: !137)
!175 = !DILocation(line: 223, column: 5, scope: !137)
!176 = !DILocation(line: 217, column: 24, scope: !137)
!177 = !DILocation(line: 218, column: 13, scope: !137)
!178 = !DILocation(line: 219, column: 11, scope: !137)
!179 = !DILocation(line: 224, column: 9, scope: !137)
!180 = !DILocation(line: 224, scope: !137)
!181 = !DILocation(line: 225, column: 9, scope: !137)
!182 = !DILocation(line: 225, scope: !137)
!183 = !DILocation(line: 226, column: 9, scope: !137)
!184 = !DILocation(line: 226, scope: !137)
!185 = !DILocation(line: 227, column: 9, scope: !137)
!186 = !DILocation(line: 227, scope: !137)
!187 = !DILocation(line: 232, column: 9, scope: !137)
!188 = !DILocation(line: 233, column: 5, scope: !137)
!189 = !DILocation(line: 228, column: 24, scope: !137)
!190 = !DILocation(line: 229, column: 13, scope: !137)
!191 = !DILocation(line: 230, column: 11, scope: !137)
!192 = distinct !DISubprogram(name: "validate_supply_chain_config", linkageName: "validate_supply_chain_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!193 = !DILocation(line: 237, column: 9, scope: !192)
!194 = !DILocation(line: 240, column: 9, scope: !192)
!195 = !DILocation(line: 242, column: 5, scope: !192)

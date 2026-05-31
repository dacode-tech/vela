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
@.vstr.32 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"[\00" }>
@.vstr.33 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c"] \00" }>
@.vstr.34 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.35 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.36 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c" -> \00" }>
@.vstr.37 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c" (+\00" }>
@.vstr.38 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" -\00" }>
@.vstr.39 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c" ~\00" }>
@.vstr.40 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c", risk: \00" }>
@.vstr.41 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c")\00" }>
@.vstr.42 = internal constant <{ i64, [22 x i8] }> <{ i64 21, [22 x i8] c"Supply Chain Report: \00" }>
@.vstr.43 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c" deps, \00" }>
@.vstr.44 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c" ok, \00" }>
@.vstr.45 = internal constant <{ i64, [10 x i8] }> <{ i64 9, [10 x i8] c" failed, \00" }>
@.vstr.46 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c" blocked\00" }>
@.vstr.47 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A  \00" }>
@.vstr.48 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"\0ADiffs:\00" }>
@.vstr.49 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A  \00" }>
@.vstr.50 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"{\00" }>
@.vstr.51 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"}\00" }>
@.vstr.52 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"\0A\22\0A\00" }>
@.vstr.53 = internal constant <{ i64, [11 x i8] }> <{ i64 10, [11 x i8] c"total_deps\00" }>
@.vstr.54 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.55 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.56 = internal constant <{ i64, [9 x i8] }> <{ i64 8, [9 x i8] c"verified\00" }>
@.vstr.57 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.58 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.59 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"failed\00" }>
@.vstr.60 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.61 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.62 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"blocked\00" }>
@.vstr.63 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.64 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.65 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"results\00" }>
@.vstr.66 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.67 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.68 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"dep\00" }>
@.vstr.69 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.70 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.71 = internal constant <{ i64, [7 x i8] }> <{ i64 6, [7 x i8] c"status\00" }>
@.vstr.72 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.73 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.74 = internal constant <{ i64, [8 x i8] }> <{ i64 7, [8 x i8] c"message\00" }>
@.vstr.75 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.76 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"], \00" }>
@.vstr.77 = internal constant <{ i64, [6 x i8] }> <{ i64 5, [6 x i8] c"diffs\00" }>
@.vstr.78 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c": [\00" }>
@.vstr.79 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.80 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"dep\00" }>
@.vstr.81 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.82 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.83 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"old\00" }>
@.vstr.84 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.85 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.86 = internal constant <{ i64, [4 x i8] }> <{ i64 3, [4 x i8] c"new\00" }>
@.vstr.87 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.88 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c", \00" }>
@.vstr.89 = internal constant <{ i64, [5 x i8] }> <{ i64 4, [5 x i8] c"risk\00" }>
@.vstr.90 = internal constant <{ i64, [3 x i8] }> <{ i64 2, [3 x i8] c": \00" }>
@.vstr.91 = internal constant <{ i64, [15 x i8] }> <{ i64 14, [15 x i8] c"{d.risk_score}\00" }>
@.vstr.92 = internal constant <{ i64, [2 x i8] }> <{ i64 1, [2 x i8] c"]\00" }>
@.vstr.93 = internal constant <{ i64, [41 x i8] }> <{ i64 40, [41 x i8] c"max_dependency_age_days must be positive\00" }>
@.vstr.94 = internal constant <{ i64, [49 x i8] }> <{ i64 48, [49 x i8] c"at least one verification method must be enabled\00" }>
@.vstr.95 = internal constant <{ i64, [1 x i8] }> zeroinitializer

declare i64 @println(i64)

define i64 @SupplyChainConfig.__field_get_verify_checksums(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %verify_checksums = load i64, ptr %f.ptr, align 8
  ret i64 %verify_checksums
}

define i64 @SupplyChainConfig.__field_set_verify_checksums(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainConfig.__field_get_verify_signatures(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %verify_signatures = load i64, ptr %f.ptr, align 8
  ret i64 %verify_signatures
}

define i64 @SupplyChainConfig.__field_set_verify_signatures(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainConfig.__field_get_check_transparency(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %check_transparency = load i64, ptr %f.ptr, align 8
  ret i64 %check_transparency
}

define i64 @SupplyChainConfig.__field_set_check_transparency(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainConfig.__field_get_allowed_registries(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %allowed_registries = load i64, ptr %f.ptr, align 8
  ret i64 %allowed_registries
}

define i64 @SupplyChainConfig.__field_set_allowed_registries(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainConfig.__field_get_max_dependency_age_days(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %max_dependency_age_days = load i64, ptr %f.ptr, align 8
  ret i64 %max_dependency_age_days
}

define i64 @SupplyChainConfig.__field_set_max_dependency_age_days(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DependencyInfo.__field_get_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %name = load i64, ptr %f.ptr, align 8
  ret i64 %name
}

define i64 @DependencyInfo.__field_set_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DependencyInfo.__field_get_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %version = load i64, ptr %f.ptr, align 8
  ret i64 %version
}

define i64 @DependencyInfo.__field_set_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DependencyInfo.__field_get_registry(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %registry = load i64, ptr %f.ptr, align 8
  ret i64 %registry
}

define i64 @DependencyInfo.__field_set_registry(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DependencyInfo.__field_get_checksum_algo(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %checksum_algo = load i64, ptr %f.ptr, align 8
  ret i64 %checksum_algo
}

define i64 @DependencyInfo.__field_set_checksum_algo(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DependencyInfo.__field_get_checksum_value(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %checksum_value = load i64, ptr %f.ptr, align 8
  ret i64 %checksum_value
}

define i64 @DependencyInfo.__field_set_checksum_value(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DependencyInfo.__field_get_signature_status(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %signature_status = load i64, ptr %f.ptr, align 8
  ret i64 %signature_status
}

define i64 @DependencyInfo.__field_set_signature_status(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DependencyInfo.__field_get_last_audit_timestamp(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %last_audit_timestamp = load i64, ptr %f.ptr, align 8
  ret i64 %last_audit_timestamp
}

define i64 @DependencyInfo.__field_set_last_audit_timestamp(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VerifyResult.__field_get_dep_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %dep_name = load i64, ptr %f.ptr, align 8
  ret i64 %dep_name
}

define i64 @VerifyResult.__field_set_dep_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VerifyResult.__field_get_status(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %status = load i64, ptr %f.ptr, align 8
  ret i64 %status
}

define i64 @VerifyResult.__field_set_status(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @VerifyResult.__field_get_message(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %message = load i64, ptr %f.ptr, align 8
  ret i64 %message
}

define i64 @VerifyResult.__field_set_message(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DiffEntry.__field_get_dep_name(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %dep_name = load i64, ptr %f.ptr, align 8
  ret i64 %dep_name
}

define i64 @DiffEntry.__field_set_dep_name(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DiffEntry.__field_get_old_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %old_version = load i64, ptr %f.ptr, align 8
  ret i64 %old_version
}

define i64 @DiffEntry.__field_set_old_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DiffEntry.__field_get_new_version(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %new_version = load i64, ptr %f.ptr, align 8
  ret i64 %new_version
}

define i64 @DiffEntry.__field_set_new_version(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DiffEntry.__field_get_added_files(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %added_files = load i64, ptr %f.ptr, align 8
  ret i64 %added_files
}

define i64 @DiffEntry.__field_set_added_files(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DiffEntry.__field_get_removed_files(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %removed_files = load i64, ptr %f.ptr, align 8
  ret i64 %removed_files
}

define i64 @DiffEntry.__field_set_removed_files(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DiffEntry.__field_get_changed_files(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %changed_files = load i64, ptr %f.ptr, align 8
  ret i64 %changed_files
}

define i64 @DiffEntry.__field_set_changed_files(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @DiffEntry.__field_get_risk_score(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  %risk_score = load i64, ptr %f.ptr, align 8
  ret i64 %risk_score
}

define i64 @DiffEntry.__field_set_risk_score(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainReport.__field_get_results(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  %results = load i64, ptr %f.ptr, align 8
  ret i64 %results
}

define i64 @SupplyChainReport.__field_set_results(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainReport.__field_get_diffs(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  %diffs = load i64, ptr %f.ptr, align 8
  ret i64 %diffs
}

define i64 @SupplyChainReport.__field_set_diffs(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainReport.__field_get_total_deps(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  %total_deps = load i64, ptr %f.ptr, align 8
  ret i64 %total_deps
}

define i64 @SupplyChainReport.__field_set_total_deps(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainReport.__field_get_verified_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  %verified_count = load i64, ptr %f.ptr, align 8
  ret i64 %verified_count
}

define i64 @SupplyChainReport.__field_set_verified_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainReport.__field_get_failed_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  %failed_count = load i64, ptr %f.ptr, align 8
  ret i64 %failed_count
}

define i64 @SupplyChainReport.__field_set_failed_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @SupplyChainReport.__field_get_blocked_count(i64 %0) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  %blocked_count = load i64, ptr %f.ptr, align 8
  ret i64 %blocked_count
}

define i64 @SupplyChainReport.__field_set_blocked_count(i64 %0, i64 %1) {
entry:
  %s.ptr = inttoptr i64 %0 to ptr
  %f.ptr = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5
  store i64 %1, ptr %f.ptr, align 8
  ret i64 0
}

define i64 @create_supply_chain_config() !dbg !2 {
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
  ret i64 %struct.i64, !dbg !5
}

declare noalias ptr @malloc(i32)

declare i64 @List.new()

define i64 @create_supply_chain_report() !dbg !6 {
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
  ret i64 %struct.i64, !dbg !7
}

define i64 @create_dep_info(i64 %0, i64 %1, i64 %2) !dbg !8 {
entry:
  %name = alloca i64, align 8, !dbg !7
  store i64 %0, ptr %name, align 8, !dbg !7
  %version = alloca i64, align 8, !dbg !7
  store i64 %1, ptr %version, align 8, !dbg !7
  %registry = alloca i64, align 8, !dbg !7
  store i64 %2, ptr %registry, align 8, !dbg !7
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !9
  %name1 = load i64, ptr %name, align 8, !dbg !9, !tbaa !10
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !9
  store i64 %name1, ptr %field, align 8, !dbg !9
  %version2 = load i64, ptr %version, align 8, !dbg !9, !tbaa !10
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !9
  store i64 %version2, ptr %field3, align 8, !dbg !9
  %registry4 = load i64, ptr %registry, align 8, !dbg !9, !tbaa !10
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !9
  store i64 %registry4, ptr %field5, align 8, !dbg !9
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !9
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr, i32 0, i32 1) to i64), ptr %field6, align 8, !dbg !9
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !9
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.1, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !9
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !9
  store i64 0, ptr %field8, align 8, !dbg !9
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !9
  store i64 0, ptr %field9, align 8, !dbg !9
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !9
  ret i64 %struct.i64, !dbg !9
}

define i64 @create_diff_entry(i64 %0, i64 %1, i64 %2) !dbg !14 {
entry:
  %name = alloca i64, align 8, !dbg !9
  store i64 %0, ptr %name, align 8, !dbg !9
  %old_ver = alloca i64, align 8, !dbg !9
  store i64 %1, ptr %old_ver, align 8, !dbg !9
  %new_ver = alloca i64, align 8, !dbg !9
  store i64 %2, ptr %new_ver, align 8, !dbg !9
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64, i64, i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !15
  %name1 = load i64, ptr %name, align 8, !dbg !15, !tbaa !10
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !15
  store i64 %name1, ptr %field, align 8, !dbg !15
  %old_ver2 = load i64, ptr %old_ver, align 8, !dbg !15, !tbaa !10
  %field3 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !15
  store i64 %old_ver2, ptr %field3, align 8, !dbg !15
  %new_ver4 = load i64, ptr %new_ver, align 8, !dbg !15, !tbaa !10
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !15
  store i64 %new_ver4, ptr %field5, align 8, !dbg !15
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 3, !dbg !15
  store i64 0, ptr %field6, align 8, !dbg !15
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 4, !dbg !15
  store i64 0, ptr %field7, align 8, !dbg !15
  %field8 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 5, !dbg !15
  store i64 0, ptr %field8, align 8, !dbg !15
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %struct, i32 0, i32 6, !dbg !15
  store i64 0, ptr %field9, align 8, !dbg !15
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !15
  ret i64 %struct.i64, !dbg !15
}

define i64 @sc_status_name(i64 %0) !dbg !16 {
entry:
  %status = alloca i64, align 8, !dbg !15
  store i64 %0, ptr %status, align 8, !dbg !15
  %status1 = load i64, ptr %status, align 8, !dbg !15, !tbaa !10
  %eq = icmp eq i64 %status1, 0, !dbg !15
  %eq.i64 = zext i1 %eq to i64, !dbg !15
  %cond = trunc i64 %eq.i64 to i1, !dbg !15
  br i1 %cond, label %then, label %else, !dbg !15

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.2, i32 0, i32 1) to i64), !dbg !17

else:                                             ; preds = %entry
  br label %merge, !dbg !17

merge:                                            ; preds = %else
  %status2 = load i64, ptr %status, align 8, !dbg !17, !tbaa !10
  %eq3 = icmp eq i64 %status2, 1, !dbg !17
  %eq.i644 = zext i1 %eq3 to i64, !dbg !17
  %cond5 = trunc i64 %eq.i644 to i1, !dbg !17
  br i1 %cond5, label %then6, label %else7, !dbg !17

then6:                                            ; preds = %merge
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.3, i32 0, i32 1) to i64), !dbg !18

else7:                                            ; preds = %merge
  br label %merge8, !dbg !18

merge8:                                           ; preds = %else7
  %status9 = load i64, ptr %status, align 8, !dbg !18, !tbaa !10
  %eq10 = icmp eq i64 %status9, 2, !dbg !18
  %eq.i6411 = zext i1 %eq10 to i64, !dbg !18
  %cond12 = trunc i64 %eq.i6411 to i1, !dbg !18
  br i1 %cond12, label %then13, label %else14, !dbg !18

then13:                                           ; preds = %merge8
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.4, i32 0, i32 1) to i64), !dbg !19

else14:                                           ; preds = %merge8
  br label %merge15, !dbg !19

merge15:                                          ; preds = %else14
  %status16 = load i64, ptr %status, align 8, !dbg !19, !tbaa !10
  %eq17 = icmp eq i64 %status16, 3, !dbg !19
  %eq.i6418 = zext i1 %eq17 to i64, !dbg !19
  %cond19 = trunc i64 %eq.i6418 to i1, !dbg !19
  br i1 %cond19, label %then20, label %else21, !dbg !19

then20:                                           ; preds = %merge15
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.5, i32 0, i32 1) to i64), !dbg !20

else21:                                           ; preds = %merge15
  br label %merge22, !dbg !20

merge22:                                          ; preds = %else21
  %status23 = load i64, ptr %status, align 8, !dbg !20, !tbaa !10
  %eq24 = icmp eq i64 %status23, 4, !dbg !20
  %eq.i6425 = zext i1 %eq24 to i64, !dbg !20
  %cond26 = trunc i64 %eq.i6425 to i1, !dbg !20
  br i1 %cond26, label %then27, label %else28, !dbg !20

then27:                                           ; preds = %merge22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [17 x i8] }>, ptr @.vstr.6, i32 0, i32 1) to i64), !dbg !21

else28:                                           ; preds = %merge22
  br label %merge29, !dbg !21

merge29:                                          ; preds = %else28
  %status30 = load i64, ptr %status, align 8, !dbg !21, !tbaa !10
  %eq31 = icmp eq i64 %status30, 5, !dbg !21
  %eq.i6432 = zext i1 %eq31 to i64, !dbg !21
  %cond33 = trunc i64 %eq.i6432 to i1, !dbg !21
  br i1 %cond33, label %then34, label %else35, !dbg !21

then34:                                           ; preds = %merge29
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.7, i32 0, i32 1) to i64), !dbg !22

else35:                                           ; preds = %merge29
  br label %merge36, !dbg !22

merge36:                                          ; preds = %else35
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.8, i32 0, i32 1) to i64), !dbg !23
}

define i64 @verify_checksum(i64 %0, i64 %1, i64 %2) !dbg !24 {
entry:
  %dep = alloca i64, align 8, !dbg !23
  store i64 %0, ptr %dep, align 8, !dbg !23
  %expected_algo = alloca i64, align 8, !dbg !23
  store i64 %1, ptr %expected_algo, align 8, !dbg !23
  %expected_hash = alloca i64, align 8, !dbg !23
  store i64 %2, ptr %expected_hash, align 8, !dbg !23
  %dep1 = load i64, ptr %dep, align 8, !dbg !23, !tbaa !10
  %s.ptr = inttoptr i64 %dep1 to ptr, !dbg !23
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !23
  %checksum_algo = load i64, ptr %field, align 8, !dbg !23
  %call = call i64 @len(i64 %checksum_algo), !dbg !23
  %eq = icmp eq i64 %call, 0, !dbg !23
  %eq.i64 = zext i1 %eq to i64, !dbg !23
  %or.l = trunc i64 %eq.i64 to i1, !dbg !23
  br i1 %or.l, label %or.merge, label %or.rhs, !dbg !23

or.rhs:                                           ; preds = %entry
  %dep2 = load i64, ptr %dep, align 8, !dbg !23, !tbaa !10
  %s.ptr3 = inttoptr i64 %dep2 to ptr, !dbg !23
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 4, !dbg !23
  %checksum_value = load i64, ptr %field4, align 8, !dbg !23
  %call5 = call i64 @len(i64 %checksum_value), !dbg !23
  %eq6 = icmp eq i64 %call5, 0, !dbg !23
  %eq.i647 = zext i1 %eq6 to i64, !dbg !23
  br label %or.merge, !dbg !23

or.merge:                                         ; preds = %or.rhs, %entry
  %or = phi i64 [ 1, %entry ], [ %eq.i647, %or.rhs ], !dbg !23
  %cond = trunc i64 %or to i1, !dbg !23
  br i1 %cond, label %then, label %else, !dbg !23

then:                                             ; preds = %or.merge
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !25
  %dep8 = load i64, ptr %dep, align 8, !dbg !25, !tbaa !10
  %s.ptr9 = inttoptr i64 %dep8 to ptr, !dbg !25
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 0, !dbg !25
  %name = load i64, ptr %field10, align 8, !dbg !25
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !25
  store i64 %name, ptr %field11, align 8, !dbg !25
  %field12 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !25
  store i64 2, ptr %field12, align 8, !dbg !25
  %dep13 = load i64, ptr %dep, align 8, !dbg !25, !tbaa !10
  %s.ptr14 = inttoptr i64 %dep13 to ptr, !dbg !25
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 0, !dbg !25
  %name16 = load i64, ptr %field15, align 8, !dbg !25
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [27 x i8] }>, ptr @.vstr.9, i32 0, i32 1) to i64), i64 %name16), !dbg !25
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !25
  store i64 %concat, ptr %field17, align 8, !dbg !25
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !25
  ret i64 %struct.i64, !dbg !25

else:                                             ; preds = %or.merge
  br label %merge, !dbg !25

merge:                                            ; preds = %else
  %dep18 = load i64, ptr %dep, align 8, !dbg !25, !tbaa !10
  %s.ptr19 = inttoptr i64 %dep18 to ptr, !dbg !25
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !25
  %checksum_algo21 = load i64, ptr %field20, align 8, !dbg !25
  %expected_algo22 = load i64, ptr %expected_algo, align 8, !dbg !25, !tbaa !10
  %streq = call i64 @str_eq(i64 %checksum_algo21, i64 %expected_algo22), !dbg !25
  %strne.cmp = icmp eq i64 %streq, 0, !dbg !25
  %strne = zext i1 %strne.cmp to i64, !dbg !25
  %cond23 = trunc i64 %strne to i1, !dbg !25
  br i1 %cond23, label %then24, label %else25, !dbg !25

then24:                                           ; preds = %merge
  %struct27 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !26
  %dep28 = load i64, ptr %dep, align 8, !dbg !26, !tbaa !10
  %s.ptr29 = inttoptr i64 %dep28 to ptr, !dbg !26
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !26
  %name31 = load i64, ptr %field30, align 8, !dbg !26
  %field32 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct27, i32 0, i32 0, !dbg !26
  store i64 %name31, ptr %field32, align 8, !dbg !26
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct27, i32 0, i32 1, !dbg !26
  store i64 1, ptr %field33, align 8, !dbg !26
  %expected_algo34 = load i64, ptr %expected_algo, align 8, !dbg !26, !tbaa !10
  %concat35 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [30 x i8] }>, ptr @.vstr.10, i32 0, i32 1) to i64), i64 %expected_algo34), !dbg !26
  %concat36 = call i64 @__vela_string_concat(i64 %concat35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.11, i32 0, i32 1) to i64)), !dbg !26
  %dep37 = load i64, ptr %dep, align 8, !dbg !26, !tbaa !10
  %s.ptr38 = inttoptr i64 %dep37 to ptr, !dbg !26
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 3, !dbg !26
  %checksum_algo40 = load i64, ptr %field39, align 8, !dbg !26
  %concat41 = call i64 @__vela_string_concat(i64 %concat36, i64 %checksum_algo40), !dbg !26
  %field42 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct27, i32 0, i32 2, !dbg !26
  store i64 %concat41, ptr %field42, align 8, !dbg !26
  %struct.i6443 = ptrtoint ptr %struct27 to i64, !dbg !26
  ret i64 %struct.i6443, !dbg !26

else25:                                           ; preds = %merge
  br label %merge26, !dbg !26

merge26:                                          ; preds = %else25
  %dep44 = load i64, ptr %dep, align 8, !dbg !26, !tbaa !10
  %s.ptr45 = inttoptr i64 %dep44 to ptr, !dbg !26
  %field46 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr45, i32 0, i32 4, !dbg !26
  %checksum_value47 = load i64, ptr %field46, align 8, !dbg !26
  %expected_hash48 = load i64, ptr %expected_hash, align 8, !dbg !26, !tbaa !10
  %streq49 = call i64 @str_eq(i64 %checksum_value47, i64 %expected_hash48), !dbg !26
  %strne.cmp50 = icmp eq i64 %streq49, 0, !dbg !26
  %strne51 = zext i1 %strne.cmp50 to i64, !dbg !26
  %cond52 = trunc i64 %strne51 to i1, !dbg !26
  br i1 %cond52, label %then53, label %else54, !dbg !26

then53:                                           ; preds = %merge26
  %struct56 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !27
  %dep57 = load i64, ptr %dep, align 8, !dbg !27, !tbaa !10
  %s.ptr58 = inttoptr i64 %dep57 to ptr, !dbg !27
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 0, !dbg !27
  %name60 = load i64, ptr %field59, align 8, !dbg !27
  %field61 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct56, i32 0, i32 0, !dbg !27
  store i64 %name60, ptr %field61, align 8, !dbg !27
  %field62 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct56, i32 0, i32 1, !dbg !27
  store i64 1, ptr %field62, align 8, !dbg !27
  %dep63 = load i64, ptr %dep, align 8, !dbg !27, !tbaa !10
  %s.ptr64 = inttoptr i64 %dep63 to ptr, !dbg !27
  %field65 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr64, i32 0, i32 0, !dbg !27
  %name66 = load i64, ptr %field65, align 8, !dbg !27
  %concat67 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.12, i32 0, i32 1) to i64), i64 %name66), !dbg !27
  %field68 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct56, i32 0, i32 2, !dbg !27
  store i64 %concat67, ptr %field68, align 8, !dbg !27
  %struct.i6469 = ptrtoint ptr %struct56 to i64, !dbg !27
  ret i64 %struct.i6469, !dbg !27

else54:                                           ; preds = %merge26
  br label %merge55, !dbg !27

merge55:                                          ; preds = %else54
  %struct70 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !28
  %dep71 = load i64, ptr %dep, align 8, !dbg !28, !tbaa !10
  %s.ptr72 = inttoptr i64 %dep71 to ptr, !dbg !28
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 0, !dbg !28
  %name74 = load i64, ptr %field73, align 8, !dbg !28
  %field75 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct70, i32 0, i32 0, !dbg !28
  store i64 %name74, ptr %field75, align 8, !dbg !28
  %field76 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct70, i32 0, i32 1, !dbg !28
  store i64 0, ptr %field76, align 8, !dbg !28
  %dep77 = load i64, ptr %dep, align 8, !dbg !28, !tbaa !10
  %s.ptr78 = inttoptr i64 %dep77 to ptr, !dbg !28
  %field79 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr78, i32 0, i32 0, !dbg !28
  %name80 = load i64, ptr %field79, align 8, !dbg !28
  %concat81 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.13, i32 0, i32 1) to i64), i64 %name80), !dbg !28
  %field82 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct70, i32 0, i32 2, !dbg !28
  store i64 %concat81, ptr %field82, align 8, !dbg !28
  %struct.i6483 = ptrtoint ptr %struct70 to i64, !dbg !28
  ret i64 %struct.i6483, !dbg !28
}

declare i64 @len(i64)

declare i64 @__vela_string_concat(i64, i64)

declare i64 @str_eq(i64, i64)

define i64 @verify_registry(i64 %0, i64 %1) !dbg !29 {
entry:
  %dep = alloca i64, align 8, !dbg !28
  store i64 %0, ptr %dep, align 8, !dbg !28
  %config = alloca i64, align 8, !dbg !28
  store i64 %1, ptr %config, align 8, !dbg !28
  %config1 = load i64, ptr %config, align 8, !dbg !28, !tbaa !10
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !28
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 3, !dbg !28
  %allowed_registries = load i64, ptr %field, align 8, !dbg !28
  %call = call i64 @List.len(i64 %allowed_registries), !dbg !28
  %eq = icmp eq i64 %call, 0, !dbg !28
  %eq.i64 = zext i1 %eq to i64, !dbg !28
  %cond = trunc i64 %eq.i64 to i1, !dbg !28
  br i1 %cond, label %then, label %else, !dbg !28

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !33
  %dep2 = load i64, ptr %dep, align 8, !dbg !33, !tbaa !10
  %s.ptr3 = inttoptr i64 %dep2 to ptr, !dbg !33
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !33
  %name = load i64, ptr %field4, align 8, !dbg !33
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !33
  store i64 %name, ptr %field5, align 8, !dbg !33
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !33
  store i64 0, ptr %field6, align 8, !dbg !33
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !33
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [36 x i8] }>, ptr @.vstr.14, i32 0, i32 1) to i64), ptr %field7, align 8, !dbg !33
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !33
  ret i64 %struct.i64, !dbg !33

else:                                             ; preds = %entry
  br label %merge, !dbg !33

merge:                                            ; preds = %else
  %i = alloca i64, align 8, !dbg !34
  store i64 0, ptr %i, align 8, !dbg !34, !tbaa !10
    #dbg_declare(ptr %i, !31, !DIExpression(), !35)
  br label %while.cond, !dbg !36

while.cond:                                       ; preds = %merge27, %merge
  %i8 = load i64, ptr %i, align 8, !dbg !36, !tbaa !10
  %config9 = load i64, ptr %config, align 8, !dbg !36, !tbaa !10
  %s.ptr10 = inttoptr i64 %config9 to ptr, !dbg !36
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 3, !dbg !36
  %allowed_registries12 = load i64, ptr %field11, align 8, !dbg !36
  %call13 = call i64 @List.len(i64 %allowed_registries12), !dbg !36
  %lt = icmp slt i64 %i8, %call13, !dbg !36
  %lt.i64 = zext i1 %lt to i64, !dbg !36
  %cond14 = trunc i64 %lt.i64 to i1, !dbg !36
  br i1 %cond14, label %while.body, label %while.end, !dbg !36

while.body:                                       ; preds = %while.cond
  %dep15 = load i64, ptr %dep, align 8, !dbg !36, !tbaa !10
  %s.ptr16 = inttoptr i64 %dep15 to ptr, !dbg !36
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 2, !dbg !36
  %registry = load i64, ptr %field17, align 8, !dbg !36
  %config18 = load i64, ptr %config, align 8, !dbg !36, !tbaa !10
  %s.ptr19 = inttoptr i64 %config18 to ptr, !dbg !36
  %field20 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr19, i32 0, i32 3, !dbg !36
  %allowed_registries21 = load i64, ptr %field20, align 8, !dbg !36
  %i22 = load i64, ptr %i, align 8, !dbg !36, !tbaa !10
  %call23 = call i64 @List.get(i64 %allowed_registries21, i64 %i22), !dbg !36
  %streq = call i64 @str_eq(i64 %registry, i64 %call23), !dbg !36
  %cond24 = trunc i64 %streq to i1, !dbg !36
  br i1 %cond24, label %then25, label %else26, !dbg !36

while.end:                                        ; preds = %while.cond
  %struct42 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !37
  %dep43 = load i64, ptr %dep, align 8, !dbg !37, !tbaa !10
  %s.ptr44 = inttoptr i64 %dep43 to ptr, !dbg !37
  %field45 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr44, i32 0, i32 0, !dbg !37
  %name46 = load i64, ptr %field45, align 8, !dbg !37
  %field47 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct42, i32 0, i32 0, !dbg !37
  store i64 %name46, ptr %field47, align 8, !dbg !37
  %field48 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct42, i32 0, i32 1, !dbg !37
  store i64 4, ptr %field48, align 8, !dbg !37
  %dep49 = load i64, ptr %dep, align 8, !dbg !37, !tbaa !10
  %s.ptr50 = inttoptr i64 %dep49 to ptr, !dbg !37
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 2, !dbg !37
  %registry52 = load i64, ptr %field51, align 8, !dbg !37
  %concat53 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.16, i32 0, i32 1) to i64), i64 %registry52), !dbg !37
  %field54 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct42, i32 0, i32 2, !dbg !37
  store i64 %concat53, ptr %field54, align 8, !dbg !37
  %struct.i6455 = ptrtoint ptr %struct42 to i64, !dbg !37
  ret i64 %struct.i6455, !dbg !37

then25:                                           ; preds = %while.body
  %struct28 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !38
  %dep29 = load i64, ptr %dep, align 8, !dbg !38, !tbaa !10
  %s.ptr30 = inttoptr i64 %dep29 to ptr, !dbg !38
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !38
  %name32 = load i64, ptr %field31, align 8, !dbg !38
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 0, !dbg !38
  store i64 %name32, ptr %field33, align 8, !dbg !38
  %field34 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 1, !dbg !38
  store i64 0, ptr %field34, align 8, !dbg !38
  %dep35 = load i64, ptr %dep, align 8, !dbg !38, !tbaa !10
  %s.ptr36 = inttoptr i64 %dep35 to ptr, !dbg !38
  %field37 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr36, i32 0, i32 2, !dbg !38
  %registry38 = load i64, ptr %field37, align 8, !dbg !38
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [19 x i8] }>, ptr @.vstr.15, i32 0, i32 1) to i64), i64 %registry38), !dbg !38
  %field39 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct28, i32 0, i32 2, !dbg !38
  store i64 %concat, ptr %field39, align 8, !dbg !38
  %struct.i6440 = ptrtoint ptr %struct28 to i64, !dbg !38
  ret i64 %struct.i6440, !dbg !38

else26:                                           ; preds = %while.body
  br label %merge27, !dbg !38

merge27:                                          ; preds = %else26
  %i41 = load i64, ptr %i, align 8, !dbg !39, !tbaa !10
  %add = add i64 %i41, 1, !dbg !39
  store i64 %add, ptr %i, align 8, !dbg !39, !tbaa !10
  br label %while.cond, !dbg !39
}

declare i64 @List.len(i64)

declare i64 @List.get(i64, i64)

define i64 @verify_signature_status(i64 %0) !dbg !40 {
entry:
  %dep = alloca i64, align 8, !dbg !37
  store i64 %0, ptr %dep, align 8, !dbg !37
  %dep1 = load i64, ptr %dep, align 8, !dbg !37, !tbaa !10
  %s.ptr = inttoptr i64 %dep1 to ptr, !dbg !37
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !37
  %signature_status = load i64, ptr %field, align 8, !dbg !37
  %eq = icmp eq i64 %signature_status, 0, !dbg !37
  %eq.i64 = zext i1 %eq to i64, !dbg !37
  %cond = trunc i64 %eq.i64 to i1, !dbg !37
  br i1 %cond, label %then, label %else, !dbg !37

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !41
  %dep2 = load i64, ptr %dep, align 8, !dbg !41, !tbaa !10
  %s.ptr3 = inttoptr i64 %dep2 to ptr, !dbg !41
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !41
  %name = load i64, ptr %field4, align 8, !dbg !41
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !41
  store i64 %name, ptr %field5, align 8, !dbg !41
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !41
  store i64 2, ptr %field6, align 8, !dbg !41
  %dep7 = load i64, ptr %dep, align 8, !dbg !41, !tbaa !10
  %s.ptr8 = inttoptr i64 %dep7 to ptr, !dbg !41
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !41
  %name10 = load i64, ptr %field9, align 8, !dbg !41
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.17, i32 0, i32 1) to i64), i64 %name10), !dbg !41
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !41
  store i64 %concat, ptr %field11, align 8, !dbg !41
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !41
  ret i64 %struct.i64, !dbg !41

else:                                             ; preds = %entry
  br label %merge, !dbg !41

merge:                                            ; preds = %else
  %dep12 = load i64, ptr %dep, align 8, !dbg !41, !tbaa !10
  %s.ptr13 = inttoptr i64 %dep12 to ptr, !dbg !41
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 5, !dbg !41
  %signature_status15 = load i64, ptr %field14, align 8, !dbg !41
  %eq16 = icmp eq i64 %signature_status15, 1, !dbg !41
  %eq.i6417 = zext i1 %eq16 to i64, !dbg !41
  %cond18 = trunc i64 %eq.i6417 to i1, !dbg !41
  br i1 %cond18, label %then19, label %else20, !dbg !41

then19:                                           ; preds = %merge
  %struct22 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !42
  %dep23 = load i64, ptr %dep, align 8, !dbg !42, !tbaa !10
  %s.ptr24 = inttoptr i64 %dep23 to ptr, !dbg !42
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 0, !dbg !42
  %name26 = load i64, ptr %field25, align 8, !dbg !42
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct22, i32 0, i32 0, !dbg !42
  store i64 %name26, ptr %field27, align 8, !dbg !42
  %field28 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct22, i32 0, i32 1, !dbg !42
  store i64 0, ptr %field28, align 8, !dbg !42
  %dep29 = load i64, ptr %dep, align 8, !dbg !42, !tbaa !10
  %s.ptr30 = inttoptr i64 %dep29 to ptr, !dbg !42
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 0, !dbg !42
  %name32 = load i64, ptr %field31, align 8, !dbg !42
  %concat33 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [21 x i8] }>, ptr @.vstr.18, i32 0, i32 1) to i64), i64 %name32), !dbg !42
  %field34 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct22, i32 0, i32 2, !dbg !42
  store i64 %concat33, ptr %field34, align 8, !dbg !42
  %struct.i6435 = ptrtoint ptr %struct22 to i64, !dbg !42
  ret i64 %struct.i6435, !dbg !42

else20:                                           ; preds = %merge
  br label %merge21, !dbg !42

merge21:                                          ; preds = %else20
  %dep36 = load i64, ptr %dep, align 8, !dbg !42, !tbaa !10
  %s.ptr37 = inttoptr i64 %dep36 to ptr, !dbg !42
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 5, !dbg !42
  %signature_status39 = load i64, ptr %field38, align 8, !dbg !42
  %eq40 = icmp eq i64 %signature_status39, 2, !dbg !42
  %eq.i6441 = zext i1 %eq40 to i64, !dbg !42
  %cond42 = trunc i64 %eq.i6441 to i1, !dbg !42
  br i1 %cond42, label %then43, label %else44, !dbg !42

then43:                                           ; preds = %merge21
  %struct46 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !43
  %dep47 = load i64, ptr %dep, align 8, !dbg !43, !tbaa !10
  %s.ptr48 = inttoptr i64 %dep47 to ptr, !dbg !43
  %field49 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr48, i32 0, i32 0, !dbg !43
  %name50 = load i64, ptr %field49, align 8, !dbg !43
  %field51 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct46, i32 0, i32 0, !dbg !43
  store i64 %name50, ptr %field51, align 8, !dbg !43
  %field52 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct46, i32 0, i32 1, !dbg !43
  store i64 3, ptr %field52, align 8, !dbg !43
  %dep53 = load i64, ptr %dep, align 8, !dbg !43, !tbaa !10
  %s.ptr54 = inttoptr i64 %dep53 to ptr, !dbg !43
  %field55 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr54, i32 0, i32 0, !dbg !43
  %name56 = load i64, ptr %field55, align 8, !dbg !43
  %concat57 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.19, i32 0, i32 1) to i64), i64 %name56), !dbg !43
  %field58 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct46, i32 0, i32 2, !dbg !43
  store i64 %concat57, ptr %field58, align 8, !dbg !43
  %struct.i6459 = ptrtoint ptr %struct46 to i64, !dbg !43
  ret i64 %struct.i6459, !dbg !43

else44:                                           ; preds = %merge21
  br label %merge45, !dbg !43

merge45:                                          ; preds = %else44
  %struct60 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !44
  %dep61 = load i64, ptr %dep, align 8, !dbg !44, !tbaa !10
  %s.ptr62 = inttoptr i64 %dep61 to ptr, !dbg !44
  %field63 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr62, i32 0, i32 0, !dbg !44
  %name64 = load i64, ptr %field63, align 8, !dbg !44
  %field65 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct60, i32 0, i32 0, !dbg !44
  store i64 %name64, ptr %field65, align 8, !dbg !44
  %field66 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct60, i32 0, i32 1, !dbg !44
  store i64 3, ptr %field66, align 8, !dbg !44
  %dep67 = load i64, ptr %dep, align 8, !dbg !44, !tbaa !10
  %s.ptr68 = inttoptr i64 %dep67 to ptr, !dbg !44
  %field69 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr68, i32 0, i32 0, !dbg !44
  %name70 = load i64, ptr %field69, align 8, !dbg !44
  %concat71 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.20, i32 0, i32 1) to i64), i64 %name70), !dbg !44
  %field72 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct60, i32 0, i32 2, !dbg !44
  store i64 %concat71, ptr %field72, align 8, !dbg !44
  %struct.i6473 = ptrtoint ptr %struct60 to i64, !dbg !44
  ret i64 %struct.i6473, !dbg !44
}

define i64 @check_staleness(i64 %0, i64 %1, i64 %2) !dbg !45 {
entry:
  %dep = alloca i64, align 8, !dbg !44
  store i64 %0, ptr %dep, align 8, !dbg !44
  %max_age_days = alloca i64, align 8, !dbg !44
  store i64 %1, ptr %max_age_days, align 8, !dbg !44
  %current_day = alloca i64, align 8, !dbg !44
  store i64 %2, ptr %current_day, align 8, !dbg !44
  %dep1 = load i64, ptr %dep, align 8, !dbg !44, !tbaa !10
  %s.ptr = inttoptr i64 %dep1 to ptr, !dbg !44
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 6, !dbg !44
  %last_audit_timestamp = load i64, ptr %field, align 8, !dbg !44
  %eq = icmp eq i64 %last_audit_timestamp, 0, !dbg !44
  %eq.i64 = zext i1 %eq to i64, !dbg !44
  %cond = trunc i64 %eq.i64 to i1, !dbg !44
  br i1 %cond, label %then, label %else, !dbg !44

then:                                             ; preds = %entry
  %struct = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !48
  %dep2 = load i64, ptr %dep, align 8, !dbg !48, !tbaa !10
  %s.ptr3 = inttoptr i64 %dep2 to ptr, !dbg !48
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !48
  %name = load i64, ptr %field4, align 8, !dbg !48
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 0, !dbg !48
  store i64 %name, ptr %field5, align 8, !dbg !48
  %field6 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 1, !dbg !48
  store i64 5, ptr %field6, align 8, !dbg !48
  %dep7 = load i64, ptr %dep, align 8, !dbg !48, !tbaa !10
  %s.ptr8 = inttoptr i64 %dep7 to ptr, !dbg !48
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 0, !dbg !48
  %name10 = load i64, ptr %field9, align 8, !dbg !48
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [24 x i8] }>, ptr @.vstr.21, i32 0, i32 1) to i64), i64 %name10), !dbg !48
  %field11 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct, i32 0, i32 2, !dbg !48
  store i64 %concat, ptr %field11, align 8, !dbg !48
  %struct.i64 = ptrtoint ptr %struct to i64, !dbg !48
  ret i64 %struct.i64, !dbg !48

else:                                             ; preds = %entry
  br label %merge, !dbg !48

merge:                                            ; preds = %else
  %dep12 = load i64, ptr %dep, align 8, !dbg !48, !tbaa !10
  %s.ptr13 = inttoptr i64 %dep12 to ptr, !dbg !48
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 6, !dbg !48
  %last_audit_timestamp15 = load i64, ptr %field14, align 8, !dbg !48
  %current_day16 = load i64, ptr %current_day, align 8, !dbg !48, !tbaa !10
  %gt = icmp sgt i64 %last_audit_timestamp15, %current_day16, !dbg !48
  %gt.i64 = zext i1 %gt to i64, !dbg !48
  %cond17 = trunc i64 %gt.i64 to i1, !dbg !48
  br i1 %cond17, label %then18, label %else19, !dbg !48

then18:                                           ; preds = %merge
  %struct21 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !49
  %dep22 = load i64, ptr %dep, align 8, !dbg !49, !tbaa !10
  %s.ptr23 = inttoptr i64 %dep22 to ptr, !dbg !49
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !49
  %name25 = load i64, ptr %field24, align 8, !dbg !49
  %field26 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct21, i32 0, i32 0, !dbg !49
  store i64 %name25, ptr %field26, align 8, !dbg !49
  %field27 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct21, i32 0, i32 1, !dbg !49
  store i64 5, ptr %field27, align 8, !dbg !49
  %dep28 = load i64, ptr %dep, align 8, !dbg !49, !tbaa !10
  %s.ptr29 = inttoptr i64 %dep28 to ptr, !dbg !49
  %field30 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr29, i32 0, i32 0, !dbg !49
  %name31 = load i64, ptr %field30, align 8, !dbg !49
  %concat32 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [28 x i8] }>, ptr @.vstr.22, i32 0, i32 1) to i64), i64 %name31), !dbg !49
  %field33 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct21, i32 0, i32 2, !dbg !49
  store i64 %concat32, ptr %field33, align 8, !dbg !49
  %struct.i6434 = ptrtoint ptr %struct21 to i64, !dbg !49
  ret i64 %struct.i6434, !dbg !49

else19:                                           ; preds = %merge
  br label %merge20, !dbg !49

merge20:                                          ; preds = %else19
  %current_day35 = load i64, ptr %current_day, align 8, !dbg !50, !tbaa !10
  %dep36 = load i64, ptr %dep, align 8, !dbg !50, !tbaa !10
  %s.ptr37 = inttoptr i64 %dep36 to ptr, !dbg !50
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 6, !dbg !50
  %last_audit_timestamp39 = load i64, ptr %field38, align 8, !dbg !50
  %sub = sub i64 %current_day35, %last_audit_timestamp39, !dbg !50
  %age = alloca i64, align 8, !dbg !50
  store i64 %sub, ptr %age, align 8, !dbg !50
    #dbg_declare(ptr %age, !47, !DIExpression(), !51)
  %max_age_days40 = load i64, ptr %max_age_days, align 8, !dbg !50, !tbaa !10
  %gt41 = icmp sgt i64 %sub, %max_age_days40, !dbg !50
  %gt.i6442 = zext i1 %gt41 to i64, !dbg !50
  %cond43 = trunc i64 %gt.i6442 to i1, !dbg !50
  br i1 %cond43, label %then44, label %else45, !dbg !50

then44:                                           ; preds = %merge20
  %struct47 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !52
  %dep48 = load i64, ptr %dep, align 8, !dbg !52, !tbaa !10
  %s.ptr49 = inttoptr i64 %dep48 to ptr, !dbg !52
  %field50 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr49, i32 0, i32 0, !dbg !52
  %name51 = load i64, ptr %field50, align 8, !dbg !52
  %field52 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct47, i32 0, i32 0, !dbg !52
  store i64 %name51, ptr %field52, align 8, !dbg !52
  %field53 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct47, i32 0, i32 1, !dbg !52
  store i64 5, ptr %field53, align 8, !dbg !52
  %dep54 = load i64, ptr %dep, align 8, !dbg !52, !tbaa !10
  %s.ptr55 = inttoptr i64 %dep54 to ptr, !dbg !52
  %field56 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr55, i32 0, i32 0, !dbg !52
  %name57 = load i64, ptr %field56, align 8, !dbg !52
  %concat58 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.23, i32 0, i32 1) to i64), i64 %name57), !dbg !52
  %concat59 = call i64 @__vela_string_concat(i64 %concat58, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.24, i32 0, i32 1) to i64)), !dbg !52
  %istr = call i64 @__vela_i64_to_string(i64 %sub), !dbg !52
  %concat60 = call i64 @__vela_string_concat(i64 %concat59, i64 %istr), !dbg !52
  %concat61 = call i64 @__vela_string_concat(i64 %concat60, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [23 x i8] }>, ptr @.vstr.25, i32 0, i32 1) to i64)), !dbg !52
  %field62 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct47, i32 0, i32 2, !dbg !52
  store i64 %concat61, ptr %field62, align 8, !dbg !52
  %struct.i6463 = ptrtoint ptr %struct47 to i64, !dbg !52
  ret i64 %struct.i6463, !dbg !52

else45:                                           ; preds = %merge20
  br label %merge46, !dbg !52

merge46:                                          ; preds = %else45
  %struct64 = tail call ptr @malloc(i32 ptrtoint (ptr getelementptr ({ i64, i64, i64 }, ptr null, i32 1) to i32)), !dbg !53
  %dep65 = load i64, ptr %dep, align 8, !dbg !53, !tbaa !10
  %s.ptr66 = inttoptr i64 %dep65 to ptr, !dbg !53
  %field67 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr66, i32 0, i32 0, !dbg !53
  %name68 = load i64, ptr %field67, align 8, !dbg !53
  %field69 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct64, i32 0, i32 0, !dbg !53
  store i64 %name68, ptr %field69, align 8, !dbg !53
  %field70 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct64, i32 0, i32 1, !dbg !53
  store i64 0, ptr %field70, align 8, !dbg !53
  %dep71 = load i64, ptr %dep, align 8, !dbg !53, !tbaa !10
  %s.ptr72 = inttoptr i64 %dep71 to ptr, !dbg !53
  %field73 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr72, i32 0, i32 0, !dbg !53
  %name74 = load i64, ptr %field73, align 8, !dbg !53
  %concat75 = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [12 x i8] }>, ptr @.vstr.26, i32 0, i32 1) to i64), i64 %name74), !dbg !53
  %concat76 = call i64 @__vela_string_concat(i64 %concat75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [18 x i8] }>, ptr @.vstr.27, i32 0, i32 1) to i64)), !dbg !53
  %field77 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %struct64, i32 0, i32 2, !dbg !53
  store i64 %concat76, ptr %field77, align 8, !dbg !53
  %struct.i6478 = ptrtoint ptr %struct64 to i64, !dbg !53
  ret i64 %struct.i6478, !dbg !53
}

declare i64 @__vela_i64_to_string(i64)

define i64 @compute_risk_score(i64 %0) !dbg !54 {
entry:
  %diff = alloca i64, align 8, !dbg !53
  store i64 %0, ptr %diff, align 8, !dbg !53
  %score = alloca i64, align 8, !dbg !57
  store i64 0, ptr %score, align 8, !dbg !57, !tbaa !10
    #dbg_declare(ptr %score, !56, !DIExpression(), !58)
  %score1 = load i64, ptr %score, align 8, !dbg !59, !tbaa !10
  %diff2 = load i64, ptr %diff, align 8, !dbg !59, !tbaa !10
  %s.ptr = inttoptr i64 %diff2 to ptr, !dbg !59
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 5, !dbg !59
  %changed_files = load i64, ptr %field, align 8, !dbg !59
  %mul = mul i64 %changed_files, 3, !dbg !59
  %add = add i64 %score1, %mul, !dbg !59
  store i64 %add, ptr %score, align 8, !dbg !59, !tbaa !10
  %score3 = load i64, ptr %score, align 8, !dbg !60, !tbaa !10
  %diff4 = load i64, ptr %diff, align 8, !dbg !60, !tbaa !10
  %s.ptr5 = inttoptr i64 %diff4 to ptr, !dbg !60
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 3, !dbg !60
  %added_files = load i64, ptr %field6, align 8, !dbg !60
  %mul7 = mul i64 %added_files, 2, !dbg !60
  %add8 = add i64 %score3, %mul7, !dbg !60
  store i64 %add8, ptr %score, align 8, !dbg !60, !tbaa !10
  %score9 = load i64, ptr %score, align 8, !dbg !61, !tbaa !10
  %diff10 = load i64, ptr %diff, align 8, !dbg !61, !tbaa !10
  %s.ptr11 = inttoptr i64 %diff10 to ptr, !dbg !61
  %field12 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr11, i32 0, i32 4, !dbg !61
  %removed_files = load i64, ptr %field12, align 8, !dbg !61
  %mul13 = mul i64 %removed_files, 1, !dbg !61
  %add14 = add i64 %score9, %mul13, !dbg !61
  store i64 %add14, ptr %score, align 8, !dbg !61, !tbaa !10
  %score15 = load i64, ptr %score, align 8, !dbg !61, !tbaa !10
  %gt = icmp sgt i64 %score15, 100, !dbg !61
  %gt.i64 = zext i1 %gt to i64, !dbg !61
  %cond = trunc i64 %gt.i64 to i1, !dbg !61
  br i1 %cond, label %then, label %else, !dbg !61

then:                                             ; preds = %entry
  store i64 100, ptr %score, align 8, !dbg !62, !tbaa !10
  br label %merge, !dbg !62

else:                                             ; preds = %entry
  br label %merge, !dbg !62

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ 100, %then ], [ 0, %else ], !dbg !62
  %score16 = load i64, ptr %score, align 8, !dbg !62, !tbaa !10
  %lt = icmp slt i64 %score16, 0, !dbg !62
  %lt.i64 = zext i1 %lt to i64, !dbg !62
  %cond17 = trunc i64 %lt.i64 to i1, !dbg !62
  br i1 %cond17, label %then18, label %else19, !dbg !62

then18:                                           ; preds = %merge
  store i64 0, ptr %score, align 8, !dbg !63, !tbaa !10
  br label %merge20, !dbg !63

else19:                                           ; preds = %merge
  br label %merge20, !dbg !63

merge20:                                          ; preds = %else19, %then18
  %ifval21 = phi i64 [ 0, %then18 ], [ 0, %else19 ], !dbg !63
  %score22 = load i64, ptr %score, align 8, !dbg !64, !tbaa !10
  ret i64 %score22, !dbg !64
}

define i64 @add_verify_result(i64 %0, i64 %1) !dbg !65 {
entry:
  %report = alloca i64, align 8, !dbg !64
  store i64 %0, ptr %report, align 8, !dbg !64
  %result = alloca i64, align 8, !dbg !64
  store i64 %1, ptr %result, align 8, !dbg !64
  %report1 = load i64, ptr %report, align 8, !dbg !66, !tbaa !10
  %s.ptr = inttoptr i64 %report1 to ptr, !dbg !66
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !66
  %total_deps = load i64, ptr %field, align 8, !dbg !66
  %add = add i64 %total_deps, 1, !dbg !66
  %report2 = load i64, ptr %report, align 8, !dbg !66, !tbaa !10
  %s.ptr3 = inttoptr i64 %report2 to ptr, !dbg !66
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 2, !dbg !66
  store i64 %add, ptr %field4, align 8, !dbg !66
  %result5 = load i64, ptr %result, align 8, !dbg !66, !tbaa !10
  %s.ptr6 = inttoptr i64 %result5 to ptr, !dbg !66
  %field7 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !66
  %status = load i64, ptr %field7, align 8, !dbg !66
  %eq = icmp eq i64 %status, 0, !dbg !66
  %eq.i64 = zext i1 %eq to i64, !dbg !66
  %cond = trunc i64 %eq.i64 to i1, !dbg !66
  br i1 %cond, label %then, label %else, !dbg !66

then:                                             ; preds = %entry
  %report8 = load i64, ptr %report, align 8, !dbg !67, !tbaa !10
  %s.ptr9 = inttoptr i64 %report8 to ptr, !dbg !67
  %field10 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 3, !dbg !67
  %verified_count = load i64, ptr %field10, align 8, !dbg !67
  %add11 = add i64 %verified_count, 1, !dbg !67
  %report12 = load i64, ptr %report, align 8, !dbg !67, !tbaa !10
  %s.ptr13 = inttoptr i64 %report12 to ptr, !dbg !67
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !67
  store i64 %add11, ptr %field14, align 8, !dbg !67
  br label %merge, !dbg !67

else:                                             ; preds = %entry
  %result15 = load i64, ptr %result, align 8, !dbg !67, !tbaa !10
  %s.ptr16 = inttoptr i64 %result15 to ptr, !dbg !67
  %field17 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 1, !dbg !67
  %status18 = load i64, ptr %field17, align 8, !dbg !67
  %eq19 = icmp eq i64 %status18, 4, !dbg !67
  %eq.i6420 = zext i1 %eq19 to i64, !dbg !67
  %cond21 = trunc i64 %eq.i6420 to i1, !dbg !67
  br i1 %cond21, label %then22, label %else23, !dbg !67

merge:                                            ; preds = %merge24, %then
  %ifval39 = phi i64 [ %add11, %then ], [ %ifval, %merge24 ], !dbg !68
  %report40 = load i64, ptr %report, align 8, !dbg !68, !tbaa !10
  %s.ptr41 = inttoptr i64 %report40 to ptr, !dbg !68
  %field42 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr41, i32 0, i32 0, !dbg !68
  %results = load i64, ptr %field42, align 8, !dbg !68
  %result43 = load i64, ptr %result, align 8, !dbg !68, !tbaa !10
  %call = call i64 @List.push(i64 %results, i64 %result43), !dbg !68
  ret i64 %call, !dbg !68

then22:                                           ; preds = %else
  %report25 = load i64, ptr %report, align 8, !dbg !69, !tbaa !10
  %s.ptr26 = inttoptr i64 %report25 to ptr, !dbg !69
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 5, !dbg !69
  %blocked_count = load i64, ptr %field27, align 8, !dbg !69
  %add28 = add i64 %blocked_count, 1, !dbg !69
  %report29 = load i64, ptr %report, align 8, !dbg !69, !tbaa !10
  %s.ptr30 = inttoptr i64 %report29 to ptr, !dbg !69
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 5, !dbg !69
  store i64 %add28, ptr %field31, align 8, !dbg !69
  br label %merge24, !dbg !69

else23:                                           ; preds = %else
  %report32 = load i64, ptr %report, align 8, !dbg !68, !tbaa !10
  %s.ptr33 = inttoptr i64 %report32 to ptr, !dbg !68
  %field34 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr33, i32 0, i32 4, !dbg !68
  %failed_count = load i64, ptr %field34, align 8, !dbg !68
  %add35 = add i64 %failed_count, 1, !dbg !68
  %report36 = load i64, ptr %report, align 8, !dbg !68, !tbaa !10
  %s.ptr37 = inttoptr i64 %report36 to ptr, !dbg !68
  %field38 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr37, i32 0, i32 4, !dbg !68
  store i64 %add35, ptr %field38, align 8, !dbg !68
  br label %merge24, !dbg !68

merge24:                                          ; preds = %else23, %then22
  %ifval = phi i64 [ %add28, %then22 ], [ %add35, %else23 ], !dbg !68
  br label %merge, !dbg !68
}

declare i64 @List.push(i64, i64)

define i64 @sc_filter_failed(i64 %0) !dbg !70 {
entry:
  %report = alloca i64, align 8, !dbg !68
  store i64 %0, ptr %report, align 8, !dbg !68
  %out = alloca i64, align 8, !dbg !75
  %call = call i64 @List.new(), !dbg !75
  store i64 %call, ptr %out, align 8, !dbg !75, !tbaa !10
    #dbg_declare(ptr %out, !72, !DIExpression(), !76)
  %i = alloca i64, align 8, !dbg !77
  store i64 0, ptr %i, align 8, !dbg !77, !tbaa !10
    #dbg_declare(ptr %i, !73, !DIExpression(), !78)
  br label %while.cond, !dbg !79

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !79, !tbaa !10
  %report2 = load i64, ptr %report, align 8, !dbg !79, !tbaa !10
  %s.ptr = inttoptr i64 %report2 to ptr, !dbg !79
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !79
  %results = load i64, ptr %field, align 8, !dbg !79
  %call3 = call i64 @List.len(i64 %results), !dbg !79
  %lt = icmp slt i64 %i1, %call3, !dbg !79
  %lt.i64 = zext i1 %lt to i64, !dbg !79
  %cond = trunc i64 %lt.i64 to i1, !dbg !79
  br i1 %cond, label %while.body, label %while.end, !dbg !79

while.body:                                       ; preds = %while.cond
  %report4 = load i64, ptr %report, align 8, !dbg !80, !tbaa !10
  %s.ptr5 = inttoptr i64 %report4 to ptr, !dbg !80
  %field6 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr5, i32 0, i32 0, !dbg !80
  %results7 = load i64, ptr %field6, align 8, !dbg !80
  %i8 = load i64, ptr %i, align 8, !dbg !80, !tbaa !10
  %call9 = call i64 @List.get(i64 %results7, i64 %i8), !dbg !80
  %r = alloca i64, align 8, !dbg !80
  store i64 %call9, ptr %r, align 8, !dbg !80
    #dbg_declare(ptr %r, !74, !DIExpression(), !81)
  %fget = call i64 @VerifyResult.__field_get_status(i64 %call9), !dbg !80
  %ne = icmp ne i64 %fget, 0, !dbg !80
  %ne.i64 = zext i1 %ne to i64, !dbg !80
  %cond10 = trunc i64 %ne.i64 to i1, !dbg !80
  br i1 %cond10, label %then, label %else, !dbg !80

while.end:                                        ; preds = %while.cond
  %out14 = load i64, ptr %out, align 8, !dbg !82, !tbaa !10
  ret i64 %out14, !dbg !82

then:                                             ; preds = %while.body
  %out11 = load i64, ptr %out, align 8, !dbg !80, !tbaa !10
  %call12 = call i64 @List.push(i64 %out11, i64 %call9), !dbg !80
  br label %merge, !dbg !80

else:                                             ; preds = %while.body
  br label %merge, !dbg !80

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %call12, %then ], [ 0, %else ], !dbg !80
  %i13 = load i64, ptr %i, align 8, !dbg !83, !tbaa !10
  %add = add i64 %i13, 1, !dbg !83
  store i64 %add, ptr %i, align 8, !dbg !83, !tbaa !10
  br label %while.cond, !dbg !83
}

define internal i64 @escape_json_str(i64 %0) !dbg !84 {
entry:
  %s = alloca i64, align 8, !dbg !82
  store i64 %0, ptr %s, align 8, !dbg !82
  %out = alloca i64, align 8, !dbg !89
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.28, i32 0, i32 1) to i64), ptr %out, align 8, !dbg !89, !tbaa !10
    #dbg_declare(ptr %out, !86, !DIExpression(), !90)
  %i = alloca i64, align 8, !dbg !91
  store i64 0, ptr %i, align 8, !dbg !91, !tbaa !10
    #dbg_declare(ptr %i, !87, !DIExpression(), !92)
  br label %while.cond, !dbg !93

while.cond:                                       ; preds = %merge, %entry
  %i1 = load i64, ptr %i, align 8, !dbg !93, !tbaa !10
  %s2 = load i64, ptr %s, align 8, !dbg !93, !tbaa !10
  %call = call i64 @len(i64 %s2), !dbg !93
  %lt = icmp slt i64 %i1, %call, !dbg !93
  %lt.i64 = zext i1 %lt to i64, !dbg !93
  %cond = trunc i64 %lt.i64 to i1, !dbg !93
  br i1 %cond, label %while.body, label %while.end, !dbg !93

while.body:                                       ; preds = %while.cond
  %s3 = load i64, ptr %s, align 8, !dbg !94, !tbaa !10
  %i4 = load i64, ptr %i, align 8, !dbg !94, !tbaa !10
  %chr = call i64 @byte_at(i64 %s3, i64 %i4), !dbg !94
  %b = alloca i64, align 8, !dbg !94
  store i64 %chr, ptr %b, align 8, !dbg !94
    #dbg_declare(ptr %b, !88, !DIExpression(), !95)
  %eq = icmp eq i64 %chr, 92, !dbg !94
  %eq.i64 = zext i1 %eq to i64, !dbg !94
  %cond5 = trunc i64 %eq.i64 to i1, !dbg !94
  br i1 %cond5, label %then, label %else, !dbg !94

while.end:                                        ; preds = %while.cond
  %out39 = load i64, ptr %out, align 8, !dbg !96, !tbaa !10
  ret i64 %out39, !dbg !96

then:                                             ; preds = %while.body
  %out6 = load i64, ptr %out, align 8, !dbg !97, !tbaa !10
  %concat = call i64 @__vela_string_concat(i64 %out6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.29, i32 0, i32 1) to i64)), !dbg !97
  store i64 %concat, ptr %out, align 8, !dbg !97, !tbaa !10
  br label %merge, !dbg !97

else:                                             ; preds = %while.body
  %eq7 = icmp eq i64 %chr, 10, !dbg !97
  %eq.i648 = zext i1 %eq7 to i64, !dbg !97
  %cond9 = trunc i64 %eq.i648 to i1, !dbg !97
  br i1 %cond9, label %then10, label %else11, !dbg !97

merge:                                            ; preds = %merge12, %then
  %ifval36 = phi i64 [ %concat, %then ], [ %ifval35, %merge12 ], !dbg !98
  %i37 = load i64, ptr %i, align 8, !dbg !99, !tbaa !10
  %add38 = add i64 %i37, 1, !dbg !99
  store i64 %add38, ptr %i, align 8, !dbg !99, !tbaa !10
  br label %while.cond, !dbg !99

then10:                                           ; preds = %else
  %out13 = load i64, ptr %out, align 8, !dbg !100, !tbaa !10
  %concat14 = call i64 @__vela_string_concat(i64 %out13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.30, i32 0, i32 1) to i64)), !dbg !100
  store i64 %concat14, ptr %out, align 8, !dbg !100, !tbaa !10
  br label %merge12, !dbg !100

else11:                                           ; preds = %else
  %eq15 = icmp eq i64 %chr, 34, !dbg !100
  %eq.i6416 = zext i1 %eq15 to i64, !dbg !100
  %cond17 = trunc i64 %eq.i6416 to i1, !dbg !100
  br i1 %cond17, label %then18, label %else19, !dbg !100

merge12:                                          ; preds = %merge20, %then10
  %ifval35 = phi i64 [ %concat14, %then10 ], [ %ifval, %merge20 ], !dbg !98
  br label %merge, !dbg !98

then18:                                           ; preds = %else11
  %out21 = load i64, ptr %out, align 8, !dbg !101, !tbaa !10
  %concat22 = call i64 @__vela_string_concat(i64 %out21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.31, i32 0, i32 1) to i64)), !dbg !101
  %s23 = load i64, ptr %s, align 8, !dbg !101, !tbaa !10
  %i24 = load i64, ptr %i, align 8, !dbg !101, !tbaa !10
  %i25 = load i64, ptr %i, align 8, !dbg !101, !tbaa !10
  %add = add i64 %i25, 1, !dbg !101
  %call26 = call i64 @slice(i64 %s23, i64 %i24, i64 %add), !dbg !101
  %concat27 = call i64 @__vela_string_concat(i64 %concat22, i64 %call26), !dbg !101
  store i64 %concat27, ptr %out, align 8, !dbg !101, !tbaa !10
  br label %merge20, !dbg !101

else19:                                           ; preds = %else11
  %out28 = load i64, ptr %out, align 8, !dbg !98, !tbaa !10
  %s29 = load i64, ptr %s, align 8, !dbg !98, !tbaa !10
  %i30 = load i64, ptr %i, align 8, !dbg !98, !tbaa !10
  %i31 = load i64, ptr %i, align 8, !dbg !98, !tbaa !10
  %add32 = add i64 %i31, 1, !dbg !98
  %call33 = call i64 @slice(i64 %s29, i64 %i30, i64 %add32), !dbg !98
  %concat34 = call i64 @__vela_string_concat(i64 %out28, i64 %call33), !dbg !98
  store i64 %concat34, ptr %out, align 8, !dbg !98, !tbaa !10
  br label %merge20, !dbg !98

merge20:                                          ; preds = %else19, %then18
  %ifval = phi i64 [ %concat27, %then18 ], [ %concat34, %else19 ], !dbg !98
  br label %merge12, !dbg !98
}

declare i64 @byte_at(i64, i64)

declare i64 @slice(i64, i64, i64)

define i64 @sc_format_verify(i64 %0) !dbg !102 {
entry:
  %result = alloca i64, align 8, !dbg !96
  store i64 %0, ptr %result, align 8, !dbg !96
  %result1 = load i64, ptr %result, align 8, !dbg !105, !tbaa !10
  %s.ptr = inttoptr i64 %result1 to ptr, !dbg !105
  %field = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr, i32 0, i32 1, !dbg !105
  %status = load i64, ptr %field, align 8, !dbg !105
  %call = call i64 @sc_status_name(i64 %status), !dbg !105
  %sn = alloca i64, align 8, !dbg !105
  store i64 %call, ptr %sn, align 8, !dbg !105
    #dbg_declare(ptr %sn, !104, !DIExpression(), !106)
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.32, i32 0, i32 1) to i64), i64 %call), !dbg !107
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.33, i32 0, i32 1) to i64)), !dbg !107
  %result3 = load i64, ptr %result, align 8, !dbg !107, !tbaa !10
  %s.ptr4 = inttoptr i64 %result3 to ptr, !dbg !107
  %field5 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 0, !dbg !107
  %dep_name = load i64, ptr %field5, align 8, !dbg !107
  %concat6 = call i64 @__vela_string_concat(i64 %concat2, i64 %dep_name), !dbg !107
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.34, i32 0, i32 1) to i64)), !dbg !107
  %result8 = load i64, ptr %result, align 8, !dbg !107, !tbaa !10
  %s.ptr9 = inttoptr i64 %result8 to ptr, !dbg !107
  %field10 = getelementptr inbounds nuw { i64, i64, i64 }, ptr %s.ptr9, i32 0, i32 2, !dbg !107
  %message = load i64, ptr %field10, align 8, !dbg !107
  %concat11 = call i64 @__vela_string_concat(i64 %concat7, i64 %message), !dbg !107
  ret i64 %concat11, !dbg !107
}

define i64 @sc_format_diff(i64 %0) !dbg !108 {
entry:
  %diff = alloca i64, align 8, !dbg !107
  store i64 %0, ptr %diff, align 8, !dbg !107
  %diff1 = load i64, ptr %diff, align 8, !dbg !109, !tbaa !10
  %s.ptr = inttoptr i64 %diff1 to ptr, !dbg !109
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 0, !dbg !109
  %dep_name = load i64, ptr %field, align 8, !dbg !109
  %concat = call i64 @__vela_string_concat(i64 %dep_name, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.35, i32 0, i32 1) to i64)), !dbg !109
  %diff2 = load i64, ptr %diff, align 8, !dbg !109, !tbaa !10
  %s.ptr3 = inttoptr i64 %diff2 to ptr, !dbg !109
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 1, !dbg !109
  %old_version = load i64, ptr %field4, align 8, !dbg !109
  %concat5 = call i64 @__vela_string_concat(i64 %concat, i64 %old_version), !dbg !109
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.36, i32 0, i32 1) to i64)), !dbg !109
  %diff7 = load i64, ptr %diff, align 8, !dbg !109, !tbaa !10
  %s.ptr8 = inttoptr i64 %diff7 to ptr, !dbg !109
  %field9 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr8, i32 0, i32 2, !dbg !109
  %new_version = load i64, ptr %field9, align 8, !dbg !109
  %concat10 = call i64 @__vela_string_concat(i64 %concat6, i64 %new_version), !dbg !109
  %concat11 = call i64 @__vela_string_concat(i64 %concat10, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.37, i32 0, i32 1) to i64)), !dbg !109
  %diff12 = load i64, ptr %diff, align 8, !dbg !109, !tbaa !10
  %s.ptr13 = inttoptr i64 %diff12 to ptr, !dbg !109
  %field14 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr13, i32 0, i32 3, !dbg !109
  %added_files = load i64, ptr %field14, align 8, !dbg !109
  %istr = call i64 @__vela_i64_to_string(i64 %added_files), !dbg !109
  %concat15 = call i64 @__vela_string_concat(i64 %concat11, i64 %istr), !dbg !109
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.38, i32 0, i32 1) to i64)), !dbg !109
  %diff17 = load i64, ptr %diff, align 8, !dbg !109, !tbaa !10
  %s.ptr18 = inttoptr i64 %diff17 to ptr, !dbg !109
  %field19 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr18, i32 0, i32 4, !dbg !109
  %removed_files = load i64, ptr %field19, align 8, !dbg !109
  %istr20 = call i64 @__vela_i64_to_string(i64 %removed_files), !dbg !109
  %concat21 = call i64 @__vela_string_concat(i64 %concat16, i64 %istr20), !dbg !109
  %concat22 = call i64 @__vela_string_concat(i64 %concat21, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.39, i32 0, i32 1) to i64)), !dbg !109
  %diff23 = load i64, ptr %diff, align 8, !dbg !109, !tbaa !10
  %s.ptr24 = inttoptr i64 %diff23 to ptr, !dbg !109
  %field25 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr24, i32 0, i32 5, !dbg !109
  %changed_files = load i64, ptr %field25, align 8, !dbg !109
  %istr26 = call i64 @__vela_i64_to_string(i64 %changed_files), !dbg !109
  %concat27 = call i64 @__vela_string_concat(i64 %concat22, i64 %istr26), !dbg !109
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.40, i32 0, i32 1) to i64)), !dbg !109
  %diff29 = load i64, ptr %diff, align 8, !dbg !109, !tbaa !10
  %s.ptr30 = inttoptr i64 %diff29 to ptr, !dbg !109
  %field31 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64, i64 }, ptr %s.ptr30, i32 0, i32 6, !dbg !109
  %risk_score = load i64, ptr %field31, align 8, !dbg !109
  %istr32 = call i64 @__vela_i64_to_string(i64 %risk_score), !dbg !109
  %concat33 = call i64 @__vela_string_concat(i64 %concat28, i64 %istr32), !dbg !109
  %concat34 = call i64 @__vela_string_concat(i64 %concat33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.41, i32 0, i32 1) to i64)), !dbg !109
  ret i64 %concat34, !dbg !109
}

define i64 @sc_format_text(i64 %0) !dbg !110 {
entry:
  %report = alloca i64, align 8, !dbg !109
  store i64 %0, ptr %report, align 8, !dbg !109
  %out = alloca i64, align 8, !dbg !119
  %report1 = load i64, ptr %report, align 8, !dbg !119, !tbaa !10
  %s.ptr = inttoptr i64 %report1 to ptr, !dbg !119
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !119
  %total_deps = load i64, ptr %field, align 8, !dbg !119
  %istr = call i64 @__vela_i64_to_string(i64 %total_deps), !dbg !119
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [22 x i8] }>, ptr @.vstr.42, i32 0, i32 1) to i64), i64 %istr), !dbg !119
  %concat2 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.43, i32 0, i32 1) to i64)), !dbg !119
  %report3 = load i64, ptr %report, align 8, !dbg !119, !tbaa !10
  %s.ptr4 = inttoptr i64 %report3 to ptr, !dbg !119
  %field5 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr4, i32 0, i32 3, !dbg !119
  %verified_count = load i64, ptr %field5, align 8, !dbg !119
  %istr6 = call i64 @__vela_i64_to_string(i64 %verified_count), !dbg !119
  %concat7 = call i64 @__vela_string_concat(i64 %concat2, i64 %istr6), !dbg !119
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.44, i32 0, i32 1) to i64)), !dbg !119
  %report9 = load i64, ptr %report, align 8, !dbg !119, !tbaa !10
  %s.ptr10 = inttoptr i64 %report9 to ptr, !dbg !119
  %field11 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr10, i32 0, i32 4, !dbg !119
  %failed_count = load i64, ptr %field11, align 8, !dbg !119
  %istr12 = call i64 @__vela_i64_to_string(i64 %failed_count), !dbg !119
  %concat13 = call i64 @__vela_string_concat(i64 %concat8, i64 %istr12), !dbg !119
  %concat14 = call i64 @__vela_string_concat(i64 %concat13, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [10 x i8] }>, ptr @.vstr.45, i32 0, i32 1) to i64)), !dbg !119
  %report15 = load i64, ptr %report, align 8, !dbg !119, !tbaa !10
  %s.ptr16 = inttoptr i64 %report15 to ptr, !dbg !119
  %field17 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr16, i32 0, i32 5, !dbg !119
  %blocked_count = load i64, ptr %field17, align 8, !dbg !119
  %istr18 = call i64 @__vela_i64_to_string(i64 %blocked_count), !dbg !119
  %concat19 = call i64 @__vela_string_concat(i64 %concat14, i64 %istr18), !dbg !119
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.46, i32 0, i32 1) to i64)), !dbg !119
  store i64 %concat20, ptr %out, align 8, !dbg !119, !tbaa !10
    #dbg_declare(ptr %out, !112, !DIExpression(), !120)
  %i = alloca i64, align 8, !dbg !121
  store i64 0, ptr %i, align 8, !dbg !121, !tbaa !10
    #dbg_declare(ptr %i, !113, !DIExpression(), !122)
  br label %while.cond, !dbg !123

while.cond:                                       ; preds = %while.body, %entry
  %i21 = load i64, ptr %i, align 8, !dbg !123, !tbaa !10
  %report22 = load i64, ptr %report, align 8, !dbg !123, !tbaa !10
  %s.ptr23 = inttoptr i64 %report22 to ptr, !dbg !123
  %field24 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr23, i32 0, i32 0, !dbg !123
  %results = load i64, ptr %field24, align 8, !dbg !123
  %call = call i64 @List.len(i64 %results), !dbg !123
  %lt = icmp slt i64 %i21, %call, !dbg !123
  %lt.i64 = zext i1 %lt to i64, !dbg !123
  %cond = trunc i64 %lt.i64 to i1, !dbg !123
  br i1 %cond, label %while.body, label %while.end, !dbg !123

while.body:                                       ; preds = %while.cond
  %report25 = load i64, ptr %report, align 8, !dbg !124, !tbaa !10
  %s.ptr26 = inttoptr i64 %report25 to ptr, !dbg !124
  %field27 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr26, i32 0, i32 0, !dbg !124
  %results28 = load i64, ptr %field27, align 8, !dbg !124
  %i29 = load i64, ptr %i, align 8, !dbg !124, !tbaa !10
  %call30 = call i64 @List.get(i64 %results28, i64 %i29), !dbg !124
  %r = alloca i64, align 8, !dbg !124
  store i64 %call30, ptr %r, align 8, !dbg !124
    #dbg_declare(ptr %r, !114, !DIExpression(), !125)
  %call31 = call i64 @sc_format_verify(i64 %call30), !dbg !126
  %line = alloca i64, align 8, !dbg !126
  store i64 %call31, ptr %line, align 8, !dbg !126
    #dbg_declare(ptr %line, !115, !DIExpression(), !127)
  %out32 = load i64, ptr %out, align 8, !dbg !128, !tbaa !10
  %istr33 = call i64 @__vela_i64_to_string(i64 %out32), !dbg !128
  %concat34 = call i64 @__vela_string_concat(i64 %istr33, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.47, i32 0, i32 1) to i64)), !dbg !128
  %concat35 = call i64 @__vela_string_concat(i64 %concat34, i64 %call31), !dbg !128
  store i64 %concat35, ptr %out, align 8, !dbg !128, !tbaa !10
  %i36 = load i64, ptr %i, align 8, !dbg !129, !tbaa !10
  %add = add i64 %i36, 1, !dbg !129
  store i64 %add, ptr %i, align 8, !dbg !129, !tbaa !10
  br label %while.cond, !dbg !129

while.end:                                        ; preds = %while.cond
  %report37 = load i64, ptr %report, align 8, !dbg !129, !tbaa !10
  %s.ptr38 = inttoptr i64 %report37 to ptr, !dbg !129
  %field39 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr38, i32 0, i32 1, !dbg !129
  %diffs = load i64, ptr %field39, align 8, !dbg !129
  %call40 = call i64 @List.len(i64 %diffs), !dbg !129
  %gt = icmp sgt i64 %call40, 0, !dbg !129
  %gt.i64 = zext i1 %gt to i64, !dbg !129
  %cond41 = trunc i64 %gt.i64 to i1, !dbg !129
  br i1 %cond41, label %then, label %else, !dbg !129

then:                                             ; preds = %while.end
  %out42 = load i64, ptr %out, align 8, !dbg !130, !tbaa !10
  %istr43 = call i64 @__vela_i64_to_string(i64 %out42), !dbg !130
  %concat44 = call i64 @__vela_string_concat(i64 %istr43, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.48, i32 0, i32 1) to i64)), !dbg !130
  store i64 %concat44, ptr %out, align 8, !dbg !130, !tbaa !10
  %j = alloca i64, align 8, !dbg !131
  store i64 0, ptr %j, align 8, !dbg !131, !tbaa !10
    #dbg_declare(ptr %j, !116, !DIExpression(), !132)
  br label %while.cond45, !dbg !133

else:                                             ; preds = %while.end
  br label %merge, !dbg !134

merge:                                            ; preds = %else, %while.end47
  %ifval = phi i64 [ 0, %while.end47 ], [ 0, %else ], !dbg !134
  %out70 = load i64, ptr %out, align 8, !dbg !135, !tbaa !10
  ret i64 %out70, !dbg !135

while.cond45:                                     ; preds = %while.body46, %then
  %j48 = load i64, ptr %j, align 8, !dbg !133, !tbaa !10
  %report49 = load i64, ptr %report, align 8, !dbg !133, !tbaa !10
  %s.ptr50 = inttoptr i64 %report49 to ptr, !dbg !133
  %field51 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr50, i32 0, i32 1, !dbg !133
  %diffs52 = load i64, ptr %field51, align 8, !dbg !133
  %call53 = call i64 @List.len(i64 %diffs52), !dbg !133
  %lt54 = icmp slt i64 %j48, %call53, !dbg !133
  %lt.i6455 = zext i1 %lt54 to i64, !dbg !133
  %cond56 = trunc i64 %lt.i6455 to i1, !dbg !133
  br i1 %cond56, label %while.body46, label %while.end47, !dbg !133

while.body46:                                     ; preds = %while.cond45
  %report57 = load i64, ptr %report, align 8, !dbg !136, !tbaa !10
  %s.ptr58 = inttoptr i64 %report57 to ptr, !dbg !136
  %field59 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr58, i32 0, i32 1, !dbg !136
  %diffs60 = load i64, ptr %field59, align 8, !dbg !136
  %j61 = load i64, ptr %j, align 8, !dbg !136, !tbaa !10
  %call62 = call i64 @List.get(i64 %diffs60, i64 %j61), !dbg !136
  %d = alloca i64, align 8, !dbg !136
  store i64 %call62, ptr %d, align 8, !dbg !136
    #dbg_declare(ptr %d, !117, !DIExpression(), !137)
  %call63 = call i64 @sc_format_diff(i64 %call62), !dbg !138
  %dl = alloca i64, align 8, !dbg !138
  store i64 %call63, ptr %dl, align 8, !dbg !138
    #dbg_declare(ptr %dl, !118, !DIExpression(), !139)
  %out64 = load i64, ptr %out, align 8, !dbg !140, !tbaa !10
  %istr65 = call i64 @__vela_i64_to_string(i64 %out64), !dbg !140
  %concat66 = call i64 @__vela_string_concat(i64 %istr65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.49, i32 0, i32 1) to i64)), !dbg !140
  %concat67 = call i64 @__vela_string_concat(i64 %concat66, i64 %call63), !dbg !140
  store i64 %concat67, ptr %out, align 8, !dbg !140, !tbaa !10
  %j68 = load i64, ptr %j, align 8, !dbg !134, !tbaa !10
  %add69 = add i64 %j68, 1, !dbg !134
  store i64 %add69, ptr %j, align 8, !dbg !134, !tbaa !10
  br label %while.cond45, !dbg !134

while.end47:                                      ; preds = %while.cond45
  br label %merge, !dbg !134
}

define i64 @sc_format_json(i64 %0) !dbg !141 {
entry:
  %report = alloca i64, align 8, !dbg !135
  store i64 %0, ptr %report, align 8, !dbg !135
  %lb = alloca i64, align 8, !dbg !157
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), ptr %lb, align 8, !dbg !157
    #dbg_declare(ptr %lb, !143, !DIExpression(), !158)
  %rb = alloca i64, align 8, !dbg !159
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64), ptr %rb, align 8, !dbg !159
    #dbg_declare(ptr %rb, !144, !DIExpression(), !160)
  %q = alloca i64, align 8, !dbg !161
  store i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64), ptr %q, align 8, !dbg !161
    #dbg_declare(ptr %q, !145, !DIExpression(), !162)
  %out = alloca i64, align 8, !dbg !163
  %concat = call i64 @__vela_string_concat(i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64), i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !163
  %concat1 = call i64 @__vela_string_concat(i64 %concat, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [11 x i8] }>, ptr @.vstr.53, i32 0, i32 1) to i64)), !dbg !163
  %concat2 = call i64 @__vela_string_concat(i64 %concat1, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !163
  %concat3 = call i64 @__vela_string_concat(i64 %concat2, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.54, i32 0, i32 1) to i64)), !dbg !163
  %report4 = load i64, ptr %report, align 8, !dbg !163, !tbaa !10
  %s.ptr = inttoptr i64 %report4 to ptr, !dbg !163
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 2, !dbg !163
  %total_deps = load i64, ptr %field, align 8, !dbg !163
  %istr = call i64 @__vela_i64_to_string(i64 %total_deps), !dbg !163
  %concat5 = call i64 @__vela_string_concat(i64 %concat3, i64 %istr), !dbg !163
  %concat6 = call i64 @__vela_string_concat(i64 %concat5, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.55, i32 0, i32 1) to i64)), !dbg !163
  %concat7 = call i64 @__vela_string_concat(i64 %concat6, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !163
  %concat8 = call i64 @__vela_string_concat(i64 %concat7, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [9 x i8] }>, ptr @.vstr.56, i32 0, i32 1) to i64)), !dbg !163
  %concat9 = call i64 @__vela_string_concat(i64 %concat8, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !163
  %concat10 = call i64 @__vela_string_concat(i64 %concat9, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.57, i32 0, i32 1) to i64)), !dbg !163
  %report11 = load i64, ptr %report, align 8, !dbg !163, !tbaa !10
  %s.ptr12 = inttoptr i64 %report11 to ptr, !dbg !163
  %field13 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr12, i32 0, i32 3, !dbg !163
  %verified_count = load i64, ptr %field13, align 8, !dbg !163
  %istr14 = call i64 @__vela_i64_to_string(i64 %verified_count), !dbg !163
  %concat15 = call i64 @__vela_string_concat(i64 %concat10, i64 %istr14), !dbg !163
  %concat16 = call i64 @__vela_string_concat(i64 %concat15, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.58, i32 0, i32 1) to i64)), !dbg !163
  %concat17 = call i64 @__vela_string_concat(i64 %concat16, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !163
  %concat18 = call i64 @__vela_string_concat(i64 %concat17, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.59, i32 0, i32 1) to i64)), !dbg !163
  %concat19 = call i64 @__vela_string_concat(i64 %concat18, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !163
  %concat20 = call i64 @__vela_string_concat(i64 %concat19, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.60, i32 0, i32 1) to i64)), !dbg !163
  %report21 = load i64, ptr %report, align 8, !dbg !163, !tbaa !10
  %s.ptr22 = inttoptr i64 %report21 to ptr, !dbg !163
  %field23 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr22, i32 0, i32 4, !dbg !163
  %failed_count = load i64, ptr %field23, align 8, !dbg !163
  %istr24 = call i64 @__vela_i64_to_string(i64 %failed_count), !dbg !163
  %concat25 = call i64 @__vela_string_concat(i64 %concat20, i64 %istr24), !dbg !163
  %concat26 = call i64 @__vela_string_concat(i64 %concat25, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.61, i32 0, i32 1) to i64)), !dbg !163
  %concat27 = call i64 @__vela_string_concat(i64 %concat26, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !163
  %concat28 = call i64 @__vela_string_concat(i64 %concat27, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.62, i32 0, i32 1) to i64)), !dbg !163
  %concat29 = call i64 @__vela_string_concat(i64 %concat28, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !163
  %concat30 = call i64 @__vela_string_concat(i64 %concat29, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.63, i32 0, i32 1) to i64)), !dbg !163
  %report31 = load i64, ptr %report, align 8, !dbg !163, !tbaa !10
  %s.ptr32 = inttoptr i64 %report31 to ptr, !dbg !163
  %field33 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr32, i32 0, i32 5, !dbg !163
  %blocked_count = load i64, ptr %field33, align 8, !dbg !163
  %istr34 = call i64 @__vela_i64_to_string(i64 %blocked_count), !dbg !163
  %concat35 = call i64 @__vela_string_concat(i64 %concat30, i64 %istr34), !dbg !163
  %concat36 = call i64 @__vela_string_concat(i64 %concat35, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.64, i32 0, i32 1) to i64)), !dbg !163
  %concat37 = call i64 @__vela_string_concat(i64 %concat36, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !163
  %concat38 = call i64 @__vela_string_concat(i64 %concat37, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.65, i32 0, i32 1) to i64)), !dbg !163
  %concat39 = call i64 @__vela_string_concat(i64 %concat38, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !163
  %concat40 = call i64 @__vela_string_concat(i64 %concat39, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.66, i32 0, i32 1) to i64)), !dbg !163
  store i64 %concat40, ptr %out, align 8, !dbg !163, !tbaa !10
    #dbg_declare(ptr %out, !146, !DIExpression(), !164)
  %i = alloca i64, align 8, !dbg !165
  store i64 0, ptr %i, align 8, !dbg !165, !tbaa !10
    #dbg_declare(ptr %i, !147, !DIExpression(), !166)
  br label %while.cond, !dbg !167

while.cond:                                       ; preds = %merge, %entry
  %i41 = load i64, ptr %i, align 8, !dbg !167, !tbaa !10
  %report42 = load i64, ptr %report, align 8, !dbg !167, !tbaa !10
  %s.ptr43 = inttoptr i64 %report42 to ptr, !dbg !167
  %field44 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr43, i32 0, i32 0, !dbg !167
  %results = load i64, ptr %field44, align 8, !dbg !167
  %call = call i64 @List.len(i64 %results), !dbg !167
  %lt = icmp slt i64 %i41, %call, !dbg !167
  %lt.i64 = zext i1 %lt to i64, !dbg !167
  %cond = trunc i64 %lt.i64 to i1, !dbg !167
  br i1 %cond, label %while.body, label %while.end, !dbg !167

while.body:                                       ; preds = %while.cond
  %report45 = load i64, ptr %report, align 8, !dbg !168, !tbaa !10
  %s.ptr46 = inttoptr i64 %report45 to ptr, !dbg !168
  %field47 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr46, i32 0, i32 0, !dbg !168
  %results48 = load i64, ptr %field47, align 8, !dbg !168
  %i49 = load i64, ptr %i, align 8, !dbg !168, !tbaa !10
  %call50 = call i64 @List.get(i64 %results48, i64 %i49), !dbg !168
  %r = alloca i64, align 8, !dbg !168
  store i64 %call50, ptr %r, align 8, !dbg !168
    #dbg_declare(ptr %r, !148, !DIExpression(), !169)
  %fget = call i64 @DiffEntry.__field_get_dep_name(i64 %call50), !dbg !170
  %call51 = call i64 @escape_json_str(i64 %fget), !dbg !170
  %esc_name = alloca i64, align 8, !dbg !170
  store i64 %call51, ptr %esc_name, align 8, !dbg !170
    #dbg_declare(ptr %esc_name, !149, !DIExpression(), !171)
  %fget52 = call i64 @VerifyResult.__field_get_message(i64 %call50), !dbg !172
  %call53 = call i64 @escape_json_str(i64 %fget52), !dbg !172
  %esc_msg = alloca i64, align 8, !dbg !172
  store i64 %call53, ptr %esc_msg, align 8, !dbg !172
    #dbg_declare(ptr %esc_msg, !150, !DIExpression(), !173)
  %fget54 = call i64 @VerifyResult.__field_get_status(i64 %call50), !dbg !174
  %call55 = call i64 @sc_status_name(i64 %fget54), !dbg !174
  %sn = alloca i64, align 8, !dbg !174
  store i64 %call55, ptr %sn, align 8, !dbg !174
    #dbg_declare(ptr %sn, !151, !DIExpression(), !175)
  %i56 = load i64, ptr %i, align 8, !dbg !174, !tbaa !10
  %gt = icmp sgt i64 %i56, 0, !dbg !174
  %gt.i64 = zext i1 %gt to i64, !dbg !174
  %cond57 = trunc i64 %gt.i64 to i1, !dbg !174
  br i1 %cond57, label %then, label %else, !dbg !174

while.end:                                        ; preds = %while.cond
  %out89 = load i64, ptr %out, align 8, !dbg !176, !tbaa !10
  %istr90 = call i64 @__vela_i64_to_string(i64 %out89), !dbg !176
  %concat91 = call i64 @__vela_string_concat(i64 %istr90, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.76, i32 0, i32 1) to i64)), !dbg !176
  %concat92 = call i64 @__vela_string_concat(i64 %concat91, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !176
  %concat93 = call i64 @__vela_string_concat(i64 %concat92, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [6 x i8] }>, ptr @.vstr.77, i32 0, i32 1) to i64)), !dbg !176
  %concat94 = call i64 @__vela_string_concat(i64 %concat93, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !176
  %concat95 = call i64 @__vela_string_concat(i64 %concat94, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.78, i32 0, i32 1) to i64)), !dbg !176
  store i64 %concat95, ptr %out, align 8, !dbg !176, !tbaa !10
  %j = alloca i64, align 8, !dbg !177
  store i64 0, ptr %j, align 8, !dbg !177, !tbaa !10
    #dbg_declare(ptr %j, !152, !DIExpression(), !178)
  br label %while.cond96, !dbg !179

then:                                             ; preds = %while.body
  %out58 = load i64, ptr %out, align 8, !dbg !180, !tbaa !10
  %istr59 = call i64 @__vela_i64_to_string(i64 %out58), !dbg !180
  %concat60 = call i64 @__vela_string_concat(i64 %istr59, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.67, i32 0, i32 1) to i64)), !dbg !180
  store i64 %concat60, ptr %out, align 8, !dbg !180, !tbaa !10
  br label %merge, !dbg !180

else:                                             ; preds = %while.body
  br label %merge, !dbg !180

merge:                                            ; preds = %else, %then
  %ifval = phi i64 [ %concat60, %then ], [ 0, %else ], !dbg !180
  %out61 = load i64, ptr %out, align 8, !dbg !181, !tbaa !10
  %istr62 = call i64 @__vela_i64_to_string(i64 %out61), !dbg !181
  %concat63 = call i64 @__vela_string_concat(i64 %istr62, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !181
  %concat64 = call i64 @__vela_string_concat(i64 %concat63, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !181
  %concat65 = call i64 @__vela_string_concat(i64 %concat64, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.68, i32 0, i32 1) to i64)), !dbg !181
  %concat66 = call i64 @__vela_string_concat(i64 %concat65, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !181
  %concat67 = call i64 @__vela_string_concat(i64 %concat66, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.69, i32 0, i32 1) to i64)), !dbg !181
  %concat68 = call i64 @__vela_string_concat(i64 %concat67, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !181
  %concat69 = call i64 @__vela_string_concat(i64 %concat68, i64 %call51), !dbg !181
  %concat70 = call i64 @__vela_string_concat(i64 %concat69, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !181
  %concat71 = call i64 @__vela_string_concat(i64 %concat70, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.70, i32 0, i32 1) to i64)), !dbg !181
  %concat72 = call i64 @__vela_string_concat(i64 %concat71, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !181
  %concat73 = call i64 @__vela_string_concat(i64 %concat72, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [7 x i8] }>, ptr @.vstr.71, i32 0, i32 1) to i64)), !dbg !181
  %concat74 = call i64 @__vela_string_concat(i64 %concat73, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !181
  %concat75 = call i64 @__vela_string_concat(i64 %concat74, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.72, i32 0, i32 1) to i64)), !dbg !181
  %concat76 = call i64 @__vela_string_concat(i64 %concat75, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !181
  %concat77 = call i64 @__vela_string_concat(i64 %concat76, i64 %call55), !dbg !181
  %concat78 = call i64 @__vela_string_concat(i64 %concat77, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !181
  %concat79 = call i64 @__vela_string_concat(i64 %concat78, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.73, i32 0, i32 1) to i64)), !dbg !181
  %concat80 = call i64 @__vela_string_concat(i64 %concat79, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !181
  %concat81 = call i64 @__vela_string_concat(i64 %concat80, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [8 x i8] }>, ptr @.vstr.74, i32 0, i32 1) to i64)), !dbg !181
  %concat82 = call i64 @__vela_string_concat(i64 %concat81, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !181
  %concat83 = call i64 @__vela_string_concat(i64 %concat82, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.75, i32 0, i32 1) to i64)), !dbg !181
  %concat84 = call i64 @__vela_string_concat(i64 %concat83, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !181
  %concat85 = call i64 @__vela_string_concat(i64 %concat84, i64 %call53), !dbg !181
  %concat86 = call i64 @__vela_string_concat(i64 %concat85, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !181
  %concat87 = call i64 @__vela_string_concat(i64 %concat86, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !181
  store i64 %concat87, ptr %out, align 8, !dbg !181, !tbaa !10
  %i88 = load i64, ptr %i, align 8, !dbg !182, !tbaa !10
  %add = add i64 %i88, 1, !dbg !182
  store i64 %add, ptr %i, align 8, !dbg !182, !tbaa !10
  br label %while.cond, !dbg !182

while.cond96:                                     ; preds = %merge125, %while.end
  %j99 = load i64, ptr %j, align 8, !dbg !179, !tbaa !10
  %report100 = load i64, ptr %report, align 8, !dbg !179, !tbaa !10
  %s.ptr101 = inttoptr i64 %report100 to ptr, !dbg !179
  %field102 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr101, i32 0, i32 1, !dbg !179
  %diffs = load i64, ptr %field102, align 8, !dbg !179
  %call103 = call i64 @List.len(i64 %diffs), !dbg !179
  %lt104 = icmp slt i64 %j99, %call103, !dbg !179
  %lt.i64105 = zext i1 %lt104 to i64, !dbg !179
  %cond106 = trunc i64 %lt.i64105 to i1, !dbg !179
  br i1 %cond106, label %while.body97, label %while.end98, !dbg !179

while.body97:                                     ; preds = %while.cond96
  %report107 = load i64, ptr %report, align 8, !dbg !183, !tbaa !10
  %s.ptr108 = inttoptr i64 %report107 to ptr, !dbg !183
  %field109 = getelementptr inbounds nuw { i64, i64, i64, i64, i64, i64 }, ptr %s.ptr108, i32 0, i32 1, !dbg !183
  %diffs110 = load i64, ptr %field109, align 8, !dbg !183
  %j111 = load i64, ptr %j, align 8, !dbg !183, !tbaa !10
  %call112 = call i64 @List.get(i64 %diffs110, i64 %j111), !dbg !183
  %d = alloca i64, align 8, !dbg !183
  store i64 %call112, ptr %d, align 8, !dbg !183
    #dbg_declare(ptr %d, !153, !DIExpression(), !184)
  %fget113 = call i64 @DiffEntry.__field_get_dep_name(i64 %call112), !dbg !185
  %call114 = call i64 @escape_json_str(i64 %fget113), !dbg !185
  %esc_dep = alloca i64, align 8, !dbg !185
  store i64 %call114, ptr %esc_dep, align 8, !dbg !185
    #dbg_declare(ptr %esc_dep, !154, !DIExpression(), !186)
  %fget115 = call i64 @DiffEntry.__field_get_old_version(i64 %call112), !dbg !187
  %call116 = call i64 @escape_json_str(i64 %fget115), !dbg !187
  %esc_old = alloca i64, align 8, !dbg !187
  store i64 %call116, ptr %esc_old, align 8, !dbg !187
    #dbg_declare(ptr %esc_old, !155, !DIExpression(), !188)
  %fget117 = call i64 @DiffEntry.__field_get_new_version(i64 %call112), !dbg !189
  %call118 = call i64 @escape_json_str(i64 %fget117), !dbg !189
  %esc_new = alloca i64, align 8, !dbg !189
  store i64 %call118, ptr %esc_new, align 8, !dbg !189
    #dbg_declare(ptr %esc_new, !156, !DIExpression(), !190)
  %j119 = load i64, ptr %j, align 8, !dbg !189, !tbaa !10
  %gt120 = icmp sgt i64 %j119, 0, !dbg !189
  %gt.i64121 = zext i1 %gt120 to i64, !dbg !189
  %cond122 = trunc i64 %gt.i64121 to i1, !dbg !189
  br i1 %cond122, label %then123, label %else124, !dbg !189

while.end98:                                      ; preds = %while.cond96
  %out165 = load i64, ptr %out, align 8, !dbg !191, !tbaa !10
  %istr166 = call i64 @__vela_i64_to_string(i64 %out165), !dbg !191
  %concat167 = call i64 @__vela_string_concat(i64 %istr166, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.92, i32 0, i32 1) to i64)), !dbg !191
  %concat168 = call i64 @__vela_string_concat(i64 %concat167, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !191
  store i64 %concat168, ptr %out, align 8, !dbg !191, !tbaa !10
  %out169 = load i64, ptr %out, align 8, !dbg !192, !tbaa !10
  ret i64 %out169, !dbg !192

then123:                                          ; preds = %while.body97
  %out126 = load i64, ptr %out, align 8, !dbg !193, !tbaa !10
  %istr127 = call i64 @__vela_i64_to_string(i64 %out126), !dbg !193
  %concat128 = call i64 @__vela_string_concat(i64 %istr127, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.79, i32 0, i32 1) to i64)), !dbg !193
  store i64 %concat128, ptr %out, align 8, !dbg !193, !tbaa !10
  br label %merge125, !dbg !193

else124:                                          ; preds = %while.body97
  br label %merge125, !dbg !193

merge125:                                         ; preds = %else124, %then123
  %ifval129 = phi i64 [ %concat128, %then123 ], [ 0, %else124 ], !dbg !193
  %out130 = load i64, ptr %out, align 8, !dbg !194, !tbaa !10
  %istr131 = call i64 @__vela_i64_to_string(i64 %out130), !dbg !194
  %concat132 = call i64 @__vela_string_concat(i64 %istr131, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.50, i32 0, i32 1) to i64)), !dbg !194
  %concat133 = call i64 @__vela_string_concat(i64 %concat132, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  %concat134 = call i64 @__vela_string_concat(i64 %concat133, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.80, i32 0, i32 1) to i64)), !dbg !194
  %concat135 = call i64 @__vela_string_concat(i64 %concat134, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  %concat136 = call i64 @__vela_string_concat(i64 %concat135, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.81, i32 0, i32 1) to i64)), !dbg !194
  %concat137 = call i64 @__vela_string_concat(i64 %concat136, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  %concat138 = call i64 @__vela_string_concat(i64 %concat137, i64 %call114), !dbg !194
  %concat139 = call i64 @__vela_string_concat(i64 %concat138, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  %concat140 = call i64 @__vela_string_concat(i64 %concat139, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.82, i32 0, i32 1) to i64)), !dbg !194
  %concat141 = call i64 @__vela_string_concat(i64 %concat140, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  %concat142 = call i64 @__vela_string_concat(i64 %concat141, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.83, i32 0, i32 1) to i64)), !dbg !194
  %concat143 = call i64 @__vela_string_concat(i64 %concat142, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  %concat144 = call i64 @__vela_string_concat(i64 %concat143, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.84, i32 0, i32 1) to i64)), !dbg !194
  %concat145 = call i64 @__vela_string_concat(i64 %concat144, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  %concat146 = call i64 @__vela_string_concat(i64 %concat145, i64 %call116), !dbg !194
  %concat147 = call i64 @__vela_string_concat(i64 %concat146, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  %concat148 = call i64 @__vela_string_concat(i64 %concat147, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.85, i32 0, i32 1) to i64)), !dbg !194
  %concat149 = call i64 @__vela_string_concat(i64 %concat148, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  %concat150 = call i64 @__vela_string_concat(i64 %concat149, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.86, i32 0, i32 1) to i64)), !dbg !194
  %concat151 = call i64 @__vela_string_concat(i64 %concat150, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  %concat152 = call i64 @__vela_string_concat(i64 %concat151, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.87, i32 0, i32 1) to i64)), !dbg !194
  %concat153 = call i64 @__vela_string_concat(i64 %concat152, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  %concat154 = call i64 @__vela_string_concat(i64 %concat153, i64 %call118), !dbg !194
  %concat155 = call i64 @__vela_string_concat(i64 %concat154, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  %concat156 = call i64 @__vela_string_concat(i64 %concat155, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.88, i32 0, i32 1) to i64)), !dbg !194
  %concat157 = call i64 @__vela_string_concat(i64 %concat156, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  %concat158 = call i64 @__vela_string_concat(i64 %concat157, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [5 x i8] }>, ptr @.vstr.89, i32 0, i32 1) to i64)), !dbg !194
  %concat159 = call i64 @__vela_string_concat(i64 %concat158, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [4 x i8] }>, ptr @.vstr.52, i32 0, i32 1) to i64)), !dbg !194
  %concat160 = call i64 @__vela_string_concat(i64 %concat159, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [3 x i8] }>, ptr @.vstr.90, i32 0, i32 1) to i64)), !dbg !194
  %concat161 = call i64 @__vela_string_concat(i64 %concat160, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [15 x i8] }>, ptr @.vstr.91, i32 0, i32 1) to i64)), !dbg !194
  %concat162 = call i64 @__vela_string_concat(i64 %concat161, i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [2 x i8] }>, ptr @.vstr.51, i32 0, i32 1) to i64)), !dbg !194
  store i64 %concat162, ptr %out, align 8, !dbg !194, !tbaa !10
  %j163 = load i64, ptr %j, align 8, !dbg !195, !tbaa !10
  %add164 = add i64 %j163, 1, !dbg !195
  store i64 %add164, ptr %j, align 8, !dbg !195, !tbaa !10
  br label %while.cond96, !dbg !195
}

define i64 @validate_supply_chain_config(i64 %0) !dbg !196 {
entry:
  %config = alloca i64, align 8, !dbg !192
  store i64 %0, ptr %config, align 8, !dbg !192
  %config1 = load i64, ptr %config, align 8, !dbg !192, !tbaa !10
  %s.ptr = inttoptr i64 %config1 to ptr, !dbg !192
  %field = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr, i32 0, i32 4, !dbg !192
  %max_dependency_age_days = load i64, ptr %field, align 8, !dbg !192
  %le = icmp sle i64 %max_dependency_age_days, 0, !dbg !192
  %le.i64 = zext i1 %le to i64, !dbg !192
  %cond = trunc i64 %le.i64 to i1, !dbg !192
  br i1 %cond, label %then, label %else, !dbg !192

then:                                             ; preds = %entry
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [41 x i8] }>, ptr @.vstr.93, i32 0, i32 1) to i64), !dbg !197

else:                                             ; preds = %entry
  br label %merge, !dbg !197

merge:                                            ; preds = %else
  %config2 = load i64, ptr %config, align 8, !dbg !197, !tbaa !10
  %s.ptr3 = inttoptr i64 %config2 to ptr, !dbg !197
  %field4 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr3, i32 0, i32 0, !dbg !197
  %verify_checksums = load i64, ptr %field4, align 8, !dbg !197
  %not.cmp = icmp eq i64 %verify_checksums, 0, !dbg !197
  %not = zext i1 %not.cmp to i64, !dbg !197
  %and.l = trunc i64 %not to i1, !dbg !197
  br i1 %and.l, label %and.rhs, label %and.merge, !dbg !197

and.rhs:                                          ; preds = %merge
  %config5 = load i64, ptr %config, align 8, !dbg !197, !tbaa !10
  %s.ptr6 = inttoptr i64 %config5 to ptr, !dbg !197
  %field7 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr6, i32 0, i32 1, !dbg !197
  %verify_signatures = load i64, ptr %field7, align 8, !dbg !197
  %not.cmp8 = icmp eq i64 %verify_signatures, 0, !dbg !197
  %not9 = zext i1 %not.cmp8 to i64, !dbg !197
  %and.r = trunc i64 %not9 to i1, !dbg !197
  br label %and.merge, !dbg !197

and.merge:                                        ; preds = %and.rhs, %merge
  %and = phi i64 [ 0, %merge ], [ %not9, %and.rhs ], !dbg !197
  %and.l10 = trunc i64 %and to i1, !dbg !197
  br i1 %and.l10, label %and.rhs11, label %and.merge12, !dbg !197

and.rhs11:                                        ; preds = %and.merge
  %config13 = load i64, ptr %config, align 8, !dbg !197, !tbaa !10
  %s.ptr14 = inttoptr i64 %config13 to ptr, !dbg !197
  %field15 = getelementptr inbounds nuw { i64, i64, i64, i64, i64 }, ptr %s.ptr14, i32 0, i32 2, !dbg !197
  %check_transparency = load i64, ptr %field15, align 8, !dbg !197
  %not.cmp16 = icmp eq i64 %check_transparency, 0, !dbg !197
  %not17 = zext i1 %not.cmp16 to i64, !dbg !197
  %and.r18 = trunc i64 %not17 to i1, !dbg !197
  br label %and.merge12, !dbg !197

and.merge12:                                      ; preds = %and.rhs11, %and.merge
  %and19 = phi i64 [ 0, %and.merge ], [ %not17, %and.rhs11 ], !dbg !197
  %cond20 = trunc i64 %and19 to i1, !dbg !197
  br i1 %cond20, label %then21, label %else22, !dbg !197

then21:                                           ; preds = %and.merge12
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [49 x i8] }>, ptr @.vstr.94, i32 0, i32 1) to i64), !dbg !198

else22:                                           ; preds = %and.merge12
  br label %merge23, !dbg !198

merge23:                                          ; preds = %else22
  ret i64 ptrtoint (ptr getelementptr inbounds nuw (<{ i64, [1 x i8] }>, ptr @.vstr.95, i32 0, i32 1) to i64), !dbg !199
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
!10 = !{!11, !11, i64 0}
!11 = !{!"vela_i64", !12, i64 0}
!12 = !{!"omnipotent_char", !13, i64 0}
!13 = !{!"Vela TBAA"}
!14 = distinct !DISubprogram(name: "create_diff_entry", linkageName: "create_diff_entry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!15 = !DILocation(line: 66, column: 5, scope: !14)
!16 = distinct !DISubprogram(name: "sc_status_name", linkageName: "sc_status_name", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!17 = !DILocation(line: 72, column: 22, scope: !16)
!18 = !DILocation(line: 73, column: 22, scope: !16)
!19 = !DILocation(line: 74, column: 22, scope: !16)
!20 = !DILocation(line: 75, column: 22, scope: !16)
!21 = !DILocation(line: 76, column: 22, scope: !16)
!22 = !DILocation(line: 77, column: 22, scope: !16)
!23 = !DILocation(line: 78, column: 5, scope: !16)
!24 = distinct !DISubprogram(name: "verify_checksum", linkageName: "verify_checksum", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!25 = !DILocation(line: 82, column: 9, scope: !24)
!26 = !DILocation(line: 85, column: 9, scope: !24)
!27 = !DILocation(line: 89, column: 9, scope: !24)
!28 = !DILocation(line: 91, column: 5, scope: !24)
!29 = distinct !DISubprogram(name: "verify_registry", linkageName: "verify_registry", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !30)
!30 = !{!31}
!31 = !DILocalVariable(name: "i", scope: !29, file: !1, line: 97, type: !32)
!32 = !DIBasicType(name: "i64", size: 64, encoding: DW_ATE_signed)
!33 = !DILocation(line: 95, column: 9, scope: !29)
!34 = !DILocation(line: 97, column: 5, scope: !29)
!35 = !DILocation(line: 97, scope: !29)
!36 = !DILocation(line: 98, column: 5, scope: !29)
!37 = !DILocation(line: 104, column: 5, scope: !29)
!38 = !DILocation(line: 100, column: 13, scope: !29)
!39 = !DILocation(line: 102, column: 11, scope: !29)
!40 = distinct !DISubprogram(name: "verify_signature_status", linkageName: "verify_signature_status", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!41 = !DILocation(line: 108, column: 9, scope: !40)
!42 = !DILocation(line: 111, column: 9, scope: !40)
!43 = !DILocation(line: 114, column: 9, scope: !40)
!44 = !DILocation(line: 116, column: 5, scope: !40)
!45 = distinct !DISubprogram(name: "check_staleness", linkageName: "check_staleness", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !46)
!46 = !{!47}
!47 = !DILocalVariable(name: "age", scope: !45, file: !1, line: 125, type: !32)
!48 = !DILocation(line: 120, column: 9, scope: !45)
!49 = !DILocation(line: 123, column: 9, scope: !45)
!50 = !DILocation(line: 125, column: 5, scope: !45)
!51 = !DILocation(line: 125, scope: !45)
!52 = !DILocation(line: 127, column: 9, scope: !45)
!53 = !DILocation(line: 129, column: 5, scope: !45)
!54 = distinct !DISubprogram(name: "compute_risk_score", linkageName: "compute_risk_score", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !55)
!55 = !{!56}
!56 = !DILocalVariable(name: "score", scope: !54, file: !1, line: 132, type: !32)
!57 = !DILocation(line: 132, column: 5, scope: !54)
!58 = !DILocation(line: 132, scope: !54)
!59 = !DILocation(line: 133, column: 11, scope: !54)
!60 = !DILocation(line: 134, column: 11, scope: !54)
!61 = !DILocation(line: 135, column: 11, scope: !54)
!62 = !DILocation(line: 136, column: 28, scope: !54)
!63 = !DILocation(line: 137, column: 26, scope: !54)
!64 = !DILocation(line: 138, column: 5, scope: !54)
!65 = distinct !DISubprogram(name: "add_verify_result", linkageName: "add_verify_result", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!66 = !DILocation(line: 141, column: 23, scope: !65)
!67 = !DILocation(line: 143, column: 31, scope: !65)
!68 = !DILocation(line: 147, column: 29, scope: !65)
!69 = !DILocation(line: 145, column: 30, scope: !65)
!70 = distinct !DISubprogram(name: "sc_filter_failed", linkageName: "sc_filter_failed", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !71)
!71 = !{!72, !73, !74}
!72 = !DILocalVariable(name: "out", scope: !70, file: !1, line: 152, type: !32)
!73 = !DILocalVariable(name: "i", scope: !70, file: !1, line: 153, type: !32)
!74 = !DILocalVariable(name: "r", scope: !70, file: !1, line: 155, type: !32)
!75 = !DILocation(line: 152, column: 5, scope: !70)
!76 = !DILocation(line: 152, scope: !70)
!77 = !DILocation(line: 153, column: 5, scope: !70)
!78 = !DILocation(line: 153, scope: !70)
!79 = !DILocation(line: 154, column: 5, scope: !70)
!80 = !DILocation(line: 155, column: 9, scope: !70)
!81 = !DILocation(line: 155, scope: !70)
!82 = !DILocation(line: 161, column: 5, scope: !70)
!83 = !DILocation(line: 159, column: 11, scope: !70)
!84 = distinct !DISubprogram(name: "escape_json_str", linkageName: "escape_json_str", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !85)
!85 = !{!86, !87, !88}
!86 = !DILocalVariable(name: "out", scope: !84, file: !1, line: 164, type: !32)
!87 = !DILocalVariable(name: "i", scope: !84, file: !1, line: 165, type: !32)
!88 = !DILocalVariable(name: "b", scope: !84, file: !1, line: 167, type: !32)
!89 = !DILocation(line: 164, column: 5, scope: !84)
!90 = !DILocation(line: 164, scope: !84)
!91 = !DILocation(line: 165, column: 5, scope: !84)
!92 = !DILocation(line: 165, scope: !84)
!93 = !DILocation(line: 166, column: 5, scope: !84)
!94 = !DILocation(line: 167, column: 9, scope: !84)
!95 = !DILocation(line: 167, scope: !84)
!96 = !DILocation(line: 174, column: 5, scope: !84)
!97 = !DILocation(line: 168, column: 26, scope: !84)
!98 = !DILocation(line: 171, column: 20, scope: !84)
!99 = !DILocation(line: 172, column: 11, scope: !84)
!100 = !DILocation(line: 169, column: 31, scope: !84)
!101 = !DILocation(line: 170, column: 31, scope: !84)
!102 = distinct !DISubprogram(name: "sc_format_verify", linkageName: "sc_format_verify", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !103)
!103 = !{!104}
!104 = !DILocalVariable(name: "sn", scope: !102, file: !1, line: 177, type: !32)
!105 = !DILocation(line: 177, column: 5, scope: !102)
!106 = !DILocation(line: 177, scope: !102)
!107 = !DILocation(line: 178, column: 5, scope: !102)
!108 = distinct !DISubprogram(name: "sc_format_diff", linkageName: "sc_format_diff", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!109 = !DILocation(line: 181, column: 5, scope: !108)
!110 = distinct !DISubprogram(name: "sc_format_text", linkageName: "sc_format_text", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !111)
!111 = !{!112, !113, !114, !115, !116, !117, !118}
!112 = !DILocalVariable(name: "out", scope: !110, file: !1, line: 184, type: !32)
!113 = !DILocalVariable(name: "i", scope: !110, file: !1, line: 185, type: !32)
!114 = !DILocalVariable(name: "r", scope: !110, file: !1, line: 187, type: !32)
!115 = !DILocalVariable(name: "line", scope: !110, file: !1, line: 188, type: !32)
!116 = !DILocalVariable(name: "j", scope: !110, file: !1, line: 194, type: !32)
!117 = !DILocalVariable(name: "d", scope: !110, file: !1, line: 196, type: !32)
!118 = !DILocalVariable(name: "dl", scope: !110, file: !1, line: 197, type: !32)
!119 = !DILocation(line: 184, column: 5, scope: !110)
!120 = !DILocation(line: 184, scope: !110)
!121 = !DILocation(line: 185, column: 5, scope: !110)
!122 = !DILocation(line: 185, scope: !110)
!123 = !DILocation(line: 186, column: 5, scope: !110)
!124 = !DILocation(line: 187, column: 9, scope: !110)
!125 = !DILocation(line: 187, scope: !110)
!126 = !DILocation(line: 188, column: 9, scope: !110)
!127 = !DILocation(line: 188, scope: !110)
!128 = !DILocation(line: 189, column: 13, scope: !110)
!129 = !DILocation(line: 190, column: 11, scope: !110)
!130 = !DILocation(line: 193, column: 13, scope: !110)
!131 = !DILocation(line: 194, column: 9, scope: !110)
!132 = !DILocation(line: 194, scope: !110)
!133 = !DILocation(line: 195, column: 9, scope: !110)
!134 = !DILocation(line: 199, column: 15, scope: !110)
!135 = !DILocation(line: 202, column: 5, scope: !110)
!136 = !DILocation(line: 196, column: 13, scope: !110)
!137 = !DILocation(line: 196, scope: !110)
!138 = !DILocation(line: 197, column: 13, scope: !110)
!139 = !DILocation(line: 197, scope: !110)
!140 = !DILocation(line: 198, column: 17, scope: !110)
!141 = distinct !DISubprogram(name: "sc_format_json", linkageName: "sc_format_json", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !142)
!142 = !{!143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156}
!143 = !DILocalVariable(name: "lb", scope: !141, file: !1, line: 205, type: !32)
!144 = !DILocalVariable(name: "rb", scope: !141, file: !1, line: 206, type: !32)
!145 = !DILocalVariable(name: "q", scope: !141, file: !1, line: 207, type: !32)
!146 = !DILocalVariable(name: "out", scope: !141, file: !1, line: 210, type: !32)
!147 = !DILocalVariable(name: "i", scope: !141, file: !1, line: 211, type: !32)
!148 = !DILocalVariable(name: "r", scope: !141, file: !1, line: 213, type: !32)
!149 = !DILocalVariable(name: "esc_name", scope: !141, file: !1, line: 214, type: !32)
!150 = !DILocalVariable(name: "esc_msg", scope: !141, file: !1, line: 215, type: !32)
!151 = !DILocalVariable(name: "sn", scope: !141, file: !1, line: 216, type: !32)
!152 = !DILocalVariable(name: "j", scope: !141, file: !1, line: 222, type: !32)
!153 = !DILocalVariable(name: "d", scope: !141, file: !1, line: 224, type: !32)
!154 = !DILocalVariable(name: "esc_dep", scope: !141, file: !1, line: 225, type: !32)
!155 = !DILocalVariable(name: "esc_old", scope: !141, file: !1, line: 226, type: !32)
!156 = !DILocalVariable(name: "esc_new", scope: !141, file: !1, line: 227, type: !32)
!157 = !DILocation(line: 205, column: 5, scope: !141)
!158 = !DILocation(line: 205, scope: !141)
!159 = !DILocation(line: 206, column: 5, scope: !141)
!160 = !DILocation(line: 206, scope: !141)
!161 = !DILocation(line: 207, column: 5, scope: !141)
!162 = !DILocation(line: 207, scope: !141)
!163 = !DILocation(line: 210, column: 5, scope: !141)
!164 = !DILocation(line: 210, scope: !141)
!165 = !DILocation(line: 211, column: 5, scope: !141)
!166 = !DILocation(line: 211, scope: !141)
!167 = !DILocation(line: 212, column: 5, scope: !141)
!168 = !DILocation(line: 213, column: 9, scope: !141)
!169 = !DILocation(line: 213, scope: !141)
!170 = !DILocation(line: 214, column: 9, scope: !141)
!171 = !DILocation(line: 214, scope: !141)
!172 = !DILocation(line: 215, column: 9, scope: !141)
!173 = !DILocation(line: 215, scope: !141)
!174 = !DILocation(line: 216, column: 9, scope: !141)
!175 = !DILocation(line: 216, scope: !141)
!176 = !DILocation(line: 221, column: 9, scope: !141)
!177 = !DILocation(line: 222, column: 5, scope: !141)
!178 = !DILocation(line: 222, scope: !141)
!179 = !DILocation(line: 223, column: 5, scope: !141)
!180 = !DILocation(line: 217, column: 24, scope: !141)
!181 = !DILocation(line: 218, column: 13, scope: !141)
!182 = !DILocation(line: 219, column: 11, scope: !141)
!183 = !DILocation(line: 224, column: 9, scope: !141)
!184 = !DILocation(line: 224, scope: !141)
!185 = !DILocation(line: 225, column: 9, scope: !141)
!186 = !DILocation(line: 225, scope: !141)
!187 = !DILocation(line: 226, column: 9, scope: !141)
!188 = !DILocation(line: 226, scope: !141)
!189 = !DILocation(line: 227, column: 9, scope: !141)
!190 = !DILocation(line: 227, scope: !141)
!191 = !DILocation(line: 232, column: 9, scope: !141)
!192 = !DILocation(line: 233, column: 5, scope: !141)
!193 = !DILocation(line: 228, column: 24, scope: !141)
!194 = !DILocation(line: 229, column: 13, scope: !141)
!195 = !DILocation(line: 230, column: 11, scope: !141)
!196 = distinct !DISubprogram(name: "validate_supply_chain_config", linkageName: "validate_supply_chain_config", scope: !1, file: !1, type: !3, spFlags: DISPFlagDefinition, unit: !0)
!197 = !DILocation(line: 237, column: 9, scope: !196)
!198 = !DILocation(line: 240, column: 9, scope: !196)
!199 = !DILocation(line: 242, column: 5, scope: !196)
